---
name: undo
description: "Take back a change safely: restore a file to its last saved version, or revert a save that was already shared. Use when the person asks to undo, take back, restore or cancel a change or a save. Never rewrites history, never discards someone else's work."
argument-hint: <what to undo, e.g. "my changes to features/budget/plan.md" or "the last save">
allowed-tools: Bash(git revert --no-edit *) Bash(git switch -c *) Bash(git switch main) Bash(git push) Bash(git push -u origin *) Bash(gh pr create *) Bash(gh pr close *)
---

Undo: **$ARGUMENTS**

No raw output. Plain language and no git words in the reply, unless `SOUL.md` says that technical
terms and git words are welcome. The rules are in `AGENTS.md` § Saving work:
`reset --hard`, `--force`, `rebase` and `--amend` are not options, even on request.

Run every `git` and `gh` command through the Bash tool, on Windows too: this skill's permissions
are written for it. Restoring or deleting a file cannot be taken back, so that step still asks the
person for approval: say in words what the approval is for before it appears.

Decide which case this is, then act:

1. **Unsaved changes to a file** (shown by `git status`): say in one sentence what would be lost
   (how many lines, which part), ask "restore it?", then `git restore <file>`. For a new file that
   was never saved, say that deleting it is the only way back, and ask before deleting it.
2. **A save already made**: find it with `git log --oneline -10`, confirm with the person which one
   (its subject and date, in words), then `git revert --no-edit <id>`, and `git push` when a remote
   exists. Explain that the revert is a new save that cancels the old one: the history stays whole and
   the change can come back later.
   In team mode, when that save touched a protected file (`git show HEAD:.claude/protected-paths`):
   the guard does not check a revert, so take the branch route yourself. `git switch -c
   fix/<area>-undo-<short-slug>` first, revert there, `git push -u origin <branch>`, open the pull
   request as `/share-work` step 6 does, then `git switch main`.
3. **Several saves, or a save that others built on**: revert them one by one, newest first, each as
   its own revert. Stop and ask if a revert conflicts.
4. **A branch or pull request that should not go further**: close the pull request with a comment,
   `gh pr close <number> --comment "<why>"`. Leave the branch in place; do not delete it.

Report in two lines: what was undone, in words, and whether it is already shared.
