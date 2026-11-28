# MiniGit Project Documentation

## Purpose

MiniGit is a C command-line project for learning how version control systems
manage repository data, staged changes, commit history, and branches.

## Repository administration

- Repository administrator: `MahbubHS`

## Current implementation

The initial scaffold builds an executable with `--help` and `--version`
options. The source modules under `src/` and their public headers under
`include/` are reserved for future implementation; they do not yet provide
version-control operations.

## Planned project-local user profile

Each project will have a local profile containing a name, username, and email.
The profile must be saved in the project before MiniGit repository
initialization; `init` will fail if any required field is missing. Profile
values will be scoped to that project and will not be read from global Git
configuration.

When creating a commit, MiniGit will copy the configured name, username, and
email into the commit's committer metadata. This preserves who made each
commit even if the project's profile is changed later. The profile command
syntax and on-disk format are still to be designed.

## Build and test

Use a C11-compatible GCC or Clang compiler and GNU Make:

```sh
make
make test
make clean
```

The build produces `./minigit`. `make clean` removes the executable and
intermediate object files.

## Module responsibilities

- `repository`: repository lifecycle and metadata.
- `repository` / profile configuration: project-local identity and the
  initialization precondition.
- `file`: file entries and file-related operations.
- `staging`: selection of changes for a commit.
- `commit`: commit metadata and history operations.
- `commit`: records the name, username, and email of the committer.
- `branch`: branch references and branch operations.
- `stack` and `queue`: reusable last-in/first-out and first-in/first-out
  data structures.
- `graph`: relationships among commits.
- `search` and `sorting`: repository data lookup and ordering.
- `persistence`: durable storage and recovery of repository data.
