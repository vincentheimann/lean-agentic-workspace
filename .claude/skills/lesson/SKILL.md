---
name: lesson
description: File a lesson learned or an idea not built yet into the project's memory (lessons that apply everywhere, a feature's lessons, or the enhancements list)
argument-hint: <the lesson or idea, e.g. "the owner prefers short summaries at the top">
---

File this into the project's memory: **$ARGUMENTS**

Decide where it belongs (`CLAUDE.md` § Memory):
- **A lesson about one feature** goes into the `## Lessons` section of `features/<name>/CLAUDE.md`.
  It then loads only when a file of that feature is read.
- **A lesson that applies everywhere** goes into `.claude/lessons-learned.md`, section `## Lessons`.
- **An idea not built yet** goes into `.claude/enhancements.md`, section `## Candidates`, as
  `- [ ] <the idea>: <why it helps> · proposed [YYYY-MM-DD]`.

Then:
1. Write it as **one short, dated bullet** (`[YYYY-MM-DD]`, today's date from `date`): the rule
   first, then the story in a few words if it helps. Point to the file that holds the facts rather
   than repeating them. If the feature has no `CLAUDE.md` yet, copy `features/_template/CLAUDE.md`.
2. If it is in fact a lasting rule, propose it for `CLAUDE.md` or the feature's `CLAUDE.md` instead,
   with who decided and the date, and remove any lesson it makes redundant.
3. Show the exact bullet and the file it went into, so the person can confirm.

With no argument: scan this conversation for a lesson or an idea worth keeping and propose it
before writing anything.
