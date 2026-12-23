# repos/: one folder per code repository

A project that has code keeps each of its repositories here, as `repos/<name>/`. Each one is a git
repository of its own, with its own remote, its own history and its own rules. The project leaves
them out of its saves: of this folder, only this page is saved.

A project without code leaves this folder as it is.

## Add a repository
Just say "add the repository <its address>". Or by hand: `git clone <its address> repos/<name>`.

The clones are not saved with the project, so each person clones them once per computer. A project
with several names them in `PROJECT.md`, so that a colleague knows which ones to get.

## Work in one
The rules are in `AGENTS.md` § Code repositories. In short: a git command for a repository names
it (`git -C repos/<name> ...`), its own rulebook says how to work and how to save there, and
`/share-work` and `/tidy` never look into this folder.

## Remove a repository
Check first that its work is on its remote: what was never pushed is lost with the folder. Then
delete `repos/<name>/`, with the person's yes. Nothing of it is in the project's history.
