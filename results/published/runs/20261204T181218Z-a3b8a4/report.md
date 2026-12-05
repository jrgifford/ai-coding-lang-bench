# Coding Agent Language Benchmark Campaign Report

Published snapshot: **completed** (270/270 phases complete). Raw logs, generated artifacts, and machine-local paths are not included.

## Environment
- schema_version: 2
- id: 20261204T181218Z-a3b8a4
- created_at: 2026-12-04T18:12:18Z
- image_id: sha256:eceefcfe516001c8dd07653fba4e549a1c3766f5cad39a5b34f78c6b0b9f3b46
- trials: 3
- cli_versions: {"pi":"1.8.0","codex":"codex-cli 0.173.0","claude":"2.1.335 (Claude Code)","subagents":"0.81.0"}
- configurations: [{"id":"claude-fable","harness":"claude","model":"claude-fable-5-2","effort":"high"},{"id":"claude-sonnet","harness":"claude","model":"claude-sonnet-5-5","effort":"high"},{"id":"claude-opus","harness":"claude","model":"claude-opus-5-5","effort":"high"}]
- protocol: "v2: full v2 specification; fresh agent sessions per phase; restored evaluator; randomized trial order; high effort; native subscription transports; Pi delegation explicitly permitted with parent model; credential-free containers + Unix-socket relay to host broker; no warmup"
- execution_epochs: [{"jobs":1,"started_at":"2026-12-04T18:12:18Z","protocol":"original serial campaign"},{"jobs":5,"started_at":"2026-12-04T18:35:39Z","completed_phases_before":26}]
- protocol_history: [{"digest":"a9b7f28c28d0112189c5338a85ff45821ad34078cd00687b9e3ea0ade7a5b698","until":"2026-12-04T18:35:39Z","reason":"verified serial-to-worker-pool execution migration; task, image, tools and evaluator unchanged"}]

## Language Versions
| Language | Version |
| --- | --- |
| java | openjdk 17.0.21.1 2026-11-17 |
| python/mypy | mypy 1.19.0 (compiled: yes) |
| rust | rustc 1.63.0 |
| ruby | ruby 3.4.13 (2026-11-19 revision 48857d6f2e) +PRISM [x86_64-linux] |
| c | gcc (Debian 12.2.0-14+deb12u1) 12.2.0 |
| lua | Lua 5.4.4  Copyright (C) 1994-2022 Lua.org, PUC-Rio |
| ruby/steep | 1.10.0 |
| perl | v5.36.0 |
| javascript | v24.23.0 |
| python | Python 3.11.2 |
| haskell | The Glorious Glasgow Haskell Compilation System, version 9.0.2 |
| ocaml | The OCaml toplevel, version 4.13.1 |
| typescript | tsx v4.21.0 |
| scheme | guile (GNU Guile) 3.0.8 |
| go | go version go1.19.8 linux/amd64 |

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
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | java | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 50.4 | 185.0 | 1/1 | $0.4668 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | java | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 42.8 | 321.0 | 1/1 | $0.3726 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | python/mypy | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 64.3 | 202.0 | 1/1 | $0.3913 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | python/mypy | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 63.9 | 309.0 | 1/1 | $0.4470 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | rust | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 24.2 | 162.0 | 1/1 | $0.1027 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | rust | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 24.9 | 332.0 | 1/1 | $0.0878 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | ruby | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 21.1 | 117.0 | 1/1 | $0.0514 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | ruby | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 20.1 | 227.0 | 1/1 | $0.0684 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | c | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 63.6 | 357.0 | 1/1 | $0.4339 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | c | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 111.0 | 619.0 | 1/1 | $0.7241 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | ruby | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 36.5 | 131.0 | 1/1 | $0.2519 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | ruby | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 56.1 | 230.0 | 1/1 | $0.3740 | 1/1 |
| claude-opus [jobs=1] | claude | claude-opus-5-5 | high | lua | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23.6 | 147.0 | 1/1 | $0.1707 | 1/1 |
| claude-opus [jobs=1] | claude | claude-opus-5-5 | high | lua | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 30.4 | 269.0 | 1/1 | $0.1655 | 1/1 |
| claude-opus [jobs=1] | claude | claude-opus-5-5 | high | ruby/steep | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 37.1 | 166.0 | 1/1 | $0.1250 | 1/1 |
| claude-opus [jobs=1] | claude | claude-opus-5-5 | high | ruby/steep | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 54.2 | 322.0 | 1/1 | $0.2232 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | perl | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 20.3 | 136.0 | 1/1 | $0.0903 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | perl | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 19.7 | 244.0 | 1/1 | $0.0789 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | javascript | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 16.6 | 115.0 | 1/1 | $0.0529 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | javascript | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23.5 | 221.0 | 1/1 | $0.0776 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | python | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 16.9 | 141.0 | 1/1 | $0.0535 | 1/1 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | python | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 18.8 | 259.0 | 1/1 | $0.0639 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | perl | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 40.9 | 154.0 | 1/1 | $0.2806 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | perl | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 62.5 | 286.0 | 1/1 | $0.4672 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | haskell | v1 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 55.5 | 148.0 | 1/1 | $0.3176 | 1/1 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | haskell | v2 | 1/1 | 1/1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 78.6 | 258.0 | 1/1 | $0.4972 | 1/1 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | javascript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 26.7 | 148.0 | 3/3 | $0.1152 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | javascript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 58.2 | 262.0 | 3/3 | $0.2266 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ocaml | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 30.6 | 105.7 | 3/3 | $0.1284 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ocaml | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 38.4 | 183.3 | 3/3 | $0.1685 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | perl | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 36.8 | 142.7 | 3/3 | $0.1535 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | perl | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 34.6 | 242.0 | 3/3 | $0.1579 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | c | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 31.0 | 216.3 | 3/3 | $0.1009 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | c | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 34.0 | 414.3 | 3/3 | $0.1068 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | python | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23.0 | 127.7 | 3/3 | $0.1049 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | python | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 33.1 | 235.3 | 3/3 | $0.1581 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ruby | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 30.8 | 132.7 | 3/3 | $0.1102 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ruby | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 39.8 | 236.3 | 3/3 | $0.1643 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | rust | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 36.6 | 171.7 | 3/3 | $0.3139 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | rust | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 62.4 | 346.3 | 3/3 | $0.4389 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | rust | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 25.0 | 157.3 | 3/3 | $0.1166 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | rust | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 40.9 | 307.7 | 3/3 | $0.1766 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | typescript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 29.5 | 142.0 | 3/3 | $0.0784 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | typescript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 21.7 | 250.0 | 3/3 | $0.0705 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | python | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 33.1 | 140.0 | 3/3 | $0.2419 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | python | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 51.9 | 269.0 | 3/3 | $0.3659 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | scheme | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23.8 | 119.7 | 3/3 | $0.0642 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | scheme | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 26.3 | 218.3 | 3/3 | $0.0802 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | python/mypy | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23.8 | 156.3 | 3/3 | $0.0653 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | python/mypy | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 20.7 | 289.7 | 3/3 | $0.0776 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ocaml | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 44.3 | 131.0 | 3/3 | $0.3179 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ocaml | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 54.3 | 255.0 | 3/3 | $0.3830 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | go | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 31.5 | 193.0 | 3/3 | $0.2385 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | go | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 50.8 | 384.7 | 3/3 | $0.3751 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | python/mypy | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 32.3 | 161.3 | 3/3 | $0.1364 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | python/mypy | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 45.9 | 290.0 | 3/3 | $0.2139 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | haskell | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 30.5 | 109.7 | 3/3 | $0.1306 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | haskell | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 38.8 | 195.0 | 3/3 | $0.1676 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | typescript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 89.3 | 499.3 | 3/3 | $0.5602 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | typescript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 72.2 | 801.7 | 3/3 | $0.5056 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | go | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 19.7 | 172.0 | 3/3 | $0.0616 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | go | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 20.9 | 358.3 | 3/3 | $0.0718 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | javascript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 50.4 | 165.7 | 3/3 | $0.3276 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | javascript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 58.8 | 290.0 | 3/3 | $0.4045 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ruby/steep | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 29.7 | 222.7 | 3/3 | $0.0708 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ruby/steep | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 29.7 | 368.7 | 3/3 | $0.0903 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | lua | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 17.8 | 133.7 | 3/3 | $0.0521 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | lua | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 19.6 | 243.7 | 3/3 | $0.0707 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | haskell | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 29.2 | 143.7 | 3/3 | $0.0766 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | haskell | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23.8 | 233.0 | 3/3 | $0.0738 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ruby/steep | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 68.3 | 296.7 | 3/3 | $0.4076 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ruby/steep | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 77.9 | 455.7 | 3/3 | $0.5236 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | scheme | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 37.8 | 117.0 | 3/3 | $0.1503 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | scheme | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 42.2 | 215.3 | 3/3 | $0.1811 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | go | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 24.8 | 184.0 | 3/3 | $0.1120 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | go | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 42.6 | 357.0 | 3/3 | $0.1819 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | scheme | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 83.8 | 201.0 | 3/3 | $0.4973 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | scheme | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 61.8 | 333.0 | 3/3 | $0.4238 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | java | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 34.3 | 172.7 | 3/3 | $0.1411 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | java | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 46.9 | 301.7 | 3/3 | $0.2008 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | java | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 29.3 | 162.0 | 3/3 | $0.0752 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | java | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 24.9 | 290.0 | 3/3 | $0.0787 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | c | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 37.9 | 210.3 | 3/3 | $0.1606 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | c | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 45.6 | 376.3 | 3/3 | $0.2100 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | typescript | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 37.6 | 221.0 | 3/3 | $0.1486 | 3/3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | typescript | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 44.1 | 401.7 | 3/3 | $0.1901 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ocaml | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 21.2 | 92.3 | 3/3 | $0.0605 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ocaml | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 21.8 | 171.0 | 3/3 | $0.0743 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | lua | v1 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 37.8 | 141.0 | 3/3 | $0.2634 | 3/3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | lua | v2 | 3/3 | 3/3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 56.3 | 275.3 | 3/3 | $0.3841 | 3/3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | perl | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 22.0 | 146.0 | 2/2 | $0.0635 | 2/2 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | perl | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 19.0 | 253.0 | 2/2 | $0.0712 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | java | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 41.9 | 178.5 | 2/2 | $0.2928 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | java | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 53.1 | 316.5 | 2/2 | $0.3737 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | python/mypy | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 46.5 | 171.0 | 2/2 | $0.3137 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | python/mypy | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 92.7 | 307.0 | 2/2 | $0.5994 | 2/2 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ruby/steep | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 49.0 | 245.0 | 2/2 | $0.1791 | 2/2 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ruby/steep | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 41.6 | 375.5 | 2/2 | $0.1892 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | perl | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 41.7 | 161.0 | 2/2 | $0.2851 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | perl | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 54.0 | 296.5 | 2/2 | $0.3735 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | c | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 53.3 | 349.5 | 2/2 | $0.3885 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | c | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 84.6 | 635.5 | 2/2 | $0.5852 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ruby | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 31.1 | 125.5 | 2/2 | $0.2190 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ruby | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 60.4 | 230.0 | 2/2 | $0.3963 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | haskell | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 60.8 | 169.5 | 2/2 | $0.3893 | 2/2 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | haskell | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 67.1 | 296.0 | 2/2 | $0.4576 | 2/2 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | rust | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 21.9 | 165.0 | 2/2 | $0.0598 | 2/2 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | rust | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 21.8 | 301.5 | 2/2 | $0.0723 | 2/2 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | lua | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 34.9 | 161.5 | 2/2 | $0.1356 | 2/2 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | lua | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 38.4 | 286.0 | 2/2 | $0.1655 | 2/2 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | javascript | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 18.9 | 119.5 | 2/2 | $0.0552 | 2/2 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | javascript | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 20.4 | 214.5 | 2/2 | $0.0716 | 2/2 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | python | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 18.6 | 137.0 | 2/2 | $0.0551 | 2/2 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | python | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 23.4 | 272.0 | 2/2 | $0.0741 | 2/2 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ruby | v1 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 15.4 | 115.0 | 2/2 | $0.0416 | 2/2 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ruby | v2 | 2/2 | 2/2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 19.2 | 222.0 | 2/2 | $0.0669 | 2/2 |

