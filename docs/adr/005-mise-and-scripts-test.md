# ADR-005: mise for tools, scripts/test for checks

## Status

Accepted. Supersedes [ADR-001](001-task-over-make.md).

## Context

Task ran the development commands, but tool versions were pinned in several places: golangci-lint in a Taskfile variable installed by a curl script and read again by CI, Go through `setup-go` with `go-version: stable` in CI and a `toolchain` line in `go.mod`, and gitleaks and lefthook from whatever the developer had on `PATH`. The owner's other repositories pin tools with mise and keep a lockfile.

## Decision

Use mise for tool versions and a single `scripts/test` for checks, without a task layer.

- `mise.toml` declares Go and every development tool by major version, and the project-local cache paths in `[env]` ([ADR-004](004-local-tool-cache.md)).
- `mise.lock` pins exact versions with checksums for `macos-arm64` and `linux-x64`, enforced by `[tool_config] locked = true`, which applies to this config root only and not to the developer's global tools.
- `go.mod` has a `go` line and no `toolchain` line, so Go has one pin: `mise.lock`.
- `scripts/test` runs `golangci-lint config verify` and `run` (which also reports formatting), `go build`, `go test -race -shuffle=on -count=10`, `go mod tidy -diff`, and `go mod verify`. The pre-push hook and the CI `Check` job run it through `mise exec --`.
- Lefthook calls tools through `mise exec --`. The pre-commit hook formats, lints workflows, and scans staged changes; lint, build, and tests run on pre-push.
- The shared Renovate preset disables Renovate's mise manager; `mise lock --bump` advances the lockfile.

Reasons:

- **One pinning mechanism**: Go, golangci-lint, lefthook, and the workflow, secret, and commit-message checkers resolve from one lockfile instead of install scripts, CI actions, and `PATH`.
- **No task layer**: A template has no callers whose command names must keep working, and each former task is one command. `scripts/test` is the only multi-step entrypoint.
- **Consistency across repositories**: Matches the owner's standard repository layout.

## Consequences

- `mise` must be available on `PATH`; `mise install` provisions every tool.
- A golangci-lint release that rejects `.golangci.yaml` fails `Check` on the pull request that bumps `mise.lock`, not on `main`.
- Nothing updates `mise.lock` automatically yet; run `mise lock --bump` by hand.
