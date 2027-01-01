# Context, clocks and linkage coverage

| Table | Join keys in addition to chain and platform | Rows | Context cutoff |
|---|---|---:|---|
| temporal_hours_context.csv | hour_utc | 504 | UTC hour start |
| calendar_event_context.csv | event, minute | 12,240 | Event-aligned UTC minute start |
| token_age_context.csv | series_id, age_h | 630 | 8 October 2026 00:00 UTC for everyone |

The first two tables link layer 1 outcomes to context. Token-age series deliberately share a pre-cohort baseline by chain. Their public identifiers do not reveal creation times, so this third table supports comparisons by chain and age only. Repeated macro values represent a shared observation. Do not sum them across rows.

## Timing and interpretation

- **Network activity.** Fields marked `retro` describe completed periods. They are unsuitable as verified real-time predictors. The previous Solana hour uses the supplied sample estimate and standard error. The previous Base day uses provider-defined network fees and transactions. Those measures differ in frequency and definition. BSC has no comparable eligible file. Blanks represent unavailable or inapplicable values.
- **Announcements.** The Base first notice is shared event context. It concerns bridge withdrawals and does not establish exposure. Local publication counts distinguish exact timestamps from dates. The separate date-only count uses a conservative two-day lag on nominal dates. The later Base resolution update enters the exact publication count at its own time.
- **Rule documents.** Only statements with a UTC document day ending strictly before the cutoff enter the documentary count. Dates do not reveal activation. The Four.meme timeline mixes kinds of dates and contributes to coverage only. Full corpus counts in `chain_scope.csv` are static metadata, including material outside the launch week.
- **Macroeconomic releases.** BLS embargo ends and CoinSpectrum archive captures must precede the cutoff strictly. The October CPI value first enters at minute +1, as does the Base notice. An archive capture establishes availability by that time. It does not identify the first publication. The archived releases may contain later corrections. CoinSpectrum supplies single global and cryptocurrency-category snapshots. Assets are BTC, ETH and SOL. These values do not measure the newly launched tokens.
- **Forecasting.** The builder checks the order of recorded clocks, without certifying real-time vintages. Never use outcomes, event-relative design labels, historical aggregates lacking publication timestamps or static corpus scope as contemporaneously known predictors.

| Anchor | Candidates | Eligible | Public columns |
|---|---:|---:|---|
| Sampled creation | 2,660 | 2,595 | pm_platform_sample_candidate_pairs and pm_platform_sample_eligible_pairs are platform totals over 70 launches, repeated on each row. Count once per platform. |
| Hour start | 6,384 | 6,232 | pm_candidate_pairs and pm_eligible_pairs count mapped outcomes per platform-hour. |
| Minute start | 155,040 | 151,067 | Same fields per platform-minute, including minutes with zero launches. |

All 367,373 registry launches together yield 5,856,212 eligible pairs out of 6,156,902 candidates. Every candidate is a contextual relationship. None identifies a newly launched token with a traded outcome. The five shared expectations concern Fed decisions. A Pump.fun graduate listing on a major exchange is the only platform-specific outcome. These outcomes do not directly price either calendar event. Count distinct outcomes and time buckets before estimating uncertainty.


[Reconstruction, attribution and checks](https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-replication/tree/main/reproduce/context) · [Source terms](rights_manifest.csv) · [Table guide](source_to_products.md)

