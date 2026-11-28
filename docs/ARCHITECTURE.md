# Architecture

MiniGit is a local, single-writer C application with a command-line entry
point, repository operations, data structures, and persistence:

- `src/main.c` parses commands and delegates to repository operations.
- `src/*.c` contains repository, persistence, and data-structure
  implementations; `include/*.h` contains their public interfaces.
- `tests/` contains unit and CLI integration tests.
- Runtime repository data belongs in each working tree's `.minigit/`
  directory. The checked-in `data/` directory is not a repository data store.

## Repository state

The profile command creates `.minigit/config` before initialization. `init`
requires non-empty name, username, and email fields and refuses to overwrite
an initialized repository. The profile is local to this working tree and
never falls back to global Git configuration.

An initialized repository contains:

- `config`: project-local profile.
- `index/manifest`: staged paths and operations; `index/content/` stores
  staged bytes separately as raw files.
- `commits/<id>/metadata` and `commits/<id>/snapshot/`: monotonically
  numbered commit records and complete file snapshots.
- `refs/heads/`: branch references; `HEAD` records the current branch.
- `journal`: pre-operation state for interrupted commit or checkout rollback.

Commit metadata includes the message, timestamp, parent commit ID, and copies
of the profile fields at commit time. The initial `main` branch has no commit;
the first commit has no parent. New branches can be created only after the
first commit. Complete snapshots preserve file contents as bytes and are
used for the MVP instead of deltas. Index and commit metadata use a
versioned, line-oriented `key=value` format, splitting at the first `=`.
Values escape backslash, line feed, and carriage return as `\\`, `\n`, and
`\r`. Invalid, truncated, or unsupported data must produce an explicit error
without silently resetting state.

Single-file updates use a temporary file in the same directory followed by
rename after a successful write. Commit and checkout are multi-file
operations: write enough pre-operation state to the journal to roll back all
changes, including working-tree changes; on startup, rollback interrupted
operations and preserve staged changes. Clear the journal only after the
operation succeeds.

Only regular files under the repository root are supported. `.minigit/`,
paths outside the working tree, and paths containing newlines are rejected.
The MVP does not support symlinks, remotes, merging, concurrent writers, or
conflict resolution.

## Data structures and responsibility

- The staging area is a dynamically resized array of paths, with linear
  duplicate detection and lookup.
- Commit ancestry is an adjacency-list graph. The stack module provides
  iterative depth-first traversal for current-branch `log`; the queue module
  provides breadth-first traversal from branch tips for `log --all`.
- The stack uses a dynamically resized array, and the queue uses a circular,
  dynamically resized array. Their operations are O(1) amortized with O(n)
  storage.
- Linear search handles unsorted staged paths and commit IDs. Merge sort
  orders the deduplicated `log --all` result by descending numeric ID.
- Every structure must have focused tests and a real feature caller. Document
  time and space complexity in its interface or module documentation.

For V commits and E parent links, the graph uses O(V + E) storage and each
full traversal takes O(V + E). Merge sort takes O(n log n) time and O(n)
auxiliary space. Staging lookup is O(n); the staging array uses O(n) space.

Modules expose only operations required by their callers and report failures
explicitly. Command syntax, storage layout, scope, and milestone order are
specified in the README and must be kept consistent with implemented behavior.
