"""Validate the frozen Hub bundle or publish it to two private, account-locked targets."""
import argparse,collections,csv,hashlib,json,os,re,sys,time
from pathlib import Path
import yaml

ROOT=Path(__file__).resolve().parent
OWNER="zlysunshine"
TARGET={"dataset":OWNER+"/web3ai4io-sd","space":OWNER+"/web3ai4io-explorer"}
SOURCE="sunshineluyao/Web3AI4IO-SD-replication"
MARKER="web3ai4io-release.json"
def require(value,reason):
    if not value:raise ValueError(reason)
def check():
    manifest=json.loads((ROOT/"publish-manifest.json").read_text())
    require(manifest["source"]==SOURCE and manifest["targets"]==TARGET,"Unexpected target")
    paths={}
    for kind in TARGET:
        loc=ROOT/kind
        require(not loc.is_symlink(),"Refuse symlink")
        actual={}
        for p in sorted(loc.rglob("*")):
            require(not p.is_symlink(),"Refuse symlink")
            if p.is_dir():continue
            f=p.relative_to(loc).as_posix()
            require(re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9_.\-/]*",f) and p.suffix in {".md",".csv",".html",".json"},"Unexpected file type")
            body=p.read_bytes()
            require(b"hf_" not in body or not re.search(rb"hf_[a-zA-Z0-9]{16,}",body),"Possible credential")
            require(not body.startswith(b"version https://git-lfs.github.com/spec"),"Unresolved LFS file")
            actual[f]=hashlib.sha256(body).hexdigest()
        require(actual==manifest["files"][kind],f"{kind} differs from the approved manifest")
        paths[kind]=actual
    def read(file):
        with (ROOT/"dataset"/file).open(encoding="utf-8-sig",newline="") as f:return list(csv.DictReader(f))
    rights=read("metadata/rights_manifest.csv")
    expected={"data/"+r["component"]+"/"+r["path"]:r["canonical_sha256"] for r in rights if r["allow_canonical_csv"]=="yes"}
    require(len(rights)==42 and len(expected)==19 and expected=={f:s for f,s in paths["dataset"].items() if f.startswith('data/')},"Source eligibility or byte mismatch")
    require(len(read("metadata/fields.csv"))==511 and len(read("metadata/table_catalogue.csv"))==42,"Inventory mismatch")
    conf=yaml.safe_load((ROOT/"dataset/README.md").read_text().split("---")[1])["configs"]
    require(len(conf)==len(set(c["config_name"] for c in conf))==37,"Configurations differ")
    cr=json.loads((ROOT/"dataset/croissant.json").read_text())
    require(len(cr["recordSet"])==37 and len(cr["distribution"])==37,"Croissant inventory mismatch")
    for obj in cr["distribution"]:
        require(paths["dataset"][obj["contentUrl"]]==obj["sha256"],"Distribution mismatch")
    for c in conf:
        require(all(d["path"] in paths["dataset"] for d in c["data_files"]),"Unresolved dataset path")
    for p in read("metadata/product_dictionary.csv"):
        rs=read(p["path"]);key=p["primary_key"].split("+")
        require(int(p["rows"])==len(rs)==len({tuple(r[k]for k in key) for r in rs}),"Product key mismatch")
        require(paths["dataset"][p["path"]]==p["sha256"],"Product digest mismatch")
    a=read("products/token_age.csv")
    require(len(a)==630 and len(set(r["series_id"] for r in a))==210,"Age sample")
    for r in a:
        require(set(r)==set("chain platform series_id age_h creation_trade launch_venue_active active active_ex_creation ever ever_ex_creation event_count_scope".split()),"Age schema")
    for h,n,x in [(24,168,84),(48,14,14),(72,10,10)]:
        t=[r for r in a if int(r["age_h"])==h]
        require(len(t)==210 and all(r["active"] in ("yes","no") for r in t) and sum(r["active"]=="yes" for r in t)==n and sum(r["active_ex_creation"]=="yes" for r in t)==x,"Activity mismatch")
    n=read("products/temporal_hours.csv")
    require(len(n)==504 and sum(int(r["edges"])for r in n)==167136 and sum(int(r["launches"])for r in n)==367373,"Network reconciliation")
    e=read("products/calendar_event.csv")
    require(len(e)==12240 and [sum(int(r["launches"])for r in e if r["event"]==k) for k in ("bridge","cpi")]==[110871,39096],"Calendar reconciliation")
    require(len(set(t["discipline"]for t in read("examples/disciplines.csv")))==len(set(t["inquiry"]for t in read("examples/inquiry.csv")))==5,"Teaching examples")
    sc=yaml.safe_load((ROOT/"space/README.md").read_text().split("---")[1])
    require(sc["sdk"]=="static" and sc["app_file"]=="index.html" and set(paths["space"])=={"README.md","index.html"},"Unexpected Space")
    body=(ROOT/'space/index.html').read_text()
    # Private staging keeps the public organisation URLs when copied to the Hub.
    public_data = "https://huggingface.co/datasets/global-nomad-nexus/web3ai4io-sd"
    public_space = "https://huggingface.co/spaces/global-nomad-nexus/web3ai4io-explorer"
    public_code = "https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-replication"
    require(public_data in body and public_code in body and '__DATA__' not in body and '<script src=' not in body,"Space payload")
    require(public_space in (ROOT/"dataset/README.md").read_text() and cr["url"] == public_data, "Public Hub links")
    for kind, paths_in_release in paths.items():
        for name in paths_in_release:
            raw = (ROOT/kind/name).read_bytes().lower()
            require(OWNER.encode() not in raw and SOURCE.split("/")[0].encode() not in raw,"Personal link in "+name)
    print("Verified 19 permitted source files, 37 data configurations, 630 token-days, 167,136 links, 12,240 event minutes and the static Space.",flush=True)
    return paths
