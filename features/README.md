# features/: one folder per topic

A feature is a folder that holds one topic of the project: its content (the files the work
produces or uses) and its context (`AGENTS.md`: the scope, the rules that apply only here, and its
lessons). It is self-contained: the context loads only when a file of the feature is read, and the
folder can leave without breaking the rest.

## Add a feature
Just say "add a feature called budget". Or by hand:
1. Copy `_template/` to `features/<name>/` (lowercase, a short word or two joined by `-`).
2. Fill the scope in its `AGENTS.md`, and the rules when there are some.
3. Add a row to the table below.

## Switch off or archive a feature
Move the folder to `features/_archive/<name>/` and move its row to "Archived". Its context then
loads no more, and its files stay in the history. To bring it back, move it back.

## Features of this project

| Feature | What it holds | Since |
|---|---|---|

## Archived
