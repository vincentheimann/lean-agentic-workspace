# features/: one folder per topic

A feature is a folder that holds one topic of the project: its content (the files the work
produces or uses) and its context (`AGENTS.md`: the scope, the rules that apply only here, and its
lessons). It is self-contained: the context loads only when a file of the feature is read, and the
folder can leave without breaking the rest.

## Add a feature
Just say "add a feature called budget". Or by hand:
1. Copy `_template/` to `features/<name>/` (lowercase, a short word or two joined by `-`).
2. Fill the scope in its `AGENTS.md`, and the rules when there are some.

## Switch off or archive a feature
Move the folder to `features/_archive/<name>/`. Its context then loads no more, and its files stay
in the history. To bring it back, move it back. A feature is on when its folder is under
`features/`, and switched off when it is under `features/_archive/`: no list to keep.

## Example: shaping the template by adding folders
A marketing team adds `features/brand/` (its `AGENTS.md` holds the voice and the rules for visuals)
and `features/campaigns/`. It writes one line in `PROJECT.md` § Rules of this project: "every text
follows the brand feature". The line sits there because a feature's own `AGENTS.md` loads only when
a file of that feature is read, and this rule must hold in every folder. It adds a connector page
for the website. An accounting team does the same with a feature per closing period, and a rule in
`PROJECT.md` on which figures may leave the project. No core file changes.
