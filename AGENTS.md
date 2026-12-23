# AGENTS.md: the rulebook of this project

The rulebook of lean-agentic-workspace 1.1.0, the version of the template this copy came from.
It belongs to the template: a project never edits it (see the folder map).

## The project
What this project is, who works in it and the rules for all its work are in `PROJECT.md`. Read
it before the first reply; the line below loads it by itself where the assistant supports that.

@PROJECT.md

## Voice
How the agents speak to the people of this project is in `SOUL.md`. Read it before the first
reply; the line below loads it by itself where the assistant supports that.

@SOUL.md

## Folder map
The project's own files, which its people write:
```
PROJECT.md, SOUL.md                 what the project is and its rules, the voice
features/<name>/                    all the work, one folder per topic
connectors/<service>.md             the outside services the project uses, one page per service
features/_archive/, connectors/_archive/   where a switched-off feature or connector is moved
repos/<name>/                       the project's code repositories, each a git repository of its own, left out of this one
.mcp.json                           the wiring of the connectors for Claude Code, once one is on
.claude/protected-paths             the alone/team switch
.github/CODEOWNERS                  the reviewer (team mode)
.claude/lessons-learned.md          lessons that apply everywhere
.claude/enhancements.md             ideas not built yet
.gitignore                          what git leaves out; add the project's own files here
.claude/settings.local.json         one person's own settings, never saved (the guard refuses it)
```
The core, the template's own files:
```
AGENTS.md, README.md, LICENSE       this rulebook, the entry point, the licence of the template
.gitattributes                      how git stores files
.claude/settings.json               the safety settings
.claude/skills/                     the commands
.githooks/pre-commit                the guard that runs before every save
.github/workflows/                  the same guard, run by GitHub at every push, and the guard's own test
.github/signature.svg               the README's signature image
features/README.md, _template/      how to add a feature, and its blank folder
connectors/README.md, _template.md  how to add a connector, and its blank page
repos/README.md                     how to add a code repository
```
A project never edits the core: a newer template replaces it as a whole. What the project needs
to say goes in its own files. The one exception is `.claude/settings.json`: a project that must
change it does so knowingly, and carries its change over by hand when the template is updated.
All work lives in a feature folder, code in a repository under `repos/`, and nothing is added at
the root beyond what this map names.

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

## Code repositories
A project with code repositories of its own keeps each clone under `repos/<name>/`. Each is a git
repository of its own, with its own remote, history and rules, and this one leaves the clones out
(`.gitignore`). How to add or remove one: `repos/README.md`.
- A git command for one names it: `git -C repos/<name> ...`. A bare `git` at the root acts on this
  repository only.
- Inside one, its own rulebook says how to work and how to save. § Memory and § Saving work of
  this file apply to this repository only; § Never holds everywhere.
- `/share-work` and `/tidy` never look into `repos/`.

## Memory
Three places:
- `.claude/lessons-learned.md`: lessons that apply everywhere. Read it at the start of every
  session; the last line of this file loads it by itself where the assistant supports that.
- a feature's or a connector's `## Lessons`: lessons that apply only there.
- `.claude/enhancements.md`: ideas not built yet.

An agent proposes with a `📌 Proposed lesson:` or `📌 Proposed enhancement:` block and never edits
memory itself; a human files it with `/lesson`. When the person corrects you, or the same mistake
comes up twice, propose a lesson before the task ends. One lesson = one dated bullet, rule first.
When a lesson hardens into a rule, it moves into `PROJECT.md` § Rules of this project, the
feature's `AGENTS.md` or the connector's page, never into this file, with who decided and the
date, and the lesson is deleted. There is no separate decisions file.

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
