# Coding Agent Language Benchmark Campaign Report

Published snapshot: **completed** (540/540 phases complete). Raw logs, generated artifacts, and machine-local paths are not included.

## Environment
- schema_version: 2
- id: 20261204T222311Z-330cdf
- created_at: 2026-12-04T22:23:11Z
- image_id: sha256:eceefcfe516001c8dd07653fba4e549a1c3766f5cad39a5b34f78c6b0b9f3b46
- trials: 3
- cli_versions: {"pi":"1.8.0","codex":"codex-cli 0.173.0","claude":"2.1.335 (Claude Code)","subagents":"0.81.0"}
- configurations: [{"id":"pi-astra","harness":"pi","model":"gpt-6.2-astra","effort":"high","subagents":true},{"id":"pi-sol","harness":"pi","model":"gpt-6.2-sol","effort":"high","subagents":true},{"id":"pi-luna","harness":"pi","model":"gpt-6-luna","effort":"high","subagents":true},{"id":"codex-astra","harness":"codex","model":"gpt-6.2-astra","effort":"high"},{"id":"codex-sol","harness":"codex","model":"gpt-6.2-sol","effort":"high"},{"id":"codex-luna","harness":"codex","model":"gpt-6-luna","effort":"high"}]
- protocol: "v2: full v2 specification; fresh agent sessions per phase; restored evaluator; randomized trial order; high effort; native subscription transports; Pi delegation explicitly permitted with parent model; credential-free containers + Unix-socket relay to host broker; no warmup; bounded paired-trial worker pool with per-phase execution-policy metadata"
- execution_epochs: [{"jobs":5,"started_at":"2026-12-04T22:23:11Z","completed_phases_before":0}]
- protocol_history: unknown

## Language Versions
| Language | Version |
| --- | --- |
| perl | v5.36.0 |
| lua | Lua 5.4.4  Copyright (C) 1994-2022 Lua.org, PUC-Rio |
| go | go version go1.19.8 linux/amd64 |
| c | gcc (Debian 12.2.0-14+deb12u1) 12.2.0 |
| python | Python 3.11.2 |
| ruby | ruby 3.4.13 (2026-11-19 revision 48857d6f2e) +PRISM [x86_64-linux] |
| python/mypy | mypy 1.19.0 (compiled: yes) |
| haskell | The Glorious Glasgow Haskell Compilation System, version 9.0.2 |
| rust | rustc 1.63.0 |
| ruby/steep | 1.10.0 |
| javascript | v24.23.0 |
| scheme | guile (GNU Guile) 3.0.8 |
| ocaml | The OCaml toplevel, version 4.13.1 |
| java | openjdk 17.0.21.1 2026-11-17 |
| typescript | tsx v4.21.0 |

## Summary Rules
- Groups are configuration + language + execution policy; harness, exact model, and effort are shown explicitly.
- jobs=N is the worker-pool limit, not a promise that N trials were busy at every instant. Serial and parallel timing samples are not pooled. jobs=1+5 identifies a paired trial spanning the handoff; raw phase policies are shown below.
- Counts use recorded trial rows. Missing phases are counted; entirely absent trial rows are not inferred.
- Generation means use latest status=completed phases only (including unsuccessful agents); missing, running, quota, error, and other incomplete phases are excluded. Numeric means omit unknown measurements.
- A valid pass requires agent_success, tests.success, zero failed tests, and all expected tests passed: v1=11, v2=30. Completed means the attempt finished, not that it passed.
- Token means use completed phases with usage_complete=true and known values. Usage complete counts are over completed phases.
- Cost is reported/estimated API-equivalent USD, NOT a subscription bill. Cost means use known costs of completed phases only; unknown cost is never zero. Prior attempts are not included in means or costs.

## Results Summary
| Configuration | Harness | Model | Effort | Language | Phase | Completed/Trials | Valid Pass/Trials | Completed Failures | Agent Failures | Missing | Running | Quota | Error | Other Incomplete | Mean Seconds | Mean LOC | Usage Complete/Completed | Mean API-equivalent Cost | Known Cost/Completed |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | perl | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 76.7 | 137.7 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | perl | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 117.5 | 234.7 | 3/3 | unknown | 0/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | lua | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 83.6 | 142.0 | 3/3 | $0.0973 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | lua | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 124.8 | 254.0 | 3/3 | $0.1807 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | go | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 71.7 | 202.3 | 3/3 | $0.2813 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | go | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 132.3 | 422.0 | 3/3 | $0.9253 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | c | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 170.6 | 349.3 | 3/3 | $0.1780 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | c | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 274.6 | 628.7 | 3/3 | $0.5770 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 57.2 | 136.0 | 3/3 | $0.0030 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 75.0 | 235.3 | 3/3 | $0.0057 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 73.1 | 105.0 | 3/3 | $0.0787 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 98.9 | 196.7 | 3/3 | $0.1302 | 3/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 77.1 | 128.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 78.8 | 220.0 | 3/3 | unknown | 0/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python/mypy | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 66.8 | 111.0 | 3/3 | $0.3241 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python/mypy | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 98.0 | 213.3 | 3/3 | $0.7086 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | go | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 67.8 | 197.7 | 3/3 | $0.0046 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | go | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 81.1 | 154.0 | 3/3 | $0.0066 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | haskell | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 72.9 | 109.0 | 3/3 | $0.0051 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | haskell | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 94.6 | 187.3 | 3/3 | $0.0095 | 3/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | rust | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 240.8 | 257.3 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | rust | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 222.7 | 446.0 | 3/3 | unknown | 0/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby/steep | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 81.1 | 143.3 | 3/3 | $0.0058 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby/steep | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 107.0 | 250.7 | 3/3 | $0.0126 | 3/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | haskell | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 211.6 | 164.0 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | haskell | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 164.3 | 264.3 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 51.3 | 113.3 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 82.6 | 224.7 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | rust | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 72.9 | 137.3 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | rust | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 105.2 | 204.0 | 3/3 | unknown | 0/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | javascript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 79.7 | 111.7 | 3/3 | $0.0859 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | javascript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 106.0 | 208.7 | 3/3 | $0.1549 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | scheme | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 134.1 | 136.3 | 3/3 | $0.1868 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | scheme | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 160.3 | 253.0 | 3/3 | $0.2839 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | lua | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 66.5 | 108.0 | 3/3 | $0.0046 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | lua | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 75.4 | 184.0 | 3/3 | $0.0056 | 3/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | scheme | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 110.7 | 158.0 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | scheme | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 121.3 | 254.7 | 3/3 | unknown | 0/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python/mypy | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 87.6 | 118.7 | 3/3 | $0.1172 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python/mypy | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 159.3 | 244.0 | 3/3 | $0.3631 | 3/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 54.1 | 123.3 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 81.9 | 242.7 | 3/3 | unknown | 0/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | haskell | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 105.8 | 134.7 | 3/3 | $0.1415 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | haskell | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 132.8 | 233.0 | 3/3 | $0.2254 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ocaml | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 54.9 | 96.0 | 3/3 | $0.0035 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ocaml | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 124.6 | 156.0 | 3/3 | $0.0185 | 3/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python/mypy | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 78.6 | 130.0 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python/mypy | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 100.9 | 247.0 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ocaml | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 93.0 | 137.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ocaml | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 127.6 | 235.7 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | perl | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 154.2 | 168.7 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | perl | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 161.6 | 273.0 | 3/3 | unknown | 0/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby/steep | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 96.3 | 125.3 | 3/3 | $0.5110 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby/steep | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 187.0 | 250.7 | 3/3 | $1.4239 | 3/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | java | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 89.4 | 195.7 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | java | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 134.0 | 332.0 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | scheme | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 102.6 | 124.3 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | scheme | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 185.4 | 229.0 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | typescript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 71.2 | 133.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | typescript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 110.9 | 229.7 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | c | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 282.3 | 470.0 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | c | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 325.2 | 773.7 | 3/3 | unknown | 0/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | perl | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 53.8 | 123.7 | 3/3 | $0.2122 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | perl | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 91.0 | 241.7 | 3/3 | $0.6138 | 3/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | c | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 112.3 | 331.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | c | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 163.0 | 548.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | javascript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 78.2 | 133.7 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | javascript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 89.7 | 232.3 | 3/3 | unknown | 0/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | c | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 80.3 | 156.3 | 3/3 | $0.0049 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | c | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 176.9 | 38.7 | 3/3 | $0.0213 | 3/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 135.8 | 143.3 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 171.2 | 250.0 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python/mypy | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 77.1 | 142.7 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python/mypy | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 111.7 | 254.7 | 3/3 | unknown | 0/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | scheme | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 116.3 | 126.0 | 3/3 | $0.0143 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | scheme | v2 | 3/3 | 2/3 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 246.3 | 127.7 | 3/3 | $0.0441 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | perl | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 56.3 | 121.0 | 3/3 | $0.0030 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | perl | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 109.5 | 202.3 | 3/3 | $0.0102 | 3/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ocaml | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 165.6 | 192.7 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ocaml | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 185.7 | 299.3 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | c | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 93.1 | 210.0 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | c | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 145.1 | 241.0 | 3/3 | unknown | 0/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | java | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 91.8 | 165.0 | 3/3 | $0.4295 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | java | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 110.8 | 277.0 | 3/3 | $0.6967 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | lua | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 53.7 | 126.7 | 3/3 | $0.2485 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | lua | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 86.2 | 237.0 | 3/3 | $0.5796 | 3/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | lua | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 155.8 | 207.3 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | lua | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 170.9 | 362.3 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | go | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 70.2 | 197.0 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | go | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 100.6 | 409.7 | 3/3 | unknown | 0/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ocaml | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 64.2 | 108.0 | 3/3 | $0.3322 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ocaml | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 103.6 | 198.3 | 3/3 | $0.7011 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | javascript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 50.6 | 103.7 | 3/3 | $0.2206 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | javascript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 135.6 | 194.7 | 3/3 | $1.0294 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | c | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 101.6 | 239.7 | 3/3 | $0.4123 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | c | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 136.4 | 397.3 | 3/3 | $0.8620 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | rust | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 119.6 | 180.0 | 3/3 | $0.1387 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | rust | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 216.4 | 367.3 | 3/3 | $0.4672 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python/mypy | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 67.8 | 134.3 | 3/3 | $0.0050 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python/mypy | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 80.8 | 250.3 | 3/3 | $0.0063 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | go | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 117.1 | 230.7 | 3/3 | $0.1332 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | go | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 231.7 | 429.7 | 3/3 | $0.5610 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 45.0 | 102.3 | 3/3 | $0.0027 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 67.8 | 179.3 | 3/3 | $0.0058 | 3/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | java | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 204.5 | 256.0 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | java | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 230.3 | 427.7 | 3/3 | unknown | 0/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | java | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 68.5 | 139.0 | 3/3 | $0.0048 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | java | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 78.2 | 182.3 | 3/3 | $0.0066 | 3/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | rust | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 104.0 | 204.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | rust | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 155.0 | 374.7 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | javascript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 52.8 | 111.7 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | javascript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 94.3 | 212.7 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ocaml | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 68.7 | 117.0 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ocaml | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 120.9 | 226.3 | 3/3 | unknown | 0/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | java | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 102.5 | 174.0 | 3/3 | $0.1190 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | java | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 165.2 | 321.7 | 3/3 | $0.3827 | 3/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby/steep | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 87.7 | 133.7 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby/steep | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 147.8 | 270.0 | 3/3 | unknown | 0/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | perl | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 92.0 | 145.7 | 3/3 | $0.1064 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | perl | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 126.2 | 265.7 | 3/3 | $0.1882 | 3/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | haskell | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 116.3 | 123.7 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | haskell | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 99.1 | 230.3 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | typescript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 149.2 | 110.0 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | typescript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 172.0 | 185.3 | 3/3 | unknown | 0/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | scheme | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 69.4 | 101.0 | 3/3 | $0.3051 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | scheme | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 117.0 | 197.7 | 3/3 | $0.8855 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | typescript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 57.3 | 68.7 | 3/3 | $0.2397 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | typescript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 110.7 | 138.0 | 3/3 | $0.9626 | 3/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 74.0 | 112.0 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 97.2 | 201.0 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | lua | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 74.3 | 148.0 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | lua | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 86.7 | 251.0 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | go | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 89.5 | 265.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | go | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 134.9 | 509.0 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | perl | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 81.2 | 150.7 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | perl | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 124.8 | 269.7 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | java | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 82.6 | 164.0 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | java | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 105.9 | 262.0 | 3/3 | unknown | 0/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | rust | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 90.1 | 156.0 | 3/3 | $0.3318 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | rust | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 115.3 | 288.7 | 3/3 | $0.6522 | 3/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 139.0 | 135.7 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 200.9 | 248.7 | 3/3 | unknown | 0/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 55.2 | 98.0 | 3/3 | $0.2680 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 88.6 | 187.3 | 3/3 | $0.5345 | 3/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | go | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 171.3 | 295.3 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | go | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 198.8 | 539.0 | 3/3 | unknown | 0/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 53.7 | 97.3 | 3/3 | $0.2208 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 111.2 | 182.7 | 3/3 | $0.6632 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | javascript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 48.7 | 94.3 | 3/3 | $0.0028 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | javascript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 76.4 | 170.0 | 3/3 | $0.0070 | 3/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby/steep | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 94.3 | 144.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby/steep | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 133.8 | 261.7 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | haskell | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 96.9 | 150.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | haskell | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 123.8 | 246.0 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | javascript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 135.6 | 155.7 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | javascript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 162.9 | 267.7 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python/mypy | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 167.1 | 147.0 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python/mypy | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 176.4 | 264.3 | 3/3 | unknown | 0/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 69.4 | 105.3 | 3/3 | $0.0761 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 121.8 | 217.0 | 3/3 | $0.1721 | 3/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | lua | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 86.2 | 156.3 | 3/3 | unknown | 0/3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | lua | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 113.2 | 266.3 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | typescript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 93.8 | 162.7 | 3/3 | unknown | 0/3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | typescript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 110.6 | 310.7 | 3/3 | unknown | 0/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | rust | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 58.6 | 105.3 | 3/3 | $0.0041 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | rust | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 91.9 | 197.0 | 3/3 | $0.0072 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | haskell | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 62.0 | 109.3 | 3/3 | $0.3402 | 3/3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | haskell | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 99.1 | 206.3 | 3/3 | $0.7776 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ocaml | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 96.1 | 139.0 | 3/3 | $0.1252 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ocaml | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 115.1 | 234.7 | 3/3 | $0.1791 | 3/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | scheme | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 235.1 | 197.7 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | scheme | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 210.0 | 331.3 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby/steep | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 183.9 | 168.3 | 3/3 | unknown | 0/3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby/steep | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 179.6 | 293.0 | 3/3 | unknown | 0/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby/steep | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 108.5 | 143.0 | 3/3 | $0.1859 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby/steep | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 119.8 | 286.0 | 3/3 | $0.2072 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | typescript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 76.4 | 108.3 | 3/3 | $0.0054 | 3/3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | typescript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 93.5 | 171.0 | 3/3 | $0.0072 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | typescript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 93.5 | 85.7 | 3/3 | $0.1067 | 3/3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | typescript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 156.9 | 176.3 | 3/3 | $0.2172 | 3/3 |

