<!-- Maintenance: Update when tasks, hooks, or project scope changes. -->
<!-- Audience: All docs under docs/ and this file are written for coding agents (LLMs), not humans. Use direct instructions, not tutorials or explanations of concepts the agent already knows. Apply this rule when creating or updating any documentation. -->

## Build, Test, and Development Commands

- Go and every development tool are pinned with mise: major versions in `mise.toml`, exact versions in `mise.lock`. Run tools through `mise exec --` so the pinned versions and the project-local caches under `.cache/` apply; see [ADR-004](docs/adr/004-local-tool-cache.md)
- `mise exec -- scripts/test` — lint (including formatting), build, race tests, and module hygiene; run after any code change. Pre-push and CI run the same script
- `mise exec -- golangci-lint fmt` — format Go files
- `mise exec -- go test -run TestName ./path/to/pkg` to run a single test
- Never edit `go.mod` or `go.sum` manually; use `go get`, `go mod tidy`, etc.
- Add or update a tool in `mise.toml` by major version and run `mise lock`; never edit `mise.lock` by hand
- Pin every GitHub Action by full commit SHA with a version comment

## Git Conventions

- Commit messages follow Conventional Commits: `<type>(<scope>): <imperative summary>`; the commit-msg hook (`pommitlint`) rejects other messages
- Never use `--no-verify` when committing or pushing; fix the underlying hook failure instead

## Documentation Scope

- Keep these instruction files limited to always-on repository rules.
- Files under `docs/` are opt-in reference material; do not read them by default.
  - Read `docs/coding.md`, `docs/testing.md`, or `docs/tooling.md` only when the user explicitly asks or the task points to them.
  - Read `docs/review.md` only for code review or when the user explicitly asks for broader review conventions.
  - Read individual ADRs under `docs/adr/` only when historical rationale matters; never read the entire directory at once.

