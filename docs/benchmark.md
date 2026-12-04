# Multi-harness MiniGit benchmark

## Matrix

`benchmark-config.json` is the campaign manifest, not a floating “latest” alias:

| Harness | Configuration IDs | Models |
| --- | --- | --- |
| Pi + pi-subagents | pi-astra, pi-sol, pi-luna | gpt-6.2-astra, gpt-6.2-sol, gpt-6-luna |
| Codex CLI | codex-astra, codex-sol, codex-luna | gpt-6.2-astra, gpt-6.2-sol, gpt-6-luna |
| Claude Code | claude-fable, claude-sonnet, claude-opus | claude-fable-5-2, claude-sonnet-5-5, claude-opus-5-5 |

All use explicit `high` effort. The default is 15 language configurations × 3 trials × 9 configurations, or **405 paired trials / 810 generation phases**, before retries and delegation. This compares complete coding setups, not models in isolation. Pi and Codex use the same GPT IDs but their native subscription endpoints differ.

## Build and run

The host needs Docker Engine, Ruby, Python 3.10+, and the authenticated CLIs. The Docker image includes all 15 language toolchains. CLI and subagent-package versions are pinned in the manifest; base images are pinned by digest. Debian packages/transitive dependencies can change on a rebuild, so the resolved image ID and actual toolchain versions are recorded per campaign. Preserve the built image to reproduce an environment exactly.

```sh
ruby benchmark.rb --build
ruby benchmark.rb --check              # no inference or credential access
ruby benchmark.rb --list-configs
ruby benchmark.rb --dry-run            # no Docker/credentials/results writes
ruby benchmark.rb --configs pi-sol --lang python --trials 1
ruby benchmark.rb --jobs 5             # full campaign; five concurrent paired trials
ruby benchmark.rb --resume results/runs/RUN_ID --jobs 5
ruby report.rb --results-dir results/runs/RUN_ID
```

`--configs`, `--lang`, `--trials`, `--start`, and `--seed` select a new campaign. Unknown options/models/configuration IDs fail rather than silently changing the experiment. On resume, the saved selection, image ID, and runner/spec digest must match; do not add selection flags. A new campaign never overwrites historical `results/results.json`, `results/meta.json`, or their report.

New campaigns default to five workers; use `--jobs 1` for serial execution. A worker owns an entire paired trial, with v1 then v2 strictly sequential. Five coding-trial containers also require five lightweight auth-relay containers. Resource limits are per trial, not reservations: five 4-CPU/8-GiB limits can contend on a 16-core machine. Limits, per-phase worker limits/active-trial snapshots, and execution-policy changes are recorded. Reports separate serial, parallel, and mixed-handoff cohorts rather than pooling their timing samples.

Checkpoints use a synchronized single writer and worker-local phase snapshots. Any worker failure stops scheduling new trials; a recognized quota stops scheduling before archival. Other in-flight phases may finish and checkpoint, but do not start v2 or another trial. There is no automatic subscription retry. Interrupts terminate active trial containers and checkpoint errors before cleanup.

`--upgrade-execution` is not a general protocol-digest bypass. The checked-in `execution-migrations.json` permits only a known serial-runner checkpoint to move to the exact worker-pool runner, verifying all unchanged task/image/adapter/evaluator files and the target runner SHA-256. It retains the previous protocol digest and execution epochs. Ordinary resumes do not need this flag after migration; unknown source changes still require a new campaign.

## Credential-free containers

```text
trial container --private Docker network--> credential-free relay
                                                |
                                           Unix socket
                                                |
                                     host OAuth auth_proxy.py
                                                |
                                    fixed official provider API
```

Each paired trial gets a fresh non-root container with a read-only root filesystem, dropped capabilities, no-new-privileges, bounded CPU/memory/PIDs, a private internal-only Docker network, and a named working volume. It has **no host directory mounts, vendor credentials, Docker socket, or direct internet access**. The relay has only a read-only mount of a private temporary Unix-socket directory. Real OAuth credentials remain in the host CLI stores and host proxy memory.

The proxy validates the selected model, method, path, framing, and request size. It injects host OAuth credentials, streams responses, refuses redirects, drops client auth/routing headers, and redacts known secrets. It only permits the selected provider's Responses or Messages endpoint; Claude's fixed `?beta=true` variant is allowed. It is not a generic HTTP/CONNECT proxy. Containers have public dummy auth values where a client requires one; these do not authenticate to a provider. Local Docker/root users remain trusted. Docker shares the host kernel; this is not a VM security boundary.

The host proxy uses:

- **Pi:** the host `pi auth print-bearer-token --provider openai --min-expiry 30m` credential manager, forwarding to `api.openai.com/v1/responses` with the existing ChatGPT OAuth grant. The bearer command rejects API-key credentials. Pi compatibility overrides reproduce the OAuth request omissions that its direct-URL detection otherwise misses behind a proxy.
- **Codex:** `$CODEX_HOME/auth.json` (default `~/.codex/auth.json`), requiring ChatGPT OAuth, forwarding to `chatgpt.com/backend-api/codex/responses` with its account header.
- **Claude:** `$CLAUDE_CONFIG_DIR/.credentials.json` (default `~/.claude/.credentials.json`), requiring subscription OAuth and inference scope, forwarding to `api.anthropic.com/v1/messages` with required OAuth beta headers.