## Token Summary
| Configuration | Harness | Model | Effort | Language | Phase | Usage Complete/Completed | Mean Input | Mean Output | Mean Cache Create | Mean Cache Read | Mean Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | java | v1 | 1/1 | 8.0 | 4731.0 | 26435.0 | 65515.0 | 96689.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | java | v2 | 1/1 | 8.0 | 4207.0 | 18797.0 | 81193.0 | 104205.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | python/mypy | v1 | 1/1 | 8.0 | 5905.0 | 13884.0 | 80990.0 | 100787.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | python/mypy | v2 | 1/1 | 10.0 | 5598.0 | 20005.0 | 114573.0 | 140186.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | rust | v1 | 1/1 | 10.0 | 3533.0 | 23636.0 | 82737.0 | 109916.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | rust | v2 | 1/1 | 10.0 | 3483.0 | 17278.0 | 97731.0 | 118502.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | ruby | v1 | 1/1 | 6.0 | 2268.0 | 9510.0 | 49473.0 | 61257.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | ruby | v2 | 1/1 | 8.0 | 2574.0 | 13937.0 | 78039.0 | 94558.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | c | v1 | 1/1 | 6.0 | 6951.0 | 14506.0 | 53725.0 | 75188.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | c | v2 | 1/1 | 12.0 | 11032.0 | 24880.0 | 169527.0 | 205451.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | ruby | v1 | 1/1 | 6.0 | 3339.0 | 10757.0 | 53779.0 | 67881.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | ruby | v2 | 1/1 | 10.0 | 4504.0 | 17031.0 | 117398.0 | 138943.0 |
| claude-opus [jobs=1] | claude | claude-opus-5-5 | high | lua | v1 | 1/1 | 6.0 | 2549.0 | 22456.0 | 36899.0 | 61910.0 |
| claude-opus [jobs=1] | claude | claude-opus-5-5 | high | lua | v2 | 1/1 | 10.0 | 3223.0 | 16071.0 | 103046.0 | 122350.0 |
| claude-opus [jobs=1] | claude | claude-opus-5-5 | high | ruby/steep | v1 | 1/1 | 6.0 | 3171.0 | 10313.0 | 49830.0 | 63320.0 |
| claude-opus [jobs=1] | claude | claude-opus-5-5 | high | ruby/steep | v2 | 1/1 | 14.0 | 4650.0 | 19378.0 | 166175.0 | 190217.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | perl | v1 | 1/1 | 8.0 | 2750.0 | 22754.0 | 59204.0 | 84716.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | perl | v2 | 1/1 | 8.0 | 2703.0 | 17740.0 | 74718.0 | 95169.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | javascript | v1 | 1/1 | 6.0 | 2397.0 | 9590.0 | 49434.0 | 61427.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | javascript | v2 | 1/1 | 8.0 | 3160.0 | 15255.0 | 78360.0 | 96783.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | python | v1 | 1/1 | 6.0 | 2459.0 | 9593.0 | 49419.0 | 61477.0 |
| claude-sonnet [jobs=1] | claude | claude-sonnet-5-5 | high | python | v2 | 1/1 | 8.0 | 2616.0 | 11942.0 | 78336.0 | 92902.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | perl | v1 | 1/1 | 6.0 | 3948.0 | 11186.0 | 53727.0 | 68867.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | perl | v2 | 1/1 | 12.0 | 5925.0 | 20067.0 | 147127.0 | 173131.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | haskell | v1 | 1/1 | 8.0 | 4452.0 | 12340.0 | 80256.0 | 97056.0 |
| claude-fable [jobs=1] | claude | claude-fable-5-2 | high | haskell | v2 | 1/1 | 10.0 | 7197.0 | 18529.0 | 119725.0 | 145461.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | javascript | v1 | 3/3 | 6.7 | 2960.7 | 8843.7 | 58460.3 | 70271.3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | javascript | v2 | 3/3 | 16.0 | 5323.0 | 15990.0 | 200694.0 | 222023.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ocaml | v1 | 3/3 | 8.7 | 3014.7 | 10435.7 | 79577.3 | 93036.3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ocaml | v2 | 3/3 | 11.3 | 3805.3 | 13404.0 | 126646.7 | 143867.3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | perl | v1 | 3/3 | 10.7 | 3796.7 | 11325.0 | 104263.3 | 119395.7 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | perl | v2 | 3/3 | 10.0 | 3491.7 | 13314.7 | 107101.7 | 123918.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | c | v1 | 3/3 | 6.7 | 5352.3 | 16817.3 | 53096.0 | 75272.3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | c | v2 | 3/3 | 10.0 | 5194.7 | 17466.7 | 111181.0 | 133852.3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | python | v1 | 3/3 | 7.3 | 2441.0 | 8587.7 | 65806.7 | 76842.7 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | python | v2 | 3/3 | 11.3 | 3263.0 | 13589.3 | 124208.3 | 141072.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ruby | v1 | 3/3 | 7.3 | 2420.3 | 9767.7 | 64572.7 | 76768.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ruby | v2 | 3/3 | 12.7 | 3581.3 | 12707.0 | 145601.3 | 161902.3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | rust | v1 | 3/3 | 6.0 | 3674.7 | 15706.3 | 48992.3 | 68379.3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | rust | v2 | 3/3 | 10.0 | 5738.3 | 18561.0 | 118372.0 | 142681.3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | rust | v1 | 3/3 | 6.0 | 2810.3 | 10086.3 | 49653.0 | 62555.7 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | rust | v2 | 3/3 | 11.3 | 4047.3 | 13987.7 | 128331.3 | 146377.7 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | typescript | v1 | 3/3 | 10.0 | 4000.0 | 11584.3 | 94364.0 | 109958.3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | typescript | v2 | 3/3 | 8.7 | 2911.3 | 13050.7 | 87403.0 | 103373.7 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | python | v1 | 3/3 | 6.0 | 3156.7 | 10484.7 | 53725.0 | 67372.3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | python | v2 | 3/3 | 10.0 | 4803.0 | 15057.7 | 115686.3 | 135557.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | scheme | v1 | 3/3 | 6.0 | 3308.3 | 10477.0 | 49477.7 | 63269.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | scheme | v2 | 3/3 | 10.0 | 3541.7 | 13553.7 | 108506.0 | 125611.3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | python/mypy | v1 | 3/3 | 7.3 | 3288.7 | 10367.7 | 64777.7 | 78441.3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | python/mypy | v2 | 3/3 | 8.0 | 2969.7 | 16087.0 | 76841.7 | 95906.3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ocaml | v1 | 3/3 | 7.3 | 4571.0 | 12079.3 | 71240.3 | 87898.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ocaml | v2 | 3/3 | 12.7 | 4936.0 | 15536.0 | 150456.3 | 170941.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | go | v1 | 3/3 | 6.0 | 3118.0 | 10300.3 | 53744.0 | 67168.3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | go | v2 | 3/3 | 9.3 | 4994.3 | 15410.3 | 105919.0 | 126333.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | python/mypy | v1 | 3/3 | 7.3 | 3465.0 | 10816.0 | 65173.0 | 79461.3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | python/mypy | v2 | 3/3 | 12.7 | 4509.3 | 18879.0 | 146145.0 | 169546.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | haskell | v1 | 3/3 | 8.0 | 3068.3 | 10907.0 | 73200.0 | 87183.3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | haskell | v2 | 3/3 | 12.0 | 3673.3 | 13367.7 | 136003.3 | 153056.3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | typescript | v1 | 3/3 | 13.3 | 8782.0 | 17744.0 | 157077.7 | 183617.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | typescript | v2 | 3/3 | 12.7 | 6540.3 | 21013.7 | 168979.0 | 196545.7 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | go | v1 | 3/3 | 8.0 | 2946.7 | 10148.0 | 67299.0 | 80401.7 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | go | v2 | 3/3 | 8.0 | 3126.3 | 13064.3 | 78802.3 | 95001.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | javascript | v1 | 3/3 | 8.0 | 4663.7 | 12498.0 | 80014.0 | 97183.7 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | javascript | v2 | 3/3 | 11.3 | 5392.0 | 16182.0 | 134784.0 | 156369.3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ruby/steep | v1 | 3/3 | 8.0 | 3583.3 | 11054.3 | 73354.0 | 87999.7 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ruby/steep | v2 | 3/3 | 9.3 | 3738.0 | 17359.0 | 94889.0 | 115995.3 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | lua | v1 | 3/3 | 6.7 | 2508.7 | 8471.7 | 58154.7 | 69141.7 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | lua | v2 | 3/3 | 8.0 | 2762.7 | 14091.7 | 78156.3 | 95018.7 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | haskell | v1 | 3/3 | 8.0 | 4073.3 | 11461.3 | 72258.0 | 87800.7 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | haskell | v2 | 3/3 | 8.0 | 3195.0 | 13564.7 | 79253.0 | 96020.7 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ruby/steep | v1 | 3/3 | 10.0 | 6172.3 | 13858.3 | 110071.0 | 130111.7 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ruby/steep | v2 | 3/3 | 12.0 | 6580.7 | 22948.3 | 153882.0 | 183423.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | scheme | v1 | 3/3 | 10.7 | 3760.0 | 10753.7 | 106366.7 | 120891.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | scheme | v2 | 3/3 | 12.0 | 4155.7 | 14120.0 | 136903.0 | 155190.7 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | go | v1 | 3/3 | 6.0 | 2872.0 | 8872.3 | 50909.7 | 62660.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | go | v2 | 3/3 | 10.7 | 4352.3 | 14249.7 | 118038.3 | 136651.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | scheme | v1 | 3/3 | 8.0 | 8088.3 | 15684.3 | 84192.0 | 107972.7 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | scheme | v2 | 3/3 | 10.7 | 5724.0 | 16938.0 | 126779.3 | 149452.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | java | v1 | 3/3 | 7.3 | 3628.0 | 11073.0 | 65522.0 | 80230.3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | java | v2 | 3/3 | 12.0 | 4721.7 | 15661.7 | 140079.7 | 160475.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | java | v1 | 3/3 | 6.7 | 4339.0 | 10394.3 | 58554.0 | 73294.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | java | v2 | 3/3 | 10.7 | 3279.0 | 13797.7 | 114148.7 | 131236.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | c | v1 | 3/3 | 8.0 | 4341.3 | 11783.7 | 73877.3 | 90010.3 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | c | v2 | 3/3 | 12.0 | 5013.3 | 16201.0 | 143444.3 | 164670.7 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | typescript | v1 | 3/3 | 8.7 | 3811.7 | 11232.3 | 81085.0 | 96137.7 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | typescript | v2 | 3/3 | 12.7 | 4229.7 | 15075.3 | 150189.0 | 169506.7 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ocaml | v1 | 3/3 | 8.7 | 2967.3 | 9150.0 | 79804.0 | 91930.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ocaml | v2 | 3/3 | 10.7 | 3161.3 | 12590.7 | 111552.7 | 127315.3 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | lua | v1 | 3/3 | 6.0 | 3591.7 | 10889.0 | 53820.3 | 68307.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | lua | v2 | 3/3 | 10.0 | 5180.0 | 15362.0 | 115870.0 | 136422.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | perl | v1 | 2/2 | 8.0 | 3045.0 | 10323.5 | 72673.0 | 86049.5 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | perl | v2 | 2/2 | 8.0 | 2771.0 | 14251.5 | 78347.0 | 95377.5 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | java | v1 | 2/2 | 6.0 | 4193.0 | 11425.5 | 53876.5 | 69501.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | java | v2 | 2/2 | 9.0 | 4819.5 | 16045.0 | 102020.5 | 122894.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | python/mypy | v1 | 2/2 | 6.0 | 4559.5 | 12046.5 | 53833.0 | 70445.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | python/mypy | v2 | 2/2 | 10.0 | 8559.5 | 23343.5 | 117418.0 | 149331.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ruby/steep | v1 | 2/2 | 11.0 | 4597.5 | 12955.5 | 111660.5 | 129224.5 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | ruby/steep | v2 | 2/2 | 10.0 | 3920.5 | 17919.5 | 105849.0 | 127699.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | perl | v1 | 2/2 | 6.0 | 4013.0 | 11383.5 | 53727.0 | 69129.5 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | perl | v2 | 2/2 | 10.0 | 4970.0 | 15136.0 | 116060.5 | 136176.5 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | c | v1 | 2/2 | 6.0 | 6041.5 | 13600.5 | 53725.0 | 73373.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | c | v2 | 2/2 | 10.0 | 8588.0 | 21671.5 | 124639.0 | 154908.5 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ruby | v1 | 2/2 | 6.0 | 2686.5 | 10073.5 | 53779.0 | 66545.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | ruby | v2 | 2/2 | 10.0 | 5430.0 | 15597.0 | 115447.0 | 136484.0 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | haskell | v1 | 2/2 | 6.0 | 5954.0 | 14023.5 | 54271.0 | 74254.5 |
| claude-fable [jobs=5] | claude | claude-fable-5-2 | high | haskell | v2 | 2/2 | 10.0 | 6473.0 | 17475.5 | 119106.5 | 143065.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | rust | v1 | 2/2 | 6.0 | 2960.0 | 10108.0 | 49437.0 | 62511.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | rust | v2 | 2/2 | 10.0 | 2978.5 | 12844.0 | 103475.5 | 119308.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | lua | v1 | 2/2 | 8.0 | 3360.5 | 10767.5 | 72811.0 | 86947.0 |
| claude-opus [jobs=5] | claude | claude-opus-5-5 | high | lua | v2 | 2/2 | 10.0 | 3881.0 | 13261.5 | 107636.0 | 124788.5 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | javascript | v1 | 2/2 | 7.0 | 2841.5 | 8208.5 | 62313.0 | 73370.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | javascript | v2 | 2/2 | 8.0 | 2757.0 | 14456.0 | 78372.5 | 95593.5 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | python | v1 | 2/2 | 6.0 | 2576.0 | 9763.0 | 49412.5 | 61757.5 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | python | v2 | 2/2 | 10.0 | 3079.5 | 13009.5 | 107419.5 | 123518.5 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ruby | v1 | 2/2 | 6.0 | 2188.0 | 5750.0 | 53157.0 | 61101.0 |
| claude-sonnet [jobs=5] | claude | claude-sonnet-5-5 | high | ruby | v2 | 2/2 | 8.0 | 2520.5 | 13567.0 | 78011.5 | 94107.0 |

