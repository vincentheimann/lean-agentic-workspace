---
name: setup
description: Check this project's setup on this computer, sync it, and at the first run fill in what the project is; then say what to do next
argument-hint: (no arguments)
---

The person may never have used git. Talk plainly, never ask them to run a git command or to edit
a file, never show raw output: say what it means.

1. **Check.**
   - Git is installed (`git --version`) and this folder is a repository (`git rev-parse --is-inside-work-tree`).
     A copied folder that is not one yet: `git init -b main`, and say so in one line.
   - `git config core.hooksPath` is `.githooks`. If not, set it: `git config core.hooksPath .githooks`
     (one harmless local setting that switches the guard on).
   - `git config user.name` and `git config user.email` are set. If not, ask the person for the name
     and e-mail to sign their saves with, then set them with `git config` (local, this folder only).
   - `git remote -v`. If there is none, say that work is saved on this computer only until a GitHub
     repository is connected, and offer to explain how.
2. **Sync.** With a remote and a clean tree (`git status --short` empty): `git pull --ff-only`, then say
   in one line what came in. Otherwise do not pull: say why (unsaved changes, no remote, a refused pull)
   and offer `/share-work` for unsaved changes.
3. **First run** (the `[FILL: ...]` markers are still in `CLAUDE.md`). Ask, in one question box:
   - what the project is for, and who the owner is;
   - whether the person works alone or as a team (team: the reviewer's GitHub name);
   - whether the default voice of `SOUL.md` fits, or how it should sound.
   Then fill `CLAUDE.md` § What this is and remove its "fills these lines" note, adjust `SOUL.md`,
   and for a team: remove the `#` in front of the default paths in `.claude/protected-paths` and
   create `.github/CODEOWNERS` with the line `* @<reviewer>`. Show what changed in a few lines.
4. **Team mode only** (`.claude/protected-paths` lists a path): `gh auth status`. If not signed in,
   the sign-in is the one step the person does themselves: they type `gh auth login` in a terminal,
   the browser opens, they sign in to GitHub as themselves and type the short code shown. Say what
   they will see, wait for their word, then check again. Never ask for a password or a token, and
   never type one for them; if they paste one, tell them to change it on GitHub.
5. **Do not** change `.claude/settings.json` or `.githooks/pre-commit` to make a check pass: report it.

Finish with a plain report, five lines at most: what works, what is missing, what to type next
(`/share-work` to save, `/undo` to take back, `/lesson` to remember, `/tidy` to clean up).
