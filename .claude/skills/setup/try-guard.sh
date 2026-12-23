#!/bin/sh
# Proves that the guard works on this computer. In a throwaway repository it must let an ordinary
# file through and refuse: a CLAUDE.md, a key file by its name (in any letter case) and by its
# first bytes, a token in a line and, in team mode, a protected file on main. It also checks that
# the guard and the settings name the same secret files. The project itself is not touched.
# Run from anywhere: sh .claude/skills/setup/try-guard.sh

root=$(cd "$(dirname "$0")/../../.." && pwd) && [ -d "$root/.githooks" ] || { echo "FAILED: no .githooks folder"; exit 1; }
tmp=$(mktemp -d) || { echo "FAILED: no temporary folder could be made"; exit 1; }
trap 'cd / && rm -rf "$tmp"' EXIT

fail() {
  echo "FAILED: $1"
  exit 1
}

# passes <file> <what>: the guard must let the file through.
passes() {
  git add -- "$1"
  out=$(git commit -q -m "trial: $2" 2>&1) || fail "the guard blocks $2: $out"
}

# refused <file> <what>: the guard, and nothing else, must refuse the file.
refused() {
  git add -- "$1"
  out=$(git commit -q -m "trial: must be refused" 2>&1) && fail "the guard let $2 through"
  case "$out" in
    *"Commit refused:"*) git reset -q ;;
    *) fail "the save was stopped, but not by the guard: $out" ;;
  esac
}

cd "$tmp" && git init -q . && git symbolic-ref HEAD refs/heads/main &&
  git config core.hooksPath "$root/.githooks" && git config commit.gpgsign false && git config core.autocrlf false &&
  git config user.name "Guard trial" && git config user.email "guard-trial@example.invalid" ||
  fail "the throwaway repository could not be made"

echo ordinary > note.txt
passes note.txt "an ordinary file"

echo trial > CLAUDE.md
refused CLAUDE.md "a CLAUDE.md"

echo trial > Cert.PFX
refused Cert.PFX "a key file named in capitals (Cert.PFX)"

printf '\060\202\011\321\002\001\003\060' > photo.bin
refused photo.bin "a renamed key file (the first bytes of a .pfx)"

# The token is put together here, so that this file holds none.
t=ghp_
printf 'token: %s%s\n' "$t" aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa > token.txt
refused token.txt "a token in a line"

# The guard and the settings must name the same secret files. A * in a name stands for x here.
# An entry with a / after the leading **/ names a folder a project closed (Read(**/.secrets/**)),
# not a file name: it is left out, because the guard goes by the name of a file.
set -f
denied=$(sed -n 's/.*"Read(\*\*\/\([^!)/]*\))".*/\1/p' "$root/.claude/settings.json")
named=$(sed -n 's/^ *\([.*_a-z0-9-]*|[.*_a-z0-9|-]*\))$/\1/p' "$root/.githooks/pre-commit" | tr '|' '\n')
[ -n "$denied" ] && [ -n "$named" ] || fail "the lists of secret files could not be read"
for p in $denied; do
  s=$(printf '%s' "$p" | tr '*' x)
  echo trial > "$s"
  refused "$s" "\"$s\", which the settings forbid the assistant to read"
done
for p in $named; do
  s=$(printf '%s' "$p" | tr '*' x)
  hit=
  for d in $denied; do
    case "$s" in $d) hit=1 ;; esac
  done
  [ -n "$hit" ] || fail "the guard refuses \"$p\", but the settings let the assistant read it"
done
set +f

# Team mode: once the list is saved, a listed file is refused on main and passes on a branch.
mkdir .claude && echo rules.md > .claude/protected-paths && echo one > rules.md
git add .claude/protected-paths
passes rules.md "the switch to team mode"
echo two >> rules.md
refused rules.md "a protected file on main"
git checkout -q -b fix/trial
passes rules.md "a protected file on a branch"

echo "OK: the guard lets an ordinary file through and refuses a CLAUDE.md, key files, a token and a protected file on main"
