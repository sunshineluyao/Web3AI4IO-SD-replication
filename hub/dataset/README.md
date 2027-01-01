---
pretty_name: Web3AI4IO · Market entry, structure and dynamics
license: other
license_name: source-specific-terms
license_link: https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-replication/blob/107829e515acd90a40e865b168284497d5017c44/hub/dataset/metadata/rights_manifest.csv
language:
- en
tags:
- token-launches
- market-structure
- temporal-networks
- economics
- web3ai4io
configs:
- config_name: table-catalogue
  data_files:
  - split: inventory
    path: metadata/table_catalogue.csv
  default: true
- config_name: source-fields
  data_files:
  - split: inventory
    path: metadata/fields.csv
- config_name: chain-index
  data_files:
  - split: inventory
    path: metadata/chain_index.csv
- config_name: ecosystem-solana-layer2-rpc-transaction-counts-hourly
  data_files:
  - split: observations
    path: data/ecosystem/solana/layer2/rpc_transaction_counts_hourly.csv
- config_name: ecosystem-solana-layer2-rpc-hourly-sample-selection
  data_files:
  - split: observations
    path: data/ecosystem/solana/layer2/rpc_hourly_sample_selection.csv
- config_name: ecosystem-solana-layer2-rpc-transaction-count-sample-blocks
  data_files:
  - split: observations
    path: data/ecosystem/solana/layer2/rpc_transaction_count_sample_blocks.csv
- config_name: ecosystem-solana-layer3-news-facts
  data_files:
  - split: observations
    path: data/ecosystem/solana/layer3/news_facts.csv
- config_name: ecosystem-solana-layer4-mechanism-facts
  data_files:
  - split: observations
    path: data/ecosystem/solana/layer4/mechanism-facts.csv
- config_name: ecosystem-solana-layer4-mechanism-facts-window-l2
  data_files:
  - split: observations
    path: data/ecosystem/solana/layer4/mechanism-facts-window-l2.csv
- config_name: ecosystem-solana-layer4-mechanism-facts-window-l3
  data_files:
  - split: observations
    path: data/ecosystem/solana/layer4/mechanism-facts-window-l3.csv
- config_name: ecosystem-shared-layer5-coinmetrics-assets-daily
  data_files:
  - split: observations
    path: data/ecosystem/shared/layer5/coinmetrics_assets_daily.csv
- config_name: ecosystem-shared-layer5-coinspectrum-global
  data_files:
  - split: observations
    path: data/ecosystem/shared/layer5/coinspectrum_global.csv
- config_name: ecosystem-shared-layer5-coinspectrum-assets
  data_files:
  - split: observations
    path: data/ecosystem/shared/layer5/coinspectrum_assets.csv
- config_name: ecosystem-shared-layer5-macro-observations
  data_files:
  - split: observations
    path: data/ecosystem/shared/layer5/macro_observations.csv
- config_name: ecosystem-shared-layer5-treasury-10y
  data_files:
  - split: observations
    path: data/ecosystem/shared/layer5/treasury_10y.csv
- config_name: ecosystem-shared-layer5-bls-initial-release
  data_files:
  - split: observations
    path: data/ecosystem/shared/layer5/bls_initial_release.csv
- config_name: ecosystem-base-layer2-chain-metrics
  data_files:
  - split: observations
    path: data/ecosystem/base/layer2/chain_metrics.csv
- config_name: ecosystem-base-layer3-news-facts
  data_files:
  - split: observations
    path: data/ecosystem/base/layer3/news_facts.csv
- config_name: ecosystem-base-layer4-mechanism-facts
  data_files:
  - split: observations
    path: data/ecosystem/base/layer4/mechanism-facts.csv
- config_name: ecosystem-bsc-layer3-news-facts
  data_files:
  - split: observations
    path: data/ecosystem/bsc/layer3/news_facts.csv
- config_name: ecosystem-bsc-layer4-four-meme-mechanisms
  data_files:
  - split: observations
    path: data/ecosystem/bsc/layer4/four_meme_mechanisms.csv
