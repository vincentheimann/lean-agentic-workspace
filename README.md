# Lean agentic workspace

A starting point for any project you run with an AI assistant, on your own or with a team.
It gives the assistant a short rulebook, a memory that stays tidy, one folder per topic, and a few
commands so that nobody has to learn git. A small guard stops secrets and unreviewed changes
before they are saved.

Built and tested with Claude Code. The rulebook, the memory and the guard are plain files, so
another assistant can use them too: see [With another assistant](#with-another-assistant).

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
| "add a connector for Jira" | Creates a folder for an outside tool: how to sign in, what data may pass, its rules. |

Plain requests work too: "save my work on the budget", "undo my last change".

## The folders

```
README.md            this page
AGENTS.md            the rulebook the assistant follows
SOUL.md              how the assistant speaks to you
LICENSE              the licence of the template
.claude/             settings, memory, the alone/team switch, the commands
.githooks/           the guard that runs before every save
features/<name>/     your work, one folder per topic
connectors/<name>/   the outside tools the project uses, one folder per tool
```

All work goes in a folder under `features/`. Nothing new goes at the top level.

An outside tool (a ticket tracker, a website) gets a folder under `connectors/`. Its password or
key never enters the project: [connectors/README.md](connectors/README.md) says where it goes.

The rulebook is named `AGENTS.md`, the name most AI assistants read, so the project is not tied to
one of them. Do not add a `CLAUDE.md`: Claude Code would then stop reading `AGENTS.md`.
If the assistant seems to ignore the rulebook, type `/setup check`: it checks that `AGENTS.md`
is loaded and looks for the cause when it is not.

## With another assistant
Only Claude Code has been tested. The core does not depend on it:

| Part | Works with |
|---|---|
| The rulebook (`AGENTS.md`), the voice (`SOUL.md`), the memory files, the feature and connector folders | Any assistant that reads `AGENTS.md`: they are plain text. |
| The guard (`.githooks/`) | No assistant needed: it only needs git. |
| The five commands (`.claude/skills/`) | Written in the open [Agent Skills](https://agentskills.io) format, but kept where Claude Code looks for them. Another assistant may need to be pointed at that folder. |
| Permissions and the automatic-memory switch (`.claude/settings.json`) | Claude Code only. |

If your assistant does not run `/setup`, switch the guard on once by hand:
`git config core.hooksPath .githooks`.

## How memory works
- Lessons that apply everywhere live in `.claude/lessons-learned.md`.
- Lessons for one topic live in that feature's `AGENTS.md`.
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

One step is yours, on GitHub: add a ruleset on `main` that requires a pull request and a review
from code owners. Without it the review is a habit, not a rule: the guard only runs on each
person's own computer. Switch on push protection too, so a secret that slips past the guard is
stopped at GitHub.

## Make it yours
- `AGENTS.md` § What this is: the project, its purpose, the owner, who else works in it.
- `SOUL.md`: how the assistant should speak to you.

Everything else can stay as it is.

## Licence
MIT, see [LICENSE](LICENSE). It covers the template's own files; what you write in your project
stays yours. If you publish a project made from the template, keep the file.

<p align="center">
  <a href="https://heimvin.me"><img src=".github/signature.svg" width="48" alt="Yellow fingerprint, the mark of heimvin.me"></a><br>
  Template by <a href="https://heimvin.me">Vincent Heimann</a>
</p>
