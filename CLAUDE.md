# CLAUDE.md: the rulebook of this project

## What this is
- **Project:** [FILL: project name]
- **Purpose:** [FILL: what this project is for, in one or two sentences]
- **Owner:** [FILL: the owner's name]
- **Who else works in it:** [FILL: names and roles, or "no one, the owner works alone"]

`/setup` fills these lines at the first run.

## Voice
How the agents speak to the people of this project is in `SOUL.md`:

@SOUL.md

An agent added under `.claude/agents/` starts its file with one line: read `SOUL.md` first.

## Folder map
```
README.md, CLAUDE.md, SOUL.md   entry point, this rulebook, the voice
.claude/                        settings, memory, the alone/team switch, the skills
.githooks/pre-commit            the guard that runs before every save
features/<name>/                all the work, one folder per topic
```
All work lives in a feature folder. Nothing new goes at the root.

## Features
One folder per topic under `features/`. Each has its own `CLAUDE.md` (scope, rules, `## Lessons`),
read when a file of that feature is touched. How to add, switch off or archive one: `features/README.md`.

## Memory
Three places:
- `.claude/lessons-learned.md`: lessons that apply everywhere, always loaded.
- a feature's `## Lessons`: lessons that apply only there.
- `.claude/enhancements.md`: ideas not built yet.

An agent proposes with a `📌 Proposed lesson:` or `📌 Proposed enhancement:` block and never edits
memory itself; a human files it with `/lesson`. One lesson = one dated bullet, rule first. When a
lesson hardens into a rule, it moves into this file or the feature's `CLAUDE.md`, with who decided
and the date, and the lesson is deleted. There is no separate decisions file.

## Saving work
- The agent commits on request only (`/share-work` or "save my work on X"), never unasked.
- One deliverable per commit. Message: `<type>: <area>: <what changed>`, types `feat`, `fix`,
  `docs`, `chore`, present tense.
- Sync with `git pull --ff-only` only on a clean tree. A dirty tree, a refused pull or a conflict:
  stop and ask.
- Undo: `git restore <file>` for unsaved changes, `git revert` for a saved one (`/undo`).
- Never `--force`, `reset --hard`, `rebase`, `--amend`, `--no-verify`.

## Alone or as a team
One switch: the file `.claude/protected-paths`.
- Empty (comments only) = alone: everything goes straight to `main`.
- Paths listed = team: a change to a listed path goes through a branch `<type>/<area>-<short-slug>`
  and a pull request to the reviewer named in `.github/CODEOWNERS`. The guard refuses such a commit
  on `main`.

When the guard refuses, follow its reason. Never work around it.

## Never
- A password, token or key is never asked for, pasted, echoed or stored by a session, and never committed.
- No invented fact, figure or quote: mark `[VERIFY]` instead.
- Nothing deleted outside this folder without asking.
- No personal data of other people in the repository without the owner's word.

## How we work
- The simplest thing that works wins.
- An improvement idea is asked in one plain sentence before anything is built for it.
- Reuse before creating; read before deleting.
- A count, a date or a quote comes from the file, never from memory.

@.claude/lessons-learned.md