## Raw Phases
| Configuration | Harness | Model | Effort | Language | Trial | Phase | Status | Retries | Agent Success | Exit Code | Seconds | LOC | Tests Passed/Total | Tests Failed | Tests Success | Valid Pass | Usage Complete | Input | Output | Cache Create | Cache Read | Total Tokens | API-equivalent Cost |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| claude-fable | claude | claude-fable-5-2 | high | java | 1 | v1 | completed | 0 | true | 0 | 50.385 | 185 | 11/11 | 0 | true | true | true | 8 | 4731 | 26435 | 65515 | 96689 | $0.4668 |
| claude-fable | claude | claude-fable-5-2 | high | java | 1 | v2 | completed | 0 | true | 0 | 42.845 | 321 | 30/30 | 0 | true | true | true | 8 | 4207 | 18797 | 81193 | 104205 | $0.3726 |
| claude-fable | claude | claude-fable-5-2 | high | python/mypy | 1 | v1 | completed | 0 | true | 0 | 64.286 | 202 | 11/11 | 0 | true | true | true | 8 | 5905 | 13884 | 80990 | 100787 | $0.3913 |
| claude-fable | claude | claude-fable-5-2 | high | python/mypy | 1 | v2 | completed | 0 | true | 0 | 63.903 | 309 | 30/30 | 0 | true | true | true | 10 | 5598 | 20005 | 114573 | 140186 | $0.4470 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | rust | 1 | v1 | completed | 0 | true | 0 | 24.206 | 162 | 11/11 | 0 | true | true | true | 10 | 3533 | 23636 | 82737 | 109916 | $0.1027 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | rust | 1 | v2 | completed | 0 | true | 0 | 24.892 | 332 | 30/30 | 0 | true | true | true | 10 | 3483 | 17278 | 97731 | 118502 | $0.0878 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby | 1 | v1 | completed | 0 | true | 0 | 21.095 | 117 | 11/11 | 0 | true | true | true | 6 | 2268 | 9510 | 49473 | 61257 | $0.0514 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby | 1 | v2 | completed | 0 | true | 0 | 20.079 | 227 | 30/30 | 0 | true | true | true | 8 | 2574 | 13937 | 78039 | 94558 | $0.0684 |
| claude-fable | claude | claude-fable-5-2 | high | c | 1 | v1 | completed | 0 | true | 0 | 63.586 | 357 | 11/11 | 0 | true | true | true | 6 | 6951 | 14506 | 53725 | 75188 | $0.4339 |
| claude-fable | claude | claude-fable-5-2 | high | c | 1 | v2 | completed | 0 | true | 0 | 110.996 | 619 | 30/30 | 0 | true | true | true | 12 | 11032 | 24880 | 169527 | 205451 | $0.7241 |
| claude-fable | claude | claude-fable-5-2 | high | ruby | 1 | v1 | completed | 0 | true | 0 | 36.518 | 131 | 11/11 | 0 | true | true | true | 6 | 3339 | 10757 | 53779 | 67881 | $0.2519 |
| claude-fable | claude | claude-fable-5-2 | high | ruby | 1 | v2 | completed | 0 | true | 0 | 56.113 | 230 | 30/30 | 0 | true | true | true | 10 | 4504 | 17031 | 117398 | 138943 | $0.3740 |
| claude-opus | claude | claude-opus-5-5 | high | lua | 1 | v1 | completed | 0 | true | 0 | 23.644 | 147 | 11/11 | 0 | true | true | true | 6 | 2549 | 22456 | 36899 | 61910 | $0.1707 |
| claude-opus | claude | claude-opus-5-5 | high | lua | 1 | v2 | completed | 0 | true | 0 | 30.404 | 269 | 30/30 | 0 | true | true | true | 10 | 3223 | 16071 | 103046 | 122350 | $0.1655 |
| claude-opus | claude | claude-opus-5-5 | high | ruby/steep | 1 | v1 | completed | 0 | true | 0 | 37.106 | 166 | 11/11 | 0 | true | true | true | 6 | 3171 | 10313 | 49830 | 63320 | $0.1250 |
| claude-opus | claude | claude-opus-5-5 | high | ruby/steep | 1 | v2 | completed | 0 | true | 0 | 54.235 | 322 | 30/30 | 0 | true | true | true | 14 | 4650 | 19378 | 166175 | 190217 | $0.2232 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | perl | 1 | v1 | completed | 0 | true | 0 | 20.308 | 136 | 11/11 | 0 | true | true | true | 8 | 2750 | 22754 | 59204 | 84716 | $0.0903 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | perl | 1 | v2 | completed | 0 | true | 0 | 19.675 | 244 | 30/30 | 0 | true | true | true | 8 | 2703 | 17740 | 74718 | 95169 | $0.0789 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | javascript | 1 | v1 | completed | 0 | true | 0 | 16.553 | 115 | 11/11 | 0 | true | true | true | 6 | 2397 | 9590 | 49434 | 61427 | $0.0529 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | javascript | 1 | v2 | completed | 0 | true | 0 | 23.512 | 221 | 30/30 | 0 | true | true | true | 8 | 3160 | 15255 | 78360 | 96783 | $0.0776 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python | 1 | v1 | completed | 0 | true | 0 | 16.928 | 141 | 11/11 | 0 | true | true | true | 6 | 2459 | 9593 | 49419 | 61477 | $0.0535 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python | 1 | v2 | completed | 0 | true | 0 | 18.822 | 259 | 30/30 | 0 | true | true | true | 8 | 2616 | 11942 | 78336 | 92902 | $0.0639 |
| claude-fable | claude | claude-fable-5-2 | high | perl | 1 | v1 | completed | 0 | true | 0 | 40.894 | 154 | 11/11 | 0 | true | true | true | 6 | 3948 | 11186 | 53727 | 68867 | $0.2806 |
| claude-fable | claude | claude-fable-5-2 | high | perl | 1 | v2 | completed | 0 | true | 0 | 62.497 | 286 | 30/30 | 0 | true | true | true | 12 | 5925 | 20067 | 147127 | 173131 | $0.4672 |
| claude-fable | claude | claude-fable-5-2 | high | haskell | 1 | v1 | completed | 0 | true | 0 | 55.485 | 148 | 11/11 | 0 | true | true | true | 8 | 4452 | 12340 | 80256 | 97056 | $0.3176 |
| claude-fable | claude | claude-fable-5-2 | high | haskell | 1 | v2 | completed | 0 | true | 0 | 78.62 | 258 | 30/30 | 0 | true | true | true | 10 | 7197 | 18529 | 119725 | 145461 | $0.4972 |
| claude-opus | claude | claude-opus-5-5 | high | javascript | 1 | v1 | completed | 1 | true | 0 | 26.328 | 146 | 11/11 | 0 | true | true | true | 6 | 3020 | 6194 | 53439 | 62659 | $0.1021 |
| claude-opus | claude | claude-opus-5-5 | high | javascript | 1 | v2 | completed | 0 | true | 0 | 69.754 | 261 | 30/30 | 0 | true | true | true | 18 | 6266 | 17526 | 234738 | 258548 | $0.2600 |
| claude-opus | claude | claude-opus-5-5 | high | ocaml | 1 | v1 | completed | 0 | true | 0 | 30.674 | 129 | 11/11 | 0 | true | true | true | 8 | 3068 | 10484 | 72549 | 86109 | $0.1283 |
| claude-opus | claude | claude-opus-5-5 | high | ocaml | 1 | v2 | completed | 0 | true | 0 | 34.606 | 222 | 30/30 | 0 | true | true | true | 10 | 3260 | 12708 | 107550 | 123528 | $0.1503 |
| claude-opus | claude | claude-opus-5-5 | high | perl | 1 | v1 | completed | 0 | true | 0 | 36.391 | 140 | 11/11 | 0 | true | true | true | 10 | 3709 | 11415 | 96439 | 111573 | $0.1506 |
| claude-opus | claude | claude-opus-5-5 | high | perl | 1 | v2 | completed | 0 | true | 0 | 33.767 | 239 | 30/30 | 0 | true | true | true | 10 | 3379 | 12625 | 107355 | 123369 | $0.1522 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | c | 1 | v1 | completed | 0 | true | 0 | 25.493 | 178 | 11/11 | 0 | true | true | true | 6 | 4085 | 24094 | 36596 | 64781 | $0.1048 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | c | 1 | v2 | completed | 0 | true | 0 | 32.866 | 373 | 30/30 | 0 | true | true | true | 10 | 4988 | 19396 | 108331 | 132725 | $0.1092 |
| claude-opus | claude | claude-opus-5-5 | high | python | 1 | v1 | completed | 0 | true | 0 | 23.579 | 131 | 11/11 | 0 | true | true | true | 8 | 2479 | 9949 | 71985 | 84421 | $0.1138 |
| claude-opus | claude | claude-opus-5-5 | high | python | 1 | v2 | completed | 0 | true | 0 | 37.833 | 242 | 30/30 | 0 | true | true | true | 12 | 3558 | 16390 | 131212 | 151172 | $0.1794 |
| claude-opus | claude | claude-opus-5-5 | high | ruby | 1 | v1 | completed | 0 | true | 0 | 23.541 | 134 | 11/11 | 0 | true | true | true | 6 | 2235 | 9470 | 49679 | 61390 | $0.1020 |
| claude-opus | claude | claude-opus-5-5 | high | ruby | 1 | v2 | completed | 0 | true | 0 | 43.888 | 238 | 30/30 | 0 | true | true | true | 14 | 3732 | 13090 | 162504 | 179340 | $0.1726 |
| claude-fable | claude | claude-fable-5-2 | high | rust | 1 | v1 | completed | 0 | true | 0 | 39.903 | 180 | 11/11 | 0 | true | true | true | 6 | 4030 | 25795 | 39491 | 69322 | $0.4271 |
| claude-fable | claude | claude-fable-5-2 | high | rust | 1 | v2 | completed | 0 | true | 0 | 73.492 | 364 | 30/30 | 0 | true | true | true | 10 | 6545 | 21655 | 116494 | 144704 | $0.5017 |
| claude-opus | claude | claude-opus-5-5 | high | rust | 1 | v1 | completed | 0 | true | 0 | 23.886 | 156 | 11/11 | 0 | true | true | true | 6 | 2711 | 9966 | 49673 | 62356 | $0.1140 |
| claude-opus | claude | claude-opus-5-5 | high | rust | 1 | v2 | completed | 0 | true | 0 | 41.285 | 315 | 30/30 | 0 | true | true | true | 12 | 4361 | 14166 | 139091 | 157630 | $0.1859 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | typescript | 1 | v1 | completed | 0 | true | 0 | 26.265 | 123 | 11/11 | 0 | true | true | true | 8 | 3545 | 10723 | 70161 | 84437 | $0.0693 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | typescript | 1 | v2 | completed | 0 | true | 0 | 24.177 | 230 | 30/30 | 0 | true | true | true | 10 | 3063 | 13077 | 103556 | 119706 | $0.0737 |
| claude-fable | claude | claude-fable-5-2 | high | python | 1 | v1 | completed | 0 | true | 0 | 34.827 | 153 | 11/11 | 0 | true | true | true | 6 | 3408 | 10704 | 53725 | 67843 | $0.2542 |
| claude-fable | claude | claude-fable-5-2 | high | python | 1 | v2 | completed | 0 | true | 0 | 52.999 | 290 | 30/30 | 0 | true | true | true | 10 | 5093 | 15720 | 116600 | 137423 | $0.3843 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | scheme | 1 | v1 | completed | 0 | true | 0 | 24.151 | 114 | 11/11 | 0 | true | true | true | 6 | 3249 | 10376 | 49476 | 63107 | $0.0634 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | scheme | 1 | v2 | completed | 0 | true | 0 | 25.566 | 212 | 30/30 | 0 | true | true | true | 10 | 3436 | 13477 | 108336 | 125259 | $0.0789 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python/mypy | 1 | v1 | completed | 0 | true | 0 | 22.672 | 160 | 11/11 | 0 | true | true | true | 6 | 3233 | 10302 | 49527 | 63068 | $0.0630 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python/mypy | 1 | v2 | completed | 0 | true | 0 | 21.287 | 294 | 30/30 | 0 | true | true | true | 8 | 3189 | 16367 | 75369 | 94933 | $0.0804 |
| claude-fable | claude | claude-fable-5-2 | high | ocaml | 1 | v1 | completed | 0 | true | 0 | 58.529 | 135 | 11/11 | 0 | true | true | true | 10 | 6209 | 13814 | 106113 | 126146 | $0.4078 |
| claude-fable | claude | claude-fable-5-2 | high | ocaml | 1 | v2 | completed | 0 | true | 0 | 56.895 | 273 | 30/30 | 0 | true | true | true | 12 | 5301 | 15304 | 140454 | 161071 | $0.3933 |
| claude-fable | claude | claude-fable-5-2 | high | go | 1 | v1 | completed | 0 | true | 0 | 29.841 | 182 | 11/11 | 0 | true | true | true | 6 | 3040 | 10243 | 53744 | 67033 | $0.2348 |
| claude-fable | claude | claude-fable-5-2 | high | go | 1 | v2 | completed | 0 | true | 0 | 45.108 | 367 | 30/30 | 0 | true | true | true | 8 | 4360 | 14457 | 83875 | 102700 | $0.3358 |
| claude-opus | claude | claude-opus-5-5 | high | python/mypy | 1 | v1 | completed | 0 | true | 0 | 31.837 | 155 | 11/11 | 0 | true | true | true | 8 | 3398 | 10811 | 72804 | 87021 | $0.1366 |
| claude-opus | claude | claude-opus-5-5 | high | python/mypy | 1 | v2 | completed | 0 | true | 0 | 36.828 | 281 | 30/30 | 0 | true | true | true | 10 | 4001 | 18112 | 106040 | 128163 | $0.1918 |
| claude-opus | claude | claude-opus-5-5 | high | haskell | 1 | v1 | completed | 0 | true | 0 | 27.307 | 110 | 11/11 | 0 | true | true | true | 8 | 2764 | 10628 | 73252 | 86652 | $0.1231 |
| claude-opus | claude | claude-opus-5-5 | high | haskell | 1 | v2 | completed | 0 | true | 0 | 34.842 | 186 | 30/30 | 0 | true | true | true | 12 | 3165 | 12511 | 135717 | 151405 | $0.1530 |
| claude-fable | claude | claude-fable-5-2 | high | typescript | 1 | v1 | completed | 0 | true | 0 | 96.456 | 498 | 11/11 | 0 | true | true | true | 14 | 9382 | 18789 | 166555 | 194740 | $0.5966 |
| claude-fable | claude | claude-fable-5-2 | high | typescript | 1 | v2 | completed | 0 | true | 0 | 81.459 | 790 | 30/30 | 0 | true | true | true | 14 | 7514 | 22323 | 191130 | 220981 | $0.5621 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | go | 1 | v1 | completed | 0 | true | 0 | 20.005 | 164 | 11/11 | 0 | true | true | true | 8 | 2898 | 10112 | 67299 | 80317 | $0.0610 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | go | 1 | v2 | completed | 0 | true | 0 | 19.905 | 359 | 30/30 | 0 | true | true | true | 8 | 3145 | 12999 | 78692 | 94844 | $0.0718 |
| claude-fable | claude | claude-fable-5-2 | high | javascript | 1 | v1 | completed | 0 | true | 0 | 38.432 | 158 | 11/11 | 0 | true | true | true | 6 | 3862 | 11229 | 53742 | 68839 | $0.2776 |
| claude-fable | claude | claude-fable-5-2 | high | javascript | 1 | v2 | completed | 0 | true | 0 | 51.871 | 278 | 30/30 | 0 | true | true | true | 10 | 4746 | 15454 | 115535 | 135745 | $0.3676 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby/steep | 1 | v1 | completed | 0 | true | 0 | 32.841 | 241 | 11/11 | 0 | true | true | true | 8 | 4053 | 11684 | 74134 | 89879 | $0.0772 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby/steep | 1 | v2 | completed | 0 | true | 0 | 25.94 | 378 | 30/30 | 0 | true | true | true | 8 | 3569 | 17526 | 76150 | 97253 | $0.0871 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | lua | 1 | v1 | completed | 0 | true | 0 | 16.742 | 136 | 11/11 | 0 | true | true | true | 6 | 2425 | 9571 | 49470 | 61472 | $0.0531 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | lua | 1 | v2 | completed | 0 | true | 0 | 19.54 | 249 | 30/30 | 0 | true | true | true | 8 | 2750 | 13913 | 78169 | 94840 | $0.0701 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | haskell | 1 | v1 | completed | 0 | true | 0 | 32.489 | 167 | 11/11 | 0 | true | true | true | 8 | 4659 | 12416 | 74265 | 91348 | $0.0851 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | haskell | 1 | v2 | completed | 0 | true | 0 | 29.458 | 272 | 30/30 | 0 | true | true | true | 8 | 3963 | 14757 | 79786 | 98514 | $0.0845 |
| claude-fable | claude | claude-fable-5-2 | high | ruby/steep | 1 | v1 | completed | 0 | true | 0 | 54.791 | 293 | 11/11 | 0 | true | true | true | 8 | 5374 | 12772 | 80425 | 98579 | $0.3588 |
| claude-fable | claude | claude-fable-5-2 | high | ruby/steep | 1 | v2 | completed | 0 | true | 0 | 68.389 | 470 | 30/30 | 0 | true | true | true | 10 | 6058 | 21468 | 116358 | 143894 | $0.4804 |
| claude-opus | claude | claude-opus-5-5 | high | scheme | 1 | v1 | completed | 0 | true | 0 | 43.03 | 132 | 11/11 | 0 | true | true | true | 14 | 4376 | 12839 | 143473 | 160702 | $0.1805 |
| claude-opus | claude | claude-opus-5-5 | high | scheme | 1 | v2 | completed | 0 | true | 0 | 43.462 | 242 | 30/30 | 0 | true | true | true | 12 | 4521 | 14872 | 137744 | 157149 | $0.1924 |
| claude-opus | claude | claude-opus-5-5 | high | go | 1 | v1 | completed | 0 | true | 0 | 25.524 | 195 | 11/11 | 0 | true | true | true | 6 | 2881 | 10132 | 49644 | 62663 | $0.1182 |
| claude-opus | claude | claude-opus-5-5 | high | go | 1 | v2 | completed | 0 | true | 0 | 44.702 | 371 | 30/30 | 0 | true | true | true | 12 | 4699 | 14691 | 137328 | 156730 | $0.1949 |
| claude-fable | claude | claude-fable-5-2 | high | scheme | 1 | v1 | completed | 0 | true | 0 | 96.265 | 225 | 11/11 | 0 | true | true | true | 8 | 9208 | 17457 | 83671 | 110344 | $0.5597 |
| claude-fable | claude | claude-fable-5-2 | high | scheme | 1 | v2 | completed | 0 | true | 0 | 70.768 | 373 | 30/30 | 0 | true | true | true | 10 | 6731 | 18998 | 120875 | 146614 | $0.4835 |
| claude-opus | claude | claude-opus-5-5 | high | java | 1 | v1 | completed | 0 | true | 0 | 32.462 | 170 | 11/11 | 0 | true | true | true | 8 | 3738 | 11234 | 73504 | 88484 | $0.1457 |
| claude-opus | claude | claude-opus-5-5 | high | java | 1 | v2 | completed | 0 | true | 0 | 44.869 | 306 | 30/30 | 0 | true | true | true | 12 | 4566 | 15681 | 139594 | 159853 | $0.1977 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | java | 1 | v1 | completed | 0 | true | 0 | 26.739 | 152 | 11/11 | 0 | true | true | true | 6 | 3424 | 10642 | 49565 | 63637 | $0.0658 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | java | 1 | v2 | completed | 0 | true | 0 | 23.928 | 269 | 30/30 | 0 | true | true | true | 10 | 3204 | 13785 | 104119 | 121118 | $0.0769 |
| claude-opus | claude | claude-opus-5-5 | high | c | 1 | v1 | completed | 0 | true | 0 | 36.239 | 220 | 11/11 | 0 | true | true | true | 8 | 4254 | 11744 | 73790 | 89796 | $0.1586 |
| claude-opus | claude | claude-opus-5-5 | high | c | 1 | v2 | completed | 0 | true | 0 | 44.893 | 392 | 30/30 | 0 | true | true | true | 12 | 4853 | 15824 | 148275 | 168964 | $0.2059 |
| claude-opus | claude | claude-opus-5-5 | high | typescript | 1 | v1 | completed | 0 | true | 0 | 38.363 | 164 | 11/11 | 0 | true | true | true | 8 | 3680 | 11076 | 73094 | 87858 | $0.1436 |
| claude-opus | claude | claude-opus-5-5 | high | typescript | 1 | v2 | completed | 0 | true | 0 | 45.013 | 297 | 30/30 | 0 | true | true | true | 12 | 4585 | 15255 | 139008 | 158860 | $0.1958 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ocaml | 1 | v1 | completed | 0 | true | 0 | 19.72 | 89 | 11/11 | 0 | true | true | true | 6 | 2832 | 10165 | 49496 | 62499 | $0.0587 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ocaml | 1 | v2 | completed | 0 | true | 0 | 19.927 | 167 | 30/30 | 0 | true | true | true | 10 | 2698 | 12371 | 102539 | 117618 | $0.0682 |
| claude-fable | claude | claude-fable-5-2 | high | lua | 1 | v1 | completed | 0 | true | 0 | 45.618 | 141 | 11/11 | 0 | true | true | true | 6 | 4533 | 11897 | 53816 | 70252 | $0.3111 |
| claude-fable | claude | claude-fable-5-2 | high | lua | 1 | v2 | completed | 0 | true | 0 | 49.868 | 272 | 30/30 | 0 | true | true | true | 10 | 4793 | 14927 | 115295 | 135025 | $0.3641 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python/mypy | 2 | v1 | completed | 0 | true | 0 | 20.99 | 146 | 11/11 | 0 | true | true | true | 6 | 2947 | 10082 | 49514 | 62549 | $0.0596 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python/mypy | 2 | v2 | completed | 0 | true | 0 | 19.521 | 266 | 30/30 | 0 | true | true | true | 8 | 2850 | 15866 | 75232 | 93956 | $0.0757 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | lua | 2 | v1 | completed | 0 | true | 0 | 20.516 | 136 | 11/11 | 0 | true | true | true | 8 | 2695 | 6264 | 75524 | 84491 | $0.0502 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | lua | 2 | v2 | completed | 0 | true | 0 | 20.197 | 260 | 30/30 | 0 | true | true | true | 8 | 2880 | 14520 | 78127 | 95535 | $0.0729 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | perl | 2 | v1 | completed | 0 | true | 0 | 26.831 | 146 | 11/11 | 0 | true | true | true | 10 | 3537 | 10905 | 95871 | 110323 | $0.0722 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | perl | 2 | v2 | completed | 0 | true | 0 | 20.312 | 257 | 30/30 | 0 | true | true | true | 8 | 2919 | 14447 | 78400 | 95774 | $0.0732 |
| claude-opus | claude | claude-opus-5-5 | high | rust | 2 | v1 | completed | 0 | true | 0 | 24.993 | 155 | 11/11 | 0 | true | true | true | 6 | 2818 | 10088 | 49643 | 62555 | $0.1168 |
| claude-opus | claude | claude-opus-5-5 | high | rust | 2 | v2 | completed | 0 | true | 0 | 46.353 | 300 | 30/30 | 0 | true | true | true | 12 | 4315 | 14633 | 137642 | 156602 | $0.1870 |
| claude-fable | claude | claude-fable-5-2 | high | ocaml | 2 | v1 | completed | 0 | true | 0 | 35.199 | 127 | 11/11 | 0 | true | true | true | 6 | 3516 | 10722 | 53798 | 68042 | $0.2587 |
| claude-fable | claude | claude-fable-5-2 | high | ocaml | 2 | v2 | completed | 0 | true | 0 | 58.394 | 266 | 30/30 | 0 | true | true | true | 12 | 5457 | 16194 | 141876 | 163539 | $0.4087 |
| claude-opus | claude | claude-opus-5-5 | high | go | 2 | v1 | completed | 0 | true | 0 | 25.416 | 177 | 11/11 | 0 | true | true | true | 6 | 2964 | 6379 | 53441 | 62790 | $0.1019 |
| claude-opus | claude | claude-opus-5-5 | high | go | 2 | v2 | completed | 0 | true | 0 | 35.683 | 350 | 30/30 | 0 | true | true | true | 8 | 3968 | 13358 | 79038 | 96372 | $0.1620 |
| claude-opus | claude | claude-opus-5-5 | high | ocaml | 2 | v1 | completed | 0 | true | 0 | 32.915 | 91 | 11/11 | 0 | true | true | true | 10 | 3055 | 10464 | 93638 | 107167 | $0.1322 |
| claude-opus | claude | claude-opus-5-5 | high | ocaml | 2 | v2 | completed | 0 | true | 0 | 36.038 | 159 | 30/30 | 0 | true | true | true | 12 | 3660 | 12905 | 136217 | 152794 | $0.1650 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | java | 2 | v1 | completed | 0 | true | 0 | 27.305 | 170 | 11/11 | 0 | true | true | true | 6 | 3557 | 7228 | 53199 | 63990 | $0.0590 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | java | 2 | v2 | completed | 0 | true | 0 | 28.442 | 303 | 30/30 | 0 | true | true | true | 12 | 3610 | 14155 | 134438 | 152215 | $0.0850 |
| claude-fable | claude | claude-fable-5-2 | high | typescript | 2 | v1 | completed | 0 | true | 0 | 79.639 | 519 | 11/11 | 0 | true | true | true | 10 | 8114 | 15981 | 106862 | 130967 | $0.5058 |
| claude-fable | claude | claude-fable-5-2 | high | typescript | 2 | v2 | completed | 0 | true | 0 | 68.355 | 822 | 30/30 | 0 | true | true | true | 12 | 5995 | 20712 | 157845 | 184564 | $0.4786 |
| claude-fable | claude | claude-fable-5-2 | high | go | 2 | v1 | completed | 0 | true | 0 | 32.108 | 211 | 11/11 | 0 | true | true | true | 6 | 3266 | 10467 | 53744 | 67483 | $0.2461 |
| claude-fable | claude | claude-fable-5-2 | high | go | 2 | v2 | completed | 0 | true | 0 | 55.306 | 421 | 30/30 | 0 | true | true | true | 10 | 5535 | 16258 | 117420 | 139223 | $0.4075 |
| claude-opus | claude | claude-opus-5-5 | high | haskell | 2 | v1 | completed | 0 | true | 0 | 32.564 | 114 | 11/11 | 0 | true | true | true | 8 | 3292 | 11143 | 73263 | 87706 | $0.1362 |
| claude-opus | claude | claude-opus-5-5 | high | haskell | 2 | v2 | completed | 0 | true | 0 | 43.796 | 212 | 30/30 | 0 | true | true | true | 12 | 4120 | 14352 | 137167 | 155651 | $0.1816 |
| claude-fable | claude | claude-fable-5-2 | high | python | 2 | v1 | completed | 0 | true | 0 | 26.661 | 139 | 11/11 | 0 | true | true | true | 6 | 2591 | 9850 | 53725 | 66172 | $0.2129 |
| claude-fable | claude | claude-fable-5-2 | high | python | 2 | v2 | completed | 0 | true | 0 | 46.933 | 263 | 30/30 | 0 | true | true | true | 10 | 4303 | 14241 | 114557 | 133111 | $0.3375 |
| claude-fable | claude | claude-fable-5-2 | high | java | 2 | v1 | completed | 0 | true | 0 | 34.797 | 176 | 11/11 | 0 | true | true | true | 6 | 3727 | 10978 | 53876 | 68587 | $0.2697 |
| claude-fable | claude | claude-fable-5-2 | high | java | 2 | v2 | completed | 0 | true | 0 | 45.965 | 314 | 30/30 | 0 | true | true | true | 8 | 4247 | 15132 | 84642 | 104029 | $0.3382 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 27.493 | 223 | 11/11 | 0 | true | true | true | 8 | 3365 | 10858 | 73057 | 87288 | $0.0681 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 35.832 | 380 | 30/30 | 0 | true | true | true | 10 | 4340 | 17914 | 105859 | 128123 | $0.0988 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | typescript | 2 | v1 | completed | 0 | true | 0 | 33.034 | 164 | 11/11 | 0 | true | true | true | 12 | 4324 | 12182 | 118549 | 135067 | $0.0856 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | typescript | 2 | v2 | completed | 0 | true | 0 | 20.656 | 282 | 30/30 | 0 | true | true | true | 8 | 2928 | 13138 | 79470 | 95544 | $0.0701 |
| claude-fable | claude | claude-fable-5-2 | high | javascript | 2 | v1 | completed | 0 | true | 0 | 67.389 | 168 | 11/11 | 0 | true | true | true | 10 | 6292 | 14400 | 107228 | 127930 | $0.4172 |
| claude-fable | claude | claude-fable-5-2 | high | javascript | 2 | v2 | completed | 0 | true | 0 | 65.527 | 270 | 30/30 | 0 | true | true | true | 12 | 6100 | 16871 | 145018 | 168001 | $0.4418 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | scheme | 2 | v1 | completed | 0 | true | 0 | 23.285 | 127 | 11/11 | 0 | true | true | true | 6 | 3176 | 10435 | 49477 | 63094 | $0.0628 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | scheme | 2 | v2 | completed | 0 | true | 0 | 26.419 | 208 | 30/30 | 0 | true | true | true | 10 | 3503 | 13412 | 108330 | 125255 | $0.0794 |
| claude-fable | claude | claude-fable-5-2 | high | scheme | 2 | v1 | completed | 0 | true | 0 | 94.849 | 181 | 11/11 | 0 | true | true | true | 10 | 8977 | 16071 | 115082 | 140140 | $0.5429 |
| claude-fable | claude | claude-fable-5-2 | high | scheme | 2 | v2 | completed | 0 | true | 0 | 63.32 | 306 | 30/30 | 0 | true | true | true | 10 | 5906 | 16958 | 118037 | 140911 | $0.4295 |
| claude-fable | claude | claude-fable-5-2 | high | python/mypy | 2 | v1 | completed | 0 | true | 0 | 37.993 | 164 | 11/11 | 0 | true | true | true | 6 | 3898 | 11386 | 53833 | 69123 | $0.2806 |
| claude-fable | claude | claude-fable-5-2 | high | python/mypy | 2 | v2 | completed | 0 | true | 0 | 84.219 | 313 | 30/30 | 0 | true | true | true | 10 | 7628 | 22433 | 117004 | 147075 | $0.5529 |
| claude-opus | claude | claude-opus-5-5 | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 53.622 | 261 | 11/11 | 0 | true | true | true | 12 | 4892 | 12988 | 124631 | 142523 | $0.1878 |
| claude-opus | claude | claude-opus-5-5 | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 41.658 | 384 | 30/30 | 0 | true | true | true | 10 | 4057 | 18381 | 106569 | 129017 | $0.1944 |
| claude-opus | claude | claude-opus-5-5 | high | typescript | 2 | v1 | completed | 0 | true | 0 | 39.325 | 170 | 11/11 | 0 | true | true | true | 10 | 4160 | 11614 | 97037 | 112821 | $0.1607 |
| claude-opus | claude | claude-opus-5-5 | high | typescript | 2 | v2 | completed | 0 | true | 0 | 44.535 | 306 | 30/30 | 0 | true | true | true | 12 | 3976 | 14041 | 138755 | 156784 | $0.1775 |
| claude-fable | claude | claude-fable-5-2 | high | ruby/steep | 2 | v1 | completed | 0 | true | 0 | 53.053 | 290 | 11/11 | 0 | true | true | true | 8 | 5254 | 12629 | 80354 | 98245 | $0.3526 |
| claude-fable | claude | claude-fable-5-2 | high | ruby/steep | 2 | v2 | completed | 0 | true | 0 | 68.154 | 446 | 30/30 | 0 | true | true | true | 10 | 6036 | 22087 | 118208 | 146341 | $0.4860 |
| claude-opus | claude | claude-opus-5-5 | high | ruby | 2 | v1 | completed | 0 | true | 0 | 31.269 | 140 | 11/11 | 0 | true | true | true | 8 | 2583 | 9985 | 72089 | 84665 | $0.1160 |
| claude-opus | claude | claude-opus-5-5 | high | ruby | 2 | v2 | completed | 0 | true | 0 | 43.217 | 251 | 30/30 | 0 | true | true | true | 14 | 4053 | 13189 | 168171 | 185427 | $0.1807 |
| claude-opus | claude | claude-opus-5-5 | high | javascript | 2 | v1 | completed | 0 | true | 0 | 29.284 | 149 | 11/11 | 0 | true | true | true | 8 | 3092 | 10376 | 72302 | 85778 | $0.1282 |
| claude-opus | claude | claude-opus-5-5 | high | javascript | 2 | v2 | completed | 0 | true | 0 | 48.115 | 265 | 30/30 | 0 | true | true | true | 14 | 4212 | 13920 | 166181 | 184327 | $0.1871 |
| claude-fable | claude | claude-fable-5-2 | high | perl | 2 | v1 | completed | 0 | true | 0 | 42.141 | 156 | 11/11 | 0 | true | true | true | 6 | 4199 | 11579 | 53727 | 69511 | $0.2945 |
| claude-fable | claude | claude-fable-5-2 | high | perl | 2 | v2 | completed | 0 | true | 0 | 50.761 | 288 | 30/30 | 0 | true | true | true | 10 | 4717 | 14858 | 115740 | 135325 | $0.3605 |
| claude-fable | claude | claude-fable-5-2 | high | c | 2 | v1 | completed | 0 | true | 0 | 58.07 | 368 | 11/11 | 0 | true | true | true | 6 | 6530 | 14125 | 53725 | 74386 | $0.4132 |
| claude-fable | claude | claude-fable-5-2 | high | c | 2 | v2 | completed | 0 | true | 0 | 102.176 | 691 | 30/30 | 0 | true | true | true | 10 | 10616 | 24017 | 126958 | 161601 | $0.6903 |
| claude-fable | claude | claude-fable-5-2 | high | ruby | 2 | v1 | completed | 0 | true | 0 | 29.129 | 135 | 11/11 | 0 | true | true | true | 6 | 2379 | 9729 | 53779 | 65893 | $0.2033 |
| claude-fable | claude | claude-fable-5-2 | high | ruby | 2 | v2 | completed | 0 | true | 0 | 58.403 | 242 | 30/30 | 0 | true | true | true | 10 | 5150 | 15344 | 115696 | 136200 | $0.3827 |
| claude-fable | claude | claude-fable-5-2 | high | haskell | 2 | v1 | completed | 0 | true | 0 | 54.456 | 161 | 11/11 | 0 | true | true | true | 6 | 5304 | 13385 | 54271 | 72966 | $0.3569 |
| claude-fable | claude | claude-fable-5-2 | high | haskell | 2 | v2 | completed | 0 | true | 0 | 65.858 | 288 | 30/30 | 0 | true | true | true | 10 | 6455 | 17259 | 118687 | 142411 | $0.4546 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | rust | 2 | v1 | completed | 0 | true | 0 | 19.184 | 171 | 11/11 | 0 | true | true | true | 6 | 2936 | 10120 | 49437 | 62499 | $0.0596 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | rust | 2 | v2 | completed | 0 | true | 0 | 21.024 | 313 | 30/30 | 0 | true | true | true | 10 | 2843 | 12694 | 103425 | 118972 | $0.0705 |
| claude-opus | claude | claude-opus-5-5 | high | lua | 2 | v1 | completed | 0 | true | 0 | 35.073 | 165 | 11/11 | 0 | true | true | true | 8 | 3258 | 10666 | 72765 | 86697 | $0.1331 |
| claude-opus | claude | claude-opus-5-5 | high | lua | 2 | v2 | completed | 0 | true | 0 | 37.495 | 282 | 30/30 | 0 | true | true | true | 10 | 3705 | 13041 | 107227 | 123983 | $0.1608 |
| claude-opus | claude | claude-opus-5-5 | high | perl | 2 | v1 | completed | 0 | true | 0 | 34.26 | 138 | 11/11 | 0 | true | true | true | 10 | 3609 | 10728 | 95505 | 109852 | $0.1450 |
| claude-opus | claude | claude-opus-5-5 | high | perl | 2 | v2 | completed | 0 | true | 0 | 35.724 | 225 | 30/30 | 0 | true | true | true | 10 | 3468 | 13365 | 106240 | 123083 | $0.1575 |
| claude-opus | claude | claude-opus-5-5 | high | scheme | 2 | v1 | completed | 0 | true | 0 | 36.68 | 104 | 11/11 | 0 | true | true | true | 10 | 3512 | 12375 | 98965 | 114862 | $0.1519 |
| claude-opus | claude | claude-opus-5-5 | high | scheme | 2 | v2 | completed | 0 | true | 0 | 43.553 | 191 | 30/30 | 0 | true | true | true | 12 | 4204 | 13868 | 137710 | 155794 | $0.1810 |
| claude-fable | claude | claude-fable-5-2 | high | rust | 2 | v1 | completed | 0 | true | 0 | 34.319 | 180 | 11/11 | 0 | true | true | true | 6 | 3604 | 10767 | 53743 | 68120 | $0.2626 |
| claude-fable | claude | claude-fable-5-2 | high | rust | 2 | v2 | completed | 0 | true | 0 | 62.305 | 376 | 30/30 | 0 | true | true | true | 10 | 5947 | 17871 | 120382 | 144210 | $0.4407 |
| claude-opus | claude | claude-opus-5-5 | high | python/mypy | 2 | v1 | completed | 0 | true | 0 | 30.599 | 164 | 11/11 | 0 | true | true | true | 6 | 3413 | 10689 | 49733 | 63841 | $0.1317 |
| claude-opus | claude | claude-opus-5-5 | high | python/mypy | 2 | v2 | completed | 0 | true | 0 | 42.785 | 289 | 30/30 | 0 | true | true | true | 12 | 4144 | 18748 | 134681 | 157585 | $0.2036 |
| claude-opus | claude | claude-opus-5-5 | high | java | 2 | v1 | completed | 0 | true | 0 | 35.062 | 177 | 11/11 | 0 | true | true | true | 6 | 3481 | 10845 | 49771 | 64103 | $0.1338 |
| claude-opus | claude | claude-opus-5-5 | high | java | 2 | v2 | completed | 0 | true | 0 | 43.709 | 295 | 30/30 | 0 | true | true | true | 12 | 4524 | 15500 | 139719 | 159755 | $0.1960 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | c | 2 | v1 | completed | 0 | true | 0 | 39.436 | 221 | 11/11 | 0 | true | true | true | 8 | 7410 | 14657 | 73286 | 95361 | $0.1181 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | c | 2 | v2 | completed | 0 | true | 0 | 32.841 | 399 | 30/30 | 0 | true | true | true | 10 | 4748 | 15768 | 112033 | 132559 | $0.0981 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | javascript | 2 | v1 | completed | 0 | true | 0 | 18.625 | 117 | 11/11 | 0 | true | true | true | 6 | 2704 | 9856 | 49434 | 62000 | $0.0566 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | javascript | 2 | v2 | completed | 0 | true | 0 | 20.492 | 211 | 30/30 | 0 | true | true | true | 8 | 2681 | 14167 | 78313 | 95169 | $0.0701 |
| claude-opus | claude | claude-opus-5-5 | high | python | 2 | v1 | completed | 0 | true | 0 | 20.435 | 129 | 11/11 | 0 | true | true | true | 6 | 2211 | 9527 | 49625 | 61369 | $0.1018 |
| claude-opus | claude | claude-opus-5-5 | high | python | 2 | v2 | completed | 0 | true | 0 | 32.947 | 251 | 30/30 | 0 | true | true | true | 12 | 3286 | 12376 | 134947 | 150621 | $0.1546 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | haskell | 2 | v1 | completed | 0 | true | 0 | 31.556 | 155 | 11/11 | 0 | true | true | true | 8 | 4302 | 11535 | 70906 | 86751 | $0.0790 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | haskell | 2 | v2 | completed | 0 | true | 0 | 22.576 | 245 | 30/30 | 0 | true | true | true | 8 | 3017 | 13505 | 79296 | 95826 | $0.0719 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | go | 2 | v1 | completed | 0 | true | 0 | 18.536 | 175 | 11/11 | 0 | true | true | true | 8 | 2878 | 10076 | 67299 | 80261 | $0.0607 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | go | 2 | v2 | completed | 0 | true | 0 | 20.6 | 345 | 30/30 | 0 | true | true | true | 8 | 3041 | 13037 | 78908 | 94994 | $0.0709 |
| claude-opus | claude | claude-opus-5-5 | high | c | 2 | v1 | completed | 0 | true | 0 | 37.308 | 188 | 11/11 | 0 | true | true | true | 8 | 4316 | 11680 | 73836 | 89840 | $0.1595 |
| claude-opus | claude | claude-opus-5-5 | high | c | 2 | v2 | completed | 0 | true | 0 | 46.452 | 344 | 30/30 | 0 | true | true | true | 12 | 5054 | 16244 | 141208 | 162518 | $0.2106 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python | 2 | v1 | completed | 0 | true | 0 | 19.81 | 135 | 11/11 | 0 | true | true | true | 6 | 2725 | 9977 | 49419 | 62127 | $0.0571 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python | 2 | v2 | completed | 0 | true | 0 | 22.723 | 269 | 30/30 | 0 | true | true | true | 10 | 2936 | 13148 | 107435 | 123529 | $0.0730 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ocaml | 2 | v1 | completed | 0 | true | 0 | 21.644 | 96 | 11/11 | 0 | true | true | true | 10 | 2956 | 10463 | 93238 | 106667 | $0.0651 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ocaml | 2 | v2 | completed | 0 | true | 0 | 27.068 | 176 | 30/30 | 0 | true | true | true | 12 | 4219 | 13742 | 130206 | 148179 | $0.0896 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby | 2 | v1 | completed | 0 | true | 0 | 15.775 | 121 | 11/11 | 0 | true | true | true | 6 | 2245 | 9411 | 49473 | 61135 | $0.0509 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby | 2 | v2 | completed | 0 | true | 0 | 18.473 | 231 | 30/30 | 0 | true | true | true | 8 | 2405 | 13470 | 78004 | 93887 | $0.0655 |
| claude-fable | claude | claude-fable-5-2 | high | lua | 2 | v1 | completed | 0 | true | 0 | 31.439 | 137 | 11/11 | 0 | true | true | true | 6 | 3096 | 10372 | 53815 | 67289 | $0.2384 |
| claude-fable | claude | claude-fable-5-2 | high | lua | 2 | v2 | completed | 0 | true | 0 | 61.101 | 271 | 30/30 | 0 | true | true | true | 10 | 5667 | 15815 | 116275 | 137767 | $0.4082 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby | 3 | v1 | completed | 0 | true | 0 | 14.967 | 109 | 11/11 | 0 | true | true | true | 6 | 2131 | 2089 | 56841 | 61067 | $0.0322 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby | 3 | v2 | completed | 0 | true | 0 | 19.851 | 213 | 30/30 | 0 | true | true | true | 8 | 2636 | 13664 | 78019 | 94327 | $0.0683 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | lua | 3 | v1 | completed | 0 | true | 0 | 16.18 | 129 | 11/11 | 0 | true | true | true | 6 | 2406 | 9580 | 49470 | 61462 | $0.0530 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | lua | 3 | v2 | completed | 0 | true | 0 | 19.039 | 222 | 30/30 | 0 | true | true | true | 8 | 2658 | 13842 | 78173 | 94681 | $0.0690 |
| claude-opus | claude | claude-opus-5-5 | high | ocaml | 3 | v1 | completed | 0 | true | 0 | 28.11 | 97 | 11/11 | 0 | true | true | true | 8 | 2921 | 10359 | 72545 | 85833 | $0.1248 |
| claude-opus | claude | claude-opus-5-5 | high | ocaml | 3 | v2 | completed | 0 | true | 0 | 44.434 | 169 | 30/30 | 0 | true | true | true | 12 | 4496 | 14599 | 136173 | 155280 | $0.1902 |
| claude-opus | claude | claude-opus-5-5 | high | scheme | 3 | v1 | completed | 0 | true | 0 | 33.734 | 115 | 11/11 | 0 | true | true | true | 8 | 3392 | 7047 | 76662 | 87109 | $0.1184 |
| claude-opus | claude | claude-opus-5-5 | high | scheme | 3 | v2 | completed | 0 | true | 0 | 39.609 | 213 | 30/30 | 0 | true | true | true | 12 | 3742 | 13620 | 135255 | 152629 | $0.1700 |
| claude-fable | claude | claude-fable-5-2 | high | java | 3 | v1 | completed | 0 | true | 0 | 49.083 | 181 | 11/11 | 0 | true | true | true | 6 | 4659 | 11873 | 53877 | 70415 | $0.3159 |
| claude-fable | claude | claude-fable-5-2 | high | java | 3 | v2 | completed | 0 | true | 0 | 60.171 | 319 | 30/30 | 0 | true | true | true | 10 | 5392 | 16958 | 119399 | 141759 | $0.4092 |
| claude-fable | claude | claude-fable-5-2 | high | python/mypy | 3 | v1 | completed | 0 | true | 0 | 54.992 | 178 | 11/11 | 0 | true | true | true | 6 | 5221 | 12707 | 53833 | 71767 | $0.3467 |
| claude-fable | claude | claude-fable-5-2 | high | python/mypy | 3 | v2 | completed | 0 | true | 0 | 101.179 | 301 | 30/30 | 0 | true | true | true | 10 | 9491 | 24254 | 117832 | 151587 | $0.6458 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | javascript | 3 | v1 | completed | 0 | true | 0 | 19.253 | 122 | 11/11 | 0 | true | true | true | 8 | 2979 | 6561 | 75192 | 84740 | $0.0537 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | javascript | 3 | v2 | completed | 0 | true | 0 | 20.3 | 218 | 30/30 | 0 | true | true | true | 8 | 2833 | 14745 | 78432 | 96018 | $0.0731 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ocaml | 3 | v1 | completed | 0 | true | 0 | 22.24 | 92 | 11/11 | 0 | true | true | true | 10 | 3114 | 6822 | 96678 | 106624 | $0.0579 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ocaml | 3 | v2 | completed | 0 | true | 0 | 18.548 | 170 | 30/30 | 0 | true | true | true | 10 | 2567 | 11659 | 101913 | 116149 | $0.0650 |
| claude-fable | claude | claude-fable-5-2 | high | python | 3 | v1 | completed | 0 | true | 0 | 37.894 | 128 | 11/11 | 0 | true | true | true | 6 | 3471 | 10900 | 53725 | 68102 | $0.2586 |
| claude-fable | claude | claude-fable-5-2 | high | python | 3 | v2 | completed | 0 | true | 0 | 55.767 | 254 | 30/30 | 0 | true | true | true | 10 | 5013 | 15212 | 115902 | 136137 | $0.3759 |
| claude-fable | claude | claude-fable-5-2 | high | go | 3 | v1 | completed | 0 | true | 0 | 32.591 | 186 | 11/11 | 0 | true | true | true | 6 | 3048 | 10191 | 53744 | 66989 | $0.2346 |
| claude-fable | claude | claude-fable-5-2 | high | go | 3 | v2 | completed | 0 | true | 0 | 51.841 | 366 | 30/30 | 0 | true | true | true | 10 | 5088 | 15516 | 116462 | 137076 | $0.3821 |
| claude-opus | claude | claude-opus-5-5 | high | python | 3 | v1 | completed | 0 | true | 0 | 24.993 | 123 | 11/11 | 0 | true | true | true | 8 | 2633 | 6287 | 75810 | 84738 | $0.0993 |
| claude-opus | claude | claude-opus-5-5 | high | python | 3 | v2 | completed | 0 | true | 0 | 28.487 | 213 | 30/30 | 0 | true | true | true | 10 | 2945 | 12002 | 106466 | 121423 | $0.1402 |
| claude-opus | claude | claude-opus-5-5 | high | go | 3 | v1 | completed | 0 | true | 0 | 23.365 | 180 | 11/11 | 0 | true | true | true | 6 | 2771 | 10106 | 49644 | 62527 | $0.1159 |
| claude-opus | claude | claude-opus-5-5 | high | go | 3 | v2 | completed | 0 | true | 0 | 47.428 | 350 | 30/30 | 0 | true | true | true | 12 | 4390 | 14700 | 137749 | 156851 | $0.1889 |
| claude-fable | claude | claude-fable-5-2 | high | ruby/steep | 3 | v1 | completed | 0 | true | 0 | 97.132 | 307 | 11/11 | 0 | true | true | true | 14 | 7889 | 16174 | 169434 | 193511 | $0.5113 |
| claude-fable | claude | claude-fable-5-2 | high | ruby/steep | 3 | v2 | completed | 0 | true | 0 | 97.081 | 451 | 30/30 | 0 | true | true | true | 16 | 7648 | 25290 | 227080 | 260034 | $0.6044 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby/steep | 3 | v1 | completed | 0 | true | 0 | 28.761 | 204 | 11/11 | 0 | true | true | true | 8 | 3332 | 10621 | 72871 | 86832 | $0.0672 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | ruby/steep | 3 | v2 | completed | 0 | true | 0 | 27.259 | 348 | 30/30 | 0 | true | true | true | 10 | 3305 | 16637 | 102658 | 122610 | $0.0849 |
| claude-opus | claude | claude-opus-5-5 | high | ruby/steep | 3 | v1 | completed | 0 | true | 0 | 44.33 | 229 | 11/11 | 0 | true | true | true | 10 | 4303 | 12923 | 98690 | 115926 | $0.1705 |
| claude-opus | claude | claude-opus-5-5 | high | ruby/steep | 3 | v2 | completed | 0 | true | 0 | 41.638 | 367 | 30/30 | 0 | true | true | true | 10 | 3784 | 17458 | 105129 | 126381 | $0.1840 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | c | 3 | v1 | completed | 0 | true | 0 | 27.948 | 250 | 11/11 | 0 | true | true | true | 6 | 4562 | 11701 | 49406 | 65675 | $0.0798 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | c | 3 | v2 | completed | 0 | true | 0 | 36.427 | 471 | 30/30 | 0 | true | true | true | 10 | 5848 | 17236 | 113179 | 136273 | $0.1129 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python/mypy | 3 | v1 | completed | 0 | true | 0 | 27.72 | 163 | 11/11 | 0 | true | true | true | 10 | 3686 | 10719 | 95292 | 109707 | $0.0732 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python/mypy | 3 | v2 | completed | 0 | true | 0 | 21.3 | 309 | 30/30 | 0 | true | true | true | 8 | 2870 | 16028 | 79924 | 98830 | $0.0768 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | perl | 3 | v1 | completed | 0 | true | 0 | 17.254 | 146 | 11/11 | 0 | true | true | true | 6 | 2553 | 9742 | 49475 | 61776 | $0.0548 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | perl | 3 | v2 | completed | 0 | true | 0 | 17.783 | 249 | 30/30 | 0 | true | true | true | 8 | 2623 | 14056 | 78294 | 94981 | $0.0692 |
| claude-opus | claude | claude-opus-5-5 | high | lua | 3 | v1 | completed | 0 | true | 0 | 34.739 | 158 | 11/11 | 0 | true | true | true | 8 | 3463 | 10869 | 72857 | 87197 | $0.1382 |
| claude-opus | claude | claude-opus-5-5 | high | lua | 3 | v2 | completed | 0 | true | 0 | 39.364 | 290 | 30/30 | 0 | true | true | true | 10 | 4057 | 13482 | 108045 | 125594 | $0.1702 |
| claude-fable | claude | claude-fable-5-2 | high | perl | 3 | v1 | completed | 0 | true | 0 | 41.19 | 166 | 11/11 | 0 | true | true | true | 6 | 3827 | 11188 | 53727 | 68748 | $0.2758 |
| claude-fable | claude | claude-fable-5-2 | high | perl | 3 | v2 | completed | 0 | true | 0 | 57.161 | 305 | 30/30 | 0 | true | true | true | 10 | 5223 | 15414 | 116381 | 137028 | $0.3864 |
| claude-fable | claude | claude-fable-5-2 | high | rust | 3 | v1 | completed | 0 | true | 0 | 35.509 | 155 | 11/11 | 0 | true | true | true | 6 | 3390 | 10557 | 53743 | 67696 | $0.2520 |
| claude-fable | claude | claude-fable-5-2 | high | rust | 3 | v2 | completed | 0 | true | 0 | 51.266 | 299 | 30/30 | 0 | true | true | true | 10 | 4723 | 16157 | 118240 | 139130 | $0.3742 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | scheme | 3 | v1 | completed | 0 | true | 0 | 23.866 | 118 | 11/11 | 0 | true | true | true | 6 | 3500 | 10620 | 49480 | 63606 | $0.0665 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | scheme | 3 | v2 | completed | 0 | true | 0 | 27.019 | 235 | 30/30 | 0 | true | true | true | 10 | 3686 | 13772 | 108852 | 126320 | $0.0822 |
| claude-fable | claude | claude-fable-5-2 | high | c | 3 | v1 | completed | 0 | true | 0 | 48.464 | 331 | 11/11 | 0 | true | true | true | 6 | 5553 | 13076 | 53725 | 72360 | $0.3637 |
| claude-fable | claude | claude-fable-5-2 | high | c | 3 | v2 | completed | 0 | true | 0 | 66.987 | 580 | 30/30 | 0 | true | true | true | 10 | 6560 | 19326 | 122320 | 148216 | $0.4802 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | java | 3 | v1 | completed | 0 | true | 0 | 33.925 | 164 | 11/11 | 0 | true | true | true | 8 | 6036 | 13313 | 72898 | 92255 | $0.1009 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | java | 3 | v2 | completed | 0 | true | 0 | 22.292 | 298 | 30/30 | 0 | true | true | true | 10 | 3023 | 13453 | 103889 | 120375 | $0.0743 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | typescript | 3 | v1 | completed | 0 | true | 0 | 29.347 | 139 | 11/11 | 0 | true | true | true | 10 | 4131 | 11848 | 94382 | 110371 | $0.0804 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | typescript | 3 | v2 | completed | 0 | true | 0 | 20.241 | 238 | 30/30 | 0 | true | true | true | 8 | 2743 | 12937 | 79183 | 94871 | $0.0677 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | haskell | 3 | v1 | completed | 0 | true | 0 | 23.455 | 109 | 11/11 | 0 | true | true | true | 8 | 3259 | 10433 | 71603 | 85303 | $0.0658 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | haskell | 3 | v2 | completed | 0 | true | 0 | 19.401 | 182 | 30/30 | 0 | true | true | true | 8 | 2605 | 12432 | 78677 | 93722 | $0.0650 |
| claude-opus | claude | claude-opus-5-5 | high | ruby | 3 | v1 | completed | 0 | true | 0 | 37.621 | 124 | 11/11 | 0 | true | true | true | 8 | 2443 | 9848 | 71950 | 84249 | $0.1125 |
| claude-opus | claude | claude-opus-5-5 | high | ruby | 3 | v2 | completed | 0 | true | 0 | 32.441 | 220 | 30/30 | 0 | true | true | true | 10 | 2959 | 11842 | 106129 | 120940 | $0.1397 |
| claude-opus | claude | claude-opus-5-5 | high | python/mypy | 3 | v1 | completed | 0 | true | 0 | 34.576 | 165 | 11/11 | 0 | true | true | true | 8 | 3584 | 10948 | 72982 | 87522 | $0.1410 |
| claude-opus | claude | claude-opus-5-5 | high | python/mypy | 3 | v2 | completed | 0 | true | 0 | 58.006 | 300 | 30/30 | 0 | true | true | true | 16 | 5383 | 19777 | 197714 | 222890 | $0.2462 |
| claude-opus | claude | claude-opus-5-5 | high | typescript | 3 | v1 | completed | 0 | true | 0 | 35.116 | 329 | 11/11 | 0 | true | true | true | 8 | 3595 | 11007 | 73124 | 87734 | $0.1416 |
| claude-opus | claude | claude-opus-5-5 | high | typescript | 3 | v2 | completed | 0 | true | 0 | 42.634 | 602 | 30/30 | 0 | true | true | true | 14 | 4128 | 15930 | 172804 | 192876 | $0.1968 |
| claude-opus | claude | claude-opus-5-5 | high | c | 3 | v1 | completed | 0 | true | 0 | 40.088 | 223 | 11/11 | 0 | true | true | true | 8 | 4454 | 11927 | 74006 | 90395 | $0.1635 |
| claude-opus | claude | claude-opus-5-5 | high | c | 3 | v2 | completed | 0 | true | 0 | 45.45 | 393 | 30/30 | 0 | true | true | true | 12 | 5133 | 16535 | 140850 | 162530 | $0.2136 |
| claude-opus | claude | claude-opus-5-5 | high | rust | 3 | v1 | completed | 0 | true | 0 | 26.109 | 161 | 11/11 | 0 | true | true | true | 6 | 2902 | 10205 | 49643 | 62756 | $0.1190 |
| claude-opus | claude | claude-opus-5-5 | high | rust | 3 | v2 | completed | 0 | true | 0 | 35.158 | 308 | 30/30 | 0 | true | true | true | 10 | 3466 | 13164 | 108261 | 124901 | $0.1568 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python | 3 | v1 | completed | 0 | true | 0 | 17.413 | 139 | 11/11 | 0 | true | true | true | 6 | 2427 | 9549 | 49406 | 61388 | $0.0531 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | python | 3 | v2 | completed | 0 | true | 0 | 24.044 | 275 | 30/30 | 0 | true | true | true | 10 | 3223 | 12871 | 107404 | 123508 | $0.0752 |
| claude-fable | claude | claude-fable-5-2 | high | typescript | 3 | v1 | completed | 0 | true | 0 | 91.885 | 481 | 11/11 | 0 | true | true | true | 16 | 8850 | 18462 | 197816 | 225144 | $0.5783 |
| claude-fable | claude | claude-fable-5-2 | high | typescript | 3 | v2 | completed | 0 | true | 0 | 66.864 | 793 | 30/30 | 0 | true | true | true | 12 | 6112 | 20006 | 157962 | 184092 | $0.4762 |
| claude-fable | claude | claude-fable-5-2 | high | scheme | 3 | v1 | completed | 0 | true | 0 | 60.21 | 197 | 11/11 | 0 | true | true | true | 6 | 6080 | 13525 | 53823 | 73434 | $0.3893 |
| claude-fable | claude | claude-fable-5-2 | high | scheme | 3 | v2 | completed | 0 | true | 0 | 51.443 | 320 | 30/30 | 0 | true | true | true | 12 | 4535 | 14858 | 141426 | 160831 | $0.3584 |
| claude-fable | claude | claude-fable-5-2 | high | haskell | 3 | v1 | completed | 0 | true | 0 | 67.164 | 178 | 11/11 | 0 | true | true | true | 6 | 6604 | 14662 | 54271 | 75543 | $0.4217 |
| claude-fable | claude | claude-fable-5-2 | high | haskell | 3 | v2 | completed | 0 | true | 0 | 68.292 | 304 | 30/30 | 0 | true | true | true | 10 | 6491 | 17692 | 119526 | 143719 | $0.4605 |
| claude-opus | claude | claude-opus-5-5 | high | perl | 3 | v1 | completed | 0 | true | 0 | 39.78 | 150 | 11/11 | 0 | true | true | true | 12 | 4072 | 11832 | 120846 | 136762 | $0.1648 |
| claude-opus | claude | claude-opus-5-5 | high | perl | 3 | v2 | completed | 0 | true | 0 | 34.33 | 262 | 30/30 | 0 | true | true | true | 10 | 3628 | 13954 | 107710 | 125302 | $0.1639 |
| claude-fable | claude | claude-fable-5-2 | high | ocaml | 3 | v1 | completed | 0 | true | 0 | 39.058 | 131 | 11/11 | 0 | true | true | true | 6 | 3988 | 11702 | 53810 | 69506 | $0.2874 |
| claude-fable | claude | claude-fable-5-2 | high | ocaml | 3 | v2 | completed | 0 | true | 0 | 47.581 | 226 | 30/30 | 0 | true | true | true | 14 | 4050 | 15110 | 169039 | 188213 | $0.3470 |
| claude-fable | claude | claude-fable-5-2 | high | javascript | 3 | v1 | completed | 0 | true | 0 | 45.364 | 171 | 11/11 | 0 | true | true | true | 8 | 3837 | 11865 | 79072 | 94782 | $0.2880 |
| claude-fable | claude | claude-fable-5-2 | high | javascript | 3 | v2 | completed | 0 | true | 0 | 58.859 | 322 | 30/30 | 0 | true | true | true | 12 | 5330 | 16221 | 143799 | 165362 | $0.4043 |
| claude-fable | claude | claude-fable-5-2 | high | lua | 3 | v1 | completed | 0 | true | 0 | 36.412 | 145 | 11/11 | 0 | true | true | true | 6 | 3146 | 10398 | 53830 | 67380 | $0.2406 |
| claude-fable | claude | claude-fable-5-2 | high | lua | 3 | v2 | completed | 0 | true | 0 | 57.786 | 283 | 30/30 | 0 | true | true | true | 10 | 5080 | 15344 | 116040 | 136474 | $0.3799 |
| claude-fable | claude | claude-fable-5-2 | high | ruby | 3 | v1 | completed | 0 | true | 0 | 33.143 | 116 | 11/11 | 0 | true | true | true | 6 | 2994 | 10418 | 53779 | 67197 | $0.2347 |
| claude-fable | claude | claude-fable-5-2 | high | ruby | 3 | v2 | completed | 0 | true | 0 | 62.4 | 218 | 30/30 | 0 | true | true | true | 10 | 5710 | 15850 | 115198 | 136768 | $0.4100 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | rust | 3 | v1 | completed | 0 | true | 0 | 24.539 | 159 | 11/11 | 0 | true | true | true | 6 | 2984 | 10096 | 49437 | 62523 | $0.0600 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | rust | 3 | v2 | completed | 0 | true | 0 | 22.558 | 290 | 30/30 | 0 | true | true | true | 10 | 3114 | 12994 | 103526 | 119644 | $0.0740 |
| claude-opus | claude | claude-opus-5-5 | high | haskell | 3 | v1 | completed | 0 | true | 0 | 31.491 | 105 | 11/11 | 0 | true | true | true | 8 | 3149 | 10950 | 73085 | 87192 | $0.1324 |
| claude-opus | claude | claude-opus-5-5 | high | haskell | 3 | v2 | completed | 0 | true | 0 | 37.835 | 187 | 30/30 | 0 | true | true | true | 12 | 3735 | 13240 | 135126 | 152113 | $0.1680 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | go | 3 | v1 | completed | 0 | true | 0 | 20.601 | 177 | 11/11 | 0 | true | true | true | 8 | 3064 | 10256 | 67299 | 80627 | $0.0630 |
| claude-sonnet | claude | claude-sonnet-5-5 | high | go | 3 | v2 | completed | 0 | true | 0 | 22.275 | 371 | 30/30 | 0 | true | true | true | 8 | 3193 | 13157 | 78807 | 95165 | $0.0727 |
| claude-opus | claude | claude-opus-5-5 | high | javascript | 3 | v1 | completed | 0 | true | 0 | 24.591 | 149 | 11/11 | 0 | true | true | true | 6 | 2770 | 9961 | 49640 | 62377 | $0.1152 |
| claude-opus | claude | claude-opus-5-5 | high | javascript | 3 | v2 | completed | 0 | true | 0 | 56.86 | 260 | 30/30 | 0 | true | true | true | 16 | 5491 | 16524 | 201163 | 223194 | $0.2327 |
| claude-opus | claude | claude-opus-5-5 | high | java | 3 | v1 | completed | 0 | true | 0 | 35.386 | 171 | 11/11 | 0 | true | true | true | 8 | 3665 | 11140 | 73291 | 88104 | $0.1437 |
| claude-opus | claude | claude-opus-5-5 | high | java | 3 | v2 | completed | 0 | true | 0 | 52.243 | 304 | 30/30 | 0 | true | true | true | 12 | 5075 | 15804 | 140926 | 161817 | $0.2088 |