Credit the Web3AI4IO NatureSD research team and Solana public JSON-RPC for the historical estimates. Retain the source sampling design, population and uncertainty. For Base, the [growthepie](https://www.growthepie.com) data were filtered to the preceding UTC day. The CoinSpectrum global and asset snapshots retain both generation and archive times. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) applies to the included growthepie and CoinSpectrum observations as specified in the source register. The US Bureau of Labor Statistics supplies CUUR0000SA0 and LNS14000000 archival releases. See the fixed source revision and per-row links in the original dataset for the remaining attributions, report dates, source sections and version scopes. These companion tables inherit source-specific terms.


## Column meanings

| Field | Interpretation |
|---|---|
| `chain` | L1 chain key. Also joins chain_scope.csv with platform. |
| `platform` | L1 platform key. Does not identify an account. |
| `hour_utc` | L1 hour start in UTC. |
| `launches` | L1 outcome. Successful launches in this hour or minute. |
| `edges` | L1 outcome. Distinct issuing role addresses in the hour. |
| `event` | L1 design label for retrospective alignment, never a forecast feature. |
| `minute` | Signed offset in minutes from the public notice minute. Design only. |
| `series_id` | L1 grouped public series key. No calendar mapping or native ID. |
| `age_h` | L1 elapsed hours ending a successive 24-hour interval. |
| `creation_trade` | L1 indicator of a purchase in the creation transaction. |
| `active` | L1 any verified exchange at tracked venues during the interval. |
| `active_ex_creation` | L1 activity excluding the creation transaction. |
| `event_count_scope` | L1 counts complete or lower bound. Binary activity itself is resolved. |
| `context_at_utc` | Cutoff at hour or minute start. Token-age uses one common cohort opening. |
| `l2_retro_start_utc` | Start of the previous closed Solana hour or Base day. Retrospective only. |
| `l2_retro_end_utc` | Exclusive end of that interval. Publication time is not established. |
| `l2_retro_sol_tx_estimate` | Solana RPC estimated transactions in the previous completed UTC hour. |
| `l2_retro_sol_tx_se` | Sampling standard error of the preceding transaction estimate. |
| `l2_retro_base_tx` | Previous UTC day Base transactions under the growthepie definition. |
| `l2_retro_base_fees_eth` | Previous UTC day Base network fees in ETH under the growthepie definition. |
| `l3_base_notice_prior` | First Base bridge notice strictly earlier than cutoff. Common clock, no exposure claim. |
| `l3_base_notice_utc` | Timestamp of the first Base notice once public. Distinct from resolution. |
| `l3_chain_prior_timed` | Cumulative local facts with exact publication timestamp before cutoff. Zero can reflect missing clocks. |
| `l3_chain_latest_utc` | Most recent of those exact publication timestamps. |
| `l3_retro_lagged_dates` | Count of date-only local reports whose nominal date plus 48 h precedes the cutoff. Descriptive only. |
| `l4_prior_doc_count` | Local statements with UTC document day ending strictly before cutoff. Excludes BSC mixed dates. No enforcement claim. |
| `l5_cpi_reference` | Reference month of the prior BLS CPI release, keyed by first day. |
| `l5_cpi_release_utc` | CPI release embargo end strictly before cutoff. |
| `l5_cpi` | BLS CUUR0000SA0 index, 1982–1984 = 100. Archived initial release. |
| `l5_unemployment_reference` | Reference month of the prior US unemployment release, keyed by first day. |
| `l5_unemployment_release_utc` | Unemployment release embargo end strictly before cutoff. |
| `l5_unemployment` | BLS LNS14000000 US unemployment rate in percent. Archived initial release. |
| `l5_global_generated_utc` | Generation of CoinSpectrum global snapshot. |
| `l5_global_capture_utc` | Archival evidence of the global snapshot strictly before cutoff. |
| `l5_global_cap_usd` | CoinSpectrum total cryptocurrency market capitalisation in USD. One snapshot. |
| `l5_assets_generated_utc` | Generation of CoinSpectrum cryptocurrency category snapshot. |
| `l5_assets_capture_utc` | Archival evidence of the asset snapshot strictly before cutoff. |
| `l5_btc_cap_usd` | BTC market capitalisation in USD at that snapshot. |
| `l5_eth_cap_usd` | ETH market capitalisation in USD at that snapshot. |
| `l5_sol_cap_usd` | SOL market capitalisation in USD at that snapshot. |
| `l3_facts` | All local reports in the corpus. Static coverage only. |
| `l3_exact_publication` | Local reports with exact publication timestamps in the corpus. |
| `l3_date_only` | Local reports with only a publication date in the corpus. |
| `l4_statements` | All local statements counted once, excluding overlapping Solana views. |
| `l4_utc_document_dates` | Statements with UTC document dates, counting rows rather than unique dates. |
| `l4_mixed_timeline_matches` | BSC statements linked to mixed-meaning timeline dates. Excluded from UTC joins. |
| `l4_enforcement` | Unknown. No contract activation is imputed. |
