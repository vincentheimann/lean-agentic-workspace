#!/bin/sh
# Proves that the guard works on this computer: in a throwaway repository it must refuse a
# CLAUDE.md and let an ordinary file through. The project itself is not touched.
# Run from anywhere: sh .claude/skills/setup/try-guard.sh

hooks=$(cd "$(dirname "$0")/../../../.githooks" && pwd) || { echo "FAILED: no .githooks folder"; exit 1; }
tmp=$(mktemp -d) || { echo "FAILED: no temporary folder could be made"; exit 1; }
trap 'cd / && rm -rf "$tmp"' EXIT

fail() {
  echo "FAILED: $1"
  exit 1
}

cd "$tmp" && git init -q . && git symbolic-ref HEAD refs/heads/main &&
  git config core.hooksPath "$hooks" && git config commit.gpgsign false && git config core.autocrlf false &&
  git config user.name "Guard trial" && git config user.email "guard-trial@example.invalid" ||
  fail "the throwaway repository could not be made"

echo ordinary > note.txt
git add note.txt
out=$(git commit -q -m "trial: ordinary file" 2>&1) || fail "the guard blocks an ordinary file: $out"

echo trial > CLAUDE.md
git add CLAUDE.md
out=$(git commit -q -m "trial: must be refused" 2>&1) && fail "the guard let a CLAUDE.md through"
case "$out" in
  *"Commit refused:"*) echo "OK: the guard refuses a CLAUDE.md and lets an ordinary file through" ;;
  *) fail "the save was stopped, but not by the guard: $out" ;;
esac