## Token Summary
| Configuration | Harness | Model | Effort | Language | Phase | Usage Complete/Completed | Mean Input | Mean Output | Mean Cache Create | Mean Cache Read | Mean Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | perl | v1 | 3/3 | 38060.7 | 3340.7 | 0.0 | 51626.7 | 93028.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | perl | v2 | 3/3 | 122473.3 | 5117.7 | 0.0 | 104320.0 | 231911.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | lua | v1 | 3/3 | 30370.0 | 3654.3 | 0.0 | 0.0 | 34024.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | lua | v2 | 3/3 | 62917.3 | 5487.0 | 0.0 | 0.0 | 68404.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | go | v1 | 3/3 | 22684.7 | 2476.7 | 0.0 | 1962.7 | 27124.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | go | v2 | 3/3 | 91013.3 | 4828.3 | 0.0 | 10154.7 | 105996.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | c | v1 | 3/3 | 50426.3 | 7714.3 | 0.0 | 426.7 | 58567.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | c | v2 | 3/3 | 227182.3 | 12262.3 | 0.0 | 341.3 | 239786.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python | v1 | 3/3 | 19648.7 | 2135.0 | 0.0 | 682.7 | 22466.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python | v2 | 3/3 | 41105.7 | 3253.3 | 0.0 | 0.0 | 44359.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby | v1 | 3/3 | 24753.0 | 2904.3 | 0.0 | 1877.3 | 29534.7 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby | v2 | 3/3 | 44389.7 | 4145.0 | 0.0 | 0.0 | 48534.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python | v1 | 3/3 | 30525.3 | 2618.3 | 0.0 | 59648.0 | 92791.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python | v2 | 3/3 | 53181.7 | 2931.0 | 0.0 | 55680.0 | 111792.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python/mypy | v1 | 3/3 | 30275.0 | 2024.7 | 0.0 | 2218.7 | 34518.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python/mypy | v2 | 3/3 | 71656.7 | 3337.7 | 0.0 | 4693.3 | 79687.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | go | v1 | 3/3 | 32702.3 | 2599.0 | 0.0 | 1194.7 | 36496.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | go | v2 | 3/3 | 47823.7 | 3579.3 | 0.0 | 1237.3 | 52640.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | haskell | v1 | 3/3 | 37872.7 | 2569.7 | 0.0 | 4010.7 | 44453.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | haskell | v2 | 3/3 | 75257.0 | 3591.0 | 0.0 | 19157.3 | 98005.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | rust | v1 | 3/3 | 87109.7 | 11099.7 | 0.0 | 105429.3 | 203638.7 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | rust | v2 | 3/3 | 155465.0 | 10091.3 | 0.0 | 114005.3 | 279561.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby/steep | v1 | 3/3 | 44926.3 | 2388.7 | 0.0 | 10026.7 | 57341.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby/steep | v2 | 3/3 | 106322.7 | 3793.3 | 0.0 | 8021.3 | 118137.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | haskell | v1 | 3/3 | 89904.0 | 9595.0 | 0.0 | 97194.7 | 196693.7 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | haskell | v2 | 3/3 | 136063.0 | 7165.3 | 0.0 | 107136.0 | 250364.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby | v1 | 3/3 | 25422.7 | 2024.0 | 0.0 | 39893.3 | 67340.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby | v2 | 3/3 | 65098.0 | 3744.0 | 0.0 | 49962.7 | 118804.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | rust | v1 | 3/3 | 39175.0 | 3196.0 | 0.0 | 44074.7 | 86445.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | rust | v2 | 3/3 | 95451.3 | 4843.3 | 0.0 | 110677.3 | 210972.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | javascript | v1 | 3/3 | 26518.0 | 3262.0 | 0.0 | 2645.3 | 32425.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | javascript | v2 | 3/3 | 54604.7 | 4539.7 | 0.0 | 2816.0 | 61960.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | scheme | v1 | 3/3 | 66146.3 | 5450.0 | 0.0 | 426.7 | 72023.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | scheme | v2 | 3/3 | 109877.7 | 6412.3 | 0.0 | 426.7 | 116716.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | lua | v1 | 3/3 | 33739.0 | 2419.3 | 0.0 | 384.0 | 36542.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | lua | v2 | 3/3 | 40305.3 | 3176.0 | 0.0 | 1237.3 | 44718.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | scheme | v1 | 3/3 | 36027.0 | 3773.0 | 0.0 | 78378.7 | 118178.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | scheme | v2 | 3/3 | 81845.0 | 4350.7 | 0.0 | 103594.7 | 189790.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python/mypy | v1 | 3/3 | 40951.0 | 3501.7 | 0.0 | 3242.7 | 47695.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python/mypy | v2 | 3/3 | 143727.0 | 7520.3 | 0.0 | 4608.0 | 155855.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python | v1 | 3/3 | 23569.3 | 2316.0 | 0.0 | 33792.0 | 59677.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python | v2 | 3/3 | 73343.7 | 3533.3 | 0.0 | 74880.0 | 151757.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | haskell | v1 | 3/3 | 48698.7 | 4405.0 | 0.0 | 341.3 | 53445.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | haskell | v2 | 3/3 | 84937.7 | 5551.7 | 0.0 | 0.0 | 90489.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ocaml | v1 | 3/3 | 24676.0 | 2015.7 | 0.0 | 1066.7 | 27758.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ocaml | v2 | 3/3 | 155222.7 | 5023.7 | 0.0 | 44970.7 | 205217.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python/mypy | v1 | 3/3 | 55838.0 | 3282.7 | 0.0 | 68608.0 | 127728.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python/mypy | v2 | 3/3 | 76143.3 | 4399.7 | 0.0 | 103936.0 | 184479.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ocaml | v1 | 3/3 | 44441.0 | 3156.0 | 0.0 | 76032.0 | 123629.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ocaml | v2 | 3/3 | 136220.0 | 4214.0 | 0.0 | 146901.3 | 287335.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | perl | v1 | 3/3 | 42483.7 | 6903.0 | 0.0 | 76330.7 | 125717.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | perl | v2 | 3/3 | 74182.7 | 7250.3 | 0.0 | 78805.3 | 160238.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby/steep | v1 | 3/3 | 49759.3 | 2759.0 | 0.0 | 6528.0 | 59046.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby/steep | v2 | 3/3 | 147786.3 | 5827.7 | 0.0 | 21162.7 | 174776.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | java | v1 | 3/3 | 28249.7 | 3351.0 | 0.0 | 59178.7 | 90779.3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | java | v2 | 3/3 | 121444.0 | 4775.7 | 0.0 | 131925.3 | 258145.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | scheme | v1 | 3/3 | 86942.0 | 4490.0 | 0.0 | 130346.7 | 221778.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | scheme | v2 | 3/3 | 219656.7 | 8177.0 | 0.0 | 290346.7 | 518180.3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | typescript | v1 | 3/3 | 26602.3 | 2540.3 | 0.0 | 58197.3 | 87340.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | typescript | v2 | 3/3 | 63065.0 | 3829.3 | 0.0 | 70314.7 | 137209.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | c | v1 | 3/3 | 93699.7 | 13181.3 | 0.0 | 93312.0 | 200193.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | c | v2 | 3/3 | 206466.3 | 15316.0 | 0.0 | 114474.7 | 336257.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | perl | v1 | 3/3 | 16402.0 | 2007.0 | 0.0 | 1834.7 | 20243.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | perl | v2 | 3/3 | 59632.3 | 3418.7 | 0.0 | 0.0 | 63051.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | c | v1 | 3/3 | 25578.3 | 4544.0 | 0.0 | 43050.7 | 73173.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | c | v2 | 3/3 | 125147.0 | 6348.0 | 0.0 | 101504.0 | 232999.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | javascript | v1 | 3/3 | 27522.0 | 2587.3 | 0.0 | 63573.3 | 93682.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | javascript | v2 | 3/3 | 45709.3 | 3421.3 | 0.0 | 57045.3 | 106176.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | c | v1 | 3/3 | 32085.7 | 3380.7 | 0.0 | 4309.3 | 39775.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | c | v2 | 3/3 | 171029.7 | 7860.3 | 0.0 | 26112.0 | 205002.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python | v1 | 3/3 | 40760.0 | 6010.7 | 0.0 | 65664.0 | 112434.7 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python | v2 | 3/3 | 86405.3 | 7409.7 | 0.0 | 91264.0 | 185079.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python/mypy | v1 | 3/3 | 37441.3 | 2631.7 | 0.0 | 71296.0 | 111369.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python/mypy | v2 | 3/3 | 99080.7 | 3870.3 | 0.0 | 103210.7 | 206161.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | scheme | v1 | 3/3 | 118641.3 | 4012.3 | 0.0 | 39210.7 | 161864.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | scheme | v2 | 3/3 | 377903.7 | 7893.3 | 0.0 | 239957.3 | 625754.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | perl | v1 | 3/3 | 18384.7 | 2247.3 | 0.0 | 384.0 | 21016.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | perl | v2 | 3/3 | 80659.0 | 3905.7 | 0.0 | 22698.7 | 107263.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ocaml | v1 | 3/3 | 71999.0 | 7422.3 | 0.0 | 87253.3 | 166674.7 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ocaml | v2 | 3/3 | 156183.3 | 8323.7 | 0.0 | 108245.3 | 272752.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | c | v1 | 3/3 | 34621.7 | 4345.3 | 0.0 | 57642.7 | 96609.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | c | v2 | 3/3 | 105306.7 | 6942.3 | 0.0 | 103381.3 | 215630.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | java | v1 | 3/3 | 37451.3 | 3191.7 | 0.0 | 5546.7 | 46189.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | java | v2 | 3/3 | 66925.0 | 3989.7 | 0.0 | 4309.3 | 75224.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | lua | v1 | 3/3 | 21621.3 | 1884.7 | 0.0 | 426.7 | 23932.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | lua | v2 | 3/3 | 56779.0 | 3130.3 | 0.0 | 384.0 | 60293.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | lua | v1 | 3/3 | 43611.3 | 7114.0 | 0.0 | 72576.0 | 123301.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | lua | v2 | 3/3 | 85779.7 | 7753.3 | 0.0 | 76032.0 | 169565.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | go | v1 | 3/3 | 30976.0 | 3097.3 | 0.0 | 51712.0 | 85785.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | go | v2 | 3/3 | 91273.3 | 4591.0 | 0.0 | 76928.0 | 172792.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ocaml | v1 | 3/3 | 30793.3 | 2119.7 | 0.0 | 2645.3 | 35558.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ocaml | v2 | 3/3 | 69152.0 | 3664.7 | 0.0 | 3328.0 | 76144.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | javascript | v1 | 3/3 | 19053.3 | 1705.0 | 0.0 | 0.0 | 20758.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | javascript | v2 | 3/3 | 106051.0 | 4433.7 | 0.0 | 9088.0 | 119572.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | c | v1 | 3/3 | 32495.0 | 3807.3 | 0.0 | 0.0 | 36302.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | c | v2 | 3/3 | 81047.0 | 5244.0 | 0.0 | 9557.3 | 95848.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | rust | v1 | 3/3 | 44361.7 | 4987.3 | 0.0 | 682.7 | 50031.7 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | rust | v2 | 3/3 | 184228.7 | 9721.7 | 0.0 | 15445.3 | 209395.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python/mypy | v1 | 3/3 | 37694.7 | 2360.3 | 0.0 | 1834.7 | 41889.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python/mypy | v2 | 3/3 | 45663.0 | 3489.3 | 0.0 | 853.3 | 50005.7 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | go | v1 | 3/3 | 41836.7 | 4957.7 | 0.0 | 0.0 | 46794.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | go | v2 | 3/3 | 225491.3 | 10934.7 | 0.0 | 6912.0 | 243338.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby | v1 | 3/3 | 18779.3 | 1695.7 | 0.0 | 384.0 | 20859.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby | v2 | 3/3 | 44690.3 | 2669.0 | 0.0 | 1877.3 | 49236.7 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | java | v1 | 3/3 | 66539.7 | 9331.3 | 0.0 | 79914.7 | 155785.7 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | java | v2 | 3/3 | 162130.3 | 10447.7 | 0.0 | 111957.3 | 284535.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | java | v1 | 3/3 | 34328.0 | 2665.7 | 0.0 | 5717.3 | 42711.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | java | v2 | 3/3 | 50424.3 | 3081.3 | 0.0 | 768.0 | 54273.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | rust | v1 | 3/3 | 34613.7 | 3737.0 | 0.0 | 62208.0 | 100558.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | rust | v2 | 3/3 | 96332.3 | 5832.0 | 0.0 | 95018.7 | 197183.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | javascript | v1 | 3/3 | 18751.7 | 2309.0 | 0.0 | 38400.0 | 59460.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | javascript | v2 | 3/3 | 67224.3 | 4232.0 | 0.0 | 69845.3 | 141301.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ocaml | v1 | 3/3 | 36959.7 | 2755.0 | 0.0 | 54186.7 | 93901.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ocaml | v2 | 3/3 | 92798.0 | 5213.0 | 0.0 | 102698.7 | 200709.7 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | java | v1 | 3/3 | 37236.3 | 4456.7 | 0.0 | 0.0 | 41693.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | java | v2 | 3/3 | 152573.3 | 7705.7 | 0.0 | 4693.3 | 164972.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby/steep | v1 | 3/3 | 59087.7 | 3527.7 | 0.0 | 102357.3 | 164972.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby/steep | v2 | 3/3 | 167192.3 | 6075.7 | 0.0 | 195797.3 | 369065.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | perl | v1 | 3/3 | 33226.7 | 3994.7 | 0.0 | 0.0 | 37221.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | perl | v2 | 3/3 | 67319.7 | 5327.0 | 0.0 | 3157.3 | 75804.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | haskell | v1 | 3/3 | 99203.7 | 4970.0 | 0.0 | 148736.0 | 252909.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | haskell | v2 | 3/3 | 136271.0 | 4381.0 | 0.0 | 130986.7 | 271638.7 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | typescript | v1 | 3/3 | 39999.0 | 6594.3 | 0.0 | 66090.7 | 112684.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | typescript | v2 | 3/3 | 122571.3 | 7534.3 | 0.0 | 101504.0 | 231609.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | scheme | v1 | 3/3 | 25861.7 | 2431.3 | 0.0 | 2389.3 | 30682.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | scheme | v2 | 3/3 | 91101.0 | 3825.3 | 0.0 | 9130.7 | 104057.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | typescript | v1 | 3/3 | 21664.0 | 1658.7 | 0.0 | 0.0 | 23322.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | typescript | v2 | 3/3 | 98022.3 | 4461.3 | 0.0 | 0.0 | 102483.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby | v1 | 3/3 | 25619.3 | 2418.7 | 0.0 | 69589.3 | 97627.3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby | v2 | 3/3 | 60077.7 | 3339.3 | 0.0 | 74709.3 | 138126.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | lua | v1 | 3/3 | 32704.7 | 3320.0 | 0.0 | 58880.0 | 94904.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | lua | v2 | 3/3 | 73549.7 | 3987.7 | 0.0 | 72192.0 | 149729.3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | go | v1 | 3/3 | 30979.3 | 3515.3 | 0.0 | 55722.7 | 90217.3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | go | v2 | 3/3 | 106145.7 | 5302.3 | 0.0 | 94720.0 | 206168.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | perl | v1 | 3/3 | 23500.3 | 2883.3 | 0.0 | 51840.0 | 78223.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | perl | v2 | 3/3 | 83057.7 | 4768.7 | 0.0 | 88064.0 | 175890.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | java | v1 | 3/3 | 34253.7 | 3742.3 | 0.0 | 54442.7 | 92438.7 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | java | v2 | 3/3 | 80825.3 | 4704.3 | 0.0 | 88234.7 | 173764.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | rust | v1 | 3/3 | 26635.7 | 2935.0 | 0.0 | 3242.7 | 32813.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | rust | v2 | 3/3 | 59021.3 | 4410.3 | 0.0 | 9002.7 | 72434.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby | v1 | 3/3 | 48988.3 | 6142.7 | 0.0 | 73002.7 | 128133.7 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby | v2 | 3/3 | 113626.3 | 8746.0 | 0.0 | 91136.0 | 213508.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python | v1 | 3/3 | 24079.7 | 1874.3 | 0.0 | 938.7 | 26892.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python | v2 | 3/3 | 50129.0 | 3286.3 | 0.0 | 4992.0 | 58407.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | go | v1 | 3/3 | 42057.0 | 7789.3 | 0.0 | 72448.0 | 122294.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | go | v2 | 3/3 | 137235.7 | 9030.0 | 0.0 | 115712.0 | 261977.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby | v1 | 3/3 | 19580.0 | 1583.7 | 0.0 | 2048.0 | 23211.7 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby | v2 | 3/3 | 64882.7 | 3564.3 | 0.0 | 3797.3 | 72244.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | javascript | v1 | 3/3 | 18102.3 | 1906.3 | 0.0 | 2048.0 | 22056.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | javascript | v2 | 3/3 | 53966.0 | 3110.0 | 0.0 | 2432.0 | 59508.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby/steep | v1 | 3/3 | 43319.7 | 3057.7 | 0.0 | 84736.0 | 131113.3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby/steep | v2 | 3/3 | 106255.3 | 4750.7 | 0.0 | 126165.3 | 237171.3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | haskell | v1 | 3/3 | 29444.3 | 3592.7 | 0.0 | 64853.3 | 97890.3 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | haskell | v2 | 3/3 | 103825.0 | 4282.0 | 0.0 | 93141.3 | 201248.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | javascript | v1 | 3/3 | 38090.0 | 5784.3 | 0.0 | 66090.7 | 109965.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | javascript | v2 | 3/3 | 101662.3 | 7267.7 | 0.0 | 84224.0 | 193154.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python/mypy | v1 | 3/3 | 100546.0 | 7288.0 | 0.0 | 118784.0 | 226618.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python/mypy | v2 | 3/3 | 174440.3 | 7710.7 | 0.0 | 126805.3 | 308956.3 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python | v1 | 3/3 | 22833.0 | 3025.3 | 0.0 | 2218.7 | 28077.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python | v2 | 3/3 | 59142.0 | 5377.7 | 0.0 | 0.0 | 64519.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | lua | v1 | 3/3 | 25481.0 | 3128.3 | 0.0 | 60757.3 | 89366.7 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | lua | v2 | 3/3 | 91073.7 | 4244.7 | 0.0 | 93952.0 | 189270.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | typescript | v1 | 3/3 | 58815.0 | 3852.7 | 0.0 | 71850.7 | 134518.3 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | typescript | v2 | 3/3 | 73601.0 | 4711.0 | 0.0 | 86656.0 | 164968.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | rust | v1 | 3/3 | 29744.7 | 2165.7 | 0.0 | 0.0 | 31910.3 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | rust | v2 | 3/3 | 52450.7 | 3819.0 | 0.0 | 6826.7 | 63096.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | haskell | v1 | 3/3 | 32019.3 | 2049.7 | 0.0 | 5077.3 | 39146.3 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | haskell | v2 | 3/3 | 79918.3 | 3421.7 | 0.0 | 3370.7 | 86710.7 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ocaml | v1 | 3/3 | 42385.7 | 4039.7 | 0.0 | 426.7 | 46852.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ocaml | v2 | 3/3 | 65060.0 | 4902.0 | 0.0 | 0.0 | 69962.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | scheme | v1 | 3/3 | 113608.7 | 10720.3 | 0.0 | 132522.7 | 256851.7 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | scheme | v2 | 3/3 | 159034.7 | 9279.3 | 0.0 | 111445.3 | 279759.3 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby/steep | v1 | 3/3 | 137358.3 | 7985.7 | 0.0 | 132608.0 | 277952.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby/steep | v2 | 3/3 | 191974.7 | 7475.0 | 0.0 | 139477.3 | 338927.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby/steep | v1 | 3/3 | 72309.0 | 4124.7 | 0.0 | 0.0 | 76433.7 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby/steep | v2 | 3/3 | 79528.3 | 4813.7 | 0.0 | 0.0 | 84342.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | typescript | v1 | 3/3 | 40139.3 | 2575.7 | 0.0 | 6826.7 | 49541.7 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | typescript | v2 | 3/3 | 55327.0 | 3262.3 | 0.0 | 3541.3 | 62130.7 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | typescript | v1 | 3/3 | 34536.0 | 3738.3 | 0.0 | 2133.3 | 40407.7 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | typescript | v2 | 3/3 | 76476.7 | 6424.0 | 0.0 | 426.7 | 83327.3 |

