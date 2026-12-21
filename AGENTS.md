# AGENTS.md: the rulebook of this project

## What this is
- **Project:** [FILL: project name]
- **Purpose:** [FILL: what this project is for, in one or two sentences]
- **Owner:** [FILL: the owner's name]
- **Who else works in it:** [FILL: names and roles, or "no one, the owner works alone"]

## Rules of this project
The rules that apply to all the work here, whatever the feature (a brand voice, a rule on data).
[FILL: one rule per line, or "None yet."]

`/setup` fills these lines at the first run.

## Voice
How the agents speak to the people of this project is in `SOUL.md`. Read it before the first
reply; the line below loads it by itself where the assistant supports that.

@SOUL.md

## Folder map
```
README.md, AGENTS.md, SOUL.md   entry point, this rulebook, the voice
LICENSE                         the licence of the template
.claude/                        settings, memory, the alone/team switch, the skills
.githooks/pre-commit            the guard that runs before every save
.github/                        the guard's run on GitHub, the reviewer list (team mode), the signature image
features/<name>/                all the work, one folder per topic
connectors/<service>.md         the outside services the project uses, one page per service
.mcp.json                       the wiring of the connectors for Claude Code, once one is on
```
All work lives in a feature folder. Nothing new goes at the root.

The rulebook is named `AGENTS.md` so that any assistant reads it. Never add a `CLAUDE.md` or a
`CLAUDE.local.md`: Claude Code would then ignore every `AGENTS.md` of the project.

## Features
One folder per topic under `features/`. Each has its own `AGENTS.md` (scope, rules, `## Lessons`):
read it before touching a file of that feature. How to add, switch off or archive one:
`features/README.md`.

## Connectors
One page per outside service under `connectors/` (a ticket tracker, a website, a mailbox): how a
colleague connects, who gives and removes the access, what data may pass, the rules of use and
`## Lessons`. Read the page before using the service. Each person signs in as themselves
(`/connect <service>`), and the project holds no secret. How to add or switch off one, and how a
secret is kept: `connectors/README.md`.

## Memory
Three places:
- `.claude/lessons-learned.md`: lessons that apply everywhere. Read it at the start of every
  session; the last line of this file loads it by itself where the assistant supports that.
- a feature's or a connector's `## Lessons`: lessons that apply only there.
- `.claude/enhancements.md`: ideas not built yet.

An agent proposes with a `📌 Proposed lesson:` or `📌 Proposed enhancement:` block and never edits
memory itself; a human files it with `/lesson`. When the person corrects you, or the same mistake
comes up twice, propose a lesson before the task ends. One lesson = one dated bullet, rule first.
When a lesson hardens into a rule, it moves into this file or the feature's `AGENTS.md`, with who
decided and the date, and the lesson is deleted. There is no separate decisions file.

## Saving work
- The agent commits on request only (`/share-work` or "save my work on X"), never unasked.
- One deliverable per commit. Message: `<type>: <area>: <what changed>`, types `feat`, `fix`,
  `docs`, `chore`, present tense.
- Sync with `git pull --ff-only`. With unsaved work, sync only as the step right before saving it
  (`/share-work` does this); otherwise wait for a clean tree. A refused pull or a conflict: stop
  and ask.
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
- A secret lives outside this folder, and a session never opens or prints one (`connectors/README.md` § Secrets).
- No invented fact, figure or quote: mark `[VERIFY]` instead.
- Nothing deleted outside this folder without asking.
- No personal data of other people in the repository without the owner's word.

## How we work
- The simplest thing that works wins.
- An improvement idea is asked in one plain sentence before anything is built for it.
- Reuse before creating; read before deleting.
- A count, a date or a quote comes from the file, never from memory.

@.claude/lessons-learned.md