- config_name: ecosystem-bsc-layer4-four-meme-timeline
  data_files:
  - split: observations
    path: data/ecosystem/bsc/layer4/four_meme_timeline.csv
- config_name: token-age
  data_files:
  - split: observations
    path: products/token_age.csv
- config_name: metadata-checks
  data_files:
  - split: observations
    path: products/metadata_checkpoints.csv
- config_name: daily-trading
  data_files:
  - split: observations
    path: products/trading_summary.csv
- config_name: temporal-networks
  data_files:
  - split: observations
    path: products/temporal_hours.csv
- config_name: weekly-participation
  data_files:
  - split: observations
    path: products/participation.csv
- config_name: calendar-event
  data_files:
  - split: observations
    path: products/calendar_event.csv
- config_name: entry-by-day
  data_files:
  - split: observations
    path: products/entry_days.csv
- config_name: concentration
  data_files:
  - split: observations
    path: products/concentration.csv
- config_name: discipline-examples
  data_files:
  - split: examples
    path: examples/disciplines.csv
- config_name: inquiry-cases
  data_files:
  - split: examples
    path: examples/inquiry.csv
- config_name: product-guide
  data_files:
  - split: inventory
    path: metadata/product_dictionary.csv
- config_name: source-to-products
  data_files:
  - split: inventory
    path: metadata/source_to_products.csv
- config_name: token-age-context
  data_files:
  - split: observations
    path: companions/token_age_context.csv
- config_name: temporal-networks-context
  data_files:
  - split: observations
    path: companions/temporal_hours_context.csv
- config_name: calendar-event-context
  data_files:
  - split: observations
    path: companions/calendar_event_context.csv
---

# How might programmable rules shape market entry, structure and dynamics?

**367,373 successful launches · 8–14 October 2026 UTC · three blockchains**

A launch, an issuing address and a minute each tell a different story. We start with the same registry and change what stays fixed. Compare tokens at the same age to study entry, group issuance by address and hour to study structure, or align platforms to the same announcement to study dynamics. Each product keeps its own denominator. Joining the three by row number would mix units and duplicate observations.

## Which product fits your question?

| If you study | Start with | What you can do | How to read the result |
|---|---|---|---|
| Finance, market design or early adoption | **Market entry** · [Token-age panel](products/token_age.csv) · individual evolution | Follow 70 tokens per platform through three consecutive 24-hour intervals. Ask whether a trade outside the creation transaction helps predict next-day trading. | Compare tokens at equal ages. Among 210 sampled tokens, 168 traded on day one, 84 outside creation. Only 14 traded on day two. A purchase at creation alone gives limited evidence of continuing demand. |
| Industrial organisation, behavioural science or networks | **Market structure** · [Temporal networks](products/temporal_hours.csv) · collective organisation | Compare growth in the number of active addresses with growth in issuance per address. Use the weekly concentration table to test how discovery rules distribute listing opportunities. | All 367,373 launches generate 167,136 address–hour links. The public view preserves 504 platform-hours. Reconstruct edges locally for individual participation histories. Addresses can represent shared services. |
| Macroeconomics, infrastructure resilience or public policy | **Market dynamics** · [Calendar-event panel](products/calendar_event.csv) · environmental change | Compare entry before and after the Base bridge notice and the US CPI release. Check how results change with the clock, observation window or comparison chain. | Retain zero-launch minutes. A chain-specific notice need not affect every issuer. The shared CPI release has no untreated chain in this sample. |

## How the release works

1. **Trace the sources.** Start with the five layers and nine linkage tables. Distinguish when a statistic was measured, when it became public and which market it covers.
2. **Choose the unit.** Load one of the three base products for an outcome. Its companion adds context at the same keys without adding observations. A missing measurement stays missing. A covered interval with no activity counts as zero.
3. **Select a comparison.** Use the five disciplinary examples or the [worked analyses](https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-replication/tree/main/gallery/figure6) to move from a measure to an explanation, forecast, event comparison or simulated policy. Retain the aggregation level when estimating uncertainty.
4. **Reconstruct when needed.** The Hub carries 19 eligible source tables, 13 derived or example tables and five inventories. The other 23 source tables have documented local access routes. Restricted prices and identifiable trajectories stay out of public downloads.

