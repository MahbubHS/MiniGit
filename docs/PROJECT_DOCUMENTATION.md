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

Each project has a local profile containing a non-empty name, username, and
email. The planned command is:

```text
minigit profile set <name> <username> <email>
```

It writes `.minigit/config` before repository initialization. `minigit init`
fails if any required field is missing and refuses to overwrite an existing
repository. Profile data is never inherited from machine-wide Git settings.
Each commit stores copies of the profile values as its committer identity, so
later profile changes do not rewrite existing commit metadata.

## MVP scope and commands

The local, single-writer MVP supports profile setup, repository
initialization, adding and removing regular files from staging, status,
commits, history, branch creation, and switching branches. Planned commands:

```text
minigit init
minigit add <path>...
minigit add --remove <path>...
minigit unstage <path>...
minigit status
minigit commit -m <message>
minigit log [--all]
minigit branch [<name>]
minigit checkout <branch>
```

Paths are relative to the repository root. The MVP rejects paths outside the
working tree, paths within `.minigit/`, and paths containing newlines.
Symlinks, remotes, merging, conflict resolution, reset, and simultaneous
writers are out of scope.

Initialization creates an empty `main` branch, and the first commit has no
parent. Creating another branch requires at least one commit. Checkout is
allowed only when there are no staged or unstaged tracked changes, and it
must not overwrite an untracked path. `add <path>` captures file contents
when it runs; a missing path is an error. `add --remove <path>` stages
deletion of a tracked path. `unstage <path>` removes an operation from the
index without changing the working file. `status` reports staged operations,
unstaged tracked changes, and untracked files.

Successful commands exit 0, operational failures exit 1, and invalid command
syntax exits 2. Errors are written to stderr; command results are written to
stdout.

## Persistent state

Each working tree stores MiniGit state under `.minigit/`: `config`,
`index/manifest`, `index/content/`, `commits/`, `refs/heads/`, `HEAD`, and a
recovery journal. The manifest stores paths and operations; staged file bytes
are separate raw files so later working-tree edits do not change what is
committed. Commits use increasing numeric IDs and store complete file
snapshots, a parent ID, message, timestamp, and copied committer identity.
Full snapshots are chosen for the MVP for simpler recovery and checkout;
storage optimization is deferred.

Index and commit metadata use a versioned, line-oriented `key=value` format,
splitting at the first `=`. Values escape backslash, line feed, and carriage
return as `\\`, `\n`, and `\r`. Readers reject unknown versions, malformed
or truncated records, and duplicate required fields with explicit errors.
Single-file updates use a same-directory temporary file and rename only after
a successful write. Commit and checkout record enough pre-operation state in
a journal to roll back an interrupted multi-file update; startup performs
that rollback before accepting another command and preserves staged changes.
A failed operation must preserve the last valid repository state.

Branch names must start with a letter or digit and may then contain letters,
digits, `.`, `_`, and `-`. `branch <name>` requires a current commit and
creates the branch at that commit. `log` follows the current branch;
`log --all` visits commits reachable from every branch, removes duplicates,
and displays them in descending numeric ID order.

## Data structures and algorithms

- Staged paths use a dynamically resized array with O(n) lookup and O(n)
  storage.
- Commit ancestry uses directed commit-to-parent links in an adjacency-list
  graph with O(V + E) storage. The stack module powers iterative DFS for
  current-branch `log`; the queue module powers BFS for `log --all`. The
  all-branch result deduplicates commits and is then sorted by descending ID.
- The stack uses a dynamically resized array; the queue uses a circular,
  dynamically resized array. Their push/pop and enqueue/dequeue operations
  are O(1) amortized with O(n) storage.
- Linear search handles unsorted staged paths and commit IDs. Merge sort
  orders history in O(n log n) time and O(n) auxiliary space.
- Each structure must be connected to an MVP feature, have unit tests for
  empty and boundary cases, and state its expected time and space complexity.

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
- `file`: safe path validation and regular-file operations.
- `staging`: staged additions and removals using a dynamic array.
- `commit`: snapshot creation, history operations, and copied committer
  identity (name, username, email).
- `branch`: branch references and branch operations.
- `stack` and `queue`: graph traversal worklists for DFS and BFS.
- `graph`: commit parent relationships and graph traversals.
- `search` and `sorting`: linear path/commit lookup and merge-sorted history.
- `persistence`: versioned storage, validation, atomic updates, and recovery
  errors.

Build and run unit tests using `make test`; it must run both module-level
tests and CLI integration tests. `make clean` removes generated binaries and
object files, not user repository data.
