#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

old_module=github.com/shuymn/go-template
old_name=go-template

for key in user.name user.email; do
  git config "${key}" >/dev/null || {
    echo "git ${key} is not configured" >&2
    exit 1
  }
done

module=${1:-}
if [[ -z "${module}" ]]; then
  module=$(git remote get-url origin | sed -E 's|\.git$||; s|^https://||; s|^ssh://git@||; s|^git@([^:]*):|\1/|')
fi
if [[ -z "${module}" ]]; then
  echo "usage: scripts/init-template.sh [module]" >&2
  exit 1
fi
name=${module##*/}

OLD="${old_module}" NEW="${module}" perl -i -pe 's/\Q$ENV{OLD}\E/$ENV{NEW}/g' go.mod .golangci.yaml
OLD="${old_module//./\\.}" NEW="${module//./\\.}" perl -i -pe 's/\Q$ENV{OLD}\E/$ENV{NEW}/g' .golangci.yaml
OLD="${old_name}" NEW="${name}" perl -i -pe 's/\Q$ENV{OLD}\E/$ENV{NEW}/g' .gitignore
NEW="${name}" perl -i -pe 's/^# go-template$/# $ENV{NEW}/' README.md
perl -i -0pe 's/\n<!-- template:start -->.*?<!-- template:end -->\n/\n/s' README.md

gh api -H "Accept: application/vnd.github.raw" "repos/shuymn/github-actions/contents/setup.sh?ref=main" |
  bash -s -- --overwrite-workflows

rm scripts/init-template.sh
git add -A -- .github .gitignore .golangci.yaml README.md go.mod scripts
git diff --staged --quiet || git commit -m "chore: initialize from template"