[Explore six figures](https://huggingface.co/spaces/global-nomad-nexus/web3ai4io-explorer) · [Replication code](https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-replication) · [Terms by file](metadata/rights_manifest.csv) · [Rights review](metadata/rights_review.md)

## From 42 source tables to three products

[Browse all tables by layer](metadata/source_to_products.md) or load **source-to-products**. The five layers cover 6 information, 9 economic, 3 news, 7 application and 8 macroeconomic tables. Nine additional tables connect Polymarket event outcomes by time and scope. Field names, applicable sources and limitations appear in the [context guide](metadata/context.md).

Three optional configurations preserve the original row keys and counts. **token-age-context** uses the common start of the week for context and reports matching coverage for the 70 tokens on each platform. Count each platform once. **temporal-networks-context** and **calendar-event-context** use the start of each hour and minute. The counts describe available matches. They contain neither individual launch links nor prices. Use the [local recipe](https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-replication/tree/main/reproduce/context) for time-aligned prices with authorised inputs. The five shared outcomes refer to Fed policy. No matched contract covers the bridge announcement or this CPI release directly.

## Five ways into the data

| Start with | Select a configuration | What to compare |
|---|---|---|
| Source records | [table-catalogue](metadata/table_catalogue.csv), [source-fields](metadata/fields.csv) | Five layers and their linkage tables. Identify scope, unit, timing, provenance and access. |
| Data products | [token-age](products/token_age.csv), [temporal-networks](products/temporal_hours.csv), [calendar-event](products/calendar_event.csv) | Individual evolution, collective organisation and environmental change. |
| Disciplines | [discipline-examples](examples/disciplines.csv) | Twelve worked measurements from computer science, economics, behavioural science, finance and network science. |
| Questions | [inquiry-cases](examples/inquiry.csv) | Variables for measurement, explanation, prediction, causal inference and optimisation. Check which outcomes remain unobserved. |
| Blockchain | [chain-index](metadata/chain_index.csv) | Filter by solana, base or bsc. Add shared sources once. Keep addresses local to their platform. |

## What is distributed

The catalogue covers **42 logical tables and 511 fields**. Six token-information tables anchor the registry and metadata history. Nine prediction-market tables link outcomes at platform, chain or shared scope. Token economics, reports and announcements, platform applications and the macroeconomic environment contribute 9, 3, 7 and 8 files. The registry and its creation-event alias describe the same launches.

Seven source files and twelve researcher-derived files meet the current file-specific conditions. Their exact bytes match the frozen register. Twenty-three other source files are catalogue entries with [reconstruction routes](https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-replication/blob/main/reproduce/REBUILD.md). Source rules, provenance and applicability differ. The word “raw” in a directory description cannot grant access to native payloads.

[Ten derived and example tables](metadata/product_dictionary.csv) sit alongside that inventory. Their observation units differ. The configuration names identify separate tables. The splits 'observations', 'examples' and 'inventory' describe content and carry no assignment to a machine-learning evaluation set.

### Market entry and individual evolution

The token-age table has **630 rows**. Each of seven dates contributes ten tokens per platform. Age 24, 48 or 72 is the exclusive end of a successive 24-hour interval starting at successful creation. A series identifier groups three records within this release. It cannot be joined to a public address or to the independent metadata series. Recompute the sample with seed 20261231 and a locally authorised registry. Give each token the size of its platform-date stratum divided by ten when estimating a cohort total.

'creation_trade' reports exchange in the creation transaction. 'launch_venue_active' covers the original venue. 'active' includes three confirmed successor pools. 'active_ex_creation' drops the creation transaction. 'ever' and 'ever_ex_creation' accumulate observed activity. A covered interval with no qualifying event yields 'no'. Unresolved observations would be 'unknown'. All 630 binary indicators are resolved within scope. 'event_count_scope' is 'complete' for 570 intervals and 'lower_bound' for 60. A confirmed exchange does not require a complete enumeration of every trade. No common-currency price, turnover or buyer identity is supplied.

The separate [metadata history summary](products/metadata_checkpoints.csv) covers T0 and ages 24, 48 and 72 hours for 4,668 Solana tokens. The historical schedule contains 18,672 checks and 16,736 usable responses. Failures remain in the denominator.

### Market structure and collective organisation

All 367,373 launches map to 167,136 occupied role-address and hour combinations. The [concentration table](products/concentration.csv) gives the weekly Herfindahl–Hirschman index for issuance by address within each platform. The release reports **504 platform-hours**, including 502 occupied hours. 'edges' counts distinct issuing role addresses in an hour. 'launches' sums the edge weights. Reconstruct the full bipartite networks with [local code](https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-replication/tree/main/reproduce/token_age) and the timestamped registry. Rare activity sequences can reveal public addresses. The downloadable projection removes address-level trajectories. Centrality and ownership cannot be recovered from these hourly totals alone.

### Market dynamics and environmental change

The **12,240 rows** count creations around a 9 October Base bridge notice (24 hours either side) and the 14 October US inflation release (10 hours either side). Minute zero contains the disclosure and begins 4.839 seconds before the bridge notice. Empty covered minutes are zeros. Totals are 110,871 and 39,096. The windows describe changes in entry. Incumbent trading and causal exposure require additional data.

## Load and check

~~~python
from datasets import load_dataset

repo = "global-nomad-nexus/web3ai4io-sd"
def read(name, split="observations"):
    return load_dataset(repo, name, split=split)

sample = read("token-age")
assert len(sample) == 630
assert sum(r["age_h"] == 24 and r["active"] == "yes" for r in sample) == 168
hours = read("temporal-networks")
assert sum(hours["edges"]) == 167136
base = read("calendar-event").filter(lambda r: r["chain"] == "base")
assert len(base) == 4080
context = read("temporal-networks-context")
assert sum(context["pm_eligible_pairs"]) == 6232
catalogue = read("table-catalogue", "inventory")
source_map = read("source-to-products", "inventory")
examples = read("inquiry-cases", "examples")
~~~

Use the revision from the release log when citing a result. The distributed files are publicly readable under the terms listed for each source.

## Interpretation and reuse

This week is a bounded sample of three protocols. Solana accounts for 330,061 entries, Base for 1,535 and BSC for 35,777. The equally allocated trading pilot describes its own sample. The five disciplinary examples use different denominators. The classroom examples retain an earlier 40/30 split per platform and a blank fee ceiling. Figure 6 separately evaluates rolling hourly forecasts and a Pareto frontier for listing coverage and concentration. The latter holds observed issuance fixed. A policy choice and a causal effect require evidence beyond these records.

These observations describe protocol roles and reported events. Avoid deanonymisation, attribution to people or financial screening. Publication times and rule activation can differ. A news item is not a measure of private attitudes. Historical files cannot recover deleted media or unavailable source revisions. No synthetic observations are mixed with measurements.

## Provenance and citation

Shilin Ou, Yutian Wang, Luyao Zhang, Xuewen Yu, Lingfang Li and Lin William Cong. *A cross-chain dataset and open framework for interdisciplinary scientific inquiry into token launch platforms*. Web3AI4IO, paper edition. Cite the repository, configuration and revision used. [Source revision](https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-Template/tree/379fa57b7a29d1a69693ab3b8d17f3943933acb8) · [Field notes](metadata/fields.csv) · [Responsible use](metadata/rai.json) · [Report an issue](https://huggingface.co/datasets/global-nomad-nexus/web3ai4io-sd/discussions).

The study documentation and each source retain their own terms. No blanket licence applies to third-party data. Follow the file register for attribution, scope and noncommercial conditions. Copying this repository to a different namespace requires updating the links and rechecking those conditions.
