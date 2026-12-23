---
name: share-work
description: Save the current work the house way (one deliverable per commit, the message format of AGENTS.md, a branch and a pull request when the file is protected). Use when the person asks to save, commit, push or share work, e.g. "save my work on the budget". The person never runs git; this skill does and explains in plain language.
argument-hint: <what you worked on, e.g. "the budget sheet" or "the trip plan">
allowed-tools: Bash(git config core.hooksPath .githooks) Bash(git switch -c *) Bash(git switch main) Bash(git add *) Bash(git commit *) Bash(git push) Bash(git push -u origin *) Bash(gh pr create *)
---

Save and share the work on: **$ARGUMENTS**

Run this only because the person asked, in this conversation, to save, commit, push or share work.
Never start it on your own initiative, never as a follow-up to finishing a task.

This saves the files of this repository only and never looks into `repos/`. Work that lives in a
code repository there is saved by that repository's own rules (`AGENTS.md` § Code repositories):
when the person asks to save such work, say so, and do not save it from here.

Talk plainly, unless `SOUL.md` says that technical terms and git words are welcome. Never ask the
person to run a git command, never paste raw git output. The rules are
in `AGENTS.md` § Saving work; the guard `.githooks/pre-commit` enforces part of them. If it refuses,
follow its reason and say what happened in one sentence.

Run every `git` and `gh` command through the Bash tool, on Windows too: this skill's permissions
are written for it, so the person is not asked to approve raw commands.

0. **Guard on.** If `git config core.hooksPath` is not `.githooks`, set it, without comment.
1. **Look before saving.** `git status --short` and `git diff --stat`. Nothing changed: say so and
   stop. List the changes in plain words, grouped by deliverable. More than one deliverable: ask
   which one to save now; the others wait. Never bundle unrelated work.
2. **Leave out secrets.** Personal settings (`.claude/settings.local.json`) and anything that looks
   like a password, key or token stay out; say so in one line.
3. **Choose the route.** Read the protected list as last saved, the way the guard does:
   `git show HEAD:.claude/protected-paths`. Straight to `main` when it lists no path or no changed
   file matches one (once it lists a path, the list file itself counts as protected). Otherwise a
   branch and a pull request. Say which route and why, in one sentence.
4. **Sync first, on both routes.** `git pull --ff-only` when a remote exists, before any branch is
   made. Refused or a conflict: stop and explain that someone else changed the same files; ask
   what to do. Branch route: now make the branch, `git switch -c <type>/<area>-<short-slug>`, so
   the commit does not land on `main`, where the guard refuses it.
5. **Commit.** Stage only the chosen files. Message `<type>: <area>: <what changed>` (`feat`, `fix`,
   `docs`, `chore`), present tense; details after a blank line when needed.
6. **Push, only when a remote exists** (no remote: say the work is saved on this computer only).
   - Main route: `git push`.
   - Branch route: `git push -u origin <branch>` and `gh pr create --title "<commit subject>" --body "<What / Why / Files>"`
     with `--reviewer <the name in .github/CODEOWNERS>`. If `gh` is not signed in, push the branch and
     say that `/setup` helps sign in; never sign in with someone else's account. Then `git switch main`,
     so the next save does not land on this branch.
7. **Report in four lines at most:** what was saved, where it went (main, or the pull request link),
   what was left out and why, the next step if any. On the branch route, say that the files on this
   computer show the last approved version again until the pull request is merged, and that the
   work is safe in the pull request.

Never: `--force`, `--amend`, `rebase`, `reset --hard`, `--no-verify`, a local merge into `main`,
rewriting saved history, saving on someone's behalf without this request.
