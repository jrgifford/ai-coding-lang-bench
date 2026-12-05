# Coding Agent Language Benchmark Campaign Report

Published snapshot: **partial** (348/540 phases complete). Raw logs, generated artifacts, and machine-local paths are not included.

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
| codex-luna [jobs=5] | codex | gpt-6-luna | high | perl | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 80.0 | 133.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | perl | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 120.4 | 242.5 | 2/2 | unknown | 0/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | lua | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 76.6 | 134.0 | 2/2 | $0.0955 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | lua | v2 | 1/3 | 1/3 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 144.3 | 251.0 | 1/1 | $0.1981 | 1/1 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | go | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 74.8 | 205.5 | 2/2 | $0.2730 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | go | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 135.7 | 431.0 | 2/2 | $0.8972 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | c | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 181.8 | 346.0 | 2/2 | $0.1909 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | c | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 225.2 | 618.5 | 2/2 | $0.3804 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python | v1 | 1/3 | 1/3 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 54.9 | 136.0 | 1/1 | $0.0029 | 1/1 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python | v2 | 1/3 | 1/3 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 63.0 | 235.0 | 1/1 | $0.0045 | 1/1 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 71.5 | 106.5 | 2/2 | $0.0833 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 97.7 | 200.5 | 2/2 | $0.1295 | 2/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 85.1 | 128.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 80.1 | 219.0 | 2/2 | unknown | 0/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python/mypy | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 65.4 | 113.0 | 2/2 | $0.3122 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python/mypy | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 85.6 | 216.0 | 2/2 | $0.5660 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | go | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 72.7 | 199.0 | 2/2 | $0.0047 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | go | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 82.3 | 151.5 | 2/2 | $0.0067 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | haskell | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 71.9 | 109.0 | 2/2 | $0.0051 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | haskell | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 91.0 | 190.5 | 2/2 | $0.0093 | 2/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | rust | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 254.8 | 266.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | rust | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 227.7 | 465.5 | 2/2 | unknown | 0/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby/steep | v1 | 1/3 | 1/3 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 69.1 | 139.0 | 1/1 | $0.0047 | 1/1 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby/steep | v2 | 1/3 | 1/3 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 96.2 | 250.0 | 1/1 | $0.0105 | 1/1 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | haskell | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 191.8 | 167.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | haskell | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 164.1 | 263.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 51.4 | 116.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 85.2 | 235.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | rust | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 73.9 | 151.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | rust | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 112.1 | 196.5 | 2/2 | unknown | 0/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | javascript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 78.0 | 111.5 | 2/2 | $0.0891 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | javascript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 112.7 | 206.0 | 2/2 | $0.1654 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | scheme | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 117.0 | 139.5 | 2/2 | $0.1613 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | scheme | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 157.0 | 249.0 | 2/2 | $0.2564 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | lua | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 64.2 | 108.5 | 2/2 | $0.0049 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | lua | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 73.8 | 181.0 | 2/2 | $0.0056 | 2/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | scheme | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 111.4 | 162.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | scheme | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 124.2 | 262.0 | 2/2 | unknown | 0/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python/mypy | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 86.6 | 118.0 | 2/2 | $0.1121 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python/mypy | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 136.8 | 241.5 | 2/2 | $0.3170 | 2/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 53.7 | 117.0 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 87.8 | 235.0 | 2/2 | unknown | 0/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | haskell | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 99.0 | 134.0 | 2/2 | $0.1390 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | haskell | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 136.2 | 234.5 | 2/2 | $0.2479 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ocaml | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 53.3 | 97.0 | 2/2 | $0.0035 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ocaml | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 92.9 | 170.0 | 2/2 | $0.0142 | 2/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python/mypy | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 79.8 | 130.0 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python/mypy | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 92.1 | 249.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ocaml | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 95.1 | 140.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ocaml | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 140.3 | 239.0 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | perl | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 153.4 | 170.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | perl | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 165.6 | 275.5 | 2/2 | unknown | 0/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby/steep | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 81.5 | 126.5 | 2/2 | $0.4282 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby/steep | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 161.5 | 260.0 | 2/2 | $1.2655 | 2/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | java | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 90.1 | 196.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | java | v2 | 1/3 | 1/3 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 153.8 | 331.0 | 1/1 | unknown | 0/1 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | scheme | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 117.5 | 129.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | scheme | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 165.6 | 234.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | typescript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 70.1 | 129.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | typescript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 115.1 | 226.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | c | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 283.6 | 467.0 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | c | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 331.5 | 769.5 | 2/2 | unknown | 0/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | perl | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 52.5 | 123.5 | 2/2 | $0.2245 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | perl | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 93.3 | 243.0 | 2/2 | $0.6108 | 2/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | c | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 112.5 | 315.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | c | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 153.1 | 520.0 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | javascript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 77.5 | 134.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | javascript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 77.8 | 222.5 | 2/2 | unknown | 0/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | c | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 86.6 | 185.0 | 2/2 | $0.0053 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | c | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 169.4 | 39.5 | 2/2 | $0.0232 | 2/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 135.1 | 145.0 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 156.1 | 249.0 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python/mypy | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 78.0 | 142.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python/mypy | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 113.1 | 249.0 | 2/2 | unknown | 0/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | scheme | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 109.4 | 120.0 | 2/2 | $0.0120 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | scheme | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 236.9 | 154.0 | 2/2 | $0.0374 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | perl | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 56.5 | 125.5 | 2/2 | $0.0030 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | perl | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 114.3 | 209.0 | 2/2 | $0.0114 | 2/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ocaml | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 158.7 | 190.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ocaml | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 183.6 | 297.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | c | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 96.1 | 216.0 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | c | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 152.6 | 269.0 | 2/2 | unknown | 0/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | java | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 94.4 | 164.0 | 2/2 | $0.4452 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | java | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 115.3 | 279.5 | 2/2 | $0.7061 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | lua | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 57.4 | 132.0 | 2/2 | $0.2686 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | lua | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 79.3 | 243.5 | 2/2 | $0.5391 | 2/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | lua | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 163.9 | 209.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | lua | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 173.6 | 361.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | go | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 70.2 | 206.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | go | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 110.4 | 433.0 | 2/2 | unknown | 0/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ocaml | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 57.4 | 104.0 | 2/2 | $0.2719 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ocaml | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 100.3 | 188.5 | 2/2 | $0.6904 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | javascript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 53.2 | 107.0 | 2/2 | $0.2228 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | javascript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 128.6 | 196.5 | 2/2 | $1.0058 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | c | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 104.0 | 238.0 | 2/2 | $0.3947 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | c | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 143.7 | 398.0 | 2/2 | $0.9246 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | rust | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 114.6 | 172.5 | 2/2 | $0.1284 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | rust | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 235.1 | 356.5 | 2/2 | $0.5400 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python/mypy | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 71.7 | 134.5 | 2/2 | $0.0051 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python/mypy | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 83.2 | 258.0 | 2/2 | $0.0066 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | go | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 117.0 | 233.5 | 2/2 | $0.1341 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | go | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 248.7 | 446.5 | 2/2 | $0.5547 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 43.7 | 90.0 | 2/2 | $0.0028 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 65.2 | 172.5 | 2/2 | $0.0057 | 2/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | java | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 204.0 | 256.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | java | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 230.9 | 419.5 | 2/2 | unknown | 0/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | java | v1 | 1/3 | 1/3 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 73.9 | 140.0 | 1/1 | $0.0056 | 1/1 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | java | v2 | 1/3 | 1/3 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 79.3 | 174.0 | 1/1 | $0.0070 | 1/1 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | rust | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 105.0 | 207.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | rust | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 140.0 | 377.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | javascript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 55.4 | 120.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | javascript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 100.4 | 231.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ocaml | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 62.4 | 114.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ocaml | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 90.8 | 214.5 | 2/2 | unknown | 0/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | java | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 96.7 | 163.5 | 2/2 | $0.1072 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | java | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 140.3 | 301.0 | 2/2 | $0.2242 | 2/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby/steep | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 87.1 | 135.0 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby/steep | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 156.7 | 265.5 | 2/2 | unknown | 0/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | perl | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 94.1 | 147.0 | 2/2 | $0.1075 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | perl | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 126.5 | 267.0 | 2/2 | $0.1852 | 2/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | haskell | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 127.8 | 120.0 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | haskell | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 107.0 | 223.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | typescript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 139.9 | 87.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | typescript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 171.0 | 141.5 | 2/2 | unknown | 0/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | scheme | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 68.4 | 105.0 | 2/2 | $0.3203 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | scheme | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 126.3 | 205.0 | 2/2 | $0.8911 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | typescript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 56.4 | 102.0 | 2/2 | $0.2401 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | typescript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 123.0 | 206.0 | 2/2 | $1.1720 | 2/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 75.6 | 115.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 75.5 | 203.0 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | lua | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 76.4 | 145.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | lua | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 79.9 | 262.0 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | go | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 91.7 | 275.0 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | go | v2 | 1/3 | 1/3 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 169.9 | 544.0 | 1/1 | unknown | 0/1 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | perl | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 81.1 | 147.0 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | perl | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 117.5 | 270.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | java | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 85.8 | 167.0 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | java | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 102.3 | 257.0 | 2/2 | unknown | 0/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | rust | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 87.1 | 151.5 | 2/2 | $0.3200 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | rust | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 127.4 | 288.0 | 2/2 | $0.6592 | 2/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 135.5 | 137.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 180.3 | 243.5 | 2/2 | unknown | 0/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 61.0 | 98.5 | 2/2 | $0.3040 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 91.9 | 193.0 | 2/2 | $0.5690 | 2/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | go | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 168.2 | 299.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | go | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 222.7 | 575.0 | 2/2 | unknown | 0/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 52.2 | 93.5 | 2/2 | $0.2071 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 93.5 | 169.5 | 2/2 | $0.5323 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | javascript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 44.8 | 99.5 | 2/2 | $0.0028 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | javascript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 83.1 | 175.0 | 2/2 | $0.0078 | 2/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby/steep | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 99.1 | 143.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby/steep | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 111.2 | 256.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | haskell | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 95.2 | 149.5 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | haskell | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 124.3 | 245.0 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | javascript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 111.4 | 148.0 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | javascript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 153.1 | 251.0 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python/mypy | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 176.6 | 147.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python/mypy | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 173.0 | 268.0 | 2/2 | unknown | 0/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 68.4 | 107.0 | 2/2 | $0.0741 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 125.3 | 224.0 | 2/2 | $0.1757 | 2/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | lua | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 80.4 | 153.0 | 2/2 | unknown | 0/2 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | lua | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 102.8 | 264.0 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | typescript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 92.4 | 190.5 | 2/2 | unknown | 0/2 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | typescript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 108.4 | 354.5 | 2/2 | unknown | 0/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | rust | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 55.0 | 101.5 | 2/2 | $0.0037 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | rust | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 98.8 | 205.0 | 2/2 | $0.0076 | 2/2 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | haskell | v1 | 1/3 | 1/3 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 62.4 | 103.0 | 1/1 | $0.3050 | 1/1 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | haskell | v2 | 1/3 | 1/3 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 86.3 | 201.0 | 1/1 | $0.6520 | 1/1 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ocaml | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 89.3 | 138.5 | 2/2 | $0.1148 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ocaml | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 112.6 | 231.0 | 2/2 | $0.1717 | 2/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | scheme | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 247.2 | 200.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | scheme | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 203.2 | 334.5 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby/steep | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 195.0 | 169.0 | 2/2 | unknown | 0/2 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby/steep | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 173.2 | 290.0 | 2/2 | unknown | 0/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby/steep | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 107.6 | 142.0 | 2/2 | $0.1754 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby/steep | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 112.5 | 281.5 | 2/2 | $0.2047 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | typescript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 80.1 | 105.5 | 2/2 | $0.0055 | 2/2 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | typescript | v2 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 93.1 | 160.0 | 2/2 | $0.0077 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | typescript | v1 | 2/3 | 2/3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 94.2 | 60.5 | 2/2 | $0.1149 | 2/2 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | typescript | v2 | 1/3 | 1/3 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 135.9 | 227.0 | 1/1 | $0.1918 | 1/1 |

