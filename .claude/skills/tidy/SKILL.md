---
name: tidy
description: A read-only housekeeping pass over the project; proposes one action per file that needs one, then applies only what the owner accepts. Use when the person asks to tidy, clean up or do housekeeping.
argument-hint: [optional folder to limit the pass, e.g. features/budget; empty = the whole project]
---

Housekeeping pass. Scope: **$ARGUMENTS** (empty = the whole project).

Run it here, in the main session: no agent, no report file. Read first; change nothing until the
owner has answered.

1. **List** the files: `git ls-files` (tracked) and `git ls-files --others --exclude-standard` (untracked).
2. **Flag** what needs a look. Skip what the template ships on purpose: `features/_template/`,
   `connectors/_template.md` (they hold `[FILL:` by design), the three folder `README.md` files, and
   anything under `features/_archive/` or `connectors/_archive/` (not expected to be complete).
   Never look into `repos/`: each folder there is a code repository with its own rules, which
   this pass neither lists nor changes.
   - scratch names: `_v2`, ` copy`, `(1)`, `.bak`, `-old`;
   - a file at the root or outside a feature that the folder map of `AGENTS.md` does not name;
   - identical copies (the same `git hash-object` value);
   - a feature folder without its `AGENTS.md`, a connector page with a `[FILL:` left in it;
   - a key file or a file of passwords (the names the guard refuses): propose to move it out of the project;
   - lessons that repeat each other, or that were already made a rule in `PROJECT.md` or an
     `AGENTS.md`;
   - an `AGENTS.md` above about 150 lines.
3. **Propose** one numbered list, one row per file, each with one action: keep, rename, move, archive
   (to `features/_archive/`), delete. When the purpose of a file is unclear, propose keep and say so.
4. **Ask** the owner to answer by number ("1 yes, 3 no, 4 move"). Read the accepted list back in words.
5. **Apply** only what was accepted: `git mv` for a rename, a move or an archive (then fix the links
   that pointed at the old path), `git rm` for a tracked delete. Nothing is deleted without a yes
   for that row; an untracked file is only listed, never deleted by this skill.
6. **Report** in three lines: what moved, what was removed, what stays open. Save only when the owner
   asks (`/share-work`, as `chore: housekeeping: <what>`).
