# Tooling Pipeline

Use this file only when the task explicitly points to repository-specific tooling flow.

## Source of Truth

- `mise.toml` declares Go and every development tool by major version and the project-local cache paths under `.cache/`; `mise.lock` pins exact versions and checksums for `macos-arm64` and `linux-x64`.
- `[tool_config] locked = true` makes mise install only what `mise.lock` records.
- `scripts/test` is the completion check. Run it as `mise exec -- scripts/test`.

## Hooks and CI

- `lefthook.yml` calls tools through `mise exec --`. Do not duplicate hook logic in other scripts.
- pre-commit runs in parallel: `golangci-lint fmt` on staged Go files (fixes are restaged), `actionlint` and `ghalint` on workflow changes, and `betterleaks` on staged changes. commit-msg runs `pommitlint`. pre-push runs `scripts/test`.
- The `Check` job in `.github/workflows/ci.yml` installs the locked tools with `jdx/mise-action` and runs `scripts/test`.
- `gha.yml`, `renovate.yml`, and `security.yml` are generated callers of `shuymn/github-actions`; regenerate them with its `setup.sh --overwrite-workflows` instead of editing them.

## Adding Tools

1. Add the tool to `[tools]` in `mise.toml` with its major version.
2. Run `mise lock` and commit `mise.lock` with `mise.toml`.
3. Call it through `mise exec --` from `scripts/test`, a Lefthook entry, or CI.

## Updating Tools

- Run `mise lock --bump` to move every tool to its newest release within its major version, then `mise exec -- scripts/test`.
- The shared Renovate preset disables the mise manager; Renovate updates Actions digests and the `jdx/mise-action` `version` input only.