def deploy(pathmap,token,api=None):
    from huggingface_hub import HfApi, CommitOperationAdd
    from huggingface_hub.errors import RepositoryNotFoundError
    require(token,"Missing repository secret HF_TOKEN")
    if api is None:api=HfApi(endpoint="https://huggingface.co",token=token)
    who=api.whoami(token=token)
    require(who.get("name")==OWNER and who.get("type","user")=="user","HF_TOKEN belongs to a different account")
    print("Authenticated personal account verified.",flush=True)
    # A private static Space can be initialised with an example page.
    # Limit recovery to the exact interval of this release's interrupted creation.
    from datetime import datetime
    first_run = (datetime.fromisoformat("2027-01-01T10:27:32Z"),datetime.fromisoformat("2027-01-01T10:28:09Z"))
    plans=[]
    for kind,rid in TARGET.items():
        fresh=False
        try:info=api.repo_info(repo_id=rid,repo_type=kind)
        except RepositoryNotFoundError:
            fresh=True
            api.create_repo(repo_id=rid,repo_type=kind,private=True,space_sdk="static" if kind=="space"else None,exist_ok=False)
            info=api.repo_info(repo_id=rid,repo_type=kind)
        require(info.id==rid and info.private is True,"Target must be private and owned by the specified personal account")
        names={v.rfilename for v in (info.siblings or [])}
        previous = None
        extras = {}
        if MARKER in names:
            m=json.loads(Path(api.hf_hub_download(repo_id=rid,repo_type=kind,filename=MARKER,revision=info.sha)).read_text())
            require(m.get("source")==SOURCE and m.get("target")==rid,"Unrecognised repository provenance")
            previous = m
            extras = m.get("starter_files",{})
            require(set(extras) <= ({"style.css"} if kind=="space" else set()),"Unknown template files")
            require(names<=set(pathmap[kind])|{MARKER,'.gitattributes'}|set(extras),"Unmanaged paths in a previous release")
            for x,expected in extras.items():
                data=Path(api.hf_hub_download(repo_id=rid, repo_type=kind, filename=x,revision=info.sha,token=token)).read_bytes()
                require(hashlib.sha256(data).hexdigest()==expected,"Changed template file")
        else:
            simple={'.gitattributes','README.md'}
            static={'index.html','style.css'}
            bootstrap=bool(info.created_at and first_run[0]<=info.created_at<=first_run[1])
            print("Preflight",kind,"private",info.private,"created in release",fresh or bootstrap,
                  "files",len(names),"starter paths",sorted(names&(simple|static)),
                  "other count",len(names-simple-static),flush=True)
            if names-simple:
                require(kind=="space" and (fresh or bootstrap) and names<=simple|static and 'index.html' in names,"Check unrecognised initial content before publishing")
                history=api.list_repo_commits(repo_id=rid,repo_type=kind,token=token)
                require(len(history)==1 and history[0].commit_id==info.sha,"Only an untouched starter Space is eligible")
            if 'README.md' in names:
                prior=Path(api.hf_hub_download(repo_id=rid,repo_type=kind,filename="README.md",revision=info.sha,token=token)).read_text()
                default='https://huggingface.co/docs/hub/spaces-config-reference' in prior and len(prior)<700
                print("Starter card",kind,"static", 'sdk: static' in prior,"default",default,flush=True)
                require(kind=='space' and 'sdk: static' in prior and default and (fresh or bootstrap),"Existing README requires review")
            if "style.css" in names:
                css=Path(api.hf_hub_download(repo_id=rid,repo_type=kind,filename="style.css",revision=info.sha,token=token)).read_bytes()
                extras["style.css"]=hashlib.sha256(css).hexdigest()
        plans.append((kind,rid,info.sha,previous,extras))
    revisions={}
    for kind,rid,old,previous,extras in plans:
        require(api.repo_info(repo_id=rid,repo_type=kind).private is True,"Visibility changed")
        h=os.getenv("GITHUB_SHA","local")
        marker=json.dumps(dict(source=SOURCE,revision=h,target=rid,starter_files=extras,sha256=pathmap[kind],uses_dataset_revision=revisions.get("dataset")),indent=2).encode()
        if previous and previous.get("sha256")==pathmap[kind] and previous.get("uses_dataset_revision")==revisions.get("dataset"):
            expected_sha=old
            marker=Path(api.hf_hub_download(repo_id=rid,repo_type=kind,filename=MARKER,revision=old,token=token)).read_bytes()
            print("Reusing matching private revision",kind,flush=True)
        else:
            ops=[CommitOperationAdd(path_in_repo=f,path_or_fileobj=str(ROOT/kind/f))for f in pathmap[kind]]
            ops.append(CommitOperationAdd(path_in_repo=MARKER,path_or_fileobj=marker))
            commit=api.create_commit(repo_id=rid,repo_type=kind,operations=ops,parent_commit=old or None,commit_message="Web3AI4IO paper edition from GitHub "+h[:12],num_threads=3)
            expected_sha=commit.oid
        info=api.repo_info(repo_id=rid,repo_type=kind,files_metadata=True)
        require(info.private is True and info.sha==expected_sha,"Remote revision mismatch")
        remote={s.rfilename:s for s in info.siblings}
        for name in [*pathmap[kind],MARKER]:
            data=marker if name==MARKER else (ROOT/kind/name).read_bytes()
            x=remote[name]
            if x.lfs is not None:
                require(x.lfs.sha256==hashlib.sha256(data).hexdigest(),"LFS digest mismatch")
            else:
                sha=hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()
                require(sha==x.blob_id,"Remote blob mismatch: "+name)
        revisions[kind]=info.sha
        url="https://huggingface.co/"+kind+"s/"+rid+"/tree/"+info.sha
        print("Verified",kind,url,flush=True)
        if os.getenv("GITHUB_STEP_SUMMARY"):
            with open(os.environ["GITHUB_STEP_SUMMARY"],"a")as f:f.write(f"- [{kind} · private · {info.sha[:12]}]({url})\n")
    return revisions
if __name__=="__main__":
    p=argparse.ArgumentParser()
    g=p.add_mutually_exclusive_group(required=True);g.add_argument("--check",action="store_true");g.add_argument("--publish",action="store_true")
    args=p.parse_args()
    files=check()
    if args.publish:
        require(os.environ.get("GITHUB_REPOSITORY")==SOURCE and os.environ.get("GITHUB_REF")=="refs/heads/main" and os.environ.get("GITHUB_EVENT_NAME") in ("workflow_dispatch","push"),"Only an authorised main run can publish")
        deploy(files,os.environ.get("HF_TOKEN"))