## Raw Phases
| Configuration | Harness | Model | Effort | Language | Trial | Phase | Status | Retries | Agent Success | Exit Code | Seconds | LOC | Tests Passed/Total | Tests Failed | Tests Success | Valid Pass | Usage Complete | Input | Output | Cache Create | Cache Read | Total Tokens | API-equivalent Cost |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| codex-luna | codex | gpt-6-luna | high | perl | 1 | v1 | completed | 0 | true | 0 | 86.047 | 135 | 11/11 | 0 | true | true | true | 50365 | 3588 | 0 | 59136 | 113089 | unknown |
| codex-luna | codex | gpt-6-luna | high | perl | 1 | v2 | completed | 0 | true | 0 | 141.057 | 241 | 30/30 | 0 | true | true | true | 165754 | 5996 | 0 | 99968 | 271718 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | lua | 1 | v1 | completed | 0 | true | 0 | 79.305 | 134 | 11/11 | 0 | true | true | true | 31442 | 3457 | 0 | 0 | 34899 | $0.0975 |
| pi-sol | pi | gpt-6.2-sol | high | lua | 1 | v2 | completed | 0 | true | 0 | 144.329 | 251 | 30/30 | 0 | true | true | true | 66032 | 6601 | 0 | 0 | 72633 | $0.1981 |
| pi-astra | pi | gpt-6.2-astra | high | go | 1 | v1 | completed | 0 | true | 0 | 77.627 | 202 | 11/11 | 0 | true | true | true | 24378 | 2553 | 0 | 0 | 26931 | $0.2971 |
| pi-astra | pi | gpt-6.2-astra | high | go | 1 | v2 | completed | 0 | true | 0 | 132.253 | 424 | 30/30 | 0 | true | true | true | 100172 | 4831 | 0 | 1280 | 106283 | $0.9951 |
| pi-sol | pi | gpt-6.2-sol | high | c | 1 | v1 | completed | 0 | true | 0 | 155.741 | 341 | 11/11 | 0 | true | true | true | 52384 | 6866 | 0 | 0 | 59250 | $0.1734 |
| pi-sol | pi | gpt-6.2-sol | high | c | 1 | v2 | completed | 0 | true | 0 | 250.258 | 639 | 30/30 | 0 | true | true | true | 191308 | 12342 | 0 | 0 | 203650 | $0.5060 |
| pi-luna | pi | gpt-6-luna | high | python | 1 | v1 | completed | 0 | true | 0 | 54.904 | 136 | 11/11 | 0 | true | true | true | 18339 | 2114 | 0 | 0 | 20453 | $0.0029 |
| pi-luna | pi | gpt-6-luna | high | python | 1 | v2 | completed | 0 | true | 0 | 63.034 | 235 | 30/30 | 0 | true | true | true | 30784 | 2920 | 0 | 0 | 33704 | $0.0045 |
| pi-sol | pi | gpt-6.2-sol | high | ruby | 1 | v1 | completed | 0 | true | 0 | 72.763 | 111 | 11/11 | 0 | true | true | true | 24612 | 2883 | 0 | 0 | 27495 | $0.0781 |
| pi-sol | pi | gpt-6.2-sol | high | ruby | 1 | v2 | completed | 0 | true | 0 | 100.773 | 204 | 30/30 | 0 | true | true | true | 45212 | 4215 | 0 | 0 | 49427 | $0.1326 |
| codex-astra | codex | gpt-6.2-astra | high | python | 1 | v1 | completed | 0 | true | 0 | 70.122 | 120 | 11/11 | 0 | true | true | true | 27492 | 2189 | 0 | 62208 | 91889 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python | 1 | v2 | completed | 0 | true | 0 | 70.111 | 204 | 30/30 | 0 | true | true | true | 50540 | 2561 | 0 | 41472 | 94573 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | python/mypy | 1 | v1 | completed | 0 | true | 0 | 62.186 | 112 | 11/11 | 0 | true | true | true | 29219 | 1870 | 0 | 0 | 31089 | $0.3086 |
| pi-astra | pi | gpt-6.2-astra | high | python/mypy | 1 | v2 | completed | 0 | true | 0 | 104.717 | 216 | 30/30 | 0 | true | true | true | 70181 | 3300 | 0 | 0 | 73481 | $0.6934 |
| pi-luna | pi | gpt-6-luna | high | go | 1 | v1 | completed | 0 | true | 0 | 76.121 | 198 | 11/11 | 0 | true | true | true | 33311 | 2541 | 0 | 3584 | 39436 | $0.0046 |
| pi-luna | pi | gpt-6-luna | high | go | 1 | v2 | completed | 0 | true | 0 | 81.458 | 194 | 30/30 | 0 | true | true | true | 52853 | 3498 | 0 | 0 | 56351 | $0.0070 |
| pi-luna | pi | gpt-6-luna | high | haskell | 1 | v1 | completed | 0 | true | 0 | 81.215 | 110 | 11/11 | 0 | true | true | true | 47407 | 2598 | 0 | 5888 | 55893 | $0.0061 |
| pi-luna | pi | gpt-6-luna | high | haskell | 1 | v2 | completed | 0 | true | 0 | 80.222 | 199 | 30/30 | 0 | true | true | true | 49052 | 3272 | 0 | 5888 | 58212 | $0.0066 |
| codex-sol | codex | gpt-6.2-sol | high | rust | 1 | v1 | completed | 0 | true | 0 | 197.238 | 283 | 11/11 | 0 | true | true | true | 54083 | 9147 | 0 | 72576 | 135806 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | rust | 1 | v2 | completed | 0 | true | 0 | 261.607 | 501 | 30/30 | 0 | true | true | true | 224480 | 11782 | 0 | 134784 | 371046 | unknown |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 1 | v1 | completed | 0 | true | 0 | 69.097 | 139 | 11/11 | 0 | true | true | true | 35707 | 2011 | 0 | 8832 | 46550 | $0.0047 |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 1 | v2 | completed | 0 | true | 0 | 96.223 | 250 | 30/30 | 0 | true | true | true | 87088 | 3294 | 0 | 18688 | 109070 | $0.0105 |
| codex-sol | codex | gpt-6.2-sol | high | haskell | 1 | v1 | completed | 0 | true | 0 | 216.959 | 179 | 11/11 | 0 | true | true | true | 88342 | 9870 | 0 | 93312 | 191524 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | haskell | 1 | v2 | completed | 0 | true | 0 | 148.061 | 270 | 30/30 | 0 | true | true | true | 98239 | 6411 | 0 | 93312 | 197962 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby | 1 | v1 | completed | 0 | true | 0 | 52.695 | 101 | 11/11 | 0 | true | true | true | 28041 | 2030 | 0 | 18304 | 48375 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby | 1 | v2 | completed | 0 | true | 0 | 77.265 | 207 | 30/30 | 0 | true | true | true | 46880 | 3489 | 0 | 42240 | 92609 | unknown |
| codex-luna | codex | gpt-6-luna | high | rust | 1 | v1 | completed | 0 | true | 0 | 85.864 | 164 | 11/11 | 0 | true | true | true | 45400 | 3859 | 0 | 49792 | 99051 | unknown |
| codex-luna | codex | gpt-6-luna | high | rust | 1 | v2 | completed | 0 | true | 0 | 110.368 | 164 | 30/30 | 0 | true | true | true | 122113 | 5191 | 0 | 141824 | 269128 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | javascript | 1 | v1 | completed | 0 | true | 0 | 75.93 | 113 | 11/11 | 0 | true | true | true | 29837 | 3013 | 0 | 0 | 32850 | $0.0898 |
| pi-sol | pi | gpt-6.2-sol | high | javascript | 1 | v2 | completed | 0 | true | 0 | 120.851 | 216 | 30/30 | 0 | true | true | true | 71543 | 4926 | 0 | 8448 | 84917 | $0.1932 |
| pi-sol | pi | gpt-6.2-sol | high | scheme | 1 | v1 | completed | 0 | true | 0 | 108.026 | 137 | 11/11 | 0 | true | true | true | 48573 | 4378 | 0 | 0 | 52951 | $0.1409 |
| pi-sol | pi | gpt-6.2-sol | high | scheme | 1 | v2 | completed | 0 | true | 0 | 157.745 | 254 | 30/30 | 0 | true | true | true | 110559 | 5838 | 0 | 0 | 116397 | $0.2795 |
| pi-luna | pi | gpt-6-luna | high | lua | 1 | v1 | completed | 0 | true | 0 | 69.154 | 103 | 11/11 | 0 | true | true | true | 42647 | 2390 | 0 | 1152 | 46189 | $0.0055 |
| pi-luna | pi | gpt-6-luna | high | lua | 1 | v2 | completed | 0 | true | 0 | 74.662 | 192 | 30/30 | 0 | true | true | true | 42777 | 3280 | 0 | 2560 | 48617 | $0.0059 |
| codex-astra | codex | gpt-6.2-astra | high | scheme | 1 | v1 | completed | 0 | true | 0 | 115.733 | 157 | 11/11 | 0 | true | true | true | 34085 | 3806 | 0 | 72576 | 110467 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | scheme | 1 | v2 | completed | 0 | true | 0 | 118.392 | 249 | 30/30 | 0 | true | true | true | 61874 | 4282 | 0 | 84352 | 150508 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | python/mypy | 1 | v1 | completed | 0 | true | 0 | 92.346 | 118 | 11/11 | 0 | true | true | true | 39600 | 3537 | 0 | 9728 | 52865 | $0.1155 |
| pi-sol | pi | gpt-6.2-sol | high | python/mypy | 1 | v2 | completed | 0 | true | 0 | 148.342 | 248 | 30/30 | 0 | true | true | true | 115790 | 5576 | 0 | 1024 | 122390 | $0.2874 |
| codex-luna | codex | gpt-6-luna | high | python | 1 | v1 | completed | 0 | true | 0 | 54.769 | 106 | 11/11 | 0 | true | true | true | 27385 | 2306 | 0 | 50688 | 80379 | unknown |
| codex-luna | codex | gpt-6-luna | high | python | 1 | v2 | completed | 0 | true | 0 | 105.541 | 229 | 30/30 | 0 | true | true | true | 100512 | 4642 | 0 | 117888 | 223042 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | haskell | 1 | v1 | completed | 0 | true | 0 | 100.861 | 138 | 11/11 | 0 | true | true | true | 50373 | 4144 | 0 | 1024 | 55541 | $0.1423 |
| pi-sol | pi | gpt-6.2-sol | high | haskell | 1 | v2 | completed | 0 | true | 0 | 114.428 | 240 | 30/30 | 0 | true | true | true | 86894 | 4363 | 0 | 0 | 91257 | $0.2174 |
| pi-luna | pi | gpt-6-luna | high | ocaml | 1 | v1 | completed | 0 | true | 0 | 51.684 | 89 | 11/11 | 0 | true | true | true | 22135 | 1973 | 0 | 1152 | 25260 | $0.0032 |
| pi-luna | pi | gpt-6-luna | high | ocaml | 1 | v2 | completed | 0 | true | 0 | 74.651 | 151 | 30/30 | 0 | true | true | true | 42857 | 2757 | 0 | 10752 | 56366 | $0.0058 |
| codex-luna | codex | gpt-6-luna | high | python/mypy | 1 | v1 | completed | 0 | true | 0 | 88.867 | 131 | 11/11 | 0 | true | true | true | 83999 | 3742 | 0 | 88320 | 176061 | unknown |
| codex-luna | codex | gpt-6-luna | high | python/mypy | 1 | v2 | completed | 0 | true | 0 | 82.833 | 255 | 30/30 | 0 | true | true | true | 71889 | 3599 | 0 | 77568 | 153056 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ocaml | 1 | v1 | completed | 0 | true | 0 | 82.325 | 123 | 11/11 | 0 | true | true | true | 26610 | 2732 | 0 | 62208 | 91550 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ocaml | 1 | v2 | completed | 0 | true | 0 | 123.244 | 213 | 30/30 | 0 | true | true | true | 101555 | 4230 | 0 | 93312 | 199097 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | perl | 1 | v1 | completed | 0 | true | 0 | 159.834 | 171 | 11/11 | 0 | true | true | true | 47349 | 6892 | 0 | 92928 | 147169 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | perl | 1 | v2 | completed | 0 | true | 0 | 180.667 | 279 | 30/30 | 0 | true | true | true | 86949 | 8160 | 0 | 98560 | 193669 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby/steep | 1 | v1 | completed | 0 | true | 0 | 107.37 | 134 | 11/11 | 0 | true | true | true | 58526 | 3213 | 0 | 6528 | 68267 | $0.5993 |
| pi-astra | pi | gpt-6.2-astra | high | ruby/steep | 1 | v2 | completed | 0 | true | 0 | 170.172 | 270 | 30/30 | 0 | true | true | true | 129664 | 5508 | 0 | 21888 | 157060 | $1.2664 |
| codex-astra | codex | gpt-6.2-astra | high | java | 1 | v1 | completed | 0 | true | 0 | 92.277 | 185 | 11/11 | 0 | true | true | true | 37759 | 3391 | 0 | 73856 | 115006 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | java | 1 | v2 | completed | 0 | true | 0 | 153.844 | 331 | 30/30 | 0 | true | true | true | 111435 | 5427 | 0 | 159488 | 276350 | unknown |
| codex-luna | codex | gpt-6-luna | high | scheme | 1 | v1 | completed | 0 | true | 0 | 116.493 | 130 | 11/11 | 0 | true | true | true | 83314 | 5037 | 0 | 146560 | 234911 | unknown |
| codex-luna | codex | gpt-6-luna | high | scheme | 1 | v2 | completed | 0 | true | 0 | 135.373 | 260 | 30/30 | 0 | true | true | true | 133577 | 6066 | 0 | 149248 | 288891 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | typescript | 1 | v1 | completed | 0 | true | 0 | 70.117 | 142 | 11/11 | 0 | true | true | true | 22870 | 2527 | 0 | 68224 | 93621 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | typescript | 1 | v2 | completed | 0 | true | 0 | 130.101 | 243 | 30/30 | 0 | true | true | true | 83894 | 4490 | 0 | 82944 | 171328 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | c | 1 | v1 | completed | 0 | true | 0 | 275.428 | 489 | 11/11 | 0 | true | true | true | 92986 | 12902 | 0 | 93312 | 199200 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | c | 1 | v2 | completed | 0 | true | 0 | 394.027 | 881 | 30/30 | 0 | true | true | true | 279648 | 18661 | 0 | 134784 | 433093 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | perl | 1 | v1 | completed | 0 | true | 0 | 55.815 | 118 | 11/11 | 0 | true | true | true | 18530 | 2043 | 0 | 0 | 20573 | $0.2300 |
| pi-astra | pi | gpt-6.2-astra | high | perl | 1 | v2 | completed | 0 | true | 0 | 91.815 | 241 | 30/30 | 0 | true | true | true | 56317 | 3329 | 0 | 0 | 59646 | $0.5837 |
| codex-astra | codex | gpt-6.2-astra | high | c | 1 | v1 | completed | 0 | true | 0 | 100.798 | 288 | 11/11 | 0 | true | true | true | 32035 | 4303 | 0 | 31104 | 67442 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | c | 1 | v2 | completed | 0 | true | 0 | 146.325 | 471 | 30/30 | 0 | true | true | true | 83137 | 5872 | 0 | 100736 | 189745 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | javascript | 1 | v1 | completed | 0 | true | 0 | 77.697 | 134 | 11/11 | 0 | true | true | true | 22810 | 2629 | 0 | 51840 | 77279 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | javascript | 1 | v2 | completed | 0 | true | 0 | 80.855 | 217 | 30/30 | 0 | true | true | true | 60708 | 3034 | 0 | 62208 | 125950 | unknown |
| pi-luna | pi | gpt-6-luna | high | c | 1 | v1 | completed | 0 | true | 0 | 90.925 | 183 | 11/11 | 0 | true | true | true | 36048 | 3782 | 0 | 6784 | 46614 | $0.0056 |
| pi-luna | pi | gpt-6-luna | high | c | 1 | v2 | completed | 0 | true | 0 | 195.273 | 42 | 30/30 | 0 | true | true | true | 189924 | 8329 | 0 | 41984 | 240237 | $0.0236 |
| codex-sol | codex | gpt-6.2-sol | high | python | 1 | v1 | completed | 0 | true | 0 | 140.124 | 139 | 11/11 | 0 | true | true | true | 52305 | 6096 | 0 | 72576 | 130977 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python | 1 | v2 | completed | 0 | true | 0 | 150.657 | 244 | 30/30 | 0 | true | true | true | 82688 | 5958 | 0 | 84224 | 172870 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python/mypy | 1 | v1 | completed | 0 | true | 0 | 79.116 | 147 | 11/11 | 0 | true | true | true | 40824 | 2769 | 0 | 67328 | 110921 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python/mypy | 1 | v2 | completed | 0 | true | 0 | 96.193 | 254 | 30/30 | 0 | true | true | true | 79928 | 3485 | 0 | 83584 | 166997 | unknown |
| pi-luna | pi | gpt-6-luna | high | scheme | 1 | v1 | completed | 0 | true | 0 | 101.631 | 139 | 11/11 | 0 | true | true | true | 80847 | 3644 | 0 | 7936 | 92427 | $0.0100 |
| pi-luna | pi | gpt-6-luna | high | scheme | 1 | v2 | completed | 0 | true | 0 | 172.728 | 177 | 30/30 | 0 | true | true | true | 247441 | 5981 | 0 | 103168 | 356590 | $0.0288 |
| pi-luna | pi | gpt-6-luna | high | perl | 1 | v1 | completed | 0 | true | 0 | 57.919 | 122 | 11/11 | 0 | true | true | true | 19988 | 2302 | 0 | 0 | 22290 | $0.0031 |
| pi-luna | pi | gpt-6-luna | high | perl | 1 | v2 | completed | 0 | true | 0 | 110.45 | 189 | 30/30 | 0 | true | true | true | 88168 | 3762 | 0 | 45312 | 137242 | $0.0112 |
| codex-sol | codex | gpt-6.2-sol | high | ocaml | 1 | v1 | completed | 0 | true | 0 | 161.964 | 203 | 11/11 | 0 | true | true | true | 61449 | 7395 | 0 | 82944 | 151788 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ocaml | 1 | v2 | completed | 0 | true | 0 | 176.9 | 316 | 30/30 | 0 | true | true | true | 157815 | 7994 | 0 | 117376 | 283185 | unknown |
| codex-luna | codex | gpt-6-luna | high | c | 1 | v1 | completed | 0 | true | 0 | 98.682 | 186 | 11/11 | 0 | true | true | true | 35057 | 4439 | 0 | 80000 | 119496 | unknown |
| codex-luna | codex | gpt-6-luna | high | c | 1 | v2 | completed | 0 | true | 0 | 162.875 | 307 | 30/30 | 0 | true | true | true | 114401 | 7808 | 0 | 88320 | 210529 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | java | 1 | v1 | completed | 0 | true | 0 | 104.119 | 167 | 11/11 | 0 | true | true | true | 42527 | 3553 | 0 | 9088 | 55168 | $0.4860 |
| pi-astra | pi | gpt-6.2-astra | high | java | 1 | v2 | completed | 0 | true | 0 | 88.792 | 286 | 30/30 | 0 | true | true | true | 47763 | 3417 | 0 | 0 | 51180 | $0.5188 |
| pi-astra | pi | gpt-6.2-astra | high | lua | 1 | v1 | completed | 0 | true | 0 | 50.526 | 127 | 11/11 | 0 | true | true | true | 16783 | 1824 | 0 | 1280 | 19887 | $0.2077 |
| pi-astra | pi | gpt-6.2-astra | high | lua | 1 | v2 | completed | 0 | true | 0 | 87.217 | 245 | 30/30 | 0 | true | true | true | 53930 | 3413 | 0 | 0 | 57343 | $0.5680 |
| codex-sol | codex | gpt-6.2-sol | high | lua | 1 | v1 | completed | 0 | true | 0 | 149.106 | 203 | 11/11 | 0 | true | true | true | 38600 | 6795 | 0 | 62208 | 107603 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | lua | 1 | v2 | completed | 0 | true | 0 | 191.221 | 358 | 30/30 | 0 | true | true | true | 98936 | 8778 | 0 | 82944 | 190658 | unknown |
| codex-luna | codex | gpt-6-luna | high | go | 1 | v1 | completed | 0 | true | 0 | 70.118 | 215 | 11/11 | 0 | true | true | true | 40923 | 3113 | 0 | 52224 | 96260 | unknown |
| codex-luna | codex | gpt-6-luna | high | go | 1 | v2 | completed | 0 | true | 0 | 118.304 | 438 | 30/30 | 0 | true | true | true | 58884 | 5519 | 0 | 56192 | 120595 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ocaml | 1 | v1 | completed | 0 | true | 0 | 52.839 | 103 | 11/11 | 0 | true | true | true | 26645 | 1830 | 0 | 1920 | 30395 | $0.2871 |
| pi-astra | pi | gpt-6.2-astra | high | ocaml | 1 | v2 | completed | 0 | true | 0 | 86.801 | 190 | 30/30 | 0 | true | true | true | 66227 | 3123 | 0 | 0 | 69350 | $0.6547 |
| pi-astra | pi | gpt-6.2-astra | high | javascript | 1 | v1 | completed | 0 | true | 0 | 58.888 | 103 | 11/11 | 0 | true | true | true | 20507 | 1971 | 0 | 0 | 22478 | $0.2429 |
| pi-astra | pi | gpt-6.2-astra | high | javascript | 1 | v2 | completed | 0 | true | 0 | 82.794 | 195 | 30/30 | 0 | true | true | true | 43125 | 2970 | 0 | 0 | 46095 | $0.4638 |
| pi-astra | pi | gpt-6.2-astra | high | c | 1 | v1 | completed | 0 | true | 0 | 93.927 | 241 | 11/11 | 0 | true | true | true | 27771 | 3519 | 0 | 0 | 31290 | $0.3629 |
| pi-astra | pi | gpt-6.2-astra | high | c | 1 | v2 | completed | 0 | true | 0 | 147.908 | 388 | 30/30 | 0 | true | true | true | 98694 | 5621 | 0 | 13824 | 118139 | $1.0199 |
| pi-sol | pi | gpt-6.2-sol | high | rust | 1 | v1 | completed | 0 | true | 0 | 106.133 | 168 | 11/11 | 0 | true | true | true | 33507 | 4406 | 0 | 1024 | 38937 | $0.1112 |
| pi-sol | pi | gpt-6.2-sol | high | rust | 1 | v2 | completed | 0 | true | 0 | 291.668 | 370 | 30/30 | 0 | true | true | true | 221847 | 12358 | 0 | 30464 | 264669 | $0.5703 |
| pi-luna | pi | gpt-6-luna | high | python/mypy | 1 | v1 | completed | 0 | true | 0 | 69.764 | 131 | 11/11 | 0 | true | true | true | 33985 | 2345 | 0 | 5504 | 41834 | $0.0046 |
| pi-luna | pi | gpt-6-luna | high | python/mypy | 1 | v2 | completed | 0 | true | 0 | 79.432 | 231 | 30/30 | 0 | true | true | true | 46996 | 3258 | 0 | 1152 | 51406 | $0.0063 |
| pi-sol | pi | gpt-6.2-sol | high | go | 1 | v1 | completed | 0 | true | 0 | 136.944 | 236 | 11/11 | 0 | true | true | true | 56573 | 5404 | 0 | 0 | 61977 | $0.1672 |
| pi-sol | pi | gpt-6.2-sol | high | go | 1 | v2 | completed | 0 | true | 0 | 186.977 | 446 | 30/30 | 0 | true | true | true | 232752 | 8643 | 0 | 0 | 241395 | $0.5519 |
| pi-luna | pi | gpt-6-luna | high | ruby | 1 | v1 | completed | 0 | true | 0 | 44.905 | 92 | 11/11 | 0 | true | true | true | 19058 | 1718 | 0 | 1152 | 21928 | $0.0028 |
| pi-luna | pi | gpt-6-luna | high | ruby | 1 | v2 | completed | 0 | true | 0 | 64.704 | 177 | 30/30 | 0 | true | true | true | 39418 | 2478 | 0 | 2304 | 44200 | $0.0052 |
| codex-sol | codex | gpt-6.2-sol | high | java | 1 | v1 | completed | 0 | true | 0 | 184.812 | 237 | 11/11 | 0 | true | true | true | 53186 | 8415 | 0 | 72576 | 134177 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | java | 1 | v2 | completed | 0 | true | 0 | 190.1 | 373 | 30/30 | 0 | true | true | true | 105422 | 8510 | 0 | 96128 | 210060 | unknown |
| pi-luna | pi | gpt-6-luna | high | java | 1 | v1 | completed | 0 | true | 0 | 73.93 | 140 | 11/11 | 0 | true | true | true | 41204 | 2809 | 0 | 11648 | 55661 | $0.0056 |
| pi-luna | pi | gpt-6-luna | high | java | 1 | v2 | completed | 0 | true | 0 | 79.278 | 174 | 30/30 | 0 | true | true | true | 54628 | 3032 | 0 | 0 | 57660 | $0.0070 |
| codex-astra | codex | gpt-6.2-astra | high | rust | 1 | v1 | completed | 0 | true | 0 | 94.974 | 195 | 11/11 | 0 | true | true | true | 29969 | 3434 | 0 | 62208 | 95611 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | rust | 1 | v2 | completed | 0 | true | 0 | 149.945 | 377 | 30/30 | 0 | true | true | true | 92274 | 5404 | 0 | 98432 | 196110 | unknown |
| codex-luna | codex | gpt-6-luna | high | javascript | 1 | v1 | completed | 0 | true | 0 | 55.335 | 122 | 11/11 | 0 | true | true | true | 13053 | 2478 | 0 | 33792 | 49323 | unknown |
| codex-luna | codex | gpt-6-luna | high | javascript | 1 | v2 | completed | 0 | true | 0 | 90.944 | 196 | 30/30 | 0 | true | true | true | 76247 | 4080 | 0 | 73088 | 153415 | unknown |
| codex-luna | codex | gpt-6-luna | high | ocaml | 1 | v1 | completed | 0 | true | 0 | 54.715 | 99 | 11/11 | 0 | true | true | true | 28840 | 2375 | 0 | 60544 | 91759 | unknown |
| codex-luna | codex | gpt-6-luna | high | ocaml | 1 | v2 | completed | 0 | true | 0 | 87.457 | 196 | 30/30 | 0 | true | true | true | 60719 | 4055 | 0 | 70400 | 135174 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | java | 1 | v1 | completed | 0 | true | 0 | 95.962 | 165 | 11/11 | 0 | true | true | true | 36729 | 4297 | 0 | 0 | 41026 | $0.1164 |
| pi-sol | pi | gpt-6.2-sol | high | java | 1 | v2 | completed | 0 | true | 0 | 149.155 | 312 | 30/30 | 0 | true | true | true | 69361 | 6378 | 0 | 0 | 75739 | $0.2025 |
| codex-luna | codex | gpt-6-luna | high | ruby/steep | 1 | v1 | completed | 0 | true | 0 | 99.361 | 151 | 11/11 | 0 | true | true | true | 53347 | 4347 | 0 | 119936 | 177630 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby/steep | 1 | v2 | completed | 0 | true | 0 | 149.94 | 283 | 30/30 | 0 | true | true | true | 162024 | 6226 | 0 | 254336 | 422586 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | perl | 1 | v1 | completed | 0 | true | 0 | 86.228 | 132 | 11/11 | 0 | true | true | true | 31863 | 3610 | 0 | 0 | 35473 | $0.0998 |
| pi-sol | pi | gpt-6.2-sol | high | perl | 1 | v2 | completed | 0 | true | 0 | 92.114 | 240 | 30/30 | 0 | true | true | true | 47279 | 4094 | 0 | 0 | 51373 | $0.1355 |
| codex-luna | codex | gpt-6-luna | high | haskell | 1 | v1 | completed | 0 | true | 0 | 153.943 | 122 | 11/11 | 0 | true | true | true | 153176 | 6271 | 0 | 258304 | 417751 | unknown |
| codex-luna | codex | gpt-6-luna | high | haskell | 1 | v2 | completed | 0 | true | 0 | 107.495 | 217 | 30/30 | 0 | true | true | true | 86634 | 4843 | 0 | 136576 | 228053 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | typescript | 1 | v1 | completed | 0 | true | 0 | 149.593 | 173 | 11/11 | 0 | true | true | true | 38338 | 6711 | 0 | 62208 | 107257 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | typescript | 1 | v2 | completed | 0 | true | 0 | 185.067 | 281 | 30/30 | 0 | true | true | true | 146212 | 8086 | 0 | 106240 | 260538 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | scheme | 1 | v1 | completed | 0 | true | 0 | 68.663 | 112 | 11/11 | 0 | true | true | true | 19429 | 2731 | 0 | 5888 | 28048 | $0.2670 |
| pi-astra | pi | gpt-6.2-astra | high | scheme | 1 | v2 | completed | 0 | true | 0 | 110.036 | 212 | 30/30 | 0 | true | true | true | 74771 | 3641 | 0 | 0 | 78412 | $0.7438 |
| pi-astra | pi | gpt-6.2-astra | high | typescript | 1 | v1 | completed | 0 | true | 0 | 51.015 | 105 | 11/11 | 0 | true | true | true | 21262 | 1625 | 0 | 0 | 22887 | $0.2351 |
| pi-astra | pi | gpt-6.2-astra | high | typescript | 1 | v2 | completed | 0 | true | 0 | 94.465 | 201 | 30/30 | 0 | true | true | true | 52599 | 3363 | 0 | 0 | 55962 | $0.5553 |
| codex-astra | codex | gpt-6.2-astra | high | ruby | 1 | v1 | completed | 0 | true | 0 | 75.215 | 114 | 11/11 | 0 | true | true | true | 29010 | 2544 | 0 | 78592 | 110146 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby | 1 | v2 | completed | 0 | true | 0 | 80.968 | 200 | 30/30 | 0 | true | true | true | 53038 | 2827 | 0 | 63360 | 119225 | unknown |
| codex-luna | codex | gpt-6-luna | high | lua | 1 | v1 | completed | 0 | true | 0 | 75.119 | 126 | 11/11 | 0 | true | true | true | 47549 | 3331 | 0 | 75264 | 126144 | unknown |
| codex-luna | codex | gpt-6-luna | high | lua | 1 | v2 | completed | 0 | true | 0 | 62.941 | 219 | 30/30 | 0 | true | true | true | 57247 | 2682 | 0 | 70144 | 130073 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | go | 1 | v1 | completed | 0 | true | 0 | 89.151 | 272 | 11/11 | 0 | true | true | true | 24620 | 3446 | 0 | 51840 | 79906 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | go | 1 | v2 | completed | 0 | true | 0 | 169.856 | 544 | 30/30 | 0 | true | true | true | 106440 | 6736 | 0 | 105600 | 218776 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | perl | 1 | v1 | completed | 0 | true | 0 | 80.634 | 156 | 11/11 | 0 | true | true | true | 23519 | 2958 | 0 | 51840 | 78317 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | perl | 1 | v2 | completed | 0 | true | 0 | 118.914 | 283 | 30/30 | 0 | true | true | true | 60290 | 4723 | 0 | 96000 | 161013 | unknown |
| codex-luna | codex | gpt-6-luna | high | java | 1 | v1 | completed | 0 | true | 0 | 101.214 | 176 | 11/11 | 0 | true | true | true | 31989 | 4755 | 0 | 62976 | 99720 | unknown |
| codex-luna | codex | gpt-6-luna | high | java | 1 | v2 | completed | 0 | true | 0 | 107.102 | 266 | 30/30 | 0 | true | true | true | 91797 | 4599 | 0 | 96384 | 192780 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | rust | 1 | v1 | completed | 0 | true | 0 | 104.051 | 160 | 11/11 | 0 | true | true | true | 26877 | 3307 | 0 | 6656 | 36840 | $0.3500 |
| pi-astra | pi | gpt-6.2-astra | high | rust | 1 | v2 | completed | 0 | true | 0 | 114.868 | 292 | 30/30 | 0 | true | true | true | 42888 | 4858 | 0 | 12928 | 60674 | $0.5426 |
| codex-sol | codex | gpt-6.2-sol | high | ruby | 1 | v1 | completed | 0 | true | 0 | 148.824 | 133 | 11/11 | 0 | true | true | true | 51548 | 6680 | 0 | 82944 | 141172 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby | 1 | v2 | completed | 0 | true | 0 | 142.608 | 228 | 30/30 | 0 | true | true | true | 64817 | 6107 | 0 | 66048 | 136972 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | python | 1 | v1 | completed | 0 | true | 0 | 77.295 | 97 | 11/11 | 0 | true | true | true | 40146 | 2674 | 0 | 0 | 42820 | $0.4281 |
| pi-astra | pi | gpt-6.2-astra | high | python | 1 | v2 | completed | 0 | true | 0 | 105.359 | 191 | 30/30 | 0 | true | true | true | 57371 | 4092 | 0 | 12160 | 73623 | $0.6275 |
| codex-sol | codex | gpt-6.2-sol | high | go | 1 | v1 | completed | 0 | true | 0 | 180.193 | 318 | 11/11 | 0 | true | true | true | 32024 | 8299 | 0 | 72192 | 112515 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | go | 1 | v2 | completed | 0 | true | 0 | 211.736 | 603 | 30/30 | 0 | true | true | true | 181393 | 9763 | 0 | 104960 | 296116 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby | 1 | v1 | completed | 0 | true | 0 | 50.433 | 93 | 11/11 | 0 | true | true | true | 15147 | 1461 | 0 | 6144 | 22752 | $0.1821 |
| pi-astra | pi | gpt-6.2-astra | high | ruby | 1 | v2 | completed | 0 | true | 0 | 100.538 | 164 | 30/30 | 0 | true | true | true | 50690 | 3218 | 0 | 0 | 53908 | $0.5342 |
| pi-luna | pi | gpt-6-luna | high | javascript | 1 | v1 | completed | 0 | true | 0 | 47.325 | 87 | 11/11 | 0 | true | true | true | 18152 | 1923 | 0 | 4992 | 25067 | $0.0028 |
| pi-luna | pi | gpt-6-luna | high | javascript | 1 | v2 | completed | 0 | true | 0 | 83.738 | 166 | 30/30 | 0 | true | true | true | 69997 | 3502 | 0 | 0 | 73499 | $0.0088 |
| codex-astra | codex | gpt-6.2-astra | high | ruby/steep | 1 | v1 | completed | 0 | true | 0 | 99.481 | 141 | 11/11 | 0 | true | true | true | 47639 | 3177 | 0 | 89600 | 140416 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby/steep | 1 | v2 | completed | 0 | true | 0 | 116.135 | 250 | 30/30 | 0 | true | true | true | 93084 | 4155 | 0 | 107776 | 205015 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | haskell | 1 | v1 | completed | 0 | true | 0 | 106.147 | 158 | 11/11 | 0 | true | true | true | 29260 | 3786 | 0 | 62208 | 95254 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | haskell | 1 | v2 | completed | 0 | true | 0 | 125.039 | 253 | 30/30 | 0 | true | true | true | 114711 | 4192 | 0 | 111104 | 230007 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | javascript | 1 | v1 | completed | 0 | true | 0 | 113.131 | 145 | 11/11 | 0 | true | true | true | 33624 | 4995 | 0 | 62208 | 100827 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | javascript | 1 | v2 | completed | 0 | true | 0 | 149.591 | 253 | 30/30 | 0 | true | true | true | 86172 | 6681 | 0 | 72576 | 165429 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python/mypy | 1 | v1 | completed | 0 | true | 0 | 176.624 | 150 | 11/11 | 0 | true | true | true | 99277 | 7873 | 0 | 115328 | 222478 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python/mypy | 1 | v2 | completed | 0 | true | 0 | 146.841 | 259 | 30/30 | 0 | true | true | true | 151024 | 6362 | 0 | 114048 | 271434 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | python | 1 | v1 | completed | 0 | true | 0 | 69.442 | 106 | 11/11 | 0 | true | true | true | 19421 | 3026 | 0 | 5632 | 28079 | $0.0697 |
| pi-sol | pi | gpt-6.2-sol | high | python | 1 | v2 | completed | 0 | true | 0 | 124.768 | 222 | 30/30 | 0 | true | true | true | 70794 | 5577 | 0 | 0 | 76371 | $0.1974 |
| codex-astra | codex | gpt-6.2-astra | high | lua | 1 | v1 | completed | 0 | true | 0 | 87.628 | 156 | 11/11 | 0 | true | true | true | 29592 | 3319 | 0 | 62208 | 95119 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | lua | 1 | v2 | completed | 0 | true | 0 | 120.288 | 270 | 30/30 | 0 | true | true | true | 90377 | 4627 | 0 | 86656 | 181660 | unknown |
| codex-luna | codex | gpt-6-luna | high | typescript | 1 | v1 | completed | 0 | true | 0 | 86.649 | 243 | 11/11 | 0 | true | true | true | 51521 | 3558 | 0 | 88576 | 143655 | unknown |
| codex-luna | codex | gpt-6-luna | high | typescript | 1 | v2 | completed | 0 | true | 0 | 102.078 | 451 | 30/30 | 0 | true | true | true | 90766 | 4601 | 0 | 101376 | 196743 | unknown |
| pi-luna | pi | gpt-6-luna | high | rust | 1 | v1 | completed | 0 | true | 0 | 54.867 | 97 | 11/11 | 0 | true | true | true | 28811 | 1991 | 0 | 0 | 30802 | $0.0039 |
| pi-luna | pi | gpt-6-luna | high | rust | 1 | v2 | completed | 0 | true | 0 | 106.806 | 218 | 30/30 | 0 | true | true | true | 70473 | 4631 | 0 | 0 | 75104 | $0.0094 |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 1 | v1 | completed | 0 | true | 0 | 62.386 | 103 | 11/11 | 0 | true | true | true | 28634 | 1843 | 0 | 5504 | 35981 | $0.3050 |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 1 | v2 | completed | 0 | true | 0 | 86.333 | 201 | 30/30 | 0 | true | true | true | 66541 | 2993 | 0 | 0 | 69534 | $0.6520 |
| pi-sol | pi | gpt-6.2-sol | high | ocaml | 1 | v1 | completed | 0 | true | 0 | 86.673 | 146 | 11/11 | 0 | true | true | true | 31988 | 3657 | 0 | 0 | 35645 | $0.1005 |
| pi-sol | pi | gpt-6.2-sol | high | ocaml | 1 | v2 | completed | 0 | true | 0 | 105.473 | 242 | 30/30 | 0 | true | true | true | 62449 | 4689 | 0 | 0 | 67138 | $0.1718 |
| codex-sol | codex | gpt-6.2-sol | high | scheme | 1 | v1 | completed | 0 | true | 0 | 265.195 | 212 | 11/11 | 0 | true | true | true | 139438 | 12156 | 0 | 157696 | 309290 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | scheme | 1 | v2 | completed | 0 | true | 0 | 203.685 | 358 | 30/30 | 0 | true | true | true | 173614 | 9169 | 0 | 115328 | 298111 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby/steep | 1 | v1 | completed | 0 | true | 0 | 195.556 | 166 | 11/11 | 0 | true | true | true | 145701 | 8629 | 0 | 126976 | 281306 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby/steep | 1 | v2 | completed | 0 | true | 0 | 169.635 | 291 | 30/30 | 0 | true | true | true | 183769 | 6994 | 0 | 136064 | 326827 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 1 | v1 | completed | 0 | true | 0 | 102.452 | 133 | 11/11 | 0 | true | true | true | 57219 | 4042 | 0 | 0 | 61261 | $0.1549 |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 1 | v2 | completed | 0 | true | 0 | 113.316 | 268 | 30/30 | 0 | true | true | true | 73358 | 4374 | 0 | 0 | 77732 | $0.1905 |
| pi-luna | pi | gpt-6-luna | high | typescript | 1 | v1 | completed | 0 | true | 0 | 68.639 | 94 | 11/11 | 0 | true | true | true | 36882 | 2314 | 0 | 0 | 39196 | $0.0048 |
| pi-luna | pi | gpt-6-luna | high | typescript | 1 | v2 | completed | 0 | true | 0 | 102.825 | 182 | 30/30 | 0 | true | true | true | 71451 | 3319 | 0 | 0 | 74770 | $0.0088 |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 1 | v1 | completed | 0 | true | 0 | 93.15 | 119 | 11/11 | 0 | true | true | true | 39723 | 3672 | 0 | 0 | 43395 | $0.1162 |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 1 | v2 | completed | 0 | true | 0 | 135.945 | 227 | 30/30 | 0 | true | true | true | 67865 | 5591 | 0 | 1280 | 74736 | $0.1918 |
| codex-astra | codex | gpt-6.2-astra | high | python | 2 | v1 | completed | 0 | true | 0 | 100.039 | 137 | 11/11 | 0 | true | true | true | 44886 | 3406 | 0 | 64896 | 113188 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python | 2 | v2 | completed | 0 | true | 0 | 90.117 | 234 | 30/30 | 0 | true | true | true | 55574 | 3471 | 0 | 63360 | 122405 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | javascript | 2 | v1 | completed | 0 | true | 0 | 80.034 | 110 | 11/11 | 0 | true | true | true | 26189 | 3599 | 0 | 1024 | 30812 | $0.0885 |
| pi-sol | pi | gpt-6.2-sol | high | javascript | 2 | v2 | completed | 0 | true | 0 | 104.477 | 196 | 30/30 | 0 | true | true | true | 45881 | 4584 | 0 | 0 | 50465 | $0.1376 |
| codex-astra | codex | gpt-6.2-astra | high | ruby | 2 | v1 | completed | 0 | true | 0 | 76.039 | 117 | 11/11 | 0 | true | true | true | 22510 | 2376 | 0 | 67968 | 92854 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby | 2 | v2 | completed | 0 | true | 0 | 70.101 | 206 | 30/30 | 0 | true | true | true | 24935 | 2505 | 0 | 67456 | 94896 | unknown |
| pi-luna | pi | gpt-6-luna | high | c | 2 | v1 | completed | 0 | true | 0 | 82.364 | 187 | 11/11 | 0 | true | true | true | 32888 | 3630 | 0 | 0 | 36518 | $0.0051 |
| pi-luna | pi | gpt-6-luna | high | c | 2 | v2 | completed | 0 | true | 0 | 143.617 | 37 | 30/30 | 0 | true | true | true | 196526 | 6337 | 0 | 7424 | 210287 | $0.0229 |
| pi-sol | pi | gpt-6.2-sol | high | python/mypy | 2 | v1 | completed | 0 | true | 0 | 80.835 | 118 | 11/11 | 0 | true | true | true | 37320 | 3404 | 0 | 0 | 40724 | $0.1087 |
| pi-sol | pi | gpt-6.2-sol | high | python/mypy | 2 | v2 | completed | 0 | true | 0 | 125.358 | 235 | 30/30 | 0 | true | true | true | 136311 | 7394 | 0 | 0 | 143705 | $0.3466 |
| pi-astra | pi | gpt-6.2-astra | high | go | 2 | v1 | completed | 0 | true | 0 | 72.036 | 209 | 11/11 | 0 | true | true | true | 18786 | 2407 | 0 | 5888 | 27081 | $0.2489 |
| pi-astra | pi | gpt-6.2-astra | high | go | 2 | v2 | completed | 0 | true | 0 | 139.081 | 438 | 30/30 | 0 | true | true | true | 73092 | 5082 | 0 | 28032 | 106206 | $0.7992 |
| pi-sol | pi | gpt-6.2-sol | high | ocaml | 2 | v1 | completed | 0 | true | 0 | 91.978 | 131 | 11/11 | 0 | true | true | true | 45022 | 3893 | 0 | 1280 | 50195 | $0.1291 |
| pi-sol | pi | gpt-6.2-sol | high | ocaml | 2 | v2 | completed | 0 | true | 0 | 119.783 | 220 | 30/30 | 0 | true | true | true | 59122 | 5338 | 0 | 0 | 64460 | $0.1716 |
| pi-sol | pi | gpt-6.2-sol | high | go | 2 | v1 | completed | 0 | true | 0 | 97.003 | 231 | 11/11 | 0 | true | true | true | 29396 | 4231 | 0 | 0 | 33627 | $0.1011 |
| pi-sol | pi | gpt-6.2-sol | high | go | 2 | v2 | completed | 0 | true | 0 | 310.454 | 447 | 30/30 | 0 | true | true | true | 212415 | 13272 | 0 | 0 | 225687 | $0.5576 |
| codex-luna | codex | gpt-6-luna | high | typescript | 2 | v1 | completed | 0 | true | 0 | 98.245 | 138 | 11/11 | 0 | true | true | true | 47030 | 4533 | 0 | 79744 | 131307 | unknown |
| codex-luna | codex | gpt-6-luna | high | typescript | 2 | v2 | completed | 0 | true | 0 | 114.662 | 258 | 30/30 | 0 | true | true | true | 86755 | 5272 | 0 | 91136 | 183163 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python | 2 | v1 | completed | 0 | true | 0 | 130.117 | 151 | 11/11 | 0 | true | true | true | 32815 | 5756 | 0 | 62208 | 100779 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python | 2 | v2 | completed | 0 | true | 0 | 161.492 | 254 | 30/30 | 0 | true | true | true | 82182 | 7236 | 0 | 85504 | 174922 | unknown |
| codex-luna | codex | gpt-6-luna | high | c | 2 | v1 | completed | 0 | true | 0 | 93.456 | 246 | 11/11 | 0 | true | true | true | 30677 | 4519 | 0 | 50688 | 85884 | unknown |
| codex-luna | codex | gpt-6-luna | high | c | 2 | v2 | completed | 0 | true | 0 | 142.366 | 231 | 30/30 | 0 | true | true | true | 101375 | 6836 | 0 | 109568 | 217779 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | typescript | 2 | v1 | completed | 0 | true | 0 | 61.842 | 99 | 11/11 | 0 | true | true | true | 22298 | 1666 | 0 | 0 | 23964 | $0.2450 |
| pi-astra | pi | gpt-6.2-astra | high | typescript | 2 | v2 | completed | 0 | true | 0 | 151.505 | 211 | 30/30 | 0 | true | true | true | 189272 | 6862 | 0 | 0 | 196134 | $1.7887 |
| pi-sol | pi | gpt-6.2-sol | high | haskell | 2 | v1 | completed | 0 | true | 0 | 97.16 | 130 | 11/11 | 0 | true | true | true | 47573 | 4050 | 0 | 0 | 51623 | $0.1356 |
| pi-sol | pi | gpt-6.2-sol | high | haskell | 2 | v2 | completed | 0 | true | 0 | 158.0 | 229 | 30/30 | 0 | true | true | true | 105229 | 6793 | 0 | 0 | 112022 | $0.2784 |
| codex-sol | codex | gpt-6.2-sol | high | javascript | 2 | v1 | completed | 0 | true | 0 | 109.59 | 151 | 11/11 | 0 | true | true | true | 24572 | 4887 | 0 | 51840 | 81299 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | javascript | 2 | v2 | completed | 0 | true | 0 | 156.61 | 249 | 30/30 | 0 | true | true | true | 96884 | 6962 | 0 | 86784 | 190630 | unknown |
| codex-luna | codex | gpt-6-luna | high | rust | 2 | v1 | completed | 0 | true | 0 | 61.982 | 139 | 11/11 | 0 | true | true | true | 25126 | 2779 | 0 | 52096 | 80001 | unknown |
| codex-luna | codex | gpt-6-luna | high | rust | 2 | v2 | completed | 0 | true | 0 | 113.855 | 229 | 30/30 | 0 | true | true | true | 113762 | 5164 | 0 | 129792 | 248718 | unknown |
| pi-luna | pi | gpt-6-luna | high | javascript | 2 | v1 | completed | 0 | true | 0 | 42.308 | 112 | 11/11 | 0 | true | true | true | 17707 | 1894 | 0 | 0 | 19601 | $0.0027 |
| pi-luna | pi | gpt-6-luna | high | javascript | 2 | v2 | completed | 0 | true | 0 | 82.479 | 184 | 30/30 | 0 | true | true | true | 52637 | 3195 | 0 | 7296 | 63128 | $0.0069 |
| codex-sol | codex | gpt-6.2-sol | high | rust | 2 | v1 | completed | 0 | true | 0 | 312.326 | 250 | 11/11 | 0 | true | true | true | 115615 | 14414 | 0 | 140032 | 270061 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | rust | 2 | v2 | completed | 0 | true | 0 | 193.817 | 430 | 30/30 | 0 | true | true | true | 125266 | 8756 | 0 | 94592 | 228614 | unknown |
| pi-luna | pi | gpt-6-luna | high | haskell | 2 | v1 | completed | 0 | true | 0 | 62.627 | 108 | 11/11 | 0 | true | true | true | 28783 | 2458 | 0 | 1152 | 32393 | $0.0041 |
| pi-luna | pi | gpt-6-luna | high | haskell | 2 | v2 | completed | 0 | true | 0 | 101.759 | 182 | 30/30 | 0 | true | true | true | 98765 | 3640 | 0 | 26752 | 129157 | $0.0120 |
| pi-sol | pi | gpt-6.2-sol | high | python | 2 | v1 | completed | 0 | true | 0 | 67.433 | 108 | 11/11 | 0 | true | true | true | 24709 | 2921 | 0 | 0 | 27630 | $0.0786 |
| pi-sol | pi | gpt-6.2-sol | high | python | 2 | v2 | completed | 0 | true | 0 | 125.856 | 226 | 30/30 | 0 | true | true | true | 49049 | 5593 | 0 | 0 | 54642 | $0.1540 |
| codex-astra | codex | gpt-6.2-astra | high | c | 2 | v1 | completed | 0 | true | 0 | 124.236 | 343 | 11/11 | 0 | true | true | true | 21954 | 4485 | 0 | 56576 | 83015 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | c | 2 | v2 | completed | 0 | true | 0 | 159.888 | 569 | 30/30 | 0 | true | true | true | 101770 | 6312 | 0 | 89728 | 197810 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python/mypy | 2 | v1 | completed | 0 | true | 0 | 76.872 | 138 | 11/11 | 0 | true | true | true | 39175 | 2488 | 0 | 72576 | 114239 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python/mypy | 2 | v2 | completed | 0 | true | 0 | 130.097 | 244 | 30/30 | 0 | true | true | true | 111446 | 4427 | 0 | 131456 | 247329 | unknown |
| codex-luna | codex | gpt-6-luna | high | ocaml | 2 | v1 | completed | 0 | true | 0 | 70.105 | 130 | 11/11 | 0 | true | true | true | 23164 | 3011 | 0 | 54784 | 80959 | unknown |
| codex-luna | codex | gpt-6-luna | high | ocaml | 2 | v2 | completed | 0 | true | 0 | 94.059 | 233 | 30/30 | 0 | true | true | true | 65632 | 4481 | 0 | 71424 | 141537 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ocaml | 2 | v1 | completed | 0 | true | 0 | 155.416 | 178 | 11/11 | 0 | true | true | true | 58806 | 7018 | 0 | 85504 | 151328 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ocaml | 2 | v2 | completed | 0 | true | 0 | 190.252 | 279 | 30/30 | 0 | true | true | true | 166976 | 8552 | 0 | 103680 | 279208 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ocaml | 2 | v1 | completed | 0 | true | 0 | 61.983 | 105 | 11/11 | 0 | true | true | true | 21024 | 2150 | 0 | 6016 | 29190 | $0.2566 |
| pi-astra | pi | gpt-6.2-astra | high | ocaml | 2 | v2 | completed | 0 | true | 0 | 113.818 | 187 | 30/30 | 0 | true | true | true | 70265 | 4008 | 0 | 8832 | 83105 | $0.7260 |
| codex-luna | codex | gpt-6-luna | high | python | 2 | v1 | completed | 0 | true | 0 | 52.54 | 128 | 11/11 | 0 | true | true | true | 12958 | 2190 | 0 | 33792 | 48940 | unknown |
| codex-luna | codex | gpt-6-luna | high | python | 2 | v2 | completed | 0 | true | 0 | 70.117 | 241 | 30/30 | 0 | true | true | true | 62434 | 3080 | 0 | 44800 | 110314 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ruby | 2 | v1 | completed | 0 | true | 0 | 70.326 | 102 | 11/11 | 0 | true | true | true | 30210 | 2811 | 0 | 0 | 33021 | $0.0885 |
| pi-sol | pi | gpt-6.2-sol | high | ruby | 2 | v2 | completed | 0 | true | 0 | 94.689 | 197 | 30/30 | 0 | true | true | true | 43451 | 3955 | 0 | 0 | 47406 | $0.1265 |
| codex-astra | codex | gpt-6.2-astra | high | rust | 2 | v1 | completed | 0 | true | 0 | 114.98 | 220 | 11/11 | 0 | true | true | true | 36124 | 4006 | 0 | 72576 | 112706 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | rust | 2 | v2 | completed | 0 | true | 0 | 130.111 | 378 | 30/30 | 0 | true | true | true | 88483 | 5062 | 0 | 87040 | 180585 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | java | 2 | v1 | completed | 0 | true | 0 | 84.663 | 161 | 11/11 | 0 | true | true | true | 35793 | 2936 | 0 | 1536 | 40265 | $0.4044 |
| pi-astra | pi | gpt-6.2-astra | high | java | 2 | v2 | completed | 0 | true | 0 | 141.875 | 273 | 30/30 | 0 | true | true | true | 85701 | 5106 | 0 | 8960 | 99767 | $0.8934 |
| pi-astra | pi | gpt-6.2-astra | high | c | 2 | v1 | completed | 0 | true | 0 | 114.075 | 235 | 11/11 | 0 | true | true | true | 33582 | 3946 | 0 | 0 | 37528 | $0.4265 |
| pi-astra | pi | gpt-6.2-astra | high | c | 2 | v2 | completed | 0 | true | 0 | 139.572 | 408 | 30/30 | 0 | true | true | true | 77360 | 5110 | 0 | 14848 | 97318 | $0.8292 |
| pi-astra | pi | gpt-6.2-astra | high | python | 2 | v1 | completed | 0 | true | 0 | 44.622 | 100 | 11/11 | 0 | true | true | true | 14773 | 1515 | 0 | 2816 | 19104 | $0.1799 |
| pi-astra | pi | gpt-6.2-astra | high | python | 2 | v2 | completed | 0 | true | 0 | 78.442 | 195 | 30/30 | 0 | true | true | true | 50956 | 2560 | 0 | 1152 | 54668 | $0.5105 |
| pi-luna | pi | gpt-6-luna | high | typescript | 2 | v1 | completed | 0 | true | 0 | 91.619 | 117 | 11/11 | 0 | true | true | true | 45575 | 3096 | 0 | 5888 | 54559 | $0.0062 |
| pi-luna | pi | gpt-6-luna | high | typescript | 2 | v2 | completed | 0 | true | 0 | 83.43 | 138 | 30/30 | 0 | true | true | true | 48436 | 3215 | 0 | 10624 | 62275 | $0.0066 |
| pi-astra | pi | gpt-6.2-astra | high | lua | 2 | v1 | completed | 0 | true | 0 | 64.304 | 137 | 11/11 | 0 | true | true | true | 30484 | 2140 | 0 | 0 | 32624 | $0.3295 |
| pi-astra | pi | gpt-6.2-astra | high | lua | 2 | v2 | completed | 0 | true | 0 | 71.33 | 242 | 30/30 | 0 | true | true | true | 50470 | 2651 | 0 | 1152 | 54273 | $0.5103 |
| pi-astra | pi | gpt-6.2-astra | high | perl | 2 | v1 | completed | 0 | true | 0 | 49.139 | 129 | 11/11 | 0 | true | true | true | 17836 | 1907 | 0 | 0 | 19743 | $0.2190 |
| pi-astra | pi | gpt-6.2-astra | high | perl | 2 | v2 | completed | 0 | true | 0 | 94.834 | 245 | 30/30 | 0 | true | true | true | 61262 | 3696 | 0 | 0 | 64958 | $0.6379 |
| pi-astra | pi | gpt-6.2-astra | high | javascript | 2 | v1 | completed | 0 | true | 0 | 47.49 | 111 | 11/11 | 0 | true | true | true | 17359 | 1596 | 0 | 0 | 18955 | $0.2027 |
| pi-astra | pi | gpt-6.2-astra | high | javascript | 2 | v2 | completed | 0 | true | 0 | 174.364 | 198 | 30/30 | 0 | true | true | true | 167012 | 5259 | 0 | 3584 | 175855 | $1.5479 |
| codex-sol | codex | gpt-6.2-sol | high | scheme | 2 | v1 | completed | 0 | true | 0 | 229.182 | 189 | 11/11 | 0 | true | true | true | 108234 | 10309 | 0 | 134912 | 253455 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | scheme | 2 | v2 | completed | 0 | true | 0 | 202.647 | 311 | 30/30 | 0 | true | true | true | 134738 | 9086 | 0 | 103680 | 247504 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | perl | 2 | v1 | completed | 0 | true | 0 | 146.874 | 170 | 11/11 | 0 | true | true | true | 33690 | 6667 | 0 | 63488 | 103845 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | perl | 2 | v2 | completed | 0 | true | 0 | 150.51 | 272 | 30/30 | 0 | true | true | true | 66868 | 6592 | 0 | 75648 | 149108 | unknown |
| pi-luna | pi | gpt-6-luna | high | ocaml | 2 | v1 | completed | 0 | true | 0 | 54.836 | 105 | 11/11 | 0 | true | true | true | 27237 | 2039 | 0 | 2048 | 31324 | $0.0038 |
| pi-luna | pi | gpt-6-luna | high | ocaml | 2 | v2 | completed | 0 | true | 0 | 111.207 | 189 | 30/30 | 0 | true | true | true | 195951 | 6044 | 0 | 4096 | 206091 | $0.0227 |
| pi-luna | pi | gpt-6-luna | high | rust | 2 | v1 | completed | 0 | true | 0 | 55.045 | 106 | 11/11 | 0 | true | true | true | 23727 | 2159 | 0 | 0 | 25886 | $0.0035 |
| pi-luna | pi | gpt-6-luna | high | rust | 2 | v2 | completed | 0 | true | 0 | 90.87 | 192 | 30/30 | 0 | true | true | true | 39177 | 3450 | 0 | 17920 | 60547 | $0.0058 |
| codex-sol | codex | gpt-6.2-sol | high | haskell | 2 | v1 | completed | 0 | true | 0 | 166.737 | 156 | 11/11 | 0 | true | true | true | 74209 | 7444 | 0 | 94592 | 176245 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | haskell | 2 | v2 | completed | 0 | true | 0 | 180.093 | 257 | 30/30 | 0 | true | true | true | 198992 | 7797 | 0 | 134784 | 341573 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby | 2 | v1 | completed | 0 | true | 0 | 122.145 | 142 | 11/11 | 0 | true | true | true | 50266 | 5408 | 0 | 62208 | 117882 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby | 2 | v2 | completed | 0 | true | 0 | 217.945 | 259 | 30/30 | 0 | true | true | true | 109923 | 9709 | 0 | 82944 | 202576 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | javascript | 2 | v1 | completed | 0 | true | 0 | 77.384 | 135 | 11/11 | 0 | true | true | true | 30807 | 2539 | 0 | 76672 | 110018 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | javascript | 2 | v2 | completed | 0 | true | 0 | 74.695 | 228 | 30/30 | 0 | true | true | true | 37822 | 2801 | 0 | 54784 | 95407 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 74.898 | 119 | 11/11 | 0 | true | true | true | 35286 | 2747 | 0 | 101248 | 139281 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 163.476 | 248 | 30/30 | 0 | true | true | true | 184048 | 6811 | 0 | 209280 | 400139 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | python/mypy | 2 | v1 | completed | 0 | true | 0 | 68.621 | 114 | 11/11 | 0 | true | true | true | 29180 | 2049 | 0 | 1280 | 32509 | $0.3159 |
| pi-astra | pi | gpt-6.2-astra | high | python/mypy | 2 | v2 | completed | 0 | true | 0 | 66.438 | 216 | 30/30 | 0 | true | true | true | 42207 | 2520 | 0 | 0 | 44727 | $0.4385 |
| codex-luna | codex | gpt-6-luna | high | java | 2 | v1 | completed | 0 | true | 0 | 70.356 | 158 | 11/11 | 0 | true | true | true | 27624 | 3118 | 0 | 65024 | 95766 | unknown |
| codex-luna | codex | gpt-6-luna | high | java | 2 | v2 | completed | 0 | true | 0 | 97.488 | 248 | 30/30 | 0 | true | true | true | 51164 | 4434 | 0 | 75776 | 131374 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 55.622 | 119 | 11/11 | 0 | true | true | true | 23293 | 1769 | 0 | 0 | 25062 | $0.2571 |
| pi-astra | pi | gpt-6.2-astra | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 152.923 | 250 | 30/30 | 0 | true | true | true | 133871 | 4741 | 0 | 10240 | 148852 | $1.2647 |
| codex-sol | codex | gpt-6.2-sol | high | typescript | 2 | v1 | completed | 0 | true | 0 | 130.109 | 2 | 11/11 | 0 | true | true | true | 26320 | 5635 | 0 | 51840 | 83795 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | typescript | 2 | v2 | completed | 0 | true | 0 | 157.007 | 2 | 30/30 | 0 | true | true | true | 97846 | 6924 | 0 | 94592 | 199362 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | lua | 2 | v1 | completed | 0 | true | 0 | 178.661 | 216 | 11/11 | 0 | true | true | true | 51990 | 8194 | 0 | 82944 | 143128 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | lua | 2 | v2 | completed | 0 | true | 0 | 155.95 | 365 | 30/30 | 0 | true | true | true | 68203 | 6935 | 0 | 62208 | 137346 | unknown |
| codex-luna | codex | gpt-6-luna | high | lua | 2 | v1 | completed | 0 | true | 0 | 77.595 | 165 | 11/11 | 0 | true | true | true | 25435 | 3588 | 0 | 50688 | 79711 | unknown |
| codex-luna | codex | gpt-6-luna | high | lua | 2 | v2 | completed | 0 | true | 0 | 96.93 | 305 | 30/30 | 0 | true | true | true | 95810 | 4512 | 0 | 85760 | 186082 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ocaml | 2 | v1 | completed | 0 | true | 0 | 107.819 | 158 | 11/11 | 0 | true | true | true | 67606 | 3521 | 0 | 93312 | 164439 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ocaml | 2 | v2 | completed | 0 | true | 0 | 157.275 | 265 | 30/30 | 0 | true | true | true | 206035 | 4594 | 0 | 252928 | 463557 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | scheme | 2 | v1 | completed | 0 | true | 0 | 107.094 | 168 | 11/11 | 0 | true | true | true | 23501 | 3653 | 0 | 69248 | 96402 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | scheme | 2 | v2 | completed | 0 | true | 0 | 130.098 | 275 | 30/30 | 0 | true | true | true | 101641 | 4686 | 0 | 118016 | 224343 | unknown |
| codex-luna | codex | gpt-6-luna | high | python/mypy | 2 | v1 | completed | 0 | true | 0 | 70.709 | 129 | 11/11 | 0 | true | true | true | 30775 | 2772 | 0 | 60672 | 94219 | unknown |
| codex-luna | codex | gpt-6-luna | high | python/mypy | 2 | v2 | completed | 0 | true | 0 | 101.438 | 244 | 30/30 | 0 | true | true | true | 79005 | 4383 | 0 | 119296 | 202684 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | go | 2 | v1 | completed | 0 | true | 0 | 156.274 | 281 | 11/11 | 0 | true | true | true | 38503 | 7178 | 0 | 62208 | 107889 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | go | 2 | v2 | completed | 0 | true | 0 | 233.565 | 547 | 30/30 | 0 | true | true | true | 130310 | 10729 | 0 | 146304 | 287343 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | lua | 2 | v1 | completed | 0 | true | 0 | 73.247 | 150 | 11/11 | 0 | true | true | true | 18669 | 2639 | 0 | 57856 | 79164 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | lua | 2 | v2 | completed | 0 | true | 0 | 85.401 | 258 | 30/30 | 0 | true | true | true | 70933 | 3094 | 0 | 73856 | 147883 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 98.741 | 146 | 11/11 | 0 | true | true | true | 48908 | 3045 | 0 | 82944 | 134897 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 106.245 | 263 | 30/30 | 0 | true | true | true | 75438 | 3922 | 0 | 117760 | 197120 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | rust | 2 | v1 | completed | 0 | true | 0 | 70.214 | 143 | 11/11 | 0 | true | true | true | 24075 | 2435 | 0 | 0 | 26510 | $0.2900 |
| pi-astra | pi | gpt-6.2-astra | high | rust | 2 | v2 | completed | 0 | true | 0 | 139.834 | 284 | 30/30 | 0 | true | true | true | 70715 | 5112 | 0 | 14080 | 89907 | $0.7758 |
| pi-sol | pi | gpt-6.2-sol | high | scheme | 2 | v1 | completed | 0 | true | 0 | 125.953 | 142 | 11/11 | 0 | true | true | true | 65025 | 5145 | 0 | 1280 | 71450 | $0.1816 |
| pi-sol | pi | gpt-6.2-sol | high | scheme | 2 | v2 | completed | 0 | true | 0 | 156.263 | 244 | 30/30 | 0 | true | true | true | 82948 | 6731 | 0 | 1280 | 90959 | $0.2333 |
| pi-luna | pi | gpt-6-luna | high | python/mypy | 2 | v1 | completed | 0 | true | 0 | 73.697 | 138 | 11/11 | 0 | true | true | true | 42696 | 2443 | 0 | 0 | 45139 | $0.0055 |
| pi-luna | pi | gpt-6-luna | high | python/mypy | 2 | v2 | completed | 0 | true | 0 | 86.904 | 285 | 30/30 | 0 | true | true | true | 48523 | 3863 | 0 | 0 | 52386 | $0.0068 |
| codex-luna | codex | gpt-6-luna | high | haskell | 2 | v1 | completed | 0 | true | 0 | 101.564 | 118 | 11/11 | 0 | true | true | true | 75282 | 4355 | 0 | 115072 | 194709 | unknown |
| codex-luna | codex | gpt-6-luna | high | haskell | 2 | v2 | completed | 0 | true | 0 | 106.484 | 230 | 30/30 | 0 | true | true | true | 110289 | 4716 | 0 | 126976 | 241981 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby | 2 | v1 | completed | 0 | true | 0 | 50.06 | 132 | 11/11 | 0 | true | true | true | 13099 | 2044 | 0 | 33792 | 48935 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby | 2 | v2 | completed | 0 | true | 0 | 93.212 | 264 | 30/30 | 0 | true | true | true | 76815 | 4270 | 0 | 67584 | 148669 | unknown |
| codex-luna | codex | gpt-6-luna | high | javascript | 2 | v1 | completed | 0 | true | 0 | 55.389 | 119 | 11/11 | 0 | true | true | true | 30169 | 2423 | 0 | 47616 | 80208 | unknown |
| codex-luna | codex | gpt-6-luna | high | javascript | 2 | v2 | completed | 0 | true | 0 | 109.78 | 267 | 30/30 | 0 | true | true | true | 75295 | 5140 | 0 | 77312 | 157747 | unknown |
| codex-luna | codex | gpt-6-luna | high | go | 2 | v1 | completed | 0 | true | 0 | 70.305 | 198 | 11/11 | 0 | true | true | true | 26949 | 3074 | 0 | 50688 | 80711 | unknown |
| codex-luna | codex | gpt-6-luna | high | go | 2 | v2 | completed | 0 | true | 0 | 102.434 | 428 | 30/30 | 0 | true | true | true | 91469 | 4810 | 0 | 85760 | 182039 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | java | 2 | v1 | completed | 0 | true | 0 | 97.36 | 162 | 11/11 | 0 | true | true | true | 28603 | 4081 | 0 | 0 | 32684 | $0.0980 |
| pi-sol | pi | gpt-6.2-sol | high | java | 2 | v2 | completed | 0 | true | 0 | 131.476 | 290 | 30/30 | 0 | true | true | true | 95836 | 5403 | 0 | 1024 | 102263 | $0.2458 |
| pi-luna | pi | gpt-6-luna | high | ruby | 2 | v1 | completed | 0 | true | 0 | 42.524 | 88 | 11/11 | 0 | true | true | true | 20089 | 1553 | 0 | 0 | 21642 | $0.0028 |
| pi-luna | pi | gpt-6-luna | high | ruby | 2 | v2 | completed | 0 | true | 0 | 65.674 | 168 | 30/30 | 0 | true | true | true | 49340 | 2532 | 0 | 3328 | 55200 | $0.0062 |
| pi-sol | pi | gpt-6.2-sol | high | perl | 2 | v1 | completed | 0 | true | 0 | 101.878 | 162 | 11/11 | 0 | true | true | true | 34664 | 4579 | 0 | 0 | 39243 | $0.1151 |
| pi-sol | pi | gpt-6.2-sol | high | perl | 2 | v2 | completed | 0 | true | 0 | 160.794 | 294 | 30/30 | 0 | true | true | true | 82679 | 6960 | 0 | 0 | 89639 | $0.2350 |
| pi-luna | pi | gpt-6-luna | high | go | 2 | v1 | completed | 0 | true | 0 | 69.314 | 200 | 11/11 | 0 | true | true | true | 33725 | 2778 | 0 | 0 | 36503 | $0.0048 |
| pi-luna | pi | gpt-6-luna | high | go | 2 | v2 | completed | 0 | true | 0 | 83.046 | 109 | 30/30 | 0 | true | true | true | 45138 | 3558 | 0 | 1152 | 49848 | $0.0063 |
| codex-sol | codex | gpt-6.2-sol | high | c | 2 | v1 | completed | 0 | true | 0 | 291.86 | 445 | 11/11 | 0 | true | true | true | 105172 | 13391 | 0 | 103680 | 222243 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | c | 2 | v2 | completed | 0 | true | 0 | 269.045 | 658 | 30/30 | 0 | true | true | true | 139515 | 12634 | 0 | 93312 | 245461 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | perl | 2 | v1 | completed | 0 | true | 0 | 81.49 | 138 | 11/11 | 0 | true | true | true | 23619 | 2840 | 0 | 51840 | 78299 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | perl | 2 | v2 | completed | 0 | true | 0 | 116.181 | 258 | 30/30 | 0 | true | true | true | 98029 | 4489 | 0 | 82944 | 185462 | unknown |
| pi-luna | pi | gpt-6-luna | high | lua | 2 | v1 | completed | 0 | true | 0 | 59.189 | 114 | 11/11 | 0 | true | true | true | 31834 | 2248 | 0 | 0 | 34082 | $0.0043 |
| pi-luna | pi | gpt-6-luna | high | lua | 2 | v2 | completed | 0 | true | 0 | 72.952 | 170 | 30/30 | 0 | true | true | true | 37067 | 3023 | 0 | 1152 | 41242 | $0.0052 |
| pi-astra | pi | gpt-6.2-astra | high | scheme | 2 | v1 | completed | 0 | true | 0 | 68.176 | 98 | 11/11 | 0 | true | true | true | 35101 | 2307 | 0 | 1280 | 38688 | $0.3736 |
| pi-astra | pi | gpt-6.2-astra | high | scheme | 2 | v2 | completed | 0 | true | 0 | 142.514 | 198 | 30/30 | 0 | true | true | true | 105790 | 4622 | 0 | 18176 | 128588 | $1.0385 |
| pi-luna | pi | gpt-6-luna | high | perl | 2 | v1 | completed | 0 | true | 0 | 55.155 | 129 | 11/11 | 0 | true | true | true | 17117 | 2333 | 0 | 1152 | 20602 | $0.0029 |
| pi-luna | pi | gpt-6-luna | high | perl | 2 | v2 | completed | 0 | true | 0 | 118.12 | 229 | 30/30 | 0 | true | true | true | 93977 | 4208 | 0 | 22784 | 120969 | $0.0117 |
| codex-luna | codex | gpt-6-luna | high | scheme | 2 | v1 | completed | 0 | true | 0 | 118.551 | 129 | 11/11 | 0 | true | true | true | 133661 | 5227 | 0 | 167040 | 305928 | unknown |
| codex-luna | codex | gpt-6-luna | high | scheme | 2 | v2 | completed | 0 | true | 0 | 195.73 | 209 | 30/30 | 0 | true | true | true | 236278 | 8996 | 0 | 321792 | 567066 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | haskell | 2 | v1 | completed | 0 | true | 0 | 84.206 | 141 | 11/11 | 0 | true | true | true | 22900 | 3300 | 0 | 51840 | 78040 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | haskell | 2 | v2 | completed | 0 | true | 0 | 123.486 | 237 | 30/30 | 0 | true | true | true | 100897 | 4334 | 0 | 95744 | 200975 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | rust | 2 | v1 | completed | 0 | true | 0 | 123.102 | 177 | 11/11 | 0 | true | true | true | 48142 | 4933 | 0 | 1024 | 54099 | $0.1457 |
| pi-sol | pi | gpt-6.2-sol | high | rust | 2 | v2 | completed | 0 | true | 0 | 178.541 | 343 | 30/30 | 0 | true | true | true | 206981 | 9564 | 0 | 0 | 216545 | $0.5096 |
| codex-luna | codex | gpt-6-luna | high | perl | 2 | v1 | completed | 0 | true | 0 | 73.983 | 132 | 11/11 | 0 | true | true | true | 44832 | 3390 | 0 | 52096 | 100318 | unknown |
| codex-luna | codex | gpt-6-luna | high | perl | 2 | v2 | completed | 0 | true | 0 | 99.658 | 244 | 30/30 | 0 | true | true | true | 72929 | 4432 | 0 | 128512 | 205873 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby | 2 | v1 | completed | 0 | true | 0 | 54.013 | 94 | 11/11 | 0 | true | true | true | 21396 | 1526 | 0 | 0 | 22922 | $0.2322 |
| pi-astra | pi | gpt-6.2-astra | high | ruby | 2 | v2 | completed | 0 | true | 0 | 86.548 | 175 | 30/30 | 0 | true | true | true | 51735 | 2898 | 0 | 1280 | 55913 | $0.5303 |
| pi-luna | pi | gpt-6-luna | high | scheme | 2 | v1 | completed | 0 | true | 0 | 117.201 | 101 | 11/11 | 0 | true | true | true | 114510 | 4312 | 0 | 40960 | 159782 | $0.0140 |
| pi-luna | pi | gpt-6-luna | high | scheme | 2 | v2 | completed | 0 | true | 0 | 301.132 | 131 | 30/30 | 0 | true | true | true | 382456 | 10243 | 0 | 275712 | 668411 | $0.0461 |
| codex-sol | codex | gpt-6.2-sol | high | java | 2 | v1 | completed | 0 | true | 0 | 223.161 | 276 | 11/11 | 0 | true | true | true | 72985 | 10155 | 0 | 84224 | 167364 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | java | 2 | v2 | completed | 0 | true | 0 | 271.638 | 466 | 30/30 | 0 | true | true | true | 219940 | 12372 | 0 | 136064 | 368376 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | typescript | 2 | v1 | completed | 0 | true | 0 | 70.099 | 117 | 11/11 | 0 | true | true | true | 34324 | 2292 | 0 | 53120 | 89736 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | typescript | 2 | v2 | completed | 0 | true | 0 | 100.006 | 210 | 30/30 | 0 | true | true | true | 53384 | 3440 | 0 | 63488 | 120312 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | c | 2 | v1 | completed | 0 | true | 0 | 207.941 | 351 | 11/11 | 0 | true | true | true | 57194 | 9393 | 0 | 1280 | 67867 | $0.2084 |
| pi-sol | pi | gpt-6.2-sol | high | c | 2 | v2 | completed | 0 | true | 0 | 200.044 | 598 | 30/30 | 0 | true | true | true | 81302 | 9226 | 0 | 0 | 90528 | $0.2549 |
| codex-sol | codex | gpt-6.2-sol | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 194.51 | 172 | 11/11 | 0 | true | true | true | 158450 | 8449 | 0 | 146432 | 313331 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 176.714 | 289 | 30/30 | 0 | true | true | true | 149503 | 7482 | 0 | 123008 | 279993 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python/mypy | 2 | v1 | completed | 0 | true | 0 | 176.518 | 145 | 11/11 | 0 | true | true | true | 88482 | 7686 | 0 | 104960 | 201128 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python/mypy | 2 | v2 | completed | 0 | true | 0 | 199.143 | 277 | 30/30 | 0 | true | true | true | 203853 | 8789 | 0 | 139392 | 352034 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | java | 2 | v1 | completed | 0 | true | 0 | 87.985 | 208 | 11/11 | 0 | true | true | true | 22226 | 3467 | 0 | 51840 | 77533 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | java | 2 | v2 | completed | 1 | true | 0 | 114.837 | 331 | 30/30 | 0 | true | true | true | 144524 | 4116 | 0 | 93312 | 241952 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 112.764 | 151 | 11/11 | 0 | true | true | true | 77468 | 4109 | 0 | 0 | 81577 | $0.1960 |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 111.615 | 295 | 30/30 | 0 | true | true | true | 87344 | 4428 | 0 | 0 | 91772 | $0.2190 |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 2 | v1 | completed | 0 | true | 0 | 95.217 | 2 | 11/11 | 0 | true | true | true | 37515 | 3858 | 0 | 0 | 41373 | $0.1136 |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 2 | v2 | completed | 0 | true | 0 | 137.627 | 2 | 30/30 | 0 | true | true | true | 69242 | 5222 | 0 | 0 | 74464 | $0.1907 |
| codex-astra | codex | gpt-6.2-astra | high | go | 2 | v1 | completed | 0 | true | 0 | 94.33 | 278 | 11/11 | 0 | true | true | true | 36253 | 3675 | 0 | 73856 | 113784 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | go | 2 | v2 | completed | 0 | true | 0 | 130.09 | 510 | 30/30 | 0 | true | true | true | 136455 | 5023 | 0 | 103680 | 245158 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | lua | 2 | v1 | completed | 0 | true | 0 | 73.86 | 134 | 11/11 | 0 | true | true | true | 30753 | 3210 | 0 | 0 | 33963 | $0.0936 |
| pi-sol | pi | gpt-6.2-sol | high | lua | 2 | v2 | completed | 0 | true | 0 | 109.26 | 254 | 30/30 | 0 | true | true | true | 59777 | 4620 | 0 | 0 | 64397 | $0.1658 |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 80.992 | 117 | 11/11 | 0 | true | true | true | 53668 | 2532 | 0 | 5248 | 61448 | $0.0067 |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 91.59 | 237 | 30/30 | 0 | true | true | true | 89293 | 3677 | 0 | 2688 | 95658 | $0.0108 |
| pi-luna | pi | gpt-6-luna | high | python | 2 | v1 | completed | 0 | true | 0 | 45.659 | 123 | 11/11 | 0 | true | true | true | 17743 | 1896 | 0 | 0 | 19639 | $0.0027 |
| pi-luna | pi | gpt-6-luna | high | python | 2 | v2 | completed | 0 | true | 0 | 77.168 | 220 | 30/30 | 0 | true | true | true | 46724 | 3148 | 0 | 0 | 49872 | $0.0062 |
| pi-luna | pi | gpt-6-luna | high | java | 2 | v1 | completed | 0 | true | 0 | 69.757 | 135 | 11/11 | 0 | true | true | true | 37321 | 2651 | 0 | 0 | 39972 | $0.0051 |
| pi-luna | pi | gpt-6-luna | high | java | 2 | v2 | completed | 0 | true | 0 | 80.506 | 143 | 30/30 | 0 | true | true | true | 48171 | 3139 | 0 | 1152 | 52462 | $0.0064 |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 2 | v1 | completed | 0 | true | 0 | 55.937 | 113 | 11/11 | 0 | true | true | true | 29105 | 1869 | 0 | 0 | 30974 | $0.3076 |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 2 | v2 | completed | 0 | true | 0 | 107.047 | 209 | 30/30 | 0 | true | true | true | 106483 | 3602 | 0 | 0 | 110085 | $0.9959 |
| codex-sol | codex | gpt-6.2-sol | high | java | 3 | v1 | completed | 0 | true | 0 | 205.614 | 255 | 11/11 | 0 | true | true | true | 73448 | 9424 | 0 | 82944 | 165816 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | java | 3 | v2 | completed | 1 | true | 0 | 229.171 | 444 | 30/30 | 0 | true | true | true | 161029 | 10461 | 0 | 103680 | 275170 | unknown |
| codex-luna | codex | gpt-6-luna | high | java | 3 | v1 | completed | 0 | true | 0 | 76.255 | 158 | 11/11 | 0 | true | true | true | 43148 | 3354 | 0 | 35328 | 81830 | unknown |
| codex-luna | codex | gpt-6-luna | high | java | 3 | v2 | completed | 0 | true | 0 | 113.225 | 272 | 30/30 | 0 | true | true | true | 99515 | 5080 | 0 | 92544 | 197139 | unknown |
| pi-luna | pi | gpt-6-luna | high | rust | 3 | v1 | completed | 0 | true | 0 | 65.99 | 113 | 11/11 | 0 | true | true | true | 36696 | 2347 | 0 | 0 | 39043 | $0.0048 |
| pi-luna | pi | gpt-6-luna | high | rust | 3 | v2 | completed | 0 | true | 0 | 78.108 | 181 | 30/30 | 0 | true | true | true | 47702 | 3376 | 0 | 2560 | 53638 | $0.0065 |
| codex-sol | codex | gpt-6.2-sol | high | go | 3 | v1 | completed | 0 | true | 0 | 177.488 | 287 | 11/11 | 0 | true | true | true | 55644 | 7891 | 0 | 82944 | 146479 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | go | 3 | v2 | completed | 1 | true | 0 | 151.177 | 467 | 30/30 | 0 | true | true | true | 100004 | 6598 | 0 | 95872 | 202474 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | go | 3 | v1 | completed | 0 | true | 0 | 117.352 | 225 | 11/11 | 0 | true | true | true | 39541 | 5238 | 0 | 0 | 44779 | $0.1315 |
| pi-sol | pi | gpt-6.2-sol | high | go | 3 | v2 | completed | 1 | true | 0 | 197.707 | 396 | 30/30 | 0 | true | true | true | 231307 | 10889 | 0 | 20736 | 262932 | $0.5736 |
| pi-sol | pi | gpt-6.2-sol | high | ruby | 3 | v1 | completed | 0 | true | 0 | 76.284 | 102 | 11/11 | 0 | true | true | true | 19437 | 3019 | 0 | 5632 | 28088 | $0.0696 |
| pi-sol | pi | gpt-6.2-sol | high | ruby | 3 | v2 | completed | 1 | true | 0 | 101.359 | 189 | 30/30 | 0 | true | true | true | 44506 | 4265 | 0 | 0 | 48771 | $0.1317 |
| codex-sol | codex | gpt-6.2-sol | high | javascript | 3 | v1 | completed | 1 | true | 0 | 184.199 | 171 | 11/11 | 0 | true | true | true | 56074 | 7471 | 0 | 84224 | 147769 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | javascript | 3 | v2 | completed | 0 | true | 0 | 182.38 | 301 | 30/30 | 0 | true | true | true | 121931 | 8160 | 0 | 93312 | 223403 | unknown |
| pi-luna | pi | gpt-6-luna | high | haskell | 3 | v1 | completed | 0 | true | 0 | 74.846 | 109 | 11/11 | 0 | true | true | true | 37428 | 2653 | 0 | 4992 | 45073 | $0.0051 |
| pi-luna | pi | gpt-6-luna | high | haskell | 3 | v2 | completed | 0 | true | 0 | 101.902 | 181 | 30/30 | 0 | true | true | true | 77954 | 3861 | 0 | 24832 | 106647 | $0.0100 |
| pi-astra | pi | gpt-6.2-astra | high | rust | 3 | v1 | completed | 0 | true | 0 | 96.119 | 165 | 11/11 | 0 | true | true | true | 28955 | 3063 | 0 | 3072 | 35090 | $0.3554 |
| pi-astra | pi | gpt-6.2-astra | high | rust | 3 | v2 | completed | 0 | true | 0 | 91.072 | 290 | 30/30 | 0 | true | true | true | 63461 | 3261 | 0 | 0 | 66722 | $0.6381 |
| codex-sol | codex | gpt-6.2-sol | high | lua | 3 | v1 | completed | 0 | true | 0 | 139.585 | 203 | 11/11 | 0 | true | true | true | 40244 | 6353 | 0 | 72576 | 119173 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | lua | 3 | v2 | completed | 0 | true | 0 | 165.609 | 364 | 30/30 | 0 | true | true | true | 90200 | 7547 | 0 | 82944 | 180691 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | c | 3 | v1 | completed | 0 | true | 0 | 279.686 | 476 | 11/11 | 0 | true | true | true | 82941 | 13251 | 0 | 82944 | 179136 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | c | 3 | v2 | completed | 0 | true | 0 | 312.442 | 782 | 30/30 | 0 | true | true | true | 200236 | 14653 | 0 | 115328 | 330217 | unknown |
| pi-luna | pi | gpt-6-luna | high | python/mypy | 3 | v1 | completed | 0 | true | 0 | 59.87 | 134 | 11/11 | 0 | true | true | true | 36403 | 2293 | 0 | 0 | 38696 | $0.0048 |
| pi-luna | pi | gpt-6-luna | high | python/mypy | 3 | v2 | completed | 0 | true | 0 | 75.938 | 235 | 30/30 | 0 | true | true | true | 41470 | 3347 | 0 | 1408 | 46225 | $0.0058 |
| pi-sol | pi | gpt-6.2-sol | high | c | 3 | v1 | completed | 0 | true | 0 | 148.238 | 356 | 11/11 | 0 | true | true | true | 41701 | 6884 | 0 | 0 | 48585 | $0.1522 |
| pi-sol | pi | gpt-6.2-sol | high | c | 3 | v2 | completed | 0 | true | 0 | 373.414 | 649 | 30/30 | 0 | true | true | true | 408937 | 15219 | 0 | 1024 | 425180 | $0.9702 |
| codex-astra | codex | gpt-6.2-astra | high | python/mypy | 3 | v1 | completed | 0 | true | 0 | 75.223 | 143 | 11/11 | 0 | true | true | true | 32325 | 2638 | 0 | 73984 | 108947 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python/mypy | 3 | v2 | completed | 0 | true | 0 | 108.81 | 266 | 30/30 | 0 | true | true | true | 105868 | 3699 | 0 | 94592 | 204159 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | python | 3 | v1 | completed | 0 | true | 0 | 43.553 | 97 | 11/11 | 0 | true | true | true | 17320 | 1434 | 0 | 0 | 18754 | $0.1959 |
| pi-astra | pi | gpt-6.2-astra | high | python | 3 | v2 | completed | 0 | true | 0 | 82.052 | 176 | 30/30 | 0 | true | true | true | 42060 | 3207 | 0 | 1664 | 46931 | $0.4654 |
| codex-luna | codex | gpt-6-luna | high | rust | 3 | v1 | completed | 0 | true | 0 | 70.729 | 109 | 11/11 | 0 | true | true | true | 46999 | 2950 | 0 | 30336 | 80285 | unknown |
| codex-luna | codex | gpt-6-luna | high | rust | 3 | v2 | completed | 0 | true | 0 | 91.353 | 219 | 30/30 | 0 | true | true | true | 50479 | 4175 | 0 | 60416 | 115070 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | scheme | 3 | v1 | completed | 0 | true | 0 | 210.998 | 192 | 11/11 | 0 | true | true | true | 93154 | 9696 | 0 | 104960 | 207810 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | scheme | 3 | v2 | completed | 0 | true | 0 | 223.635 | 325 | 30/30 | 0 | true | true | true | 168752 | 9583 | 0 | 115328 | 293663 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | typescript | 3 | v1 | completed | 0 | true | 0 | 168.025 | 155 | 11/11 | 0 | true | true | true | 55339 | 7437 | 0 | 84224 | 147000 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | typescript | 3 | v2 | completed | 0 | true | 0 | 173.822 | 273 | 30/30 | 0 | true | true | true | 123656 | 7593 | 0 | 103680 | 234929 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | perl | 3 | v1 | completed | 0 | true | 0 | 155.938 | 165 | 11/11 | 0 | true | true | true | 46412 | 7150 | 0 | 72576 | 126138 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | perl | 3 | v2 | completed | 0 | true | 0 | 153.666 | 268 | 30/30 | 0 | true | true | true | 68731 | 6999 | 0 | 62208 | 137938 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby/steep | 3 | v1 | completed | 0 | true | 0 | 125.795 | 123 | 11/11 | 0 | true | true | true | 67459 | 3295 | 0 | 13056 | 83810 | $0.6767 |
| pi-astra | pi | gpt-6.2-astra | high | ruby/steep | 3 | v2 | completed | 0 | true | 0 | 237.875 | 232 | 30/30 | 0 | true | true | true | 179824 | 7234 | 0 | 31360 | 218418 | $1.7405 |
| codex-sol | codex | gpt-6.2-sol | high | python/mypy | 3 | v1 | completed | 0 | true | 0 | 148.244 | 146 | 11/11 | 0 | true | true | true | 113879 | 6305 | 0 | 136064 | 256248 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python/mypy | 3 | v2 | completed | 0 | true | 0 | 183.087 | 257 | 30/30 | 0 | true | true | true | 168444 | 7981 | 0 | 126976 | 303401 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | python/mypy | 3 | v1 | completed | 0 | true | 0 | 69.593 | 107 | 11/11 | 0 | true | true | true | 32426 | 2155 | 0 | 5376 | 39957 | $0.3478 |
| pi-astra | pi | gpt-6.2-astra | high | python/mypy | 3 | v2 | completed | 0 | true | 0 | 122.906 | 208 | 30/30 | 0 | true | true | true | 102582 | 4193 | 0 | 14080 | 120855 | $0.9940 |
| pi-luna | pi | gpt-6-luna | high | perl | 3 | v1 | completed | 0 | true | 0 | 55.821 | 112 | 11/11 | 0 | true | true | true | 18049 | 2107 | 0 | 0 | 20156 | $0.0029 |
| pi-luna | pi | gpt-6-luna | high | perl | 3 | v2 | completed | 0 | true | 0 | 99.844 | 189 | 30/30 | 0 | true | true | true | 59832 | 3747 | 0 | 0 | 63579 | $0.0079 |
| pi-astra | pi | gpt-6.2-astra | high | javascript | 3 | v1 | completed | 0 | true | 0 | 45.415 | 97 | 11/11 | 0 | true | true | true | 19294 | 1548 | 0 | 0 | 20842 | $0.2163 |
| pi-astra | pi | gpt-6.2-astra | high | javascript | 3 | v2 | completed | 0 | true | 0 | 149.757 | 191 | 30/30 | 0 | true | true | true | 108016 | 5072 | 0 | 23680 | 136768 | $1.0765 |
| pi-sol | pi | gpt-6.2-sol | high | javascript | 3 | v1 | completed | 0 | true | 0 | 83.025 | 112 | 11/11 | 0 | true | true | true | 23528 | 3174 | 0 | 6912 | 33614 | $0.0795 |
| pi-sol | pi | gpt-6.2-sol | high | javascript | 3 | v2 | completed | 0 | true | 0 | 92.575 | 214 | 30/30 | 0 | true | true | true | 46390 | 4109 | 0 | 0 | 50499 | $0.1339 |
| pi-sol | pi | gpt-6.2-sol | high | perl | 3 | v1 | completed | 0 | true | 0 | 87.777 | 143 | 11/11 | 0 | true | true | true | 33153 | 3795 | 0 | 0 | 36948 | $0.1043 |
| pi-sol | pi | gpt-6.2-sol | high | perl | 3 | v2 | completed | 0 | true | 0 | 125.776 | 263 | 30/30 | 0 | true | true | true | 72001 | 4927 | 0 | 9472 | 86400 | $0.1942 |
| pi-sol | pi | gpt-6.2-sol | high | python | 3 | v1 | completed | 0 | true | 0 | 71.202 | 102 | 11/11 | 0 | true | true | true | 24369 | 3129 | 0 | 1024 | 28522 | $0.0801 |
| pi-sol | pi | gpt-6.2-sol | high | python | 3 | v2 | completed | 0 | true | 0 | 114.704 | 203 | 30/30 | 0 | true | true | true | 57583 | 4963 | 0 | 0 | 62546 | $0.1648 |
| pi-astra | pi | gpt-6.2-astra | high | perl | 3 | v1 | completed | 0 | true | 0 | 56.459 | 124 | 11/11 | 0 | true | true | true | 12840 | 2071 | 0 | 5504 | 20415 | $0.1878 |
| pi-astra | pi | gpt-6.2-astra | high | perl | 3 | v2 | completed | 0 | true | 0 | 86.368 | 239 | 30/30 | 0 | true | true | true | 61318 | 3231 | 0 | 0 | 64549 | $0.6198 |
| codex-astra | codex | gpt-6.2-astra | high | python | 3 | v1 | completed | 0 | true | 0 | 60.991 | 128 | 11/11 | 0 | true | true | true | 19198 | 2260 | 0 | 51840 | 73298 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python | 3 | v2 | completed | 0 | true | 0 | 76.068 | 222 | 30/30 | 0 | true | true | true | 53431 | 2761 | 0 | 62208 | 118400 | unknown |
| codex-luna | codex | gpt-6-luna | high | typescript | 3 | v1 | completed | 0 | true | 0 | 96.463 | 107 | 11/11 | 0 | true | true | true | 77894 | 3467 | 0 | 47232 | 128593 | unknown |
| codex-luna | codex | gpt-6-luna | high | typescript | 3 | v2 | completed | 0 | true | 0 | 114.916 | 223 | 30/30 | 0 | true | true | true | 43282 | 4260 | 0 | 67456 | 114998 | unknown |
| pi-luna | pi | gpt-6-luna | high | javascript | 3 | v1 | completed | 0 | true | 0 | 56.459 | 84 | 11/11 | 0 | true | true | true | 18448 | 1902 | 0 | 1152 | 21502 | $0.0028 |
| pi-luna | pi | gpt-6-luna | high | javascript | 3 | v2 | completed | 1 | true | 0 | 62.917 | 160 | 30/30 | 0 | true | true | true | 39264 | 2633 | 0 | 0 | 41897 | $0.0052 |
| codex-luna | codex | gpt-6-luna | high | ocaml | 3 | v1 | completed | 0 | true | 0 | 81.389 | 122 | 11/11 | 0 | true | true | true | 58875 | 2879 | 0 | 47232 | 108986 | unknown |
| codex-luna | codex | gpt-6-luna | high | ocaml | 3 | v2 | completed | 0 | true | 0 | 181.278 | 250 | 30/30 | 0 | true | true | true | 152043 | 7103 | 0 | 166272 | 325418 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | c | 3 | v1 | completed | 0 | true | 0 | 111.864 | 363 | 11/11 | 0 | true | true | true | 22746 | 4844 | 0 | 41472 | 69062 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | c | 3 | v2 | completed | 0 | true | 0 | 182.762 | 605 | 30/30 | 0 | true | true | true | 190534 | 6860 | 0 | 114048 | 311442 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby/steep | 3 | v1 | completed | 0 | true | 0 | 84.746 | 146 | 11/11 | 0 | true | true | true | 33412 | 2951 | 0 | 81664 | 118027 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby/steep | 3 | v2 | completed | 0 | true | 0 | 179.032 | 272 | 30/30 | 0 | true | true | true | 150244 | 6175 | 0 | 152960 | 309379 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | c | 3 | v1 | completed | 0 | true | 0 | 96.7 | 243 | 11/11 | 0 | true | true | true | 36132 | 3957 | 0 | 0 | 40089 | $0.4473 |
| pi-astra | pi | gpt-6.2-astra | high | c | 3 | v2 | completed | 0 | true | 0 | 121.626 | 396 | 30/30 | 0 | true | true | true | 67087 | 5001 | 0 | 0 | 72088 | $0.7367 |
| pi-luna | pi | gpt-6-luna | high | ocaml | 3 | v1 | completed | 0 | true | 0 | 58.063 | 94 | 11/11 | 0 | true | true | true | 24656 | 2035 | 0 | 0 | 26691 | $0.0035 |
| pi-luna | pi | gpt-6-luna | high | ocaml | 3 | v2 | completed | 0 | true | 0 | 187.872 | 128 | 30/30 | 0 | true | true | true | 226860 | 6270 | 0 | 120064 | 353194 | $0.0270 |
| codex-astra | codex | gpt-6.2-astra | high | haskell | 3 | v1 | completed | 0 | true | 0 | 100.27 | 152 | 11/11 | 0 | true | true | true | 36173 | 3692 | 0 | 80512 | 120377 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | haskell | 3 | v2 | completed | 0 | true | 0 | 122.987 | 248 | 30/30 | 0 | true | true | true | 95867 | 4320 | 0 | 72576 | 172763 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | lua | 3 | v1 | completed | 0 | true | 0 | 97.519 | 158 | 11/11 | 0 | true | true | true | 28915 | 4296 | 0 | 0 | 33211 | $0.1008 |
| pi-sol | pi | gpt-6.2-sol | high | lua | 3 | v2 | completed | 0 | true | 0 | 120.856 | 257 | 30/30 | 0 | true | true | true | 62943 | 5240 | 0 | 0 | 68183 | $0.1783 |
| pi-luna | pi | gpt-6-luna | high | go | 3 | v1 | completed | 0 | true | 0 | 57.822 | 195 | 11/11 | 0 | true | true | true | 31071 | 2478 | 0 | 0 | 33549 | $0.0043 |
| pi-luna | pi | gpt-6-luna | high | go | 3 | v2 | completed | 0 | true | 0 | 78.779 | 159 | 30/30 | 0 | true | true | true | 45480 | 3682 | 0 | 2560 | 51722 | $0.0064 |
| pi-sol | pi | gpt-6.2-sol | high | ocaml | 3 | v1 | completed | 0 | true | 0 | 109.725 | 140 | 11/11 | 0 | true | true | true | 50147 | 4569 | 0 | 0 | 54716 | $0.1460 |
| pi-sol | pi | gpt-6.2-sol | high | ocaml | 3 | v2 | completed | 0 | true | 0 | 120.189 | 242 | 30/30 | 0 | true | true | true | 73609 | 4679 | 0 | 0 | 78288 | $0.1940 |
| codex-astra | codex | gpt-6.2-astra | high | java | 3 | v1 | completed | 0 | true | 0 | 87.834 | 194 | 11/11 | 0 | true | true | true | 24764 | 3195 | 0 | 51840 | 79799 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | java | 3 | v2 | completed | 0 | true | 0 | 133.468 | 334 | 30/30 | 0 | true | true | true | 108373 | 4784 | 0 | 142976 | 256133 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 3 | v1 | completed | 0 | true | 0 | 92.067 | 136 | 11/11 | 0 | true | true | true | 26370 | 3685 | 0 | 6400 | 36455 | $0.0902 |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 3 | v2 | completed | 0 | true | 0 | 197.019 | 300 | 30/30 | 0 | true | true | true | 92323 | 8459 | 0 | 0 | 100782 | $0.2692 |
| pi-sol | pi | gpt-6.2-sol | high | haskell | 3 | v1 | completed | 0 | true | 0 | 119.371 | 136 | 11/11 | 0 | true | true | true | 48150 | 5021 | 0 | 0 | 53171 | $0.1465 |
| pi-sol | pi | gpt-6.2-sol | high | haskell | 3 | v2 | completed | 0 | true | 0 | 126.12 | 230 | 30/30 | 0 | true | true | true | 62690 | 5499 | 0 | 0 | 68189 | $0.1804 |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 3 | v1 | completed | 0 | true | 0 | 67.798 | 112 | 11/11 | 0 | true | true | true | 38319 | 2437 | 0 | 9728 | 50484 | $0.4079 |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 3 | v2 | completed | 0 | true | 0 | 103.9 | 209 | 30/30 | 0 | true | true | true | 66731 | 3670 | 0 | 10112 | 80513 | $0.6847 |
| codex-luna | codex | gpt-6-luna | high | ruby/steep | 3 | v1 | completed | 0 | true | 0 | 88.953 | 131 | 11/11 | 0 | true | true | true | 88630 | 3489 | 0 | 85888 | 178007 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby/steep | 3 | v2 | completed | 0 | true | 0 | 130.114 | 279 | 30/30 | 0 | true | true | true | 155505 | 5190 | 0 | 123776 | 284471 | unknown |
| pi-luna | pi | gpt-6-luna | high | lua | 3 | v1 | completed | 0 | true | 0 | 71.1 | 107 | 11/11 | 0 | true | true | true | 26736 | 2620 | 0 | 0 | 29356 | $0.0040 |
| pi-luna | pi | gpt-6-luna | high | lua | 3 | v2 | completed | 0 | true | 0 | 78.553 | 190 | 30/30 | 0 | true | true | true | 41072 | 3225 | 0 | 0 | 44297 | $0.0057 |
| pi-luna | pi | gpt-6-luna | high | c | 3 | v1 | completed | 0 | true | 0 | 67.586 | 99 | 11/11 | 0 | true | true | true | 27321 | 2730 | 0 | 6144 | 36195 | $0.0042 |
| pi-luna | pi | gpt-6-luna | high | c | 3 | v2 | completed | 0 | true | 0 | 191.786 | 37 | 30/30 | 0 | true | true | true | 126639 | 8915 | 0 | 28928 | 164482 | $0.0174 |
| pi-astra | pi | gpt-6.2-astra | high | java | 3 | v1 | completed | 0 | true | 0 | 86.65 | 167 | 11/11 | 0 | true | true | true | 34034 | 3086 | 0 | 6016 | 43136 | $0.3981 |
| pi-astra | pi | gpt-6.2-astra | high | java | 3 | v2 | completed | 0 | true | 0 | 101.759 | 272 | 30/30 | 0 | true | true | true | 67311 | 3446 | 0 | 3968 | 74725 | $0.6779 |
| codex-sol | codex | gpt-6.2-sol | high | haskell | 3 | v1 | completed | 0 | true | 0 | 251.07 | 157 | 11/11 | 0 | true | true | true | 107161 | 11471 | 0 | 103680 | 222312 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | haskell | 3 | v2 | completed | 0 | true | 0 | 164.634 | 266 | 30/30 | 0 | true | true | true | 110958 | 7288 | 0 | 93312 | 211558 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | rust | 3 | v1 | completed | 0 | true | 0 | 102.053 | 198 | 11/11 | 0 | true | true | true | 37748 | 3771 | 0 | 51840 | 93359 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | rust | 3 | v2 | completed | 0 | true | 0 | 184.867 | 369 | 30/30 | 0 | true | true | true | 108240 | 7030 | 0 | 99584 | 214854 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | go | 3 | v1 | completed | 0 | true | 0 | 65.497 | 196 | 11/11 | 0 | true | true | true | 24890 | 2470 | 0 | 0 | 27360 | $0.2979 |
| pi-astra | pi | gpt-6.2-astra | high | go | 3 | v2 | completed | 0 | true | 0 | 125.681 | 404 | 30/30 | 0 | true | true | true | 99776 | 4572 | 0 | 1152 | 105500 | $0.9815 |
| codex-sol | codex | gpt-6.2-sol | high | rust | 3 | v1 | completed | 0 | true | 0 | 212.959 | 239 | 11/11 | 0 | true | true | true | 91631 | 9738 | 0 | 103680 | 205049 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | rust | 3 | v2 | completed | 0 | true | 0 | 212.744 | 407 | 30/30 | 0 | true | true | true | 116649 | 9736 | 0 | 112640 | 239025 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | scheme | 3 | v1 | completed | 0 | true | 0 | 71.244 | 93 | 11/11 | 0 | true | true | true | 23055 | 2256 | 0 | 0 | 25311 | $0.2747 |
| pi-astra | pi | gpt-6.2-astra | high | scheme | 3 | v2 | completed | 0 | true | 0 | 98.303 | 183 | 30/30 | 0 | true | true | true | 92742 | 3213 | 0 | 9216 | 105171 | $0.8741 |
| pi-sol | pi | gpt-6.2-sol | high | java | 3 | v1 | completed | 0 | true | 0 | 114.189 | 195 | 11/11 | 0 | true | true | true | 46377 | 4992 | 0 | 0 | 51369 | $0.1427 |
| pi-sol | pi | gpt-6.2-sol | high | java | 3 | v2 | completed | 0 | true | 0 | 215.109 | 363 | 30/30 | 0 | true | true | true | 292523 | 11336 | 0 | 13056 | 316915 | $0.6997 |
| pi-astra | pi | gpt-6.2-astra | high | ocaml | 3 | v1 | completed | 0 | true | 0 | 77.857 | 116 | 11/11 | 0 | true | true | true | 44711 | 2379 | 0 | 0 | 47090 | $0.4528 |
| pi-astra | pi | gpt-6.2-astra | high | ocaml | 3 | v2 | completed | 0 | true | 0 | 110.276 | 218 | 30/30 | 0 | true | true | true | 70964 | 3863 | 0 | 1152 | 75979 | $0.7227 |
| pi-sol | pi | gpt-6.2-sol | high | python/mypy | 3 | v1 | completed | 0 | true | 0 | 89.718 | 120 | 11/11 | 0 | true | true | true | 45933 | 3564 | 0 | 0 | 49497 | $0.1275 |
| pi-sol | pi | gpt-6.2-sol | high | python/mypy | 3 | v2 | completed | 0 | true | 0 | 204.166 | 249 | 30/30 | 0 | true | true | true | 179080 | 9591 | 0 | 12800 | 201471 | $0.4554 |
| pi-luna | pi | gpt-6-luna | high | scheme | 3 | v1 | completed | 0 | true | 0 | 129.926 | 138 | 11/11 | 0 | true | true | true | 160567 | 4081 | 0 | 68736 | 233384 | $0.0188 |
| pi-luna | pi | gpt-6-luna | high | scheme | 3 | v2 | completed | 0 | true | 0 | 265.032 | 75 | 0/0 | 0 | false | false | true | 503814 | 7456 | 0 | 340992 | 852262 | $0.0575 |
| codex-luna | codex | gpt-6-luna | high | perl | 3 | v1 | completed | 0 | true | 0 | 70.102 | 146 | 11/11 | 0 | true | true | true | 18985 | 3044 | 0 | 43648 | 65677 | unknown |
| codex-luna | codex | gpt-6-luna | high | perl | 3 | v2 | completed | 0 | true | 0 | 111.829 | 219 | 30/30 | 0 | true | true | true | 128737 | 4925 | 0 | 84480 | 218142 | unknown |
| pi-luna | pi | gpt-6-luna | high | ruby | 3 | v1 | completed | 0 | true | 0 | 47.467 | 127 | 11/11 | 0 | true | true | true | 17191 | 1816 | 0 | 0 | 19007 | $0.0026 |
| pi-luna | pi | gpt-6-luna | high | ruby | 3 | v2 | completed | 0 | true | 0 | 72.884 | 193 | 30/30 | 0 | true | true | true | 45313 | 2997 | 0 | 0 | 48310 | $0.0060 |
| pi-luna | pi | gpt-6-luna | high | typescript | 3 | v1 | completed | 0 | true | 0 | 68.941 | 114 | 11/11 | 0 | true | true | true | 37961 | 2317 | 0 | 14592 | 54870 | $0.0051 |
| pi-luna | pi | gpt-6-luna | high | typescript | 3 | v2 | completed | 0 | true | 0 | 94.194 | 193 | 30/30 | 0 | true | true | true | 46094 | 3253 | 0 | 0 | 49347 | $0.0062 |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 3 | v1 | completed | 0 | true | 0 | 93.142 | 174 | 11/11 | 0 | true | true | true | 45404 | 2623 | 0 | 16000 | 64027 | $0.0060 |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 3 | v2 | completed | 0 | true | 0 | 133.134 | 265 | 30/30 | 0 | true | true | true | 142587 | 4409 | 0 | 2688 | 149684 | $0.0165 |
| codex-astra | codex | gpt-6.2-astra | high | lua | 3 | v1 | completed | 0 | true | 0 | 97.71 | 163 | 11/11 | 0 | true | true | true | 28182 | 3427 | 0 | 62208 | 93817 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | lua | 3 | v2 | completed | 0 | true | 0 | 133.763 | 271 | 30/30 | 0 | true | true | true | 111911 | 5013 | 0 | 121344 | 238268 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 3 | v1 | completed | 0 | true | 0 | 110.295 | 145 | 11/11 | 0 | true | true | true | 82240 | 4223 | 0 | 0 | 86463 | $0.2067 |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 3 | v2 | completed | 0 | true | 0 | 134.459 | 295 | 30/30 | 0 | true | true | true | 77883 | 5639 | 0 | 0 | 83522 | $0.2122 |
| codex-sol | codex | gpt-6.2-sol | high | python | 3 | v1 | completed | 0 | true | 0 | 137.299 | 140 | 11/11 | 0 | true | true | true | 37160 | 6180 | 0 | 62208 | 105548 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python | 3 | v2 | completed | 0 | true | 0 | 201.497 | 252 | 30/30 | 0 | true | true | true | 94346 | 9035 | 0 | 104064 | 207445 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | javascript | 3 | v1 | completed | 0 | true | 0 | 79.481 | 132 | 11/11 | 0 | true | true | true | 28949 | 2594 | 0 | 62208 | 93751 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | javascript | 3 | v2 | completed | 0 | true | 0 | 113.566 | 252 | 30/30 | 0 | true | true | true | 38598 | 4429 | 0 | 54144 | 97171 | unknown |
| codex-luna | codex | gpt-6-luna | high | haskell | 3 | v1 | completed | 0 | true | 0 | 93.409 | 131 | 11/11 | 0 | true | true | true | 69153 | 4284 | 0 | 72832 | 146269 | unknown |
| codex-luna | codex | gpt-6-luna | high | haskell | 3 | v2 | completed | 0 | true | 0 | 83.339 | 244 | 30/30 | 0 | true | true | true | 211890 | 3584 | 0 | 129408 | 344882 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby | 3 | v1 | completed | 0 | true | 0 | 51.144 | 107 | 11/11 | 0 | true | true | true | 35128 | 1998 | 0 | 67584 | 104710 | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby | 3 | v2 | completed | 0 | true | 0 | 77.188 | 203 | 30/30 | 0 | true | true | true | 71599 | 3473 | 0 | 40064 | 115136 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | scheme | 3 | v1 | completed | 0 | true | 0 | 109.182 | 149 | 11/11 | 0 | true | true | true | 50495 | 3860 | 0 | 93312 | 147667 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | scheme | 3 | v2 | completed | 0 | true | 0 | 115.261 | 240 | 30/30 | 0 | true | true | true | 82020 | 4084 | 0 | 108416 | 194520 | unknown |
| codex-luna | codex | gpt-6-luna | high | lua | 3 | v1 | completed | 0 | true | 0 | 70.116 | 153 | 11/11 | 0 | true | true | true | 25130 | 3041 | 0 | 50688 | 78859 | unknown |
| codex-luna | codex | gpt-6-luna | high | lua | 3 | v2 | completed | 0 | true | 0 | 100.287 | 229 | 30/30 | 0 | true | true | true | 67592 | 4769 | 0 | 60672 | 133033 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ocaml | 3 | v1 | completed | 0 | true | 0 | 88.843 | 131 | 11/11 | 0 | true | true | true | 39107 | 3215 | 0 | 72576 | 114898 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ocaml | 3 | v2 | completed | 0 | true | 0 | 102.156 | 229 | 30/30 | 0 | true | true | true | 101070 | 3818 | 0 | 94464 | 199352 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | typescript | 3 | v1 | completed | 0 | true | 0 | 59.167 | 2 | 11/11 | 0 | true | true | true | 21432 | 1685 | 0 | 0 | 23117 | $0.2389 |
| pi-astra | pi | gpt-6.2-astra | high | typescript | 3 | v2 | completed | 0 | true | 0 | 86.228 | 2 | 30/30 | 0 | true | true | true | 52196 | 3159 | 0 | 0 | 55355 | $0.5439 |
| pi-sol | pi | gpt-6.2-sol | high | scheme | 3 | v1 | completed | 0 | true | 0 | 168.206 | 130 | 11/11 | 0 | true | true | true | 84841 | 6827 | 0 | 0 | 91668 | $0.2380 |
| pi-sol | pi | gpt-6.2-sol | high | scheme | 3 | v2 | completed | 0 | true | 0 | 166.803 | 261 | 30/30 | 0 | true | true | true | 136126 | 6668 | 0 | 0 | 142794 | $0.3389 |
| codex-luna | codex | gpt-6-luna | high | scheme | 3 | v1 | completed | 0 | true | 0 | 72.611 | 114 | 11/11 | 0 | true | true | true | 43851 | 3206 | 0 | 77440 | 124497 | unknown |
| codex-luna | codex | gpt-6-luna | high | scheme | 3 | v2 | completed | 0 | true | 0 | 225.093 | 218 | 30/30 | 0 | true | true | true | 289115 | 9469 | 0 | 400000 | 698584 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby/steep | 3 | v1 | completed | 0 | true | 0 | 161.513 | 167 | 11/11 | 0 | true | true | true | 107924 | 6879 | 0 | 124416 | 239219 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby/steep | 3 | v2 | completed | 0 | true | 0 | 192.546 | 299 | 30/30 | 0 | true | true | true | 242652 | 7949 | 0 | 159360 | 409961 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby | 3 | v1 | completed | 0 | true | 0 | 56.628 | 105 | 11/11 | 0 | true | true | true | 22197 | 1764 | 0 | 0 | 23961 | $0.2481 |
| pi-astra | pi | gpt-6.2-astra | high | ruby | 3 | v2 | completed | 0 | true | 0 | 146.446 | 209 | 30/30 | 0 | true | true | true | 92223 | 4577 | 0 | 10112 | 106912 | $0.9249 |
| pi-luna | pi | gpt-6-luna | high | python | 3 | v1 | completed | 0 | true | 0 | 70.998 | 149 | 11/11 | 0 | true | true | true | 22864 | 2395 | 0 | 2048 | 27307 | $0.0035 |
| pi-luna | pi | gpt-6-luna | high | python | 3 | v2 | completed | 0 | true | 0 | 84.787 | 251 | 30/30 | 0 | true | true | true | 45809 | 3692 | 0 | 0 | 49501 | $0.0064 |
| codex-sol | codex | gpt-6.2-sol | high | ruby | 3 | v1 | completed | 0 | true | 0 | 146.141 | 132 | 11/11 | 0 | true | true | true | 45151 | 6340 | 0 | 73856 | 125347 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby | 3 | v2 | completed | 0 | true | 0 | 242.251 | 259 | 30/30 | 0 | true | true | true | 166139 | 10422 | 0 | 124416 | 300977 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | perl | 3 | v1 | completed | 0 | true | 0 | 81.584 | 158 | 11/11 | 0 | true | true | true | 23363 | 2852 | 0 | 51840 | 78055 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | perl | 3 | v2 | completed | 0 | true | 0 | 139.425 | 268 | 30/30 | 0 | true | true | true | 90854 | 5094 | 0 | 85248 | 181196 | unknown |
| pi-astra | pi | gpt-6.2-astra | high | lua | 3 | v1 | completed | 0 | true | 0 | 46.266 | 116 | 11/11 | 0 | true | true | true | 17597 | 1690 | 0 | 0 | 19287 | $0.2084 |
| pi-astra | pi | gpt-6.2-astra | high | lua | 3 | v2 | completed | 0 | true | 0 | 99.953 | 224 | 30/30 | 0 | true | true | true | 65937 | 3327 | 0 | 0 | 69264 | $0.6606 |
| codex-astra | codex | gpt-6.2-astra | high | ruby | 3 | v1 | completed | 0 | true | 0 | 70.705 | 105 | 11/11 | 0 | true | true | true | 25338 | 2336 | 0 | 62208 | 89882 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby | 3 | v2 | completed | 0 | true | 0 | 140.608 | 197 | 30/30 | 0 | true | true | true | 102260 | 4686 | 0 | 93312 | 200258 | unknown |
| pi-sol | pi | gpt-6.2-sol | high | rust | 3 | v1 | completed | 0 | true | 0 | 129.524 | 195 | 11/11 | 0 | true | true | true | 51436 | 5623 | 0 | 0 | 57059 | $0.1591 |
| pi-sol | pi | gpt-6.2-sol | high | rust | 3 | v2 | completed | 0 | true | 0 | 179.057 | 389 | 30/30 | 0 | true | true | true | 123858 | 7243 | 0 | 15872 | 146973 | $0.3217 |
| codex-luna | codex | gpt-6-luna | high | c | 3 | v1 | completed | 0 | true | 0 | 87.272 | 198 | 11/11 | 0 | true | true | true | 38131 | 4078 | 0 | 42240 | 84449 | unknown |
| codex-luna | codex | gpt-6-luna | high | c | 3 | v2 | completed | 0 | true | 0 | 130.099 | 185 | 30/30 | 0 | true | true | true | 100144 | 6183 | 0 | 112256 | 218583 | unknown |
| codex-luna | codex | gpt-6-luna | high | python | 3 | v1 | completed | 0 | true | 0 | 55.116 | 136 | 11/11 | 0 | true | true | true | 30365 | 2452 | 0 | 16896 | 49713 | unknown |
| codex-luna | codex | gpt-6-luna | high | python | 3 | v2 | completed | 0 | true | 0 | 70.112 | 258 | 30/30 | 0 | true | true | true | 57085 | 2878 | 0 | 61952 | 121915 | unknown |
| codex-luna | codex | gpt-6-luna | high | javascript | 3 | v1 | completed | 0 | true | 0 | 47.587 | 94 | 11/11 | 0 | true | true | true | 13033 | 2026 | 0 | 33792 | 48851 | unknown |
| codex-luna | codex | gpt-6-luna | high | javascript | 3 | v2 | completed | 0 | true | 0 | 82.151 | 175 | 30/30 | 0 | true | true | true | 50131 | 3476 | 0 | 59136 | 112743 | unknown |
| codex-luna | codex | gpt-6-luna | high | python/mypy | 3 | v1 | completed | 0 | true | 0 | 76.167 | 130 | 11/11 | 0 | true | true | true | 52740 | 3334 | 0 | 56832 | 112906 | unknown |
| codex-luna | codex | gpt-6-luna | high | python/mypy | 3 | v2 | completed | 0 | true | 0 | 118.51 | 242 | 30/30 | 0 | true | true | true | 77536 | 5217 | 0 | 114944 | 197697 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | typescript | 3 | v1 | completed | 0 | true | 0 | 73.507 | 141 | 11/11 | 0 | true | true | true | 22613 | 2802 | 0 | 53248 | 78663 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | typescript | 3 | v2 | completed | 0 | true | 0 | 102.706 | 236 | 30/30 | 0 | true | true | true | 51917 | 3558 | 0 | 64512 | 119987 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | go | 3 | v1 | completed | 0 | true | 0 | 84.889 | 246 | 11/11 | 0 | true | true | true | 32065 | 3425 | 0 | 41472 | 76962 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | go | 3 | v2 | completed | 0 | true | 0 | 104.63 | 473 | 30/30 | 0 | true | true | true | 75542 | 4148 | 0 | 74880 | 154570 | unknown |
| pi-luna | pi | gpt-6-luna | high | java | 3 | v1 | completed | 0 | true | 0 | 61.817 | 142 | 11/11 | 0 | true | true | true | 24459 | 2537 | 0 | 5504 | 32500 | $0.0038 |
| pi-luna | pi | gpt-6-luna | high | java | 3 | v2 | completed | 0 | true | 0 | 74.796 | 230 | 30/30 | 0 | true | true | true | 48474 | 3073 | 0 | 1152 | 52699 | $0.0064 |
| codex-sol | codex | gpt-6.2-sol | high | ocaml | 3 | v1 | completed | 0 | true | 0 | 179.362 | 197 | 11/11 | 0 | true | true | true | 95742 | 7854 | 0 | 93312 | 196908 | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ocaml | 3 | v2 | completed | 0 | true | 0 | 190.094 | 303 | 30/30 | 0 | true | true | true | 143759 | 8425 | 0 | 103680 | 255864 | unknown |
| codex-luna | codex | gpt-6-luna | high | go | 3 | v1 | completed | 0 | true | 0 | 70.103 | 178 | 11/11 | 0 | true | true | true | 25056 | 3105 | 0 | 52224 | 80385 | unknown |
| codex-luna | codex | gpt-6-luna | high | go | 3 | v2 | completed | 0 | true | 0 | 81.097 | 363 | 30/30 | 0 | true | true | true | 123467 | 3444 | 0 | 88832 | 215743 | unknown |

