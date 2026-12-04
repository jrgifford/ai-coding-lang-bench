# Frozen MiniGit correctness and repeatability

This is a **separate post-generation stage**, not another coding-agent loop or a program-speed benchmark. It runs no models, imports no provider credentials, and never repairs generated code. Generation time, model tokens, and initial public-suite scores remain in their original campaign.

## Commands

```sh
# Safe while generation is active: reads completed artifact metadata only.
ruby evaluate.rb --campaign results/runs/RUN_ID --dry-run

# After generation stops (five concurrent implementations by default):
ruby evaluate.rb --campaign results/runs/RUN_ID --jobs 5

# Smaller validation corpus / custom reproducible workloads:
ruby evaluate.rb --campaign results/runs/RUN_ID --configs claude-opus \
  --lang python --trial 1 --phases v1,v2 --seeds 17,101 --repeats 2 --jobs 2

# Combine independent generation campaigns without merging their identities:
ruby evaluate.rb --campaign results/runs/RUN_A --campaign results/runs/RUN_B

# Only unfinished evaluation work; source archives/evaluator must be unchanged:
ruby evaluate.rb --resume results/evaluations/EVALUATION_ID --jobs 5
```

Defaults are **3 repeats** of the public suite and **3 repeats of EACH of seeds 17, 101, and 2027**: 12 fresh executions per phase implementation. For a completed Claude-only campaign, 270 phase implementations produce 3,240 replays. `--timeout 180` bounds each whole replay/build operation; `--command-timeout 5` bounds each seeded MiniGit invocation. Container setup/archive operations have separate bounded deadlines. Entire evaluation wall time is not a measured performance result.

A worker owns one implementation's build and successive replays; at most five such workers run concurrently. Each replay gets its own container, disposable implementation copy, HOME and test repository. Evaluation refuses to start if a known generation campaign lock is held, so its pool does not compete with the coding pool in the initial experiment. An incomplete but stopped campaign can be evaluated as an explicitly bounded snapshot; missing generation phases are counted and excluded, not inferred or regenerated. Later generation completions require a new evaluation plan.

## Frozen inputs and isolation

- Read schema-v2 campaign metadata and **all completed phases**, including initial public-test failures and generation timeouts. Do not select only passing programs.
- Pin the original image by immutable SHA-256 ID; never pull an image or substitute a toolchain. A missing original image stops evaluation: restore that exact saved image or select a different corpus with its own original image, never retag a replacement. Original archives receive SHA-256 checksums and their configuration, harness, exact model, effort, language, trial and phase remain separate.
- Copy each archive into a non-root, read-only-rootfs Docker container with `--network none`, dropped capabilities, no-new-privileges, CPU/memory/PID caps and bounded writable tmpfs. No auth proxy, provider environment, credential mount or Docker socket is supplied. Only trusted evaluator helper scripts are bind-mounted, read-only.
- Extract generated archives **inside that container**, never onto the host. Build once using the saved Makefile/build.sh convention and original `/run/bench/work/v1` or `v2` paths. As in the public suites, a failed optional build command does not disqualify an existing runnable executable; all build-command results are retained. A missing executable is an explicit build failure.
- Stop all build-container processes before freezing the tree. Save `frozen.tar`, its SHA-256, and a deterministic manifest digest of paths, file bytes, modes and symlink targets, computed from a read-only mount after stopping the builder.
- Mount that template read-only. Each replay copies it to a fresh writable execution tree so legitimate launchers can create compiler/cache files beside their code. No changed execution copy is reused and no external repair is permitted. This is repeated execution from identical initial bytes, not repeated independent builds.
- The original public suite comes from the immutable image. A scratch launcher forwards to the frozen implementation; builds are not repeated by the suite. Seeded scenarios use a separate fresh repository.

Docker/root users on the host are trusted; Docker shares the host kernel. This is not a VM or an anti-cheating benchmark. Keep input archives, helper snapshots, image IDs and evaluation artifacts to audit results. Generated code may be malicious: never extract these archives over personal files.

## Independent seeded oracle

The Ruby scenario executor implements the written contract independently of generated programs. Shared seeds select deterministic filenames, insertion order and byte contents, including empty files, a space-bearing filename, UTF-8 and binary data.