## Token Summary
| Configuration | Harness | Model | Effort | Language | Phase | Usage Complete/Completed | Mean Input | Mean Output | Mean Cache Create | Mean Cache Read | Mean Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | perl | v1 | 2/2 | 47598.5 | 3489.0 | 0.0 | 55616.0 | 106703.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | perl | v2 | 2/2 | 119341.5 | 5214.0 | 0.0 | 114240.0 | 238795.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | lua | v1 | 2/2 | 31097.5 | 3333.5 | 0.0 | 0.0 | 34431.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | lua | v2 | 1/1 | 66032.0 | 6601.0 | 0.0 | 0.0 | 72633.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | go | v1 | 2/2 | 21582.0 | 2480.0 | 0.0 | 2944.0 | 27006.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | go | v2 | 2/2 | 86632.0 | 4956.5 | 0.0 | 14656.0 | 106244.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | c | v1 | 2/2 | 54789.0 | 8129.5 | 0.0 | 640.0 | 63558.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | c | v2 | 2/2 | 136305.0 | 10784.0 | 0.0 | 0.0 | 147089.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python | v1 | 1/1 | 18339.0 | 2114.0 | 0.0 | 0.0 | 20453.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python | v2 | 1/1 | 30784.0 | 2920.0 | 0.0 | 0.0 | 33704.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby | v1 | 2/2 | 27411.0 | 2847.0 | 0.0 | 0.0 | 30258.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby | v2 | 2/2 | 44331.5 | 4085.0 | 0.0 | 0.0 | 48416.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python | v1 | 2/2 | 36189.0 | 2797.5 | 0.0 | 63552.0 | 102538.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python | v2 | 2/2 | 53057.0 | 3016.0 | 0.0 | 52416.0 | 108489.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python/mypy | v1 | 2/2 | 29199.5 | 1959.5 | 0.0 | 640.0 | 31799.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python/mypy | v2 | 2/2 | 56194.0 | 2910.0 | 0.0 | 0.0 | 59104.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | go | v1 | 2/2 | 33518.0 | 2659.5 | 0.0 | 1792.0 | 37969.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | go | v2 | 2/2 | 48995.5 | 3528.0 | 0.0 | 576.0 | 53099.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | haskell | v1 | 2/2 | 38095.0 | 2528.0 | 0.0 | 3520.0 | 44143.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | haskell | v2 | 2/2 | 73908.5 | 3456.0 | 0.0 | 16320.0 | 93684.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | rust | v1 | 2/2 | 84849.0 | 11780.5 | 0.0 | 106304.0 | 202933.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | rust | v2 | 2/2 | 174873.0 | 10269.0 | 0.0 | 114688.0 | 299830.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby/steep | v1 | 1/1 | 35707.0 | 2011.0 | 0.0 | 8832.0 | 46550.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby/steep | v2 | 1/1 | 87088.0 | 3294.0 | 0.0 | 18688.0 | 109070.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | haskell | v1 | 2/2 | 81275.5 | 8657.0 | 0.0 | 93952.0 | 183884.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | haskell | v2 | 2/2 | 148615.5 | 7104.0 | 0.0 | 114048.0 | 269767.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby | v1 | 2/2 | 20570.0 | 2037.0 | 0.0 | 26048.0 | 48655.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby | v2 | 2/2 | 61847.5 | 3879.5 | 0.0 | 54912.0 | 120639.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | rust | v1 | 2/2 | 35263.0 | 3319.0 | 0.0 | 50944.0 | 89526.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | rust | v2 | 2/2 | 117937.5 | 5177.5 | 0.0 | 135808.0 | 258923.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | javascript | v1 | 2/2 | 28013.0 | 3306.0 | 0.0 | 512.0 | 31831.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | javascript | v2 | 2/2 | 58712.0 | 4755.0 | 0.0 | 4224.0 | 67691.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | scheme | v1 | 2/2 | 56799.0 | 4761.5 | 0.0 | 640.0 | 62200.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | scheme | v2 | 2/2 | 96753.5 | 6284.5 | 0.0 | 640.0 | 103678.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | lua | v1 | 2/2 | 37240.5 | 2319.0 | 0.0 | 576.0 | 40135.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | lua | v2 | 2/2 | 39922.0 | 3151.5 | 0.0 | 1856.0 | 44929.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | scheme | v1 | 2/2 | 28793.0 | 3729.5 | 0.0 | 70912.0 | 103434.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | scheme | v2 | 2/2 | 81757.5 | 4484.0 | 0.0 | 101184.0 | 187425.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python/mypy | v1 | 2/2 | 38460.0 | 3470.5 | 0.0 | 4864.0 | 46794.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python/mypy | v2 | 2/2 | 126050.5 | 6485.0 | 0.0 | 512.0 | 133047.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python | v1 | 2/2 | 20171.5 | 2248.0 | 0.0 | 42240.0 | 64659.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python | v2 | 2/2 | 81473.0 | 3861.0 | 0.0 | 81344.0 | 166678.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | haskell | v1 | 2/2 | 48973.0 | 4097.0 | 0.0 | 512.0 | 53582.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | haskell | v2 | 2/2 | 96061.5 | 5578.0 | 0.0 | 0.0 | 101639.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ocaml | v1 | 2/2 | 24686.0 | 2006.0 | 0.0 | 1600.0 | 28292.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ocaml | v2 | 2/2 | 119404.0 | 4400.5 | 0.0 | 7424.0 | 131228.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python/mypy | v1 | 2/2 | 57387.0 | 3257.0 | 0.0 | 74496.0 | 135140.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | python/mypy | v2 | 2/2 | 75447.0 | 3991.0 | 0.0 | 98432.0 | 177870.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ocaml | v1 | 2/2 | 47108.0 | 3126.5 | 0.0 | 77760.0 | 127994.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ocaml | v2 | 2/2 | 153795.0 | 4412.0 | 0.0 | 173120.0 | 331327.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | perl | v1 | 2/2 | 40519.5 | 6779.5 | 0.0 | 78208.0 | 125507.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | perl | v2 | 2/2 | 76908.5 | 7376.0 | 0.0 | 87104.0 | 171388.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby/steep | v1 | 2/2 | 40909.5 | 2491.0 | 0.0 | 3264.0 | 46664.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby/steep | v2 | 2/2 | 131767.5 | 5124.5 | 0.0 | 16064.0 | 152956.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | java | v1 | 2/2 | 29992.5 | 3429.0 | 0.0 | 62848.0 | 96269.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | java | v2 | 1/1 | 111435.0 | 5427.0 | 0.0 | 159488.0 | 276350.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | scheme | v1 | 2/2 | 108487.5 | 5132.0 | 0.0 | 156800.0 | 270419.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | scheme | v2 | 2/2 | 184927.5 | 7531.0 | 0.0 | 235520.0 | 427978.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | typescript | v1 | 2/2 | 28597.0 | 2409.5 | 0.0 | 60672.0 | 91678.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | typescript | v2 | 2/2 | 68639.0 | 3965.0 | 0.0 | 73216.0 | 145820.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | c | v1 | 2/2 | 99079.0 | 13146.5 | 0.0 | 98496.0 | 210721.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | c | v2 | 2/2 | 209581.5 | 15647.5 | 0.0 | 114048.0 | 339277.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | perl | v1 | 2/2 | 18183.0 | 1975.0 | 0.0 | 0.0 | 20158.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | perl | v2 | 2/2 | 58789.5 | 3512.5 | 0.0 | 0.0 | 62302.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | c | v1 | 2/2 | 26994.5 | 4394.0 | 0.0 | 43840.0 | 75228.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | c | v2 | 2/2 | 92453.5 | 6092.0 | 0.0 | 95232.0 | 193777.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | javascript | v1 | 2/2 | 26808.5 | 2584.0 | 0.0 | 64256.0 | 93648.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | javascript | v2 | 2/2 | 49265.0 | 2917.5 | 0.0 | 58496.0 | 110678.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | c | v1 | 2/2 | 34468.0 | 3706.0 | 0.0 | 3392.0 | 41566.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | c | v2 | 2/2 | 193225.0 | 7333.0 | 0.0 | 24704.0 | 225262.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python | v1 | 2/2 | 42560.0 | 5926.0 | 0.0 | 67392.0 | 115878.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python | v2 | 2/2 | 82435.0 | 6597.0 | 0.0 | 84864.0 | 173896.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python/mypy | v1 | 2/2 | 39999.5 | 2628.5 | 0.0 | 69952.0 | 112580.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | python/mypy | v2 | 2/2 | 95687.0 | 3956.0 | 0.0 | 107520.0 | 207163.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | scheme | v1 | 2/2 | 97678.5 | 3978.0 | 0.0 | 24448.0 | 126104.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | scheme | v2 | 2/2 | 314948.5 | 8112.0 | 0.0 | 189440.0 | 512500.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | perl | v1 | 2/2 | 18552.5 | 2317.5 | 0.0 | 576.0 | 21446.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | perl | v2 | 2/2 | 91072.5 | 3985.0 | 0.0 | 34048.0 | 129105.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ocaml | v1 | 2/2 | 60127.5 | 7206.5 | 0.0 | 84224.0 | 151558.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ocaml | v2 | 2/2 | 162395.5 | 8273.0 | 0.0 | 110528.0 | 281196.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | c | v1 | 2/2 | 32867.0 | 4479.0 | 0.0 | 65344.0 | 102690.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | c | v2 | 2/2 | 107888.0 | 7322.0 | 0.0 | 98944.0 | 214154.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | java | v1 | 2/2 | 39160.0 | 3244.5 | 0.0 | 5312.0 | 47716.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | java | v2 | 2/2 | 66732.0 | 4261.5 | 0.0 | 4480.0 | 75473.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | lua | v1 | 2/2 | 23633.5 | 1982.0 | 0.0 | 640.0 | 26255.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | lua | v2 | 2/2 | 52200.0 | 3032.0 | 0.0 | 576.0 | 55808.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | lua | v1 | 2/2 | 45295.0 | 7494.5 | 0.0 | 72576.0 | 125365.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | lua | v2 | 2/2 | 83569.5 | 7856.5 | 0.0 | 72576.0 | 164002.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | go | v1 | 2/2 | 33936.0 | 3093.5 | 0.0 | 51456.0 | 88485.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | go | v2 | 2/2 | 75176.5 | 5164.5 | 0.0 | 70976.0 | 151317.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ocaml | v1 | 2/2 | 23834.5 | 1990.0 | 0.0 | 3968.0 | 29792.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ocaml | v2 | 2/2 | 68246.0 | 3565.5 | 0.0 | 4416.0 | 76227.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | javascript | v1 | 2/2 | 18933.0 | 1783.5 | 0.0 | 0.0 | 20716.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | javascript | v2 | 2/2 | 105068.5 | 4114.5 | 0.0 | 1792.0 | 110975.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | c | v1 | 2/2 | 30676.5 | 3732.5 | 0.0 | 0.0 | 34409.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | c | v2 | 2/2 | 88027.0 | 5365.5 | 0.0 | 14336.0 | 107728.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | rust | v1 | 2/2 | 40824.5 | 4669.5 | 0.0 | 1024.0 | 46518.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | rust | v2 | 2/2 | 214414.0 | 10961.0 | 0.0 | 15232.0 | 240607.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python/mypy | v1 | 2/2 | 38340.5 | 2394.0 | 0.0 | 2752.0 | 43486.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | python/mypy | v2 | 2/2 | 47759.5 | 3560.5 | 0.0 | 576.0 | 51896.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | go | v1 | 2/2 | 42984.5 | 4817.5 | 0.0 | 0.0 | 47802.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | go | v2 | 2/2 | 222583.5 | 10957.5 | 0.0 | 0.0 | 233541.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby | v1 | 2/2 | 19573.5 | 1635.5 | 0.0 | 576.0 | 21785.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | ruby | v2 | 2/2 | 44379.0 | 2505.0 | 0.0 | 2816.0 | 49700.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | java | v1 | 2/2 | 63085.5 | 9285.0 | 0.0 | 78400.0 | 150770.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | java | v2 | 2/2 | 162681.0 | 10441.0 | 0.0 | 116096.0 | 289218.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | java | v1 | 1/1 | 41204.0 | 2809.0 | 0.0 | 11648.0 | 55661.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | java | v2 | 1/1 | 54628.0 | 3032.0 | 0.0 | 0.0 | 57660.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | rust | v1 | 2/2 | 33046.5 | 3720.0 | 0.0 | 67392.0 | 104158.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | rust | v2 | 2/2 | 90378.5 | 5233.0 | 0.0 | 92736.0 | 188347.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | javascript | v1 | 2/2 | 21611.0 | 2450.5 | 0.0 | 40704.0 | 64765.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | javascript | v2 | 2/2 | 75771.0 | 4610.0 | 0.0 | 75200.0 | 155581.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ocaml | v1 | 2/2 | 26002.0 | 2693.0 | 0.0 | 57664.0 | 86359.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ocaml | v2 | 2/2 | 63175.5 | 4268.0 | 0.0 | 70912.0 | 138355.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | java | v1 | 2/2 | 32666.0 | 4189.0 | 0.0 | 0.0 | 36855.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | java | v2 | 2/2 | 82598.5 | 5890.5 | 0.0 | 512.0 | 89001.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby/steep | v1 | 2/2 | 44316.5 | 3547.0 | 0.0 | 110592.0 | 158455.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | ruby/steep | v2 | 2/2 | 173036.0 | 6518.5 | 0.0 | 231808.0 | 411362.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | perl | v1 | 2/2 | 33263.5 | 4094.5 | 0.0 | 0.0 | 37358.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | perl | v2 | 2/2 | 64979.0 | 5527.0 | 0.0 | 0.0 | 70506.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | haskell | v1 | 2/2 | 114229.0 | 5313.0 | 0.0 | 186688.0 | 306230.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | haskell | v2 | 2/2 | 98461.5 | 4779.5 | 0.0 | 131776.0 | 235017.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | typescript | v1 | 2/2 | 32329.0 | 6173.0 | 0.0 | 57024.0 | 95526.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | typescript | v2 | 2/2 | 122029.0 | 7505.0 | 0.0 | 100416.0 | 229950.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | scheme | v1 | 2/2 | 27265.0 | 2519.0 | 0.0 | 3584.0 | 33368.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | scheme | v2 | 2/2 | 90280.5 | 4131.5 | 0.0 | 9088.0 | 103500.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | typescript | v1 | 2/2 | 21780.0 | 1645.5 | 0.0 | 0.0 | 23425.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | typescript | v2 | 2/2 | 120935.5 | 5112.5 | 0.0 | 0.0 | 126048.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby | v1 | 2/2 | 25760.0 | 2460.0 | 0.0 | 73280.0 | 101500.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby | v2 | 2/2 | 38986.5 | 2666.0 | 0.0 | 65408.0 | 107060.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | lua | v1 | 2/2 | 36492.0 | 3459.5 | 0.0 | 62976.0 | 102927.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | lua | v2 | 2/2 | 76528.5 | 3597.0 | 0.0 | 77952.0 | 158077.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | go | v1 | 2/2 | 30436.5 | 3560.5 | 0.0 | 62848.0 | 96845.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | go | v2 | 1/1 | 106440.0 | 6736.0 | 0.0 | 105600.0 | 218776.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | perl | v1 | 2/2 | 23569.0 | 2899.0 | 0.0 | 51840.0 | 78308.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | perl | v2 | 2/2 | 79159.5 | 4606.0 | 0.0 | 89472.0 | 173237.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | java | v1 | 2/2 | 29806.5 | 3936.5 | 0.0 | 64000.0 | 97743.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | java | v2 | 2/2 | 71480.5 | 4516.5 | 0.0 | 86080.0 | 162077.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | rust | v1 | 2/2 | 25476.0 | 2871.0 | 0.0 | 3328.0 | 31675.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | rust | v2 | 2/2 | 56801.5 | 4985.0 | 0.0 | 13504.0 | 75290.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby | v1 | 2/2 | 50907.0 | 6044.0 | 0.0 | 72576.0 | 129527.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby | v2 | 2/2 | 87370.0 | 7908.0 | 0.0 | 74496.0 | 169774.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python | v1 | 2/2 | 27459.5 | 2094.5 | 0.0 | 1408.0 | 30962.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | python | v2 | 2/2 | 54163.5 | 3326.0 | 0.0 | 6656.0 | 64145.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | go | v1 | 2/2 | 35263.5 | 7738.5 | 0.0 | 67200.0 | 110202.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | go | v2 | 2/2 | 155851.5 | 10246.0 | 0.0 | 125632.0 | 291729.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby | v1 | 2/2 | 18271.5 | 1493.5 | 0.0 | 3072.0 | 22837.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | ruby | v2 | 2/2 | 51212.5 | 3058.0 | 0.0 | 640.0 | 54910.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | javascript | v1 | 2/2 | 17929.5 | 1908.5 | 0.0 | 2496.0 | 22334.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | javascript | v2 | 2/2 | 61317.0 | 3348.5 | 0.0 | 3648.0 | 68313.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby/steep | v1 | 2/2 | 48273.5 | 3111.0 | 0.0 | 86272.0 | 137656.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | ruby/steep | v2 | 2/2 | 84261.0 | 4038.5 | 0.0 | 112768.0 | 201067.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | haskell | v1 | 2/2 | 26080.0 | 3543.0 | 0.0 | 57024.0 | 86647.0 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | haskell | v2 | 2/2 | 107804.0 | 4263.0 | 0.0 | 103424.0 | 215491.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | javascript | v1 | 2/2 | 29098.0 | 4941.0 | 0.0 | 57024.0 | 91063.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | javascript | v2 | 2/2 | 91528.0 | 6821.5 | 0.0 | 79680.0 | 178029.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python/mypy | v1 | 2/2 | 93879.5 | 7779.5 | 0.0 | 110144.0 | 211803.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | python/mypy | v2 | 2/2 | 177438.5 | 7575.5 | 0.0 | 126720.0 | 311734.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python | v1 | 2/2 | 22065.0 | 2973.5 | 0.0 | 2816.0 | 27854.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | python | v2 | 2/2 | 59921.5 | 5585.0 | 0.0 | 0.0 | 65506.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | lua | v1 | 2/2 | 24130.5 | 2979.0 | 0.0 | 60032.0 | 87141.5 |
| codex-astra [jobs=5] | codex | gpt-6.2-astra | high | lua | v2 | 2/2 | 80655.0 | 3860.5 | 0.0 | 80256.0 | 164771.5 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | typescript | v1 | 2/2 | 49275.5 | 4045.5 | 0.0 | 84160.0 | 137481.0 |
| codex-luna [jobs=5] | codex | gpt-6-luna | high | typescript | v2 | 2/2 | 88760.5 | 4936.5 | 0.0 | 96256.0 | 189953.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | rust | v1 | 2/2 | 26269.0 | 2075.0 | 0.0 | 0.0 | 28344.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | rust | v2 | 2/2 | 54825.0 | 4040.5 | 0.0 | 8960.0 | 67825.5 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | haskell | v1 | 1/1 | 28634.0 | 1843.0 | 0.0 | 5504.0 | 35981.0 |
| pi-astra [jobs=5] | pi | gpt-6.2-astra | high | haskell | v2 | 1/1 | 66541.0 | 2993.0 | 0.0 | 0.0 | 69534.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ocaml | v1 | 2/2 | 38505.0 | 3775.0 | 0.0 | 640.0 | 42920.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ocaml | v2 | 2/2 | 60785.5 | 5013.5 | 0.0 | 0.0 | 65799.0 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | scheme | v1 | 2/2 | 123836.0 | 11232.5 | 0.0 | 146304.0 | 281372.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | scheme | v2 | 2/2 | 154176.0 | 9127.5 | 0.0 | 109504.0 | 272807.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby/steep | v1 | 2/2 | 152075.5 | 8539.0 | 0.0 | 136704.0 | 297318.5 |
| codex-sol [jobs=5] | codex | gpt-6.2-sol | high | ruby/steep | v2 | 2/2 | 166636.0 | 7238.0 | 0.0 | 129536.0 | 303410.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby/steep | v1 | 2/2 | 67343.5 | 4075.5 | 0.0 | 0.0 | 71419.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | ruby/steep | v2 | 2/2 | 80351.0 | 4401.0 | 0.0 | 0.0 | 84752.0 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | typescript | v1 | 2/2 | 41228.5 | 2705.0 | 0.0 | 2944.0 | 46877.5 |
| pi-luna [jobs=5] | pi | gpt-6-luna | high | typescript | v2 | 2/2 | 59943.5 | 3267.0 | 0.0 | 5312.0 | 68522.5 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | typescript | v1 | 2/2 | 38619.0 | 3765.0 | 0.0 | 0.0 | 42384.0 |
| pi-sol [jobs=5] | pi | gpt-6.2-sol | high | typescript | v2 | 1/1 | 67865.0 | 5591.0 | 0.0 | 1280.0 | 74736.0 |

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
| codex-astra | codex | gpt-6.2-astra | high | java | 2 | v2 | running | 1 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 112.764 | 151 | 11/11 | 0 | true | true | true | 77468 | 4109 | 0 | 0 | 81577 | $0.1960 |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 111.615 | 295 | 30/30 | 0 | true | true | true | 87344 | 4428 | 0 | 0 | 91772 | $0.2190 |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 2 | v1 | completed | 0 | true | 0 | 95.217 | 2 | 11/11 | 0 | true | true | true | 37515 | 3858 | 0 | 0 | 41373 | $0.1136 |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 2 | v2 | running | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | go | 2 | v1 | completed | 0 | true | 0 | 94.33 | 278 | 11/11 | 0 | true | true | true | 36253 | 3675 | 0 | 73856 | 113784 | unknown |
| codex-astra | codex | gpt-6.2-astra | high | go | 2 | v2 | running | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | lua | 2 | v1 | completed | 0 | true | 0 | 73.86 | 134 | 11/11 | 0 | true | true | true | 30753 | 3210 | 0 | 0 | 33963 | $0.0936 |
| pi-sol | pi | gpt-6.2-sol | high | lua | 2 | v2 | running | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 2 | v1 | running | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 2 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | python | 2 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | python | 2 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | java | 2 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | java | 2 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 2 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 2 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | java | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | java | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | java | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | java | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | rust | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | rust | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | go | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | go | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | go | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | go | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ruby | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ruby | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | javascript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | javascript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | haskell | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | haskell | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | rust | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | rust | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | lua | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | lua | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | c | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | c | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | python/mypy | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | python/mypy | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | c | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | c | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python/mypy | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python/mypy | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | python | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | python | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | rust | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | rust | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | scheme | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | scheme | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | typescript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | typescript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | perl | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | perl | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby/steep | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby/steep | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python/mypy | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python/mypy | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | python/mypy | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | python/mypy | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | perl | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | perl | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | javascript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | javascript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | javascript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | javascript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | perl | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | perl | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | python | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | python | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | perl | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | perl | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | python | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | typescript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | typescript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | javascript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | javascript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | ocaml | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | ocaml | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | c | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | c | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby/steep | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby/steep | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | c | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | c | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | ocaml | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | ocaml | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | haskell | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | haskell | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | lua | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | lua | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | go | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | go | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ocaml | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ocaml | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | java | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | java | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | typescript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | haskell | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | haskell | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | haskell | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby/steep | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby/steep | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | lua | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | lua | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | c | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | c | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | java | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | java | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | haskell | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | haskell | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | rust | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | rust | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | go | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | go | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | rust | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | rust | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | scheme | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | scheme | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | java | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | java | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ocaml | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ocaml | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | python/mypy | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | python/mypy | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | scheme | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | scheme | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | perl | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | perl | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | ruby | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | ruby | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | typescript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | typescript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | ruby/steep | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | lua | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | lua | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | ruby/steep | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | python | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | javascript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | javascript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | haskell | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | haskell | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | ruby | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | scheme | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | scheme | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | lua | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | lua | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ocaml | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ocaml | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | typescript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | typescript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | scheme | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | scheme | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | scheme | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | scheme | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby/steep | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby/steep | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | ruby | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | python | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | python | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ruby | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | perl | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | perl | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | lua | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-astra | pi | gpt-6.2-astra | high | lua | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | ruby | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | rust | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-sol | pi | gpt-6.2-sol | high | rust | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | c | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | c | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | python | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | python | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | javascript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | javascript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | python/mypy | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | python/mypy | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | typescript | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | typescript | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | go | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-astra | codex | gpt-6.2-astra | high | go | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | java | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| pi-luna | pi | gpt-6-luna | high | java | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ocaml | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-sol | codex | gpt-6.2-sol | high | ocaml | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | go | 3 | v1 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |
| codex-luna | codex | gpt-6-luna | high | go | 3 | v2 | missing | 0 | unknown | unknown | unknown | unknown | unknown/unknown | unknown | unknown | false | unknown | unknown | unknown | unknown | unknown | unknown | unknown |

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
| pi-luna | ruby/steep | 2 | v2 | unknown | unknown |
| pi-luna | python | 2 | v1 | unknown | unknown |
| pi-luna | python | 2 | v2 | unknown | unknown |
| pi-luna | java | 2 | v1 | unknown | unknown |
| pi-luna | java | 2 | v2 | unknown | unknown |
| pi-astra | haskell | 2 | v1 | unknown | unknown |
| pi-astra | haskell | 2 | v2 | unknown | unknown |
| codex-sol | java | 3 | v1 | unknown | unknown |
| codex-sol | java | 3 | v2 | unknown | unknown |
| codex-luna | java | 3 | v1 | unknown | unknown |
| codex-luna | java | 3 | v2 | unknown | unknown |
| pi-luna | rust | 3 | v1 | unknown | unknown |
| pi-luna | rust | 3 | v2 | unknown | unknown |
| codex-sol | go | 3 | v1 | unknown | unknown |
| codex-sol | go | 3 | v2 | unknown | unknown |
| pi-sol | go | 3 | v1 | unknown | unknown |
| pi-sol | go | 3 | v2 | unknown | unknown |
| pi-sol | ruby | 3 | v1 | unknown | unknown |
| pi-sol | ruby | 3 | v2 | unknown | unknown |
| codex-sol | javascript | 3 | v1 | unknown | unknown |
| codex-sol | javascript | 3 | v2 | unknown | unknown |
| pi-luna | haskell | 3 | v1 | unknown | unknown |
| pi-luna | haskell | 3 | v2 | unknown | unknown |
| pi-astra | rust | 3 | v1 | unknown | unknown |
| pi-astra | rust | 3 | v2 | unknown | unknown |
| codex-sol | lua | 3 | v1 | unknown | unknown |
| codex-sol | lua | 3 | v2 | unknown | unknown |
| codex-sol | c | 3 | v1 | unknown | unknown |
| codex-sol | c | 3 | v2 | unknown | unknown |
| pi-luna | python/mypy | 3 | v1 | unknown | unknown |
| pi-luna | python/mypy | 3 | v2 | unknown | unknown |
| pi-sol | c | 3 | v1 | unknown | unknown |
| pi-sol | c | 3 | v2 | unknown | unknown |
| codex-astra | python/mypy | 3 | v1 | unknown | unknown |
| codex-astra | python/mypy | 3 | v2 | unknown | unknown |
| pi-astra | python | 3 | v1 | unknown | unknown |
| pi-astra | python | 3 | v2 | unknown | unknown |
| codex-luna | rust | 3 | v1 | unknown | unknown |
| codex-luna | rust | 3 | v2 | unknown | unknown |
| codex-sol | scheme | 3 | v1 | unknown | unknown |
| codex-sol | scheme | 3 | v2 | unknown | unknown |
| codex-sol | typescript | 3 | v1 | unknown | unknown |
| codex-sol | typescript | 3 | v2 | unknown | unknown |
| codex-sol | perl | 3 | v1 | unknown | unknown |
| codex-sol | perl | 3 | v2 | unknown | unknown |
| pi-astra | ruby/steep | 3 | v1 | unknown | unknown |
| pi-astra | ruby/steep | 3 | v2 | unknown | unknown |
| codex-sol | python/mypy | 3 | v1 | unknown | unknown |
| codex-sol | python/mypy | 3 | v2 | unknown | unknown |
| pi-astra | python/mypy | 3 | v1 | unknown | unknown |
| pi-astra | python/mypy | 3 | v2 | unknown | unknown |
| pi-luna | perl | 3 | v1 | unknown | unknown |
| pi-luna | perl | 3 | v2 | unknown | unknown |
| pi-astra | javascript | 3 | v1 | unknown | unknown |
| pi-astra | javascript | 3 | v2 | unknown | unknown |
| pi-sol | javascript | 3 | v1 | unknown | unknown |
| pi-sol | javascript | 3 | v2 | unknown | unknown |
| pi-sol | perl | 3 | v1 | unknown | unknown |
| pi-sol | perl | 3 | v2 | unknown | unknown |
| pi-sol | python | 3 | v1 | unknown | unknown |
| pi-sol | python | 3 | v2 | unknown | unknown |
| pi-astra | perl | 3 | v1 | unknown | unknown |
| pi-astra | perl | 3 | v2 | unknown | unknown |
| codex-astra | python | 3 | v1 | unknown | unknown |
| codex-astra | python | 3 | v2 | unknown | unknown |
| codex-luna | typescript | 3 | v1 | unknown | unknown |
| codex-luna | typescript | 3 | v2 | unknown | unknown |
| pi-luna | javascript | 3 | v1 | unknown | unknown |
| pi-luna | javascript | 3 | v2 | unknown | unknown |
| codex-luna | ocaml | 3 | v1 | unknown | unknown |
| codex-luna | ocaml | 3 | v2 | unknown | unknown |
| codex-astra | c | 3 | v1 | unknown | unknown |
| codex-astra | c | 3 | v2 | unknown | unknown |
| codex-astra | ruby/steep | 3 | v1 | unknown | unknown |
| codex-astra | ruby/steep | 3 | v2 | unknown | unknown |
| pi-astra | c | 3 | v1 | unknown | unknown |
| pi-astra | c | 3 | v2 | unknown | unknown |
| pi-luna | ocaml | 3 | v1 | unknown | unknown |
| pi-luna | ocaml | 3 | v2 | unknown | unknown |
| codex-astra | haskell | 3 | v1 | unknown | unknown |
| codex-astra | haskell | 3 | v2 | unknown | unknown |
| pi-sol | lua | 3 | v1 | unknown | unknown |
| pi-sol | lua | 3 | v2 | unknown | unknown |
| pi-luna | go | 3 | v1 | unknown | unknown |
| pi-luna | go | 3 | v2 | unknown | unknown |
| pi-sol | ocaml | 3 | v1 | unknown | unknown |
| pi-sol | ocaml | 3 | v2 | unknown | unknown |
| codex-astra | java | 3 | v1 | unknown | unknown |
| codex-astra | java | 3 | v2 | unknown | unknown |
| pi-sol | typescript | 3 | v1 | unknown | unknown |
| pi-sol | typescript | 3 | v2 | unknown | unknown |
| pi-sol | haskell | 3 | v1 | unknown | unknown |
| pi-sol | haskell | 3 | v2 | unknown | unknown |
| pi-astra | haskell | 3 | v1 | unknown | unknown |
| pi-astra | haskell | 3 | v2 | unknown | unknown |
| codex-luna | ruby/steep | 3 | v1 | unknown | unknown |
| codex-luna | ruby/steep | 3 | v2 | unknown | unknown |
| pi-luna | lua | 3 | v1 | unknown | unknown |
| pi-luna | lua | 3 | v2 | unknown | unknown |
| pi-luna | c | 3 | v1 | unknown | unknown |
| pi-luna | c | 3 | v2 | unknown | unknown |
| pi-astra | java | 3 | v1 | unknown | unknown |
| pi-astra | java | 3 | v2 | unknown | unknown |
| codex-sol | haskell | 3 | v1 | unknown | unknown |
| codex-sol | haskell | 3 | v2 | unknown | unknown |
| codex-astra | rust | 3 | v1 | unknown | unknown |
| codex-astra | rust | 3 | v2 | unknown | unknown |
| pi-astra | go | 3 | v1 | unknown | unknown |
| pi-astra | go | 3 | v2 | unknown | unknown |
| codex-sol | rust | 3 | v1 | unknown | unknown |
| codex-sol | rust | 3 | v2 | unknown | unknown |
| pi-astra | scheme | 3 | v1 | unknown | unknown |
| pi-astra | scheme | 3 | v2 | unknown | unknown |
| pi-sol | java | 3 | v1 | unknown | unknown |
| pi-sol | java | 3 | v2 | unknown | unknown |
| pi-astra | ocaml | 3 | v1 | unknown | unknown |
| pi-astra | ocaml | 3 | v2 | unknown | unknown |
| pi-sol | python/mypy | 3 | v1 | unknown | unknown |
| pi-sol | python/mypy | 3 | v2 | unknown | unknown |
| pi-luna | scheme | 3 | v1 | unknown | unknown |
| pi-luna | scheme | 3 | v2 | unknown | unknown |
| codex-luna | perl | 3 | v1 | unknown | unknown |
| codex-luna | perl | 3 | v2 | unknown | unknown |
| pi-luna | ruby | 3 | v1 | unknown | unknown |
| pi-luna | ruby | 3 | v2 | unknown | unknown |
| pi-luna | typescript | 3 | v1 | unknown | unknown |
| pi-luna | typescript | 3 | v2 | unknown | unknown |
| pi-luna | ruby/steep | 3 | v1 | unknown | unknown |
| pi-luna | ruby/steep | 3 | v2 | unknown | unknown |
| codex-astra | lua | 3 | v1 | unknown | unknown |
| codex-astra | lua | 3 | v2 | unknown | unknown |
| pi-sol | ruby/steep | 3 | v1 | unknown | unknown |
| pi-sol | ruby/steep | 3 | v2 | unknown | unknown |
| codex-sol | python | 3 | v1 | unknown | unknown |
| codex-sol | python | 3 | v2 | unknown | unknown |
| codex-astra | javascript | 3 | v1 | unknown | unknown |
| codex-astra | javascript | 3 | v2 | unknown | unknown |
| codex-luna | haskell | 3 | v1 | unknown | unknown |
| codex-luna | haskell | 3 | v2 | unknown | unknown |
| codex-luna | ruby | 3 | v1 | unknown | unknown |
| codex-luna | ruby | 3 | v2 | unknown | unknown |
| codex-astra | scheme | 3 | v1 | unknown | unknown |
| codex-astra | scheme | 3 | v2 | unknown | unknown |
| codex-luna | lua | 3 | v1 | unknown | unknown |
| codex-luna | lua | 3 | v2 | unknown | unknown |
| codex-astra | ocaml | 3 | v1 | unknown | unknown |
| codex-astra | ocaml | 3 | v2 | unknown | unknown |
| pi-astra | typescript | 3 | v1 | unknown | unknown |
| pi-astra | typescript | 3 | v2 | unknown | unknown |
| pi-sol | scheme | 3 | v1 | unknown | unknown |
| pi-sol | scheme | 3 | v2 | unknown | unknown |
| codex-luna | scheme | 3 | v1 | unknown | unknown |
| codex-luna | scheme | 3 | v2 | unknown | unknown |
| codex-sol | ruby/steep | 3 | v1 | unknown | unknown |
| codex-sol | ruby/steep | 3 | v2 | unknown | unknown |
| pi-astra | ruby | 3 | v1 | unknown | unknown |
| pi-astra | ruby | 3 | v2 | unknown | unknown |
| pi-luna | python | 3 | v1 | unknown | unknown |
| pi-luna | python | 3 | v2 | unknown | unknown |
| codex-sol | ruby | 3 | v1 | unknown | unknown |
| codex-sol | ruby | 3 | v2 | unknown | unknown |
| codex-astra | perl | 3 | v1 | unknown | unknown |
| codex-astra | perl | 3 | v2 | unknown | unknown |
| pi-astra | lua | 3 | v1 | unknown | unknown |
| pi-astra | lua | 3 | v2 | unknown | unknown |
| codex-astra | ruby | 3 | v1 | unknown | unknown |
| codex-astra | ruby | 3 | v2 | unknown | unknown |
| pi-sol | rust | 3 | v1 | unknown | unknown |
| pi-sol | rust | 3 | v2 | unknown | unknown |
| codex-luna | c | 3 | v1 | unknown | unknown |
| codex-luna | c | 3 | v2 | unknown | unknown |
| codex-luna | python | 3 | v1 | unknown | unknown |
| codex-luna | python | 3 | v2 | unknown | unknown |
| codex-luna | javascript | 3 | v1 | unknown | unknown |
| codex-luna | javascript | 3 | v2 | unknown | unknown |
| codex-luna | python/mypy | 3 | v1 | unknown | unknown |
| codex-luna | python/mypy | 3 | v2 | unknown | unknown |
| codex-astra | typescript | 3 | v1 | unknown | unknown |
| codex-astra | typescript | 3 | v2 | unknown | unknown |
| codex-astra | go | 3 | v1 | unknown | unknown |
| codex-astra | go | 3 | v2 | unknown | unknown |
| pi-luna | java | 3 | v1 | unknown | unknown |
| pi-luna | java | 3 | v2 | unknown | unknown |
| codex-sol | ocaml | 3 | v1 | unknown | unknown |
| codex-sol | ocaml | 3 | v2 | unknown | unknown |
| codex-luna | go | 3 | v1 | unknown | unknown |
| codex-luna | go | 3 | v2 | unknown | unknown |
