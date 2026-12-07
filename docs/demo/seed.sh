#!/usr/bin/env bash
# Builds the throwaway home the demo runs in: /Users/Shared/wt-cleanup-demo/home, holding a small git repo
# ("app") with four Worktrunk worktrees. Safe to re-run: it deletes and rebuilds that directory.
# Uses /Users/Shared so the path has no symlink in it (macOS resolves /tmp to /private/tmp).
# Nothing outside /Users/Shared/wt-cleanup-demo is read or changed.
set -euo pipefail

DEMO=/Users/Shared/wt-cleanup-demo
HOME_DIR="${DEMO}/home"
rm -rf "${DEMO}"
mkdir -p "${HOME_DIR}/src/app"

export HOME="${HOME_DIR}"
export GIT_CONFIG_GLOBAL="${HOME_DIR}/.gitconfig"
git config --global user.name "Demo"
git config --global user.email "demo@example.com"
git config --global init.defaultBranch main
git config --global commit.gpgsign false

cd "${HOME_DIR}/src/app"
git init -q
echo "# app" > README.md
git add README.md
git commit -q -m "Initial commit"

# Two finished branches (merged into main) and two still in progress
for name in add-login fix-typo; do
  wt switch --create "${name}" --yes --no-cd >/dev/null 2>&1
  echo "${name}" > "../app.${name}/${name}.txt"
  git -C "../app.${name}" add -A
  git -C "../app.${name}" commit -q -m "Work on ${name}"
  git merge -q --no-ff "${name}" -m "Merge finished work"
done
for name in new-search wip-spike; do
  wt switch --create "${name}" --yes --no-cd >/dev/null 2>&1
  echo "${name}" > "../app.${name}/${name}.txt"
  git -C "../app.${name}" add -A
  git -C "../app.${name}" commit -q -m "Work on ${name}"
done
wt list
