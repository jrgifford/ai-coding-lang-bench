# Benchmark handoff — 2026-12-05 02:42 UTC

Repository: `/home/jrg/code/ai-coding-lang-bench`, branch `jrgifford/pi`. See the [published results index](results/README.md). Background workers are intentionally left running when this session ends.

## Current state

- **Claude finished.** All 270 generation phases passed their original public suites. The offline evaluator completed all 3,240 replays with no build failures or timeouts. See the [generation report](results/published/runs/20261204T181218Z-a3b8a4/report.md) and [evaluation report](results/published/evaluations/20261204T191804Z-2584c3/report.md).
- **Pi + subagents and Codex are running.** Six pinned configurations (Astra, Sol, Luna for each harness), 15 language configurations × 3 trials: 270 v1→v2 pairs / 540 phases at high effort. Last observed: **367/540 phases completed**, **182/270 pairs completed**, **5 phases running**.
- The initial generation run stopped at 346 completed phases when **Codex Astra / Java / trial 2 / v2** disconnected before `response.completed`. Retry 1 succeeded for that phase (30/30) and continued from the same checkpoint. The user authorized **up to four resume attempts total**; attempt 1 was still active at handoff. Automatic additional attempts are limited to the same exact disconnect, with a 30-second delay. Quota, auth/model rejection, and other errors stop for inspection; no model, endpoint, or paid API fallback.
- **Pi/Codex evaluation has not started.** It is queued after clean generation completion, with five workers and **6,480 model-free replays** (three repeats of the original suite and each of seeds 17, 101, 2027). The stages must not overlap. Evaluation freezes builds, uses offline Docker, and never repairs generated code.

## Where to look

| Item | Path or process |
| --- | --- |
| Live Pi/Codex checkpoint | `results/runs/20261204T222311Z-330cdf/` |
| Resume supervisor | PID `2559835`; `/tmp/minigit-pi-codex-resume-20261205T023421Z/` |
| Logs / status | `generation-attempt-1.log`, `stage`, `attempt`, `exit-code` in the resume control directory; subsequent attempts use separate logs |
| Queued evaluation output | `results/evaluations/pi-codex-20261204T222311Z-five-workers/` |
| Publication watcher | PID `2578454`; `publication.log` and eventually `publication-status` in the same control directory |

The publisher waits for the supervisor to exit. It commits the final generation and evaluation snapshots on success, or an updated generation checkpoint on a controlled stop. It skips publication if the branch, expected HEAD, or working tree has changed; check `publication-status` before assuming a final commit exists.

## Commits and follow-up

- `362dbd7` — Isolated multi-harness benchmark and frozen-code evaluator.
- `1054ea2` — Published Claude results and a partial Pi/Codex checkpoint (**348/540 at export**). The historical `results/{meta.json,results.json,report.md}` remain unchanged. Raw agent logs, generated archives, credentials, and machine-local paths are excluded from publication.
- Do not launch another generation or evaluation process while the supervisor is running. If it stops, inspect the last attempt and ask before retrying beyond the authorized cap or following a quota/auth stop. A manual resume uses `ruby benchmark.rb --resume results/runs/20261204T222311Z-330cdf --jobs 5`; it does not automatically queue evaluation. Preserve unfinished-trial Docker volumes and the pinned image.
- If the publication watcher skips, use `ruby publish-results.rb --campaign results/runs/20261204T222311Z-330cdf` and, after evaluation completes, `ruby publish-results.rb --evaluation results/evaluations/pi-codex-20261204T222311Z-five-workers`; review and commit only the resulting snapshot files. Do not commit raw runtime directories.
