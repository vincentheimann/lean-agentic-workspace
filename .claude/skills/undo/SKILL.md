---
name: undo
description: "Take back a change safely: restore a file to its last saved version, or revert a save that was already shared. Never rewrites history, never discards someone else's work."
argument-hint: <what to undo, e.g. "my changes to features/budget/plan.md" or "the last save">
---

Undo: **$ARGUMENTS**

Plain language, no git words in the reply, no raw output. The rules are in `CLAUDE.md` § Saving work:
`reset --hard`, `--force`, `rebase` and `--amend` are not options, even on request.

Decide which case this is, then act:

1. **Unsaved changes to a file** (shown by `git status`): say in one sentence what would be lost
   (how many lines, which part), ask "restore it?", then `git restore <file>`. For a new file that
   was never saved, say that deleting it is the only way back, and ask before deleting it.
2. **A save already made**: find it with `git log --oneline -10`, confirm with the person which one
   (its subject and date, in words), then `git revert --no-edit <id>`, and `git push` when a remote
   exists. Explain that the revert is a new save that cancels the old one: the history stays whole and
   the change can come back later.
3. **Several saves, or a save that others built on**: revert them one by one, newest first, each as
   its own revert. Stop and ask if a revert conflicts.
4. **A branch or pull request that should not go further**: close the pull request with a comment,
   `gh pr close <number> --comment "<why>"`. Leave the branch in place; do not delete it.

Report in two lines: what was undone, in words, and whether it is already shared.
