# ADR-002: Lefthook for git hooks

## Status

Accepted

## Context

Git hook management options:

- **Manual scripts in `.git/hooks/`**: No dependency, but not shareable via version control.
- **pre-commit (Python)**: Large ecosystem, but requires Python runtime.
- **Husky (Node.js)**: Popular in JS ecosystems, but requires Node.js runtime.
- **Lefthook (Go)**: Fast, single binary, YAML config, no runtime dependency.

## Decision

Use Lefthook for git hook management.

Reasons:

- **No runtime dependency**: Single binary, fits naturally in a Go project.
- **YAML configuration**: Declarative and reviewable in one file.
- **`parallel` execution**: Fast pre-commit checks run concurrently.
- **`stage_fixed: true`**: Auto-stages formatter fixes.
- **`glob` filtering**: Hooks only run when relevant files change.

## Consequences

- `lefthook` is pinned in `mise.toml`; install the hooks with `mise exec -- lefthook install`. `assert_lefthook_installed` fails a hook run when they are missing.
- Hook configuration lives in `lefthook.yml` at the repository root.
- Hook commands call mise-pinned tools through `mise exec --` ([ADR-005](005-mise-and-scripts-test.md)). pre-commit formats Go files and checks workflows and staged secrets; commit-msg checks Conventional Commits; pre-push runs `scripts/test`.
