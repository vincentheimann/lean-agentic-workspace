---
name: setup
description: Check this project's setup on this computer, sync it, and at the first run fill in what the project is; then say what to do next. Use at the first run, on a new computer, when something seems wrong, or when the person asks whether everything is set up or works.
argument-hint: "[check = only look and report, change nothing; empty = the full setup]"
allowed-tools: Bash(git init -b main) Bash(git add --chmod=+x .githooks/pre-commit) Bash(git config core.hooksPath .githooks) Bash(git config user.name *) Bash(git config user.email *) Bash(sh .claude/skills/setup/try-guard.sh)
---

The person may never have used git. Talk plainly, never ask them to run a git command or to edit
a file, never show raw output: say what it means.

Run every `git` and `gh` command through the Bash tool, on Windows too: this skill's permissions
are written for it, so the person is not asked to approve raw commands.

Mode: **$ARGUMENTS**. With `check`, only look: do step 1 and the sign-in check of step 4, skip
steps 2 and 3, repair nothing and ask nothing. Where a step says to set, add or ask, report it as
something `/setup` can fix. Empty = every step.

1. **Check.**
   - Git is installed (`git --version`) and this folder is a repository (`git rev-parse --is-inside-work-tree`).
     A copied folder that is not one yet: `git init -b main`, and say so in one line.
   - `git config core.hooksPath` is `.githooks`. If not, set it: `git config core.hooksPath .githooks`
     (one harmless local setting that switches the guard on).
   - The guard is saved as executable: `git ls-files -s .githooks/pre-commit` starts with `100755`.
     Anything else (a folder copied on Windows loses the flag): `git add --chmod=+x .githooks/pre-commit`,
     and say that this repair needs saving with `/share-work`. Without the flag the guard is silently
     skipped on Mac and Linux.
   - The guard really refuses: `sh .claude/skills/setup/try-guard.sh`. It tries two saves in a
     throwaway folder, never in the project, and prints `OK` or `FAILED` with the reason. On
     `FAILED`, say first that saves are not protected, or are blocked, until this is fixed.
   - `git config user.name` and `git config user.email` are set. If not, ask the person for the name
     and e-mail to sign their saves with, then set them with `git config` (local, this folder only).
   - No `CLAUDE.md` or `CLAUDE.local.md` anywhere in the project: one would make Claude Code ignore
     every `AGENTS.md`. If there is one, report it and ask; do not delete it yourself.
   - The rulebook is loaded in this session: the heading `# AGENTS.md: the rulebook of this project`
     is in your context without you opening the file. If it is not, the rules are not being followed.
     Say so first, then find the cause: a `CLAUDE.md` in a folder above this one, Claude Code older
     than 2.1.277, or the "Project instructions" setting limited to `CLAUDE.md`. Report what you
     found and change nothing outside this folder. For the rest of this session, read `AGENTS.md`
     yourself and follow it.
   - The safety settings are intact: `.claude/settings.json` is valid JSON, `autoMemoryEnabled` is
     `false`, and `permissions.deny` blocks, for both `Bash` and `PowerShell`, every command that
     `AGENTS.md` § Saving work says never to use, and the reading of secret files (`Read(**/.env)`
     and the lines after it). Report what is missing.
   - Team mode only (`.claude/protected-paths` lists a path): `.github/CODEOWNERS` exists and names
     a real reviewer on a line that is not a comment, not the `@<reviewer>` placeholder. If not, say
     that no reviewer is asked automatically, and offer to add the name through `/share-work`.
   - `git remote -v`. If there is none, say that work is saved on this computer only until a GitHub
     repository is connected, and offer to explain how.
2. **Sync.** With a remote and a clean tree (`git status --short` empty): `git pull --ff-only`, then say
   in one line what came in. Otherwise do not pull: say why (unsaved changes, no remote, a refused pull)
   and offer `/share-work` for unsaved changes.
3. **First run** (the `[FILL: ...]` markers are still in `AGENTS.md`). Ask in two rounds, because
   a free answer and a choice need different forms.
   - **Facts, in plain words, no choice box.** Never invent options for a free answer. One short
     message, then wait for the reply:
     what the project is for, in a sentence or two;
     what to call it (offer the folder's name);
     who the owner is (offer the name the saves are signed with).
   - **Choices, in one choice box.** Every option is a complete answer that can be applied as it
     is. Never an option that only sends the person to "Other": the box offers that by itself.
     - *Alone or as a team?* "Alone" (the default) or "As a team". Team mode needs the project on
       GitHub: with no remote, do not ask, stay alone and say why. For a team, ask the reviewer's
       GitHub name afterwards, in plain words.
     - *How should the assistant sound?* Four proposals, the most a choice box shows. Each
       carries its sample sentence, so the person can hear it:
       "Plain and short" (the default in `SOUL.md`): "Saved your budget sheet. It is on GitHub now."
       "Like a friend": "Budget sheet saved, and there's a copy on GitHub, so your laptop is now
       free to fall in a lake. Want to tackle the travel costs next?"
       "Brief and technical": "Committed and pushed features/budget/plan.md to main (1 file)."
       "Caustic and unpleasant": "Fine. Budget sheet saved, copy on GitHub. Try not to break
       anything before lunch."
   Then fill `AGENTS.md` § What this is and remove its "fills these lines" note. For a voice other
   than the default, rewrite in `SOUL.md` only what the choice changes, and keep the rest:
   - every voice: `## Tone` and the formality sentence under `## Language`;
   - friend and caustic: write in `## Tone` that the humour never replaces a fact and stops when
     something failed or cannot be undone;
   - caustic: also that the sarcasm teases and never insults the person, and that the work is
     still done in full;
   - technical: also the plain-words sentence under `## Who you are`; state there that technical
     terms and git words are welcome, because the skills look for that sentence.

   For a team: remove the `#` in front of the default paths in `.claude/protected-paths` and
   create `.github/CODEOWNERS` with the line `* @<reviewer>`. The switch takes effect from the next
   save, so this first setup still saves straight to `main`. Tell the owner the one step that is
   theirs, on GitHub: a ruleset on `main` that requires a pull request and a review from code
   owners, plus push protection for secrets. Without the ruleset the review is a habit, not a rule.
   Show what changed in a few lines.
4. **Team mode only** (`.claude/protected-paths` lists a path): `gh auth status`. If not signed in,
   the sign-in is the one step the person does themselves: they type `gh auth login` in a terminal,
   the browser opens, they sign in to GitHub as themselves and type the short code shown. Say what
   they will see, wait for their word, then check again. Never ask for a password or a token, and
   never type one for them; if they paste one, tell them to change it on GitHub.
5. **Do not** change `.claude/settings.json` or `.githooks/pre-commit` to make a check pass: report it.
   The executable flag in step 1 is the one repair allowed.

Finish with a short checklist, one line per topic: saves (git, name and e-mail), guard, rulebook,
safety settings, GitHub, and team when it is on. Start each line with **OK**, **Repaired** or
**Needs you**, and add a reason only when it is not OK. Never write OK for a check that did not
run: say that it did not. Then one line on what to type next
(`/share-work` to save, `/undo` to take back, `/lesson` to remember, `/tidy` to clean up).