## Execution Policy
| Configuration | Language | Trial | Phase | Worker Limit | Active Trials at Phase Start |
| --- | --- | --- | --- | --- | --- |
| codex-luna | perl | 1 | v1 | 5 | 5 |
| codex-luna | perl | 1 | v2 | 5 | 5 |
| pi-sol | lua | 1 | v1 | 5 | 5 |
| pi-sol | lua | 1 | v2 | 5 | 5 |
| pi-astra | go | 1 | v1 | 5 | 5 |
| pi-astra | go | 1 | v2 | 5 | 5 |
| pi-sol | c | 1 | v1 | 5 | 5 |
| pi-sol | c | 1 | v2 | 5 | 5 |
| pi-luna | python | 1 | v1 | 5 | 5 |
| pi-luna | python | 1 | v2 | 5 | 5 |
| pi-sol | ruby | 1 | v1 | 5 | 5 |
| pi-sol | ruby | 1 | v2 | 5 | 5 |
| codex-astra | python | 1 | v1 | 5 | 5 |
| codex-astra | python | 1 | v2 | 5 | 5 |
| pi-astra | python/mypy | 1 | v1 | 5 | 5 |
| pi-astra | python/mypy | 1 | v2 | 5 | 5 |
| pi-luna | go | 1 | v1 | 5 | 5 |
| pi-luna | go | 1 | v2 | 5 | 5 |
| pi-luna | haskell | 1 | v1 | 5 | 5 |
| pi-luna | haskell | 1 | v2 | 5 | 5 |
| codex-sol | rust | 1 | v1 | 5 | 5 |
| codex-sol | rust | 1 | v2 | 5 | 5 |
| pi-luna | ruby/steep | 1 | v1 | 5 | 5 |
| pi-luna | ruby/steep | 1 | v2 | 5 | 5 |
| codex-sol | haskell | 1 | v1 | 5 | 5 |
| codex-sol | haskell | 1 | v2 | 5 | 5 |
| codex-luna | ruby | 1 | v1 | 5 | 5 |
| codex-luna | ruby | 1 | v2 | 5 | 5 |
| codex-luna | rust | 1 | v1 | 5 | 5 |
| codex-luna | rust | 1 | v2 | 5 | 5 |
| pi-sol | javascript | 1 | v1 | 5 | 5 |
| pi-sol | javascript | 1 | v2 | 5 | 5 |
| pi-sol | scheme | 1 | v1 | 5 | 5 |
| pi-sol | scheme | 1 | v2 | 5 | 5 |
| pi-luna | lua | 1 | v1 | 5 | 5 |
| pi-luna | lua | 1 | v2 | 5 | 5 |
| codex-astra | scheme | 1 | v1 | 5 | 5 |
| codex-astra | scheme | 1 | v2 | 5 | 5 |
| pi-sol | python/mypy | 1 | v1 | 5 | 5 |
| pi-sol | python/mypy | 1 | v2 | 5 | 5 |
| codex-luna | python | 1 | v1 | 5 | 5 |
| codex-luna | python | 1 | v2 | 5 | 5 |
| pi-sol | haskell | 1 | v1 | 5 | 5 |
| pi-sol | haskell | 1 | v2 | 5 | 5 |
| pi-luna | ocaml | 1 | v1 | 5 | 5 |
| pi-luna | ocaml | 1 | v2 | 5 | 5 |
| codex-luna | python/mypy | 1 | v1 | 5 | 5 |
| codex-luna | python/mypy | 1 | v2 | 5 | 5 |
| codex-astra | ocaml | 1 | v1 | 5 | 5 |
| codex-astra | ocaml | 1 | v2 | 5 | 5 |
| codex-sol | perl | 1 | v1 | 5 | 5 |
| codex-sol | perl | 1 | v2 | 5 | 5 |
| pi-astra | ruby/steep | 1 | v1 | 5 | 5 |
| pi-astra | ruby/steep | 1 | v2 | 5 | 5 |
| codex-astra | java | 1 | v1 | 5 | 5 |
| codex-astra | java | 1 | v2 | 5 | 5 |
| codex-luna | scheme | 1 | v1 | 5 | 5 |
| codex-luna | scheme | 1 | v2 | 5 | 5 |
| codex-astra | typescript | 1 | v1 | 5 | 5 |
| codex-astra | typescript | 1 | v2 | 5 | 5 |
| codex-sol | c | 1 | v1 | 5 | 5 |
| codex-sol | c | 1 | v2 | 5 | 5 |
| pi-astra | perl | 1 | v1 | 5 | 5 |
| pi-astra | perl | 1 | v2 | 5 | 5 |
| codex-astra | c | 1 | v1 | 5 | 5 |
| codex-astra | c | 1 | v2 | 5 | 5 |
| codex-astra | javascript | 1 | v1 | 5 | 5 |
| codex-astra | javascript | 1 | v2 | 5 | 5 |
| pi-luna | c | 1 | v1 | 5 | 5 |
| pi-luna | c | 1 | v2 | 5 | 5 |
| codex-sol | python | 1 | v1 | 5 | 5 |
| codex-sol | python | 1 | v2 | 5 | 5 |
| codex-astra | python/mypy | 1 | v1 | 5 | 5 |
| codex-astra | python/mypy | 1 | v2 | 5 | 5 |
| pi-luna | scheme | 1 | v1 | 5 | 5 |
| pi-luna | scheme | 1 | v2 | 5 | 5 |
| pi-luna | perl | 1 | v1 | 5 | 5 |
| pi-luna | perl | 1 | v2 | 5 | 5 |
| codex-sol | ocaml | 1 | v1 | 5 | 5 |
| codex-sol | ocaml | 1 | v2 | 5 | 5 |
| codex-luna | c | 1 | v1 | 5 | 5 |
| codex-luna | c | 1 | v2 | 5 | 5 |
| pi-astra | java | 1 | v1 | 5 | 5 |
| pi-astra | java | 1 | v2 | 5 | 5 |
| pi-astra | lua | 1 | v1 | 5 | 5 |
| pi-astra | lua | 1 | v2 | 5 | 5 |
| codex-sol | lua | 1 | v1 | 5 | 5 |
| codex-sol | lua | 1 | v2 | 5 | 5 |
| codex-luna | go | 1 | v1 | 5 | 5 |
| codex-luna | go | 1 | v2 | 5 | 5 |
| pi-astra | ocaml | 1 | v1 | 5 | 5 |
| pi-astra | ocaml | 1 | v2 | 5 | 5 |
| pi-astra | javascript | 1 | v1 | 5 | 5 |
| pi-astra | javascript | 1 | v2 | 5 | 5 |
| pi-astra | c | 1 | v1 | 5 | 5 |
| pi-astra | c | 1 | v2 | 5 | 5 |
| pi-sol | rust | 1 | v1 | 5 | 5 |
| pi-sol | rust | 1 | v2 | 5 | 5 |
| pi-luna | python/mypy | 1 | v1 | 5 | 5 |
| pi-luna | python/mypy | 1 | v2 | 5 | 5 |
| pi-sol | go | 1 | v1 | 5 | 5 |
| pi-sol | go | 1 | v2 | 5 | 5 |
| pi-luna | ruby | 1 | v1 | 5 | 5 |
| pi-luna | ruby | 1 | v2 | 5 | 5 |
| codex-sol | java | 1 | v1 | 5 | 5 |
| codex-sol | java | 1 | v2 | 5 | 5 |
| pi-luna | java | 1 | v1 | 5 | 5 |
| pi-luna | java | 1 | v2 | 5 | 5 |
| codex-astra | rust | 1 | v1 | 5 | 5 |
| codex-astra | rust | 1 | v2 | 5 | 5 |
| codex-luna | javascript | 1 | v1 | 5 | 5 |
| codex-luna | javascript | 1 | v2 | 5 | 5 |
| codex-luna | ocaml | 1 | v1 | 5 | 5 |
| codex-luna | ocaml | 1 | v2 | 5 | 5 |
| pi-sol | java | 1 | v1 | 5 | 5 |
| pi-sol | java | 1 | v2 | 5 | 5 |
| codex-luna | ruby/steep | 1 | v1 | 5 | 5 |
| codex-luna | ruby/steep | 1 | v2 | 5 | 5 |
| pi-sol | perl | 1 | v1 | 5 | 5 |
| pi-sol | perl | 1 | v2 | 5 | 5 |
| codex-luna | haskell | 1 | v1 | 5 | 5 |
| codex-luna | haskell | 1 | v2 | 5 | 5 |
| codex-sol | typescript | 1 | v1 | 5 | 5 |
| codex-sol | typescript | 1 | v2 | 5 | 5 |
| pi-astra | scheme | 1 | v1 | 5 | 5 |
| pi-astra | scheme | 1 | v2 | 5 | 5 |
| pi-astra | typescript | 1 | v1 | 5 | 5 |
| pi-astra | typescript | 1 | v2 | 5 | 5 |
| codex-astra | ruby | 1 | v1 | 5 | 5 |
| codex-astra | ruby | 1 | v2 | 5 | 5 |
| codex-luna | lua | 1 | v1 | 5 | 5 |
| codex-luna | lua | 1 | v2 | 5 | 5 |
| codex-astra | go | 1 | v1 | 5 | 5 |
| codex-astra | go | 1 | v2 | 5 | 5 |
| codex-astra | perl | 1 | v1 | 5 | 5 |
| codex-astra | perl | 1 | v2 | 5 | 5 |
| codex-luna | java | 1 | v1 | 5 | 5 |
| codex-luna | java | 1 | v2 | 5 | 5 |
| pi-astra | rust | 1 | v1 | 5 | 5 |
| pi-astra | rust | 1 | v2 | 5 | 5 |
| codex-sol | ruby | 1 | v1 | 5 | 5 |
| codex-sol | ruby | 1 | v2 | 5 | 5 |
| pi-astra | python | 1 | v1 | 5 | 5 |
| pi-astra | python | 1 | v2 | 5 | 5 |
| codex-sol | go | 1 | v1 | 5 | 5 |
| codex-sol | go | 1 | v2 | 5 | 5 |
| pi-astra | ruby | 1 | v1 | 5 | 5 |
| pi-astra | ruby | 1 | v2 | 5 | 5 |
| pi-luna | javascript | 1 | v1 | 5 | 5 |
| pi-luna | javascript | 1 | v2 | 5 | 5 |
| codex-astra | ruby/steep | 1 | v1 | 5 | 5 |
| codex-astra | ruby/steep | 1 | v2 | 5 | 5 |
| codex-astra | haskell | 1 | v1 | 5 | 5 |
| codex-astra | haskell | 1 | v2 | 5 | 5 |
| codex-sol | javascript | 1 | v1 | 5 | 5 |
| codex-sol | javascript | 1 | v2 | 5 | 5 |
| codex-sol | python/mypy | 1 | v1 | 5 | 5 |
| codex-sol | python/mypy | 1 | v2 | 5 | 5 |
| pi-sol | python | 1 | v1 | 5 | 5 |
| pi-sol | python | 1 | v2 | 5 | 5 |
| codex-astra | lua | 1 | v1 | 5 | 5 |
| codex-astra | lua | 1 | v2 | 5 | 5 |
| codex-luna | typescript | 1 | v1 | 5 | 5 |
| codex-luna | typescript | 1 | v2 | 5 | 5 |
| pi-luna | rust | 1 | v1 | 5 | 5 |
| pi-luna | rust | 1 | v2 | 5 | 5 |
| pi-astra | haskell | 1 | v1 | 5 | 5 |
| pi-astra | haskell | 1 | v2 | 5 | 5 |
| pi-sol | ocaml | 1 | v1 | 5 | 5 |
| pi-sol | ocaml | 1 | v2 | 5 | 5 |
| codex-sol | scheme | 1 | v1 | 5 | 5 |
| codex-sol | scheme | 1 | v2 | 5 | 5 |
| codex-sol | ruby/steep | 1 | v1 | 5 | 5 |
| codex-sol | ruby/steep | 1 | v2 | 5 | 5 |
| pi-sol | ruby/steep | 1 | v1 | 5 | 5 |
| pi-sol | ruby/steep | 1 | v2 | 5 | 5 |
| pi-luna | typescript | 1 | v1 | 5 | 5 |
| pi-luna | typescript | 1 | v2 | 5 | 5 |
| pi-sol | typescript | 1 | v1 | 5 | 5 |
| pi-sol | typescript | 1 | v2 | 5 | 5 |
| codex-astra | python | 2 | v1 | 5 | 5 |
| codex-astra | python | 2 | v2 | 5 | 5 |
| pi-sol | javascript | 2 | v1 | 5 | 5 |
| pi-sol | javascript | 2 | v2 | 5 | 5 |
| codex-astra | ruby | 2 | v1 | 5 | 5 |
| codex-astra | ruby | 2 | v2 | 5 | 5 |
| pi-luna | c | 2 | v1 | 5 | 5 |
| pi-luna | c | 2 | v2 | 5 | 5 |
| pi-sol | python/mypy | 2 | v1 | 5 | 5 |
| pi-sol | python/mypy | 2 | v2 | 5 | 5 |
| pi-astra | go | 2 | v1 | 5 | 5 |
| pi-astra | go | 2 | v2 | 5 | 5 |
| pi-sol | ocaml | 2 | v1 | 5 | 5 |
| pi-sol | ocaml | 2 | v2 | 5 | 5 |
| pi-sol | go | 2 | v1 | 5 | 5 |
| pi-sol | go | 2 | v2 | 5 | 5 |
| codex-luna | typescript | 2 | v1 | 5 | 5 |
| codex-luna | typescript | 2 | v2 | 5 | 5 |
| codex-sol | python | 2 | v1 | 5 | 5 |
| codex-sol | python | 2 | v2 | 5 | 5 |
| codex-luna | c | 2 | v1 | 5 | 5 |
| codex-luna | c | 2 | v2 | 5 | 5 |
| pi-astra | typescript | 2 | v1 | 5 | 5 |
| pi-astra | typescript | 2 | v2 | 5 | 5 |
| pi-sol | haskell | 2 | v1 | 5 | 5 |
| pi-sol | haskell | 2 | v2 | 5 | 5 |
| codex-sol | javascript | 2 | v1 | 5 | 5 |
| codex-sol | javascript | 2 | v2 | 5 | 5 |
| codex-luna | rust | 2 | v1 | 5 | 5 |
| codex-luna | rust | 2 | v2 | 5 | 5 |
| pi-luna | javascript | 2 | v1 | 5 | 5 |
| pi-luna | javascript | 2 | v2 | 5 | 5 |
| codex-sol | rust | 2 | v1 | 5 | 5 |
| codex-sol | rust | 2 | v2 | 5 | 5 |
| pi-luna | haskell | 2 | v1 | 5 | 5 |
| pi-luna | haskell | 2 | v2 | 5 | 5 |
| pi-sol | python | 2 | v1 | 5 | 5 |
| pi-sol | python | 2 | v2 | 5 | 5 |
| codex-astra | c | 2 | v1 | 5 | 5 |
| codex-astra | c | 2 | v2 | 5 | 5 |
| codex-astra | python/mypy | 2 | v1 | 5 | 5 |
| codex-astra | python/mypy | 2 | v2 | 5 | 5 |
| codex-luna | ocaml | 2 | v1 | 5 | 5 |
| codex-luna | ocaml | 2 | v2 | 5 | 5 |
| codex-sol | ocaml | 2 | v1 | 5 | 5 |
| codex-sol | ocaml | 2 | v2 | 5 | 5 |
| pi-astra | ocaml | 2 | v1 | 5 | 5 |
| pi-astra | ocaml | 2 | v2 | 5 | 5 |
| codex-luna | python | 2 | v1 | 5 | 5 |
| codex-luna | python | 2 | v2 | 5 | 5 |
| pi-sol | ruby | 2 | v1 | 5 | 5 |
| pi-sol | ruby | 2 | v2 | 5 | 5 |
| codex-astra | rust | 2 | v1 | 5 | 5 |
| codex-astra | rust | 2 | v2 | 5 | 5 |
| pi-astra | java | 2 | v1 | 5 | 5 |
| pi-astra | java | 2 | v2 | 5 | 5 |
| pi-astra | c | 2 | v1 | 5 | 5 |
| pi-astra | c | 2 | v2 | 5 | 5 |
| pi-astra | python | 2 | v1 | 5 | 5 |
| pi-astra | python | 2 | v2 | 5 | 5 |
| pi-luna | typescript | 2 | v1 | 5 | 5 |
| pi-luna | typescript | 2 | v2 | 5 | 5 |
| pi-astra | lua | 2 | v1 | 5 | 5 |
| pi-astra | lua | 2 | v2 | 5 | 5 |
| pi-astra | perl | 2 | v1 | 5 | 5 |
| pi-astra | perl | 2 | v2 | 5 | 5 |
| pi-astra | javascript | 2 | v1 | 5 | 5 |
| pi-astra | javascript | 2 | v2 | 5 | 5 |
| codex-sol | scheme | 2 | v1 | 5 | 5 |
| codex-sol | scheme | 2 | v2 | 5 | 5 |
| codex-sol | perl | 2 | v1 | 5 | 5 |
| codex-sol | perl | 2 | v2 | 5 | 5 |
| pi-luna | ocaml | 2 | v1 | 5 | 5 |
| pi-luna | ocaml | 2 | v2 | 5 | 5 |
| pi-luna | rust | 2 | v1 | 5 | 5 |
| pi-luna | rust | 2 | v2 | 5 | 5 |
| codex-sol | haskell | 2 | v1 | 5 | 5 |
| codex-sol | haskell | 2 | v2 | 5 | 5 |
| codex-sol | ruby | 2 | v1 | 5 | 5 |
| codex-sol | ruby | 2 | v2 | 5 | 5 |
| codex-astra | javascript | 2 | v1 | 5 | 5 |
| codex-astra | javascript | 2 | v2 | 5 | 5 |
| codex-luna | ruby/steep | 2 | v1 | 5 | 5 |
| codex-luna | ruby/steep | 2 | v2 | 5 | 5 |
| pi-astra | python/mypy | 2 | v1 | 5 | 5 |
| pi-astra | python/mypy | 2 | v2 | 5 | 5 |
| codex-luna | java | 2 | v1 | 5 | 5 |
| codex-luna | java | 2 | v2 | 5 | 5 |
| pi-astra | ruby/steep | 2 | v1 | 5 | 5 |
| pi-astra | ruby/steep | 2 | v2 | 5 | 5 |
| codex-sol | typescript | 2 | v1 | 5 | 5 |
| codex-sol | typescript | 2 | v2 | 5 | 5 |
| codex-sol | lua | 2 | v1 | 5 | 5 |
| codex-sol | lua | 2 | v2 | 5 | 5 |
| codex-luna | lua | 2 | v1 | 5 | 5 |
| codex-luna | lua | 2 | v2 | 5 | 5 |
| codex-astra | ocaml | 2 | v1 | 5 | 5 |
| codex-astra | ocaml | 2 | v2 | 5 | 5 |
| codex-astra | scheme | 2 | v1 | 5 | 5 |
| codex-astra | scheme | 2 | v2 | 5 | 5 |
| codex-luna | python/mypy | 2 | v1 | 5 | 5 |
| codex-luna | python/mypy | 2 | v2 | 5 | 5 |
| codex-sol | go | 2 | v1 | 5 | 5 |
| codex-sol | go | 2 | v2 | 5 | 5 |
| codex-astra | lua | 2 | v1 | 5 | 5 |
| codex-astra | lua | 2 | v2 | 5 | 5 |
| codex-astra | ruby/steep | 2 | v1 | 5 | 5 |
| codex-astra | ruby/steep | 2 | v2 | 5 | 5 |
| pi-astra | rust | 2 | v1 | 5 | 5 |
| pi-astra | rust | 2 | v2 | 5 | 5 |
| pi-sol | scheme | 2 | v1 | 5 | 5 |
| pi-sol | scheme | 2 | v2 | 5 | 5 |
| pi-luna | python/mypy | 2 | v1 | 5 | 5 |
| pi-luna | python/mypy | 2 | v2 | 5 | 5 |
| codex-luna | haskell | 2 | v1 | 5 | 5 |
| codex-luna | haskell | 2 | v2 | 5 | 5 |
| codex-luna | ruby | 2 | v1 | 5 | 5 |
| codex-luna | ruby | 2 | v2 | 5 | 5 |
| codex-luna | javascript | 2 | v1 | 5 | 5 |
| codex-luna | javascript | 2 | v2 | 5 | 5 |
| codex-luna | go | 2 | v1 | 5 | 5 |
| codex-luna | go | 2 | v2 | 5 | 5 |
| pi-sol | java | 2 | v1 | 5 | 5 |
| pi-sol | java | 2 | v2 | 5 | 5 |
| pi-luna | ruby | 2 | v1 | 5 | 5 |
| pi-luna | ruby | 2 | v2 | 5 | 5 |
| pi-sol | perl | 2 | v1 | 5 | 5 |
| pi-sol | perl | 2 | v2 | 5 | 5 |
| pi-luna | go | 2 | v1 | 5 | 5 |
| pi-luna | go | 2 | v2 | 5 | 5 |
| codex-sol | c | 2 | v1 | 5 | 5 |
| codex-sol | c | 2 | v2 | 5 | 5 |
| codex-astra | perl | 2 | v1 | 5 | 5 |
| codex-astra | perl | 2 | v2 | 5 | 5 |
| pi-luna | lua | 2 | v1 | 5 | 5 |
| pi-luna | lua | 2 | v2 | 5 | 5 |
| pi-astra | scheme | 2 | v1 | 5 | 5 |
| pi-astra | scheme | 2 | v2 | 5 | 5 |
| pi-luna | perl | 2 | v1 | 5 | 5 |
| pi-luna | perl | 2 | v2 | 5 | 5 |
| codex-luna | scheme | 2 | v1 | 5 | 5 |
| codex-luna | scheme | 2 | v2 | 5 | 5 |
| codex-astra | haskell | 2 | v1 | 5 | 5 |
| codex-astra | haskell | 2 | v2 | 5 | 5 |
| pi-sol | rust | 2 | v1 | 5 | 5 |
| pi-sol | rust | 2 | v2 | 5 | 5 |
| codex-luna | perl | 2 | v1 | 5 | 5 |
| codex-luna | perl | 2 | v2 | 5 | 5 |
| pi-astra | ruby | 2 | v1 | 5 | 5 |
| pi-astra | ruby | 2 | v2 | 5 | 5 |
| pi-luna | scheme | 2 | v1 | 5 | 5 |
| pi-luna | scheme | 2 | v2 | 5 | 5 |
| codex-sol | java | 2 | v1 | 5 | 5 |
| codex-sol | java | 2 | v2 | 5 | 5 |
| codex-astra | typescript | 2 | v1 | 5 | 5 |
| codex-astra | typescript | 2 | v2 | 5 | 5 |
| pi-sol | c | 2 | v1 | 5 | 5 |
| pi-sol | c | 2 | v2 | 5 | 5 |
| codex-sol | ruby/steep | 2 | v1 | 5 | 5 |
| codex-sol | ruby/steep | 2 | v2 | 5 | 5 |
| codex-sol | python/mypy | 2 | v1 | 5 | 5 |
| codex-sol | python/mypy | 2 | v2 | 5 | 5 |
| codex-astra | java | 2 | v1 | 5 | 5 |
| codex-astra | java | 2 | v2 | 5 | 5 |
| pi-sol | ruby/steep | 2 | v1 | 5 | 5 |
| pi-sol | ruby/steep | 2 | v2 | 5 | 5 |
| pi-sol | typescript | 2 | v1 | 5 | 5 |
| pi-sol | typescript | 2 | v2 | 5 | 5 |
| codex-astra | go | 2 | v1 | 5 | 5 |
| codex-astra | go | 2 | v2 | 5 | 5 |
| pi-sol | lua | 2 | v1 | 5 | 5 |
| pi-sol | lua | 2 | v2 | 5 | 5 |
| pi-luna | ruby/steep | 2 | v1 | 5 | 5 |
| pi-luna | ruby/steep | 2 | v2 | 5 | 5 |
| pi-luna | python | 2 | v1 | 5 | 5 |
| pi-luna | python | 2 | v2 | 5 | 5 |
| pi-luna | java | 2 | v1 | 5 | 5 |
| pi-luna | java | 2 | v2 | 5 | 5 |
| pi-astra | haskell | 2 | v1 | 5 | 5 |
| pi-astra | haskell | 2 | v2 | 5 | 5 |
| codex-sol | java | 3 | v1 | 5 | 5 |
| codex-sol | java | 3 | v2 | 5 | 5 |
| codex-luna | java | 3 | v1 | 5 | 5 |
| codex-luna | java | 3 | v2 | 5 | 5 |
| pi-luna | rust | 3 | v1 | 5 | 5 |
| pi-luna | rust | 3 | v2 | 5 | 5 |
| codex-sol | go | 3 | v1 | 5 | 5 |
| codex-sol | go | 3 | v2 | 5 | 5 |
| pi-sol | go | 3 | v1 | 5 | 5 |
| pi-sol | go | 3 | v2 | 5 | 5 |
| pi-sol | ruby | 3 | v1 | 5 | 5 |
| pi-sol | ruby | 3 | v2 | 5 | 5 |
| codex-sol | javascript | 3 | v1 | 5 | 5 |
| codex-sol | javascript | 3 | v2 | 5 | 5 |
| pi-luna | haskell | 3 | v1 | 5 | 5 |
| pi-luna | haskell | 3 | v2 | 5 | 5 |
| pi-astra | rust | 3 | v1 | 5 | 5 |
| pi-astra | rust | 3 | v2 | 5 | 5 |
| codex-sol | lua | 3 | v1 | 5 | 5 |
| codex-sol | lua | 3 | v2 | 5 | 5 |
| codex-sol | c | 3 | v1 | 5 | 5 |
| codex-sol | c | 3 | v2 | 5 | 5 |
| pi-luna | python/mypy | 3 | v1 | 5 | 5 |
| pi-luna | python/mypy | 3 | v2 | 5 | 5 |
| pi-sol | c | 3 | v1 | 5 | 5 |
| pi-sol | c | 3 | v2 | 5 | 5 |
| codex-astra | python/mypy | 3 | v1 | 5 | 5 |
| codex-astra | python/mypy | 3 | v2 | 5 | 5 |
| pi-astra | python | 3 | v1 | 5 | 5 |
| pi-astra | python | 3 | v2 | 5 | 5 |
| codex-luna | rust | 3 | v1 | 5 | 5 |
| codex-luna | rust | 3 | v2 | 5 | 5 |
| codex-sol | scheme | 3 | v1 | 5 | 5 |
| codex-sol | scheme | 3 | v2 | 5 | 5 |
| codex-sol | typescript | 3 | v1 | 5 | 5 |
| codex-sol | typescript | 3 | v2 | 5 | 5 |
| codex-sol | perl | 3 | v1 | 5 | 5 |
| codex-sol | perl | 3 | v2 | 5 | 5 |
| pi-astra | ruby/steep | 3 | v1 | 5 | 5 |
| pi-astra | ruby/steep | 3 | v2 | 5 | 5 |
| codex-sol | python/mypy | 3 | v1 | 5 | 5 |
| codex-sol | python/mypy | 3 | v2 | 5 | 5 |
| pi-astra | python/mypy | 3 | v1 | 5 | 5 |
| pi-astra | python/mypy | 3 | v2 | 5 | 5 |
| pi-luna | perl | 3 | v1 | 5 | 5 |
| pi-luna | perl | 3 | v2 | 5 | 5 |
| pi-astra | javascript | 3 | v1 | 5 | 5 |
| pi-astra | javascript | 3 | v2 | 5 | 5 |
| pi-sol | javascript | 3 | v1 | 5 | 5 |
| pi-sol | javascript | 3 | v2 | 5 | 5 |
| pi-sol | perl | 3 | v1 | 5 | 5 |
| pi-sol | perl | 3 | v2 | 5 | 5 |
| pi-sol | python | 3 | v1 | 5 | 5 |
| pi-sol | python | 3 | v2 | 5 | 5 |
| pi-astra | perl | 3 | v1 | 5 | 5 |
| pi-astra | perl | 3 | v2 | 5 | 5 |
| codex-astra | python | 3 | v1 | 5 | 5 |
| codex-astra | python | 3 | v2 | 5 | 5 |
| codex-luna | typescript | 3 | v1 | 5 | 5 |
| codex-luna | typescript | 3 | v2 | 5 | 5 |
| pi-luna | javascript | 3 | v1 | 5 | 5 |
| pi-luna | javascript | 3 | v2 | 5 | 5 |
| codex-luna | ocaml | 3 | v1 | 5 | 5 |
| codex-luna | ocaml | 3 | v2 | 5 | 5 |
| codex-astra | c | 3 | v1 | 5 | 5 |
| codex-astra | c | 3 | v2 | 5 | 5 |
| codex-astra | ruby/steep | 3 | v1 | 5 | 5 |
| codex-astra | ruby/steep | 3 | v2 | 5 | 5 |
| pi-astra | c | 3 | v1 | 5 | 5 |
| pi-astra | c | 3 | v2 | 5 | 5 |
| pi-luna | ocaml | 3 | v1 | 5 | 5 |
| pi-luna | ocaml | 3 | v2 | 5 | 5 |
| codex-astra | haskell | 3 | v1 | 5 | 5 |
| codex-astra | haskell | 3 | v2 | 5 | 5 |
| pi-sol | lua | 3 | v1 | 5 | 5 |
| pi-sol | lua | 3 | v2 | 5 | 5 |
| pi-luna | go | 3 | v1 | 5 | 5 |
| pi-luna | go | 3 | v2 | 5 | 5 |
| pi-sol | ocaml | 3 | v1 | 5 | 5 |
| pi-sol | ocaml | 3 | v2 | 5 | 5 |
| codex-astra | java | 3 | v1 | 5 | 5 |
| codex-astra | java | 3 | v2 | 5 | 5 |
| pi-sol | typescript | 3 | v1 | 5 | 5 |
| pi-sol | typescript | 3 | v2 | 5 | 5 |
| pi-sol | haskell | 3 | v1 | 5 | 5 |
| pi-sol | haskell | 3 | v2 | 5 | 5 |
| pi-astra | haskell | 3 | v1 | 5 | 5 |
| pi-astra | haskell | 3 | v2 | 5 | 5 |
| codex-luna | ruby/steep | 3 | v1 | 5 | 5 |
| codex-luna | ruby/steep | 3 | v2 | 5 | 5 |
| pi-luna | lua | 3 | v1 | 5 | 5 |
| pi-luna | lua | 3 | v2 | 5 | 5 |
| pi-luna | c | 3 | v1 | 5 | 5 |
| pi-luna | c | 3 | v2 | 5 | 5 |
| pi-astra | java | 3 | v1 | 5 | 5 |
| pi-astra | java | 3 | v2 | 5 | 5 |
| codex-sol | haskell | 3 | v1 | 5 | 5 |
| codex-sol | haskell | 3 | v2 | 5 | 5 |
| codex-astra | rust | 3 | v1 | 5 | 5 |
| codex-astra | rust | 3 | v2 | 5 | 5 |
| pi-astra | go | 3 | v1 | 5 | 5 |
| pi-astra | go | 3 | v2 | 5 | 5 |
| codex-sol | rust | 3 | v1 | 5 | 5 |
| codex-sol | rust | 3 | v2 | 5 | 5 |
| pi-astra | scheme | 3 | v1 | 5 | 5 |
| pi-astra | scheme | 3 | v2 | 5 | 5 |
| pi-sol | java | 3 | v1 | 5 | 5 |
| pi-sol | java | 3 | v2 | 5 | 5 |
| pi-astra | ocaml | 3 | v1 | 5 | 5 |
| pi-astra | ocaml | 3 | v2 | 5 | 5 |
| pi-sol | python/mypy | 3 | v1 | 5 | 5 |
| pi-sol | python/mypy | 3 | v2 | 5 | 5 |
| pi-luna | scheme | 3 | v1 | 5 | 5 |
| pi-luna | scheme | 3 | v2 | 5 | 5 |
| codex-luna | perl | 3 | v1 | 5 | 5 |
| codex-luna | perl | 3 | v2 | 5 | 5 |
| pi-luna | ruby | 3 | v1 | 5 | 5 |
| pi-luna | ruby | 3 | v2 | 5 | 5 |
| pi-luna | typescript | 3 | v1 | 5 | 5 |
| pi-luna | typescript | 3 | v2 | 5 | 5 |
| pi-luna | ruby/steep | 3 | v1 | 5 | 5 |
| pi-luna | ruby/steep | 3 | v2 | 5 | 5 |
| codex-astra | lua | 3 | v1 | 5 | 5 |
| codex-astra | lua | 3 | v2 | 5 | 5 |
| pi-sol | ruby/steep | 3 | v1 | 5 | 5 |
| pi-sol | ruby/steep | 3 | v2 | 5 | 5 |
| codex-sol | python | 3 | v1 | 5 | 5 |
| codex-sol | python | 3 | v2 | 5 | 5 |
| codex-astra | javascript | 3 | v1 | 5 | 5 |
| codex-astra | javascript | 3 | v2 | 5 | 5 |
| codex-luna | haskell | 3 | v1 | 5 | 5 |
| codex-luna | haskell | 3 | v2 | 5 | 5 |
| codex-luna | ruby | 3 | v1 | 5 | 5 |
| codex-luna | ruby | 3 | v2 | 5 | 5 |
| codex-astra | scheme | 3 | v1 | 5 | 5 |
| codex-astra | scheme | 3 | v2 | 5 | 5 |
| codex-luna | lua | 3 | v1 | 5 | 5 |
| codex-luna | lua | 3 | v2 | 5 | 5 |
| codex-astra | ocaml | 3 | v1 | 5 | 5 |
| codex-astra | ocaml | 3 | v2 | 5 | 5 |
| pi-astra | typescript | 3 | v1 | 5 | 5 |
| pi-astra | typescript | 3 | v2 | 5 | 5 |
| pi-sol | scheme | 3 | v1 | 5 | 5 |
| pi-sol | scheme | 3 | v2 | 5 | 5 |
| codex-luna | scheme | 3 | v1 | 5 | 5 |
| codex-luna | scheme | 3 | v2 | 5 | 5 |
| codex-sol | ruby/steep | 3 | v1 | 5 | 5 |
| codex-sol | ruby/steep | 3 | v2 | 5 | 5 |
| pi-astra | ruby | 3 | v1 | 5 | 5 |
| pi-astra | ruby | 3 | v2 | 5 | 5 |
| pi-luna | python | 3 | v1 | 5 | 5 |
| pi-luna | python | 3 | v2 | 5 | 5 |
| codex-sol | ruby | 3 | v1 | 5 | 5 |
| codex-sol | ruby | 3 | v2 | 5 | 5 |
| codex-astra | perl | 3 | v1 | 5 | 5 |
| codex-astra | perl | 3 | v2 | 5 | 5 |
| pi-astra | lua | 3 | v1 | 5 | 5 |
| pi-astra | lua | 3 | v2 | 5 | 5 |
| codex-astra | ruby | 3 | v1 | 5 | 5 |
| codex-astra | ruby | 3 | v2 | 5 | 5 |
| pi-sol | rust | 3 | v1 | 5 | 5 |
| pi-sol | rust | 3 | v2 | 5 | 5 |
| codex-luna | c | 3 | v1 | 5 | 5 |
| codex-luna | c | 3 | v2 | 5 | 5 |
| codex-luna | python | 3 | v1 | 5 | 5 |
| codex-luna | python | 3 | v2 | 5 | 5 |
| codex-luna | javascript | 3 | v1 | 5 | 5 |
| codex-luna | javascript | 3 | v2 | 5 | 5 |
| codex-luna | python/mypy | 3 | v1 | 5 | 5 |
| codex-luna | python/mypy | 3 | v2 | 5 | 5 |
| codex-astra | typescript | 3 | v1 | 5 | 5 |
| codex-astra | typescript | 3 | v2 | 5 | 5 |
| codex-astra | go | 3 | v1 | 5 | 5 |
| codex-astra | go | 3 | v2 | 5 | 5 |
| pi-luna | java | 3 | v1 | 5 | 5 |
| pi-luna | java | 3 | v2 | 5 | 5 |
| codex-sol | ocaml | 3 | v1 | 5 | 5 |
| codex-sol | ocaml | 3 | v2 | 5 | 2 |
| codex-luna | go | 3 | v1 | 5 | 5 |
| codex-luna | go | 3 | v2 | 5 | 2 |
