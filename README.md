# Lean agentic workspace

A starting point for any project you run with an AI assistant, on your own or with a team.
It gives the assistant a short rulebook, a memory that stays tidy, one folder per topic and per
outside tool, and a few commands so that nobody has to learn git. A small guard stops secrets and unreviewed changes
before they are saved.

Built and tested with Claude Code. The rulebook, the memory and the guard are plain files, so
another assistant can use them too: see [With another assistant](#with-another-assistant).

## What it is for
- **Vision:** any team, in any business, works with an AI assistant safely, without learning the
  tooling beneath.
- **Mission:** the smallest set of files that gives an assistant rules, a memory and guard rails,
  which a team shapes to its business by adding folders, never by changing the core.
- **Not its job:** the content of a business, and the controls that belong to an organisation.
- **Its limit:** it protects on whatever GitHub plan a team has, and says plainly what it prevents
  and what it only detects. Adding something means asking what can go.

## Start a new project
1. On GitHub, click **Use this template** (or simply copy this folder).
2. Clone the new repository to your computer.
3. Open the folder in Claude Code.
4. Type `/setup`. At the first run it asks what the project is for, whether you work alone or as a
   team, and how the assistant should sound, then fills in the rest.

## What you need
- **Git**
- **An AI assistant.** Built and tested with Claude Code.
- **The GitHub CLI** (`gh`), only when working as a team (for pull requests).

## What to type

| Type | What happens |
|---|---|
| `/setup` | Checks this computer, gets the latest work, and at the first run sets up the project. Run it again any time something seems wrong. |
| `/setup check` | Only checks that everything works, and changes nothing. |
| `/share-work` | Saves your work, and shares it when the project is on GitHub. |
| `/undo` | Takes back a change safely. |
| `/lesson` | Remembers a lesson or an idea for next time. |
| `/tidy` | Proposes a clean-up; nothing changes without your yes. |
| "add a feature called budget" | Creates a new topic folder with its own context. |
| `/connect jira` | Connects your computer to an outside service, one step at a time. `/connect` alone shows what is connected. |
| "add a connector for Jira" | Creates the page of an outside service: how to connect, who gives the access, what data may pass. |

Plain requests work too: "save my work on the budget", "undo my last change".

## The folders

```
README.md            this page
AGENTS.md            the rulebook the assistant follows
SOUL.md              how the assistant speaks to you
LICENSE              the licence of the template
.claude/             settings, memory, the alone/team switch, the commands
.githooks/           the guard that runs before every save
.github/             the same guard, run by GitHub at every push; the reviewer list (team mode)
features/<name>/     your work, one folder per topic
connectors/          the outside services the project uses, one page per service
.mcp.json            the wiring of the connectors for Claude Code, once one is on
```

All work goes in a folder under `features/`. Nothing new goes at the top level.

An outside service (a ticket tracker, a website) gets a page under `connectors/`. Each person
signs in as themselves and no password or key enters the project:
[connectors/README.md](connectors/README.md) says how.

The rulebook is named `AGENTS.md`, the name most AI assistants read, so the project is not tied to
one of them. Do not add a `CLAUDE.md`: Claude Code would then stop reading `AGENTS.md`.
If the assistant seems to ignore the rulebook, type `/setup check`: it checks that `AGENTS.md`
is loaded and looks for the cause when it is not.

## With another assistant
Only Claude Code has been tested. The core does not depend on it:

| Part | Works with |
|---|---|
| The rulebook (`AGENTS.md`), the voice (`SOUL.md`), the memory files, the feature folders and the connector pages | Any assistant that reads `AGENTS.md`: they are plain text. |
| The guard (`.githooks/`) | No assistant needed: it only needs git. Claude Code switches it on by itself at the start of a session. |
| The guard on GitHub (`.github/workflows/`) | No assistant needed: GitHub runs it at every push, also from a computer where the guard is off. It reports after the push, so a secret it finds must be withdrawn. |
| The six commands (`.claude/skills/`) | Written in the open [Agent Skills](https://agentskills.io) format, but kept where Claude Code looks for them. Another assistant may need to be pointed at that folder. |
| The wiring of a connector (`.mcp.json`) | Claude Code reads this file. Another assistant has its own: ask it to wire the server the connector describes. |
| Permissions, the block on opening secret files and the automatic-memory switch (`.claude/settings.json`) | Claude Code only. |

If your assistant does not run `/setup`, switch the guard on once by hand:
`git config core.hooksPath .githooks`.

## How memory works
- Lessons that apply everywhere live in `.claude/lessons-learned.md`.
- Lessons for one topic or one outside tool live in that feature's `AGENTS.md` or that connector's page.
- Ideas not built yet live in `.claude/enhancements.md`.
- The assistant proposes; you keep what you want with `/lesson`. Details: [AGENTS.md](AGENTS.md) § Memory.

## Alone or as a team
Alone, every save goes straight to the main version. As a team, changes to the rulebook, the
settings and the connectors go through a pull request that a reviewer approves first.

```mermaid
flowchart TD
    A["You ask to save your work"] --> B{"Secret in the files?"}
    B -- yes --> X["Nothing is saved until the secret is removed"]
    B -- no --> M{"Alone or as a team?"}
    M -- alone --> D["Saved to the main version"]
    M -- team --> C{"Is a changed file on the protected list?"}
    C -- no --> D
    C -- yes --> E["Sent as a pull request"]
    E --> F["The reviewer approves"]
    F --> D
```

To switch: type `/setup` and answer the question, or do it by hand: remove the `#` in front of the
paths in `.claude/protected-paths` and name the reviewer in `.github/CODEOWNERS` (`* @their-github-name`).

### What is prevented and what is detected

| Risk | On your computer | On GitHub, on any plan | On GitHub, as an organisation's choice |
|---|---|---|---|
| A secret or a key file in a save | **Prevented:** the guard refuses the save. | **Detected:** the guard runs at every push and reports it. | **Prevented:** GitHub's own secret check, free on public repositories and a paid option on private ones. `/setup` offers to switch it on. |
| A protected file changed without a review (team mode) | **Prevented:** the guard refuses it on the main version. | **Detected:** the run fails and opens an issue for the reviewer. | **Prevented:** a ruleset that requires a pull request. |

Detected means after the fact. On a private repository without the paid option, a secret pushed
from a computer where the guard is off reaches GitHub before anyone is told: it must then be
withdrawn at the tool it belongs to. `/setup` says in one line which level a project has.

A ruleset on `main` that requires a pull request covers every change, whatever the file: with it,
GitHub refuses every straight save. An organisation that wants it also lists everything in
`.claude/protected-paths`, so that every save takes the pull request route.

## Make it yours
- `AGENTS.md` § What this is: the project, its purpose, the owner, who else works in it.
- `AGENTS.md` § Rules of this project: what applies to all the work (a brand voice, a rule on data).
- `SOUL.md`: how the assistant should speak to you.

Everything else can stay as it is.

## Licence
MIT, see [LICENSE](LICENSE). It covers the template's own files; what you write in your project
stays yours. If you publish a project made from the template, keep the file.

<p align="center">
  <a href="https://heimvin.me"><img src=".github/signature.svg" width="48" alt="Yellow fingerprint, the mark of heimvin.me"></a><br>
  Template by <a href="https://heimvin.me">Vincent Heimann</a>
</p>