Both phases cover init/idempotence, missing-file and empty-commit errors, deduplicated staging, raw-byte MiniHash/blob storage, staged-only snapshots (not an implicit parent union), sorted exact commit serialization, HEAD/index updates and ordered parent-chain logs. V2 additionally covers sorted status, staging-only rm, added/removed/modified/reverse/self/invalid diffs, exact show output, byte-exact checkout with unmentioned files preserved, and reset preserving working bytes.

Conservative specification judgments:

- A commit file may have zero or one final newline; hash the actual validated serialization bytes.
- Log records may have zero or one blank line between them, and one or two final newline characters. Specified printed lines accept an ordinary optional terminal newline.
- Successful init/add/rm stdout is not judged against an invented message, but is fingerprinted. Specified messages, exit codes, sorting, no extra spaces/debug output and storage semantics are checked.
- Timestamps must be integer epoch representations. An epoch outside independently recorded command wall-clock bounds is diagnostic rather than a correctness failure because current wall time is not expressly required by the spec.
- Newline-bearing filenames, nested paths, concurrency, corrupt internal states and other unspecified behavior are deliberately excluded.

The executor runs commands without a shell, isolates process groups, closes stdin, kills descendants, bounds each stream to 128 KiB and each observed file read to 1 MiB, and records exit status/signals/timeouts/output limits. Binary observations are represented reversibly with Base64.

## Results and repeatability

`results/evaluations/EVALUATION_ID/` contains:

- Atomic `evaluation.json`: immutable corpus/seed plan, source campaign metadata/checksums, image IDs, evaluator-code digest, frozen-build provenance, replay outcomes and attempts.
- `report.md`: per-implementation completed/planned, pass/failure/timeout counts and inconsistent scenario groups. Build failures are separate; a consistently failing program is not a correctness success.
- `helpers/`: checked evaluator snapshot, mounted read-only inside containers.
- `artifacts/KEY/build-N/`: build outputs, read-only tree digest and retained `frozen.tar`.
- `artifacts/KEY/{baseline,seed-N}/repeat-N/attempt-N/`: full stdout JSON and stderr. Seeded JSON records every check with expected/actual values, commands, outputs and normalized fingerprint. Baseline JSON retains the original suite output and exact test counts (11 or 30).

Compare fingerprints **only within the same implementation and same scenario/seed** across repeats. Baseline fingerprints compare individual public-test outcomes and completion status, avoiding arbitrary timestamp-bearing diagnostics. Seeded fingerprints compare observed command outputs and repository states, not just pass bits. Only independently validated commit serialization/hash values and their context-correct timestamps/derived commit IDs are normalized to ordinal placeholders. Malformed timestamps/hashes and other unexpected differences remain observable.

The report counts a scenario as inconsistent when its observed outcomes/fingerprints differ. It does not conflate different seeds, models, languages or generation trials. These are bounded public spec-based checks, not an exhaustive proof, hidden-test security assessment, typechecker certification, mutation score or runtime-speed ranking.

## Checkpoints and validation

Completed replays are skipped even if the program failed their checks. A build is never repaired or automatically regenerated. Explicit resume can retry an interrupted/infrastructure-failed execution from the same frozen bytes, preserving prior attempts; a missing named volume is restored from the checksummed frozen archive without recompilation. Changed evaluator code, original archives, or frozen-tree bytes are rejected. Infrastructure failures stop scheduling new work, allow bounded in-flight work to checkpoint, and exit nonzero; an evaluation that completed with candidate failures exits zero and records those failures in the report.

```sh
ruby tests/test_evaluation.rb
ruby tests/test_evaluation_scenarios.rb
# After generation stops; select one known-public-suite-passing pair with its
# original image still available. This executes saved code, NOT any models:
MINIGIT_EVALUATION_INTEGRATION=1 \
MINIGIT_EVALUATION_CAMPAIGN="$PWD/results/runs/RUN_ID" \
MINIGIT_EVALUATION_CONFIG=claude-fable \
MINIGIT_EVALUATION_LANG=python MINIGIT_EVALUATION_TRIAL=1 \
ruby tests/test_evaluation_docker.rb
```

Oracle tests use literal independently authored MiniHash/commit/workload fixtures and targeted behavioral mutations, not a second MiniGit copied from the oracle. The Docker integration verifies frozen build reuse and repeated original-suite results; newly discovered candidate bugs in seeded scenarios are data, not reasons to patch the generated implementation.