No API-key, model, or endpoint fallback is permitted. Pi refreshes via its own host credential manager. Codex/Claude state is reread on every request; expired credentials fail closed rather than implementing competing refresh-token rotation. Refresh those logins with their host CLI, then resume. A private bridge host-firewall exception is not required because the host broker listens on a Unix socket.

## Task and evaluation protocol

- Trial ordering is seeded and shuffled within each trial number. Every paired trial is sequential v1 then v2. CLI startup is included in generation wall time; image build, container startup, evaluation, and archive time are excluded. There is no hidden warmup inference.
- v1 starts empty. v2 copies the v1 implementation, then receives the full v2 specification. The previous runner's v2 prompt named only checkout/reset despite the broader spec; this protocol explicitly asks for all v2 requirements. Historical times therefore are not a controlled comparison to the new prompts.
- Each phase has a fresh HOME and agent state; v2 receives code, not the v1 conversation. No personal configs, context files, skills, hooks, or MCP servers are imported. Pi explicitly enables only pi-subagents; delegation is permitted but not mandatory. Child models/effort are pinned to the parent and audited. These harness-specific controls are part of the experimental condition.
- Evaluation restores the original test script from the read-only image, independently of agent edits. A valid pass requires agent success plus exactly **11/11 v1** or **30/30 v2** tests. Generated code and build scripts still run only inside the credential-free container. Tests are public, so this is not an anti-cheating/hidden-test benchmark.
- Pi usage combines persisted root and child assistant messages plus auxiliary usage/summary entries, deduplicating copied history. Missing summary usage or failed/mismatched child metadata makes accounting incomplete. Codex cached input is separated from uncached input without double counting. Unsupported/unknown cost remains unknown.
- Timeouts kill the whole trial container, not only the Docker client. A timed-out generation is recorded as a completed failed attempt; v2 may still extend its partial v1 implementation. Infrastructure/auth/model failures stop the campaign for inspection. Recognized subscription limits checkpoint and stop, with no runner-level automatic retries. CLI/SDK internal retry behavior can still delay shutdown.

## Checkpoints and artifacts

`results/runs/RUN_ID/` contains atomic `meta.json`/`results.json` checkpoints, per-attempt prompts, stdout/stderr, evaluator logs, sanitized proxy diagnostics, and `artifacts.tar` snapshots. Archives contain generated sources and raw agent/subagent state; inspect/extract untrusted archives in isolation, not over personal files. Do not commit credentials or archives containing sensitive task data.

Completed phases are skipped on resume. A failed/quota/interrupted phase restarts from its phase input, preserving prior attempts and logs. An unfinished paired trial's named Docker volume is retained so a completed v1 remains available for v2. Do not delete that volume if you intend to resume. Finished trials remove their container, relay, network, and working volume after archiving. On an uncatchable host/runner crash, inspect stale `minigit-bench-*` containers/networks before resuming; never prune unrelated Docker resources.

Campaign reports group by configuration, language, and execution policy, show incomplete/failure counts, and avoid treating missing measurements as zeros. Costs are CLI-reported/catalog-estimated **API-equivalent usage**, not incremental subscription charges. Prior failed attempts are retained but excluded from completed-attempt averages. Legacy plotting rejects campaign data instead of pooling different models; model-aware campaign graphs are not implemented yet.

## Validation

```sh
ruby tests/test_runner.rb
ruby tests/test_report.rb
ruby tests/test_evaluation.rb
ruby tests/test_evaluation_scenarios.rb
python3 -m unittest discover -s tests -p 'test_*.py'
BENCH_DOCKER=1 ruby tests/test_docker.rb  # isolation checks; live test skipped
# Three small live checks; Pi delegates once. Uses subscription allowances:
BENCH_DOCKER=1 BENCH_LIVE=1 ruby tests/test_docker.rb
```

`--check` validates image toolchains/CLI versions, not remote model eligibility. Live smoke tests use Sol in Pi/Codex and Sonnet in Claude; access to every other selected model is only established when it is invoked. A separate tiny Python pilot validates both MiniGit phases and independent evaluation before a full campaign.

## Separate frozen-code evaluation

After generation stops, `ruby evaluate.rb --campaign results/runs/RUN_ID --jobs 5` repeats the original suites and identical seeded scenarios against frozen implementations, including those that failed the initial tests. It uses fresh `--network none` containers, no auth relays, no model/agent calls, and no code repairs. Its default five-worker pool is a separate stage; it refuses to start while a generation campaign lock is held. See [evaluation.md](evaluation.md) for replay defaults, normalization, artifacts, and limitations.

## Future providers

The task/evaluator/container lifecycle is separate from the harness adapters, manifest, auth proxy, and reporting. An open-weight/Vercel Gateway track can be added as an explicit new provider/auth mode, with its own pinned model ID, route allowlist, usage mapping, and billing metadata. No Gateway credentials, paid-API fallback, or open-weight configurations are enabled by this change.