## Execution Policy
| Configuration | Language | Trial | Phase | Worker Limit | Active Trials at Phase Start |
| --- | --- | --- | --- | --- | --- |
| claude-fable | java | 1 | v1 | 1 | unknown |
| claude-fable | java | 1 | v2 | 1 | unknown |
| claude-fable | python/mypy | 1 | v1 | 1 | unknown |
| claude-fable | python/mypy | 1 | v2 | 1 | unknown |
| claude-sonnet | rust | 1 | v1 | 1 | unknown |
| claude-sonnet | rust | 1 | v2 | 1 | unknown |
| claude-sonnet | ruby | 1 | v1 | 1 | unknown |
| claude-sonnet | ruby | 1 | v2 | 1 | unknown |
| claude-fable | c | 1 | v1 | 1 | unknown |
| claude-fable | c | 1 | v2 | 1 | unknown |
| claude-fable | ruby | 1 | v1 | 1 | unknown |
| claude-fable | ruby | 1 | v2 | 1 | unknown |
| claude-opus | lua | 1 | v1 | 1 | unknown |
| claude-opus | lua | 1 | v2 | 1 | unknown |
| claude-opus | ruby/steep | 1 | v1 | 1 | unknown |
| claude-opus | ruby/steep | 1 | v2 | 1 | unknown |
| claude-sonnet | perl | 1 | v1 | 1 | unknown |
| claude-sonnet | perl | 1 | v2 | 1 | unknown |
| claude-sonnet | javascript | 1 | v1 | 1 | unknown |
| claude-sonnet | javascript | 1 | v2 | 1 | unknown |
| claude-sonnet | python | 1 | v1 | 1 | unknown |
| claude-sonnet | python | 1 | v2 | 1 | unknown |
| claude-fable | perl | 1 | v1 | 1 | unknown |
| claude-fable | perl | 1 | v2 | 1 | unknown |
| claude-fable | haskell | 1 | v1 | 1 | unknown |
| claude-fable | haskell | 1 | v2 | 1 | unknown |
| claude-opus | javascript | 1 | v1 | 5 | 5 |
| claude-opus | javascript | 1 | v2 | 5 | 5 |
| claude-opus | ocaml | 1 | v1 | 5 | 5 |
| claude-opus | ocaml | 1 | v2 | 5 | 5 |
| claude-opus | perl | 1 | v1 | 5 | 5 |
| claude-opus | perl | 1 | v2 | 5 | 5 |
| claude-sonnet | c | 1 | v1 | 5 | 5 |
| claude-sonnet | c | 1 | v2 | 5 | 5 |
| claude-opus | python | 1 | v1 | 5 | 5 |
| claude-opus | python | 1 | v2 | 5 | 5 |
| claude-opus | ruby | 1 | v1 | 5 | 5 |
| claude-opus | ruby | 1 | v2 | 5 | 5 |
| claude-fable | rust | 1 | v1 | 5 | 5 |
| claude-fable | rust | 1 | v2 | 5 | 5 |
| claude-opus | rust | 1 | v1 | 5 | 5 |
| claude-opus | rust | 1 | v2 | 5 | 5 |
| claude-sonnet | typescript | 1 | v1 | 5 | 5 |
| claude-sonnet | typescript | 1 | v2 | 5 | 5 |
| claude-fable | python | 1 | v1 | 5 | 5 |
| claude-fable | python | 1 | v2 | 5 | 5 |
| claude-sonnet | scheme | 1 | v1 | 5 | 5 |
| claude-sonnet | scheme | 1 | v2 | 5 | 5 |
| claude-sonnet | python/mypy | 1 | v1 | 5 | 5 |
| claude-sonnet | python/mypy | 1 | v2 | 5 | 5 |
| claude-fable | ocaml | 1 | v1 | 5 | 5 |
| claude-fable | ocaml | 1 | v2 | 5 | 5 |
| claude-fable | go | 1 | v1 | 5 | 5 |
| claude-fable | go | 1 | v2 | 5 | 5 |
| claude-opus | python/mypy | 1 | v1 | 5 | 5 |
| claude-opus | python/mypy | 1 | v2 | 5 | 5 |
| claude-opus | haskell | 1 | v1 | 5 | 5 |
| claude-opus | haskell | 1 | v2 | 5 | 5 |
| claude-fable | typescript | 1 | v1 | 5 | 5 |
| claude-fable | typescript | 1 | v2 | 5 | 5 |
| claude-sonnet | go | 1 | v1 | 5 | 5 |
| claude-sonnet | go | 1 | v2 | 5 | 5 |
| claude-fable | javascript | 1 | v1 | 5 | 5 |
| claude-fable | javascript | 1 | v2 | 5 | 5 |
| claude-sonnet | ruby/steep | 1 | v1 | 5 | 5 |
| claude-sonnet | ruby/steep | 1 | v2 | 5 | 5 |
| claude-sonnet | lua | 1 | v1 | 5 | 5 |
| claude-sonnet | lua | 1 | v2 | 5 | 5 |
| claude-sonnet | haskell | 1 | v1 | 5 | 5 |
| claude-sonnet | haskell | 1 | v2 | 5 | 5 |
| claude-fable | ruby/steep | 1 | v1 | 5 | 5 |
| claude-fable | ruby/steep | 1 | v2 | 5 | 5 |
| claude-opus | scheme | 1 | v1 | 5 | 5 |
| claude-opus | scheme | 1 | v2 | 5 | 5 |
| claude-opus | go | 1 | v1 | 5 | 5 |
| claude-opus | go | 1 | v2 | 5 | 5 |
| claude-fable | scheme | 1 | v1 | 5 | 5 |
| claude-fable | scheme | 1 | v2 | 5 | 5 |
| claude-opus | java | 1 | v1 | 5 | 5 |
| claude-opus | java | 1 | v2 | 5 | 5 |
| claude-sonnet | java | 1 | v1 | 5 | 5 |
| claude-sonnet | java | 1 | v2 | 5 | 5 |
| claude-opus | c | 1 | v1 | 5 | 5 |
| claude-opus | c | 1 | v2 | 5 | 5 |
| claude-opus | typescript | 1 | v1 | 5 | 5 |
| claude-opus | typescript | 1 | v2 | 5 | 5 |
| claude-sonnet | ocaml | 1 | v1 | 5 | 5 |
| claude-sonnet | ocaml | 1 | v2 | 5 | 5 |
| claude-fable | lua | 1 | v1 | 5 | 5 |
| claude-fable | lua | 1 | v2 | 5 | 5 |
| claude-sonnet | python/mypy | 2 | v1 | 5 | 5 |
| claude-sonnet | python/mypy | 2 | v2 | 5 | 5 |
| claude-sonnet | lua | 2 | v1 | 5 | 5 |
| claude-sonnet | lua | 2 | v2 | 5 | 5 |
| claude-sonnet | perl | 2 | v1 | 5 | 5 |
| claude-sonnet | perl | 2 | v2 | 5 | 5 |
| claude-opus | rust | 2 | v1 | 5 | 5 |
| claude-opus | rust | 2 | v2 | 5 | 5 |
| claude-fable | ocaml | 2 | v1 | 5 | 5 |
| claude-fable | ocaml | 2 | v2 | 5 | 5 |
| claude-opus | go | 2 | v1 | 5 | 5 |
| claude-opus | go | 2 | v2 | 5 | 5 |
| claude-opus | ocaml | 2 | v1 | 5 | 5 |
| claude-opus | ocaml | 2 | v2 | 5 | 5 |
| claude-sonnet | java | 2 | v1 | 5 | 5 |
| claude-sonnet | java | 2 | v2 | 5 | 5 |
| claude-fable | typescript | 2 | v1 | 5 | 5 |
| claude-fable | typescript | 2 | v2 | 5 | 5 |
| claude-fable | go | 2 | v1 | 5 | 5 |
| claude-fable | go | 2 | v2 | 5 | 5 |
| claude-opus | haskell | 2 | v1 | 5 | 5 |
| claude-opus | haskell | 2 | v2 | 5 | 5 |
| claude-fable | python | 2 | v1 | 5 | 5 |
| claude-fable | python | 2 | v2 | 5 | 5 |
| claude-fable | java | 2 | v1 | 5 | 5 |
| claude-fable | java | 2 | v2 | 5 | 5 |
| claude-sonnet | ruby/steep | 2 | v1 | 5 | 5 |
| claude-sonnet | ruby/steep | 2 | v2 | 5 | 5 |
| claude-sonnet | typescript | 2 | v1 | 5 | 5 |
| claude-sonnet | typescript | 2 | v2 | 5 | 5 |
| claude-fable | javascript | 2 | v1 | 5 | 5 |
| claude-fable | javascript | 2 | v2 | 5 | 5 |
| claude-sonnet | scheme | 2 | v1 | 5 | 5 |
| claude-sonnet | scheme | 2 | v2 | 5 | 5 |
| claude-fable | scheme | 2 | v1 | 5 | 5 |
| claude-fable | scheme | 2 | v2 | 5 | 5 |
| claude-fable | python/mypy | 2 | v1 | 5 | 5 |
| claude-fable | python/mypy | 2 | v2 | 5 | 5 |
| claude-opus | ruby/steep | 2 | v1 | 5 | 5 |
| claude-opus | ruby/steep | 2 | v2 | 5 | 5 |
| claude-opus | typescript | 2 | v1 | 5 | 5 |
| claude-opus | typescript | 2 | v2 | 5 | 5 |
| claude-fable | ruby/steep | 2 | v1 | 5 | 5 |
| claude-fable | ruby/steep | 2 | v2 | 5 | 5 |
| claude-opus | ruby | 2 | v1 | 5 | 5 |
| claude-opus | ruby | 2 | v2 | 5 | 5 |
| claude-opus | javascript | 2 | v1 | 5 | 5 |
| claude-opus | javascript | 2 | v2 | 5 | 5 |
| claude-fable | perl | 2 | v1 | 5 | 5 |
| claude-fable | perl | 2 | v2 | 5 | 5 |
| claude-fable | c | 2 | v1 | 5 | 5 |
| claude-fable | c | 2 | v2 | 5 | 5 |
| claude-fable | ruby | 2 | v1 | 5 | 5 |
| claude-fable | ruby | 2 | v2 | 5 | 5 |
| claude-fable | haskell | 2 | v1 | 5 | 5 |
| claude-fable | haskell | 2 | v2 | 5 | 5 |
| claude-sonnet | rust | 2 | v1 | 5 | 5 |
| claude-sonnet | rust | 2 | v2 | 5 | 5 |
| claude-opus | lua | 2 | v1 | 5 | 5 |
| claude-opus | lua | 2 | v2 | 5 | 5 |
| claude-opus | perl | 2 | v1 | 5 | 5 |
| claude-opus | perl | 2 | v2 | 5 | 5 |
| claude-opus | scheme | 2 | v1 | 5 | 5 |
| claude-opus | scheme | 2 | v2 | 5 | 5 |
| claude-fable | rust | 2 | v1 | 5 | 5 |
| claude-fable | rust | 2 | v2 | 5 | 5 |
| claude-opus | python/mypy | 2 | v1 | 5 | 5 |
| claude-opus | python/mypy | 2 | v2 | 5 | 5 |
| claude-opus | java | 2 | v1 | 5 | 5 |
| claude-opus | java | 2 | v2 | 5 | 5 |
| claude-sonnet | c | 2 | v1 | 5 | 5 |
| claude-sonnet | c | 2 | v2 | 5 | 5 |
| claude-sonnet | javascript | 2 | v1 | 5 | 5 |
| claude-sonnet | javascript | 2 | v2 | 5 | 5 |
| claude-opus | python | 2 | v1 | 5 | 5 |
| claude-opus | python | 2 | v2 | 5 | 5 |
| claude-sonnet | haskell | 2 | v1 | 5 | 5 |
| claude-sonnet | haskell | 2 | v2 | 5 | 5 |
| claude-sonnet | go | 2 | v1 | 5 | 5 |
| claude-sonnet | go | 2 | v2 | 5 | 5 |
| claude-opus | c | 2 | v1 | 5 | 5 |
| claude-opus | c | 2 | v2 | 5 | 5 |
| claude-sonnet | python | 2 | v1 | 5 | 5 |
| claude-sonnet | python | 2 | v2 | 5 | 5 |
| claude-sonnet | ocaml | 2 | v1 | 5 | 5 |
| claude-sonnet | ocaml | 2 | v2 | 5 | 5 |
| claude-sonnet | ruby | 2 | v1 | 5 | 5 |
| claude-sonnet | ruby | 2 | v2 | 5 | 5 |
| claude-fable | lua | 2 | v1 | 5 | 5 |
| claude-fable | lua | 2 | v2 | 5 | 5 |
| claude-sonnet | ruby | 3 | v1 | 5 | 5 |
| claude-sonnet | ruby | 3 | v2 | 5 | 5 |
| claude-sonnet | lua | 3 | v1 | 5 | 5 |
| claude-sonnet | lua | 3 | v2 | 5 | 5 |
| claude-opus | ocaml | 3 | v1 | 5 | 5 |
| claude-opus | ocaml | 3 | v2 | 5 | 5 |
| claude-opus | scheme | 3 | v1 | 5 | 5 |
| claude-opus | scheme | 3 | v2 | 5 | 5 |
| claude-fable | java | 3 | v1 | 5 | 5 |
| claude-fable | java | 3 | v2 | 5 | 5 |
| claude-fable | python/mypy | 3 | v1 | 5 | 5 |
| claude-fable | python/mypy | 3 | v2 | 5 | 5 |
| claude-sonnet | javascript | 3 | v1 | 5 | 5 |
| claude-sonnet | javascript | 3 | v2 | 5 | 5 |
| claude-sonnet | ocaml | 3 | v1 | 5 | 5 |
| claude-sonnet | ocaml | 3 | v2 | 5 | 5 |
| claude-fable | python | 3 | v1 | 5 | 5 |
| claude-fable | python | 3 | v2 | 5 | 5 |
| claude-fable | go | 3 | v1 | 5 | 5 |
| claude-fable | go | 3 | v2 | 5 | 5 |
| claude-opus | python | 3 | v1 | 5 | 5 |
| claude-opus | python | 3 | v2 | 5 | 5 |
| claude-opus | go | 3 | v1 | 5 | 5 |
| claude-opus | go | 3 | v2 | 5 | 5 |
| claude-fable | ruby/steep | 3 | v1 | 5 | 5 |
| claude-fable | ruby/steep | 3 | v2 | 5 | 5 |
| claude-sonnet | ruby/steep | 3 | v1 | 5 | 5 |
| claude-sonnet | ruby/steep | 3 | v2 | 5 | 5 |
| claude-opus | ruby/steep | 3 | v1 | 5 | 5 |
| claude-opus | ruby/steep | 3 | v2 | 5 | 5 |
| claude-sonnet | c | 3 | v1 | 5 | 5 |
| claude-sonnet | c | 3 | v2 | 5 | 5 |
| claude-sonnet | python/mypy | 3 | v1 | 5 | 5 |
| claude-sonnet | python/mypy | 3 | v2 | 5 | 5 |
| claude-sonnet | perl | 3 | v1 | 5 | 5 |
| claude-sonnet | perl | 3 | v2 | 5 | 5 |
| claude-opus | lua | 3 | v1 | 5 | 5 |
| claude-opus | lua | 3 | v2 | 5 | 5 |
| claude-fable | perl | 3 | v1 | 5 | 5 |
| claude-fable | perl | 3 | v2 | 5 | 5 |
| claude-fable | rust | 3 | v1 | 5 | 5 |
| claude-fable | rust | 3 | v2 | 5 | 5 |
| claude-sonnet | scheme | 3 | v1 | 5 | 5 |
| claude-sonnet | scheme | 3 | v2 | 5 | 5 |
| claude-fable | c | 3 | v1 | 5 | 5 |
| claude-fable | c | 3 | v2 | 5 | 5 |
| claude-sonnet | java | 3 | v1 | 5 | 5 |
| claude-sonnet | java | 3 | v2 | 5 | 5 |
| claude-sonnet | typescript | 3 | v1 | 5 | 5 |
| claude-sonnet | typescript | 3 | v2 | 5 | 5 |
| claude-sonnet | haskell | 3 | v1 | 5 | 5 |
| claude-sonnet | haskell | 3 | v2 | 5 | 5 |
| claude-opus | ruby | 3 | v1 | 5 | 5 |
| claude-opus | ruby | 3 | v2 | 5 | 5 |
| claude-opus | python/mypy | 3 | v1 | 5 | 5 |
| claude-opus | python/mypy | 3 | v2 | 5 | 5 |
| claude-opus | typescript | 3 | v1 | 5 | 5 |
| claude-opus | typescript | 3 | v2 | 5 | 5 |
| claude-opus | c | 3 | v1 | 5 | 5 |
| claude-opus | c | 3 | v2 | 5 | 5 |
| claude-opus | rust | 3 | v1 | 5 | 5 |
| claude-opus | rust | 3 | v2 | 5 | 5 |
| claude-sonnet | python | 3 | v1 | 5 | 5 |
| claude-sonnet | python | 3 | v2 | 5 | 5 |
| claude-fable | typescript | 3 | v1 | 5 | 5 |
| claude-fable | typescript | 3 | v2 | 5 | 5 |
| claude-fable | scheme | 3 | v1 | 5 | 5 |
| claude-fable | scheme | 3 | v2 | 5 | 5 |
| claude-fable | haskell | 3 | v1 | 5 | 5 |
| claude-fable | haskell | 3 | v2 | 5 | 5 |
| claude-opus | perl | 3 | v1 | 5 | 5 |
| claude-opus | perl | 3 | v2 | 5 | 5 |
| claude-fable | ocaml | 3 | v1 | 5 | 5 |
| claude-fable | ocaml | 3 | v2 | 5 | 5 |
| claude-fable | javascript | 3 | v1 | 5 | 5 |
| claude-fable | javascript | 3 | v2 | 5 | 5 |
| claude-fable | lua | 3 | v1 | 5 | 5 |
| claude-fable | lua | 3 | v2 | 5 | 5 |
| claude-fable | ruby | 3 | v1 | 5 | 5 |
| claude-fable | ruby | 3 | v2 | 5 | 5 |
| claude-sonnet | rust | 3 | v1 | 5 | 5 |
| claude-sonnet | rust | 3 | v2 | 5 | 5 |
| claude-opus | haskell | 3 | v1 | 5 | 5 |
| claude-opus | haskell | 3 | v2 | 5 | 5 |
| claude-sonnet | go | 3 | v1 | 5 | 5 |
| claude-sonnet | go | 3 | v2 | 5 | 5 |
| claude-opus | javascript | 3 | v1 | 5 | 5 |
| claude-opus | javascript | 3 | v2 | 5 | 4 |
| claude-opus | java | 3 | v1 | 5 | 5 |
| claude-opus | java | 3 | v2 | 5 | 2 |
