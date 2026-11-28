# Test Plan

## Test rules

- Unit tests cover public data-structure and algorithm behavior.
- Unit tests are C executables with no third-party test framework; `make test`
  must build and run them together with CLI integration tests. The current
  scaffold target runs only CLI smoke tests.
- CLI integration tests run in a fresh temporary working directory, never
  relying on global Git configuration or touching files outside that directory.
- Tests check output streams and exit statuses as well as resulting repository
  state.
- Every implemented milestone must pass its focused tests before dependent
  work begins.

## Current scaffold

Run `make test` to build MiniGit and verify:

- `--help` prints usage information and succeeds.
- `--version` prints the version and succeeds.
- An unsupported argument prints usage information and exits unsuccessfully.

## Unit tests by module

### Staging dynamic array

- Empty state, first insertion, growth past initial capacity, removal, and
  duplicate paths.
- Linear lookup finds an existing path and reports an absent path.
- Allocation failures return an explicit error and do not corrupt prior items.

### Stack and queue

- Push/enqueue and pop/dequeue preserve LIFO/FIFO order.
- Empty operations are reported safely.
- Multiple growth operations preserve ordering.

### Commit graph, search, and sorting

- DFS and BFS produce their specified traversal orders for empty, single-node,
  linear, and branched graphs.
- Current-branch history uses DFS; all-branch history uses BFS, removes
  duplicates, and displays the result in descending numeric commit-ID order.
- Invalid parent references are rejected; malformed cyclic data is detected
  rather than traversed indefinitely.
- Linear search covers present and absent values.
- Merge sort covers empty and single-item inputs, duplicates, reverse order,
  and already sorted inputs; output ordering is stable for equal keys.
- Tests verify expected complexity at the algorithm design level; do not use
  timing-based assertions.

## CLI and integration tests

### Profile and initialization

- Initialization fails if name, username, or email is absent or empty.
- Valid profile setup is saved locally and initialization succeeds.
- Profile values are not read from global Git configuration.
- Reinitialization fails without overwriting existing state.

### Files, staging, and commits

- Adding a regular file and staging a removal are reflected in status and the
  next commit.
- Staged file bytes do not change when the working file is edited afterward;
  unstage removes the staged operation but leaves working files untouched.
- Status distinguishes staged operations, unstaged tracked changes, and
  untracked files.
- Reject paths outside the working tree, `.minigit/` paths, unsupported
  non-regular files, and paths containing newlines.
- A commit without staged changes or without a non-empty message fails.
- Commit metadata contains the profile as it existed at commit time; changing
  the profile does not alter earlier commits.
- New commits link to the current branch's previous commit and receive unique,
  increasing IDs.

### History and branches

- `log` follows the current branch; `log --all` includes commits reachable
  from all branches.
- Branch listing, creation at the current commit, and checkout persist across
  program runs.
- Branch creation before the first commit and invalid branch names fail.
- Checkout refuses staged or unstaged tracked changes and refuses to
  overwrite an untracked destination path.
- Stack/queue traversal results are verified through graph-level tests.

### Persistence and errors

- Profile, staged operations, commits, snapshots, and branch references
  survive process restarts.
- Unknown format versions, malformed records, duplicate required fields, and
  truncated files fail explicitly.
- A failed write leaves the last valid repository state intact.
- Startup rolls back an interrupted commit or checkout using the recovery
  journal, preserves staged changes, and restores the last valid state.
- Existing state is never silently reset after a read or write failure.

## MVP acceptance gate

The MVP is accepted when every documented command has integration coverage
for success and representative failure cases, all unit and CLI tests pass,
the data structures and algorithms have real feature callers, and tests
confirm persistence across separate process runs.
