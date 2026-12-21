---
name: lesson
description: File a lesson learned or an idea not built yet into the project's memory (lessons that apply everywhere, a feature's lessons, or the enhancements list). Use when the person asks to remember something, keep a lesson, or note an idea for later.
argument-hint: <the lesson or idea, e.g. "the owner prefers short summaries at the top">
---

File this into the project's memory: **$ARGUMENTS**

Decide where it belongs (`AGENTS.md` § Memory):
- **A lesson about one feature** goes into the `## Lessons` section of `features/<name>/AGENTS.md`.
  It then loads only when a file of that feature is read. A lesson about one outside service goes
  the same way into its page, `connectors/<service>.md`.
- **A lesson that applies everywhere** goes into `.claude/lessons-learned.md`, section `## Lessons`.
- **An idea not built yet** goes into `.claude/enhancements.md`, section `## Candidates`, as
  `- [ ] <the idea>: <why it helps> · proposed [YYYY-MM-DD]`.

Then:
1. Write it as **one short, dated bullet** (`[YYYY-MM-DD]`, today's date from `date`): the rule
   first, then the story in a few words if it helps. Point to the file that holds the facts rather
   than repeating them. If the feature has no `AGENTS.md` yet, copy `features/_template/AGENTS.md`.
2. If it is in fact a lasting rule, propose it instead for `PROJECT.md` § Rules of this project, the
   feature's `AGENTS.md` or the connector's page, with who decided and the date, and remove any
   lesson it makes redundant. Never for the root `AGENTS.md`: it belongs to the template.
3. Show the exact bullet and the file it went into, so the person can confirm.

With no argument: scan this conversation for a lesson or an idea worth keeping and propose it
before writing anything.
