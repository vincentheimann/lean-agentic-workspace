---
name: setup
description: Check this project's setup on this computer, sync it, and at the first run fill in what the project is; then say what to do next. Use at the first run, on a new computer, when something seems wrong, or when the person asks whether everything is set up or works.
argument-hint: "[check = only look and report, change nothing; empty = the full setup]"
allowed-tools: Bash(git init -b main) Bash(chmod +x .githooks/pre-commit) Bash(git add --chmod=+x .githooks/pre-commit) Bash(git config core.hooksPath .githooks) Bash(git config user.name *) Bash(git config user.email *) Bash(sh .claude/skills/setup/try-guard.sh)
---

The person may never have used git. Talk plainly, never ask them to run a git command or to edit
a file, never show raw output: say what it means.

Run every `git` and `gh` command through the Bash tool, on Windows too: this skill's permissions
are written for it, so the routine commands of this skill do not ask the person. A command that
changes something on GitHub is not among them: it still asks for the person's yes.

Mode: **$ARGUMENTS**. With `check`, only look: do step 1 and the sign-in check of step 4, skip
steps 2 and 3, repair nothing and ask nothing. Where a step says to set, add or ask, report it as
something `/setup` can fix. Empty = every step.

1. **Check.**
   - Git is installed (`git --version`) and this folder is a repository (`git rev-parse --is-inside-work-tree`).
     A copied folder that is not one yet: `git init -b main`, and say so in one line.
   - `git config core.hooksPath` is `.githooks`. If not, set it: `git config core.hooksPath .githooks`
     (one harmless local setting that switches the guard on).
   - The guard is saved as executable: `git ls-files -s .githooks/pre-commit` starts with `100755`.
     Anything else (a folder copied on Windows loses the flag): run `chmod +x .githooks/pre-commit`
     (the file on disk) and `git add --chmod=+x .githooks/pre-commit` (what git saves), and say that
     this repair needs saving with `/share-work`. Without both, the guard is silently skipped on Mac
     and Linux. A folder just made a repository prints nothing, because nothing is saved yet: that
     is not a fault, the file is added with the flag at the first save.
   - The guard really refuses: `sh .claude/skills/setup/try-guard.sh`. In a throwaway folder,
     never in the project, it tries an ordinary save, key files, a token and a protected file,
     and prints `OK` or `FAILED` with the reason. On
     `FAILED`, say first that saves are not protected, or are blocked, until this is fixed.
   - `git config user.name` and `git config user.email` are set. If not, ask the person for the name
     and e-mail to sign their saves with, then set them with `git config` (local, this folder only).
     At the first run (the `[FILL: ...]` markers are still in `PROJECT.md`), even when they are set:
     say which name and e-mail will sign the saves and ask whether that is right, because on a shared
     computer they may belong to someone else. If not, set the right ones for this folder only.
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
     and the lines after it). `hooks.SessionStart` still switches the guard on. Report what is missing.
   - Team mode only (`.claude/protected-paths` lists a path): `.github/CODEOWNERS` exists and names
     a real reviewer on a line that is not a comment, not the `@<reviewer>` placeholder. If not, say
     that no reviewer is asked automatically, and offer to add the name through `/share-work`.
   - `git remote -v`. If there is none, say that work is saved on this computer only until a GitHub
     repository is connected, and offer to explain how.
   - With a GitHub remote and `gh` signed in: `gh api repos/{owner}/{repo} --jq .security_and_analysis`
     shows whether GitHub's own secret check (secret scanning and push protection) is on. If it is
     not, offer to switch it on. With the owner's yes: `gh api -X PATCH repos/{owner}/{repo}
     -f "security_and_analysis[secret_scanning][status]=enabled"
     -f "security_and_analysis[secret_scanning_push_protection][status]=enabled"`. If GitHub refuses,
     say that it is free on public repositories and a paid option on private ones, and that the
     guard still runs on GitHub at every push (`.github/workflows/guard.yml`).
     Then name the level of protection in one line, from what GitHub answered
     (`gh api repos/{owner}/{repo}/rulesets --jq length` counts the rulesets): "prevented on this
     computer, detected on GitHub", or "also prevented on GitHub" with what does it (the secret
     check, a ruleset). Never ask the person which GitHub plan they have.
   - Connectors (each page of `connectors/` except `README.md` and `_template.md`): it has no
     `[FILL:` left, and its wiring is where this assistant reads it (Claude Code: `.mcp.json`).
     Then show the status of this computer as `.claude/skills/connect/SKILL.md` § With no service
     named describes, and say that
     `/connect <service>` connects one.
2. **Sync.** With a remote and a clean tree (`git status --short` empty): `git pull --ff-only`, then say
   in one line what came in. Otherwise do not pull: say why (unsaved changes, no remote, a refused pull)
   and offer `/share-work` for unsaved changes.
3. **First run** (the `[FILL: ...]` markers are still in `PROJECT.md`). Ask in two rounds, because
   a free answer and a choice need different forms.
   - **Facts, in plain words, no choice box.** Never invent options for a free answer. One short
     message, then wait for the reply:
     what the project is for, in a sentence or two;
     what to call it (offer the folder's name);
     who the owner is (offer the name the saves are signed with);
     which outside tools it will use, if any (a ticket tracker, a website, a mailbox);
     any rule that applies to all the work, if any (a brand voice, a rule on data).
   - **Choices, in one choice box.** Every option is a complete answer that can be applied as it
     is. Never an option that only sends the person to "Other": the box offers that by itself.
     - *Alone or as a team?* "Alone" (the default) or "As a team". Team mode needs the project on
       GitHub: with no remote, do not ask, stay alone and say why. For a team, ask the reviewer's
       GitHub name afterwards, in plain words.
     - *How should the assistant sound?* Two proposals, each with its sample sentence, so the
       person can hear it:
       "Plain and short" (the default in `SOUL.md`): "Saved your budget sheet. It is on GitHub now."
       "Brief and technical": "Committed and pushed features/budget/plan.md to main (1 file)."
   Then fill `PROJECT.md` § What this is and § Rules of this project ("None yet." when there is
   none) and remove the "fills these lines" note. If a rule names a feature folder that does not
   exist yet (for example "follow the brand voice in features/brand"), offer to add that feature, so
   the rule does not point at nothing.
   After the two rounds, one tool at a time, for each outside tool named, add its page as
   `connectors/README.md` § Add a connector says: ask who gives the access and what data may pass.
   Take the address of the service's server from the service's own documentation, never guess it,
   and leave `[VERIFY]` on it until the first person has signed in, and where any other step has not
   been tried yet. For "Brief and technical", rewrite in
   `SOUL.md` only what the choice changes, and keep the rest: `## Tone`, the formality sentence
   under `## Language`, and the plain-words sentence under `## Who you are`, where you state that
   technical terms and git words are welcome, because the skills look for that sentence.

   For a team: remove the `#` in front of the default paths in `.claude/protected-paths` and
   create `.github/CODEOWNERS` with the line `* @<reviewer>`. The switch takes effect from the next
   save, so this first setup still saves straight to `main`. Tell the owner what protects the review:
   the guard refuses on each computer, and GitHub reports to the reviewer what reached `main`
   without a pull request. Do not advise a ruleset: it would refuse every straight save
   (`README.md` § What is prevented and what is detected).
   Show what changed in a few lines.
4. **Team mode only** (`.claude/protected-paths` lists a path): `gh --version`. If it fails, say that
   the GitHub tool `gh` must be installed first (https://cli.github.com), and stop here. Then
   `gh auth status`. If not signed in,
   the sign-in is the one step the person does themselves: they type `gh auth login` in a terminal,
   the browser opens, they sign in to GitHub as themselves and type the short code shown. Say what
   they will see, wait for their word, then check again. Never ask for a password or a token, and
   never type one for them; if they paste one, tell them to change it on GitHub.
5. **Do not** change `.claude/settings.json` or `.githooks/pre-commit` to make a check pass: report it.
   The executable flag in step 1 is the one repair allowed.

Finish with a short checklist, one line per topic: saves (git, name and e-mail), guard, rulebook,
safety settings, GitHub, connectors when there is one, and team when it is on. Start each line with **OK**, **Repaired** or
**Needs you**, and add a reason only when it is not OK. Never write OK for a check that did not
run: say that it did not. Then one line on what to type next
(`/share-work` to save, `/undo` to take back, `/lesson` to remember, `/tidy` to clean up,
`/connect` to reach an outside service).
