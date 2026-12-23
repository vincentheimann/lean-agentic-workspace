# Lean agentic workspace

A starting point for any project you run with an AI assistant, on your own or with a team.
It gives the assistant a short rulebook, a memory that stays tidy, one folder per topic and one page
per outside tool, and a few commands so that nobody has to learn git. A small guard stops secrets
and unreviewed changes before they are saved.

Built with Claude Code, the only assistant it has been used with. What was tested is listed in
[What is proven](#what-is-proven). The rulebook, the memory and the guard are plain files, so
another assistant can use them too: see [With another assistant](#with-another-assistant).

## What it is for
- **Vision:** any team, in any business, works with an AI assistant safely, without learning the
  tooling beneath.
- **Mission:** the smallest set of files that gives an assistant rules, a memory and guard rails,
  which a team shapes to its business in its own files and folders, never by changing the core.
- **Not its job:** the content of a business, and the controls that belong to an organisation.
- **Its limit:** it protects on whatever GitHub plan a team has, and says plainly what it prevents
  and what it only detects. Adding something means asking what can go.

## Start a new project
1. On GitHub, click **Use this template** (or simply copy this folder).
2. Clone the new repository to your computer.
3. Open the folder in Claude Code.
4. Type `/setup`. At the first run it asks what the project is for, whether you work alone or as a
   team, and how the assistant should sound, then fills in the rest.

Or open an empty folder with the assistant you already use, and give it this:
```
Start a new project in this folder from the template
https://github.com/vincentheimann/lean-agentic-workspace: copy its files here without its
.git folder, then follow .claude/skills/setup/SKILL.md.
```

## Add it to an existing project
1. Copy the template's files into the project's folder, without its `.git` folder and without
   replacing a file that is already there.
2. Where a file of yours has the same name, keep yours and bring over what is missing: your
   `README.md` stays, your `.gitignore` gets the template's lines, your `.claude/settings.json`
   gets the template's entries.
3. Move the rules of a `CLAUDE.md` into `PROJECT.md`, then remove it: with it, Claude Code would
   not read `AGENTS.md`.
4. Put the project's code repositories under `repos/`, and move any password or key out of the folder.
5. Open the folder in Claude Code and type `/setup`. It makes the folder a repository when it is
   not one yet, and says what is still missing.

Or open the project's folder with the assistant you already use, and give it this:
```
Add the template https://github.com/vincentheimann/lean-agentic-workspace to this project:
follow "Add it to an existing project" in its README.md, then .claude/skills/setup/SKILL.md.
Ask me before you replace, move or delete a file of mine.
```

## What you need
- **Git**
- **An AI assistant.** Built with Claude Code, the only one it has been used with.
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
PROJECT.md           what your project is, who works in it, its own rules
SOUL.md              how the assistant speaks to you
LICENSE              the licence of the template
.claude/             settings, memory, the alone/team switch, the commands
.githooks/           the guard that runs before every save
.github/             the same guard, run by GitHub at every push; the reviewer list (team mode)
features/<name>/     your work, one folder per topic
connectors/          the outside services the project uses, one page per service
repos/<name>/        your code repositories, when the project has some; each keeps its own history
.mcp.json            the wiring of the connectors for Claude Code, once one is on
```

All work goes in a folder under `features/`. Nothing is added at the top level beyond what the
folder map in [AGENTS.md](AGENTS.md) names.

A project that has code keeps each of its repositories under `repos/`. Each one keeps its own
history and its own rules, and the commands of this template leave it alone:
[AGENTS.md](AGENTS.md) § Code repositories says how the two live together.

An outside service (a ticket tracker, a website) gets a page under `connectors/`. Each person
signs in as themselves and no password or key enters the project:
[connectors/README.md](connectors/README.md) says how.

The rulebook is named `AGENTS.md`, the name most AI assistants read, so the project is not tied to
one of them. Do not add a `CLAUDE.md`: Claude Code would then stop reading `AGENTS.md`.
If the assistant seems to ignore the rulebook, type `/setup check`: it checks that `AGENTS.md`
is loaded and looks for the cause when it is not.

## With another assistant
Only Claude Code has been used, and only in part tested. The core does not depend on it:

| Part | Works with |
|---|---|
| The rulebook (`AGENTS.md`), the project (`PROJECT.md`), the voice (`SOUL.md`), the memory files, the feature folders and the connector pages | Any assistant that reads `AGENTS.md`: they are plain text. |
| The guard (`.githooks/`) | No assistant needed: it only needs git. Claude Code switches it on by itself at the start of a session. |
| The guard on GitHub (`.github/workflows/`) | No assistant needed: GitHub runs it at every push, also from a computer where the guard is off. It reports after the push, so a secret it finds must be withdrawn. |
| The six commands (`.claude/skills/`) | Written in the open [Agent Skills](https://agentskills.io) format, but kept where Claude Code looks for them. Another assistant may need to be pointed at that folder. |
| The wiring of a connector (`.mcp.json`) | Claude Code reads this file. Another assistant has its own: ask it to wire the server the connector describes. |
| Permissions, the block on opening secret files and the automatic-memory switch (`.claude/settings.json`) | Claude Code only. The block on opening secret files is best effort, not a wall. |

If your assistant does not run `/setup`, switch the guard on once by hand:
`git config core.hooksPath .githooks`.

## How memory works
- Lessons that apply everywhere live in `.claude/lessons-learned.md`.
- Lessons for one topic or one outside tool live in that feature's `AGENTS.md` or that connector's page.
- Ideas not built yet live in `.claude/enhancements.md`.
- The assistant proposes; you keep what you want with `/lesson`. Details: [AGENTS.md](AGENTS.md) § Memory.

## Alone or as a team
Alone, every save goes straight to the main version. As a team, whatever steers the assistant (the
rulebook, the project's rules, the voice, the settings, the memory, the commands, the connectors)
goes through a pull request that a reviewer approves first, while ordinary work in `features/` goes
straight in. The exact list is `.claude/protected-paths`.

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

## What is proven
![The guard's test on GitHub](https://github.com/vincentheimann/lean-agentic-workspace/actions/workflows/self-test.yml/badge.svg)

Every promise of this template is either enforced, tested, or marked here as not proven. The
dates are the day it was last checked. Claude Code is the only assistant that was used.

| Promise | How it is held | Proof | Last checked |
|---|---|---|---|
| A secret or a key file is refused at a save | Enforced on the computer, by the guard | The guard's self-test, which GitHub runs on Linux, macOS and Windows at every push to the template that changes the guard, its test or the settings (the badge above shows its last result). A test with real keys made with OpenSSL on Windows: 17 of 17 key and password files refused, including 9 real keys under neutral names, and 9 of 9 ordinary files let through (public certificates, a public key, office files, text). That test was run once, on 21 December 2026, and its files were not kept, so it cannot be rerun from the project; the self-test is what is rerun at each of those pushes. | 2026-12-21 |
| In team mode, a protected file does not reach the main version without a review | Enforced on the computer (the guard refuses it), detected on GitHub | The self-test covers the refusal on the main version and the pass on a branch. The pull request route of `/share-work` was not tested in this version. | 2026-12-21 |
| Every push is checked again on GitHub, on any plan | Detected, not prevented | The passing case was seen on GitHub, on real pushes. The failing case (the run fails and opens an issue for the reviewer) was rehearsed on a computer with a stand-in for GitHub's answers. It has not yet been seen on GitHub. | 2026-12-21 |
| With Claude Code, the assistant cannot open the usual secret files | Enforced by Claude Code settings. Claude Code's own documentation calls this best effort for shell commands, so it is not a wall. | A test file named like a secret was refused both through the file tool and through a shell command, on Windows. | 2026-12-21 |
| The saved history is never rewritten | Advice in the rulebook, plus Claude Code settings that refuse those commands | A forbidden command was refused during a working session. | 2026-12-21 |
| Saving without knowing git (`/share-work`) | Advice and a command of Claude Code | Used for the saves of 21 December 2026, straight to the main version, on Windows. | 2026-12-21 |
| With Claude Code, the guard is switched on by itself at the start of a session | Enforced by a Claude Code setting | Not tested yet: it first runs at the start of a new session. | not yet |
| A connector that signs in in the browser (the Jira example) | Advice, in the connector's page | The server's address answers and asks for a sign-in, and the same wiring works in another project of the author. Not tried from a copy of this template. | 2026-12-21 |
| The first run of `/setup` changes only the project's own files | A command of Claude Code | Rehearsed once in a throwaway copy, by an assistant playing a marketing team, without GitHub: it filled `PROJECT.md`, wrote one connector page and the wiring file, and repaired the guard's executable mark. No other core file changed. | 2026-12-21 |
| The template can be added to an existing project, with its code repositories under `repos/`, apart from the project's own history | Advice in this page and in the rulebook, plus one line in `.gitignore` that keeps the repositories out of a save | Done once by hand, in an existing project with two repositories, before these steps were written; reported by that project's assistant and not checked from here. The steps as written, and that `/share-work` and `/tidy` leave `repos/` alone, were not tested. | 2026-12-23 |
| `/undo`, `/lesson`, `/tidy`, `/connect` | A command of Claude Code | Not tested in this version. `/connect` has had no real connector page to walk through. | not yet |
| Another assistant than Claude Code, and the first hour of a non-technical person, from nothing to a first save | Advice | Not tested. | not yet |
| The assistant follows the rulebook (`AGENTS.md`) | Advice | Nothing forces an assistant to follow a text. The guard and the settings exist for what must not depend on it. | not applicable |

Read "enforced" as proven only where the proof column says so. A row that says "not tested" is a
promise made, not a promise kept.

## Make it yours
These files are yours:
- `PROJECT.md`: the project, its purpose, who works in it, and the rules for all the work (a brand
  voice, a rule on data). `/setup` fills it at the first run.
- `SOUL.md`: how the assistant should speak to you.
- `features/<name>/` and `connectors/<service>.md`: your work and your outside services.
- `repos/<name>/`: your code repositories, when the project has some.
- `.claude/lessons-learned.md` and `.claude/enhancements.md`: the memory, filled with `/lesson`.
- `.claude/protected-paths`, `.github/CODEOWNERS` and `.mcp.json`: the team switch, the reviewer
  and the wiring of the connectors.
- `.gitignore`: add the files of your own that git must leave out.

Leave everything else as it is: it belongs to the template, so a newer version can replace it
whole without touching your work. The folder map in `AGENTS.md` lists both sides.

## Licence
MIT, see [LICENSE](LICENSE). It covers the template's own files; what you write in your project
stays yours. If you publish a project made from the template, keep the file.

<p align="center">
  <a href="https://heimvin.me"><img src=".github/signature.svg" width="48" alt="Yellow fingerprint, the mark of heimvin.me"></a><br>
  Template by <a href="https://heimvin.me">Vincent Heimann</a>
</p>
