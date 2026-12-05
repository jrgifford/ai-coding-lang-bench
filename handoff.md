# Benchmark handoff — 2026-12-05

Repository: `/home/jrg/code/ai-coding-lang-bench`, branch `jrgifford/pi`. See the [published results index](results/README.md). **The user requested a stop: the campaign is checkpointed and no benchmark workers are running.**

## Current state

- **Claude finished.** All 270 generation phases passed their original public suites. The offline evaluator completed all 3,240 replays with no build failures or timeouts. See the [generation report](results/published/runs/20261204T181218Z-a3b8a4/report.md) and [evaluation report](results/published/evaluations/20261204T191804Z-2584c3/report.md).
- **Pi + subagents and Codex are stopped.** Six pinned configurations (Astra, Sol, Luna for each harness), 15 language configurations × 3 trials: 270 v1→v2 pairs / 540 phases at high effort. The stop checkpoint has **368/540 phases completed** and **5 interrupted phases**. The runner exited 130, released the campaign lock, and removed its containers.
- The initial generation run stopped at 346 completed phases when **Codex Astra / Java / trial 2 / v2** disconnected before `response.completed`. Retry 1 succeeded for that phase (30/30) and continued from the same checkpoint. The user authorized up to four retries for that disconnect; the explicit stop cancels the active retry supervisor and it will not restart. Quota, auth/model rejection, and other errors stop for inspection; no model, endpoint, or paid API fallback.
- **Pi/Codex evaluation never started and is not queued.** After clean generation completion, the planned evaluation uses five workers and **6,480 model-free replays** (three repeats of the original suite and each of seeds 17, 101, 2027). The stages must not overlap. Evaluation freezes builds, uses offline Docker, and never repairs generated code.

## Where to look

| Item | Path or process |
| --- | --- |
| Live Pi/Codex checkpoint | `results/runs/20261204T222311Z-330cdf/` |
| Stopped supervisor's control directory | `/tmp/minigit-pi-codex-resume-20261205T023421Z/` |
| Logs / status | `generation-attempt-1.log`, `stage`, `attempt`, `exit-code` in the resume control directory |
| Planned evaluation output (not created) | `results/evaluations/pi-codex-20261204T222311Z-five-workers/` |

The previous publication watcher skipped its commit because HEAD changed when the handoff was added. The stop checkpoint is published manually with this update.

## Commits and follow-up

- `362dbd7` — Isolated multi-harness benchmark and frozen-code evaluator.
- `1054ea2` — Published Claude results and a partial Pi/Codex checkpoint (**348/540 at export**). The historical `results/{meta.json,results.json,report.md}` remain unchanged. Raw agent logs, generated archives, credentials, and machine-local paths are excluded from publication.
- Resume only when requested: `ruby benchmark.rb --resume results/runs/20261204T222311Z-330cdf --jobs 5`. It will skip the 368 completed phases but does not automatically queue evaluation. Preserve unfinished-trial Docker volumes and the pinned image.
- After clean generation completion, run `ruby evaluate.rb --campaign results/runs/20261204T222311Z-330cdf --output results/evaluations/pi-codex-20261204T222311Z-five-workers --jobs 5`. Publish with `ruby publish-results.rb --campaign results/runs/20261204T222311Z-330cdf --evaluation results/evaluations/pi-codex-20261204T222311Z-five-workers`; review and commit only the resulting snapshot files. Do not commit raw runtime directories.
