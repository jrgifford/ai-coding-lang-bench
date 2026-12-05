# Benchmark results

The original Claude Code/Opus 4.6 benchmark is preserved in [`meta.json`](meta.json), [`results.json`](results.json), and [`report.md`](report.md). The multi-harness campaigns below use a different protocol and should not be pooled with the historical run.

| Campaign | Generation | Frozen-code evaluation |
| --- | --- | --- |
| Claude Code: Fable, Sonnet, Opus | [Report and completion status](published/runs/20261204T181218Z-a3b8a4/report.md) | [Correctness and repeatability report](published/evaluations/20261204T191804Z-2584c3/report.md) |
| Pi + subagents and Codex: Astra, Sol, Luna | [Report and completion status](published/runs/20261204T222311Z-330cdf/report.md) | See [published evaluations](published/evaluations/) |

Each published directory contains `meta.json`, `results.json`, and `report.md`. Generation snapshots may reflect a partial checkpoint; the report identifies their completion status. Evaluation snapshots contain replay outcomes and fingerprints, not benchmark timing or code repairs. Runtime checkpoints remain in the ignored `results/runs/` and `results/evaluations/` directories. Raw agent logs, generated-code archives, and credentials are not published.

To refresh a snapshot from local runtime data:

```sh
ruby publish-results.rb --campaign results/runs/RUN_ID
ruby publish-results.rb --evaluation results/evaluations/EVALUATION_DIRECTORY
```
