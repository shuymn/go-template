# go-template

<!-- template:start -->
Minimal Go template with:

- `mise` pinning Go and every development tool (`mise.toml`, exact versions in `mise.lock`)
- `scripts/test` as the one completion check for local runs, the pre-push hook, and CI
- `golangci-lint` for linting and formatting
- `lefthook` for `pre-commit`, `commit-msg`, and `pre-push` automation
- Project-local caches under `.cache/` for Go and lint tooling
- Starter docs for repository rules and review conventions
<!-- template:end -->

This repository was initialized from a Go project template.

Replace this README with project-specific documentation once the repository has a clear purpose, setup flow, and release process.

## Local Setup

Install [mise](https://mise.jdx.dev/), then install the pinned tools and enable Git hooks:

```bash
mise trust && mise install
mise exec -- lefthook install
```

Useful commands:

```bash
mise exec -- scripts/test           # lint, build, race tests, module hygiene
mise exec -- golangci-lint fmt      # format Go files
mise exec -- go run .
```

The hooks format Go files and check workflows (`actionlint`, `ghalint`) and staged secrets (`betterleaks`) on commit, reject commit messages that are not Conventional Commits (`pommitlint`), and run `scripts/test` on push. CI runs the same `scripts/test`.

`mise.lock` changes only when you run `mise lock` (or `mise lock --bump` to move every tool to its newest release within the major version in `mise.toml`). Renovate does not update it.

## Initial Customization

Before treating this as a real project, update the repository-specific parts:

1. Run template initialization from the repository root. This rewrites template placeholders, refreshes the shared workflows from `shuymn/github-actions`, syncs Actions settings, deletes the script, and creates a local commit. It needs `gh` (authenticated), `jq`, and `yq` on `PATH`. The module path defaults to the one derived from the `origin` remote.

```bash
mise trust && mise install
./scripts/init-template.sh [github.com/owner/myapp]
mise exec -- lefthook install
```

2. Replace [`main.go`](main.go) and any starter code with your actual application entrypoint and package layout.
3. Rewrite this README with your project's purpose, setup, development workflow, and release information.
4. Review [`AGENTS.md`](AGENTS.md) and [`docs/`](docs/) and keep only the rules and guidance you want in this repository.
5. Run `mise exec -- scripts/test` before your first project-specific commit.

## Suggested README Sections

When you rewrite this file, include only the sections your project actually needs, for example:

- Project overview
- Requirements
- Setup
- Local development commands
- Testing
- Deployment or release process
- Repository layout
- Links to deeper docs if needed
