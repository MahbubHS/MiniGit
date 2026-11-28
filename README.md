
# MiniGit

**A Lightweight, Git-Inspired Version Control System Built with C**

MiniGit is a command-line version control system designed to demonstrate and implement the fundamental concepts of modern version control software. Inspired by Git, the project aims to provide a simplified environment for managing files, tracking changes, maintaining revision history, and organizing parallel development through branches.

Built with the C programming language, MiniGit focuses on modular architecture, efficient data management, and a clear separation of responsibilities across its core components.

---

## Overview

Software development involves continuous changes to source files, configuration, and project resources. Managing these changes effectively requires a reliable way to track revisions, preserve previous states, and organize different development paths.

MiniGit aims to address these needs through a lightweight version control solution with its own repository structure and command-line interface.

The project is being developed with an emphasis on:

- Reliable file and repository management.
- Structured change tracking.
- Commit-based revision history.
- Branch-based development workflows.
- Modular and maintainable C implementation.
- Persistent storage of repository information.

---

## Core Capabilities

The first release is a local, single-user learning tool. It will track regular
files in one working directory; remote repositories, merge conflict handling,
hooks, permissions, symlinks, and concurrent writers are out of scope.

The planned system is organized around these features and data structures:

| Component | Responsibility |
|---|---|
| Repository and profile | Initialize a project-local `.minigit/` directory; require name, username, and email before initialization. |
| File tracking and staging | Stage regular files and removals; keep staged paths in a dynamically resized array. |
| Commits and history | Save complete snapshots, parent links, timestamps, and a copy of the committer profile. |
| Branches | Store named references to commits; support creating and switching branches without merging. |
| Commit graph | Store directed commit-to-parent links in adjacency lists; use stack-based DFS for current-branch history and queue-based BFS from branch tips for all-branch history. |
| Search and sorting | Use linear search for staged paths and commit IDs; merge-sort displayed history into descending commit-ID order. |
| Persistence | Preserve configuration, staging, snapshots, commit metadata, and branch references across runs. |

The data structures are part of the feature design, not standalone exercises:
the staging array supports staged-file operations, the graph represents
commit ancestry, and stack/queue operations drive graph traversals. Search and
sorting operate on real repository data.

---

## Development Progress

**Status: Initial scaffold**

The project currently builds a command-line executable that supports `--help`
and `--version`. The source and header files for the planned components are
present as starting points; repository initialization, staging, commits,
branches, and persistence are not implemented yet.

### MVP completion criteria

The first usable release is complete when a user can set a project-local
profile, initialize a repository, stage and unstage files, create commits,
inspect history, create and switch branches, and continue after restarting
MiniGit. The relevant unit and CLI integration tests must pass, including
invalid-input and malformed-storage cases. Features not listed above are not
required for the MVP.

---

## Technology Stack

| Technology | Purpose |
|---|---|
| C | Core application development |
| GCC / Clang | Compilation |
| GNU Make | Build automation |
| Git & GitHub | Source code management and collaboration |

---

## Project Structure

The project follows a modular directory structure to keep implementation, interfaces, documentation, and testing resources organized.

```text
MiniGit/
│
├── src/
│   ├── main.c
│   ├── repository.c
│   ├── file.c
│   ├── staging.c
│   ├── commit.c
│   ├── branch.c
│   ├── stack.c
│   ├── queue.c
│   ├── graph.c
│   ├── search.c
│   ├── sorting.c
│   └── persistence.c
│
├── include/
│   ├── repository.h
│   ├── file.h
│   ├── staging.h
│   ├── commit.h
│   ├── branch.h
│   ├── stack.h
│   ├── queue.h
│   ├── graph.h
│   ├── search.h
│   ├── sorting.h
│   └── persistence.h
│
├── tests/
│   ├── TEST_PLAN.md
│   └── test_cli.sh
│
├── docs/
│   ├── PROJECT_DOCUMENTATION.md
│   └── ARCHITECTURE.md
│
├── data/
│   └── .gitkeep
│
├── README.md
├── LICENSE
├── .gitignore
└── Makefile
```

---

## Requirements

To build and work with MiniGit, the development environment is expected to provide:

- GCC or Clang C compiler.
- GNU Make.
- A terminal or command-line interface.
- Git for repository management.

Platform-specific requirements will be documented as the implementation progresses.

---

## Build and Execution

MiniGit is intended to use a Makefile-based build system.

The initial scaffold can be built and tested with GNU Make:

### 1. Clone the repository

```bash
git clone https://github.com/MahbubHS/MiniGit.git
cd MiniGit
```

<!-- ### 2. Switch to the development branch

```bash
git checkout dev
``` -->

### 3. Build the application

```bash
make
```

### 4. Run MiniGit

```bash
./minigit --help
```

`./minigit --version` prints the current version. Other commands are not
implemented yet.

---

## Intended Usage Workflow

The planned command syntax and workflow are:

```text
minigit profile set <name> <username> <email>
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

`profile set` writes `.minigit/config` and may create the control directory
before repository initialization. `init` validates that all profile fields
exist, then creates the initial repository state; it fails rather than
overwriting an existing repository. It creates an empty `main` branch; the
first commit has no parent. Paths are relative to the repository root.
Only regular files are supported in the MVP; paths inside `.minigit/`, paths
outside the working tree, and paths containing newlines are rejected.

`add <path>` stages the file contents as they exist when the command runs;
if the path does not exist, the command fails and suggests `--remove`.
`add --remove <path>` stages deletion of a tracked path. `unstage <path>`
removes the selected operation from the index without changing the working
file. `status` reports staged operations, unstaged tracked changes, and
untracked files. A commit requires staged changes and a non-empty message.
`log` follows the current branch by default and includes all reachable
commits with `--all`. `branch` with no name lists branches; with a name it
creates a branch at the current commit and requires at least one commit.
Branch names must start with a letter or digit and may then contain letters,
digits, `.`, `_`, and `-`. `checkout` switches to an existing branch only
when there are no staged or unstaged tracked changes; it also refuses to
overwrite an untracked path. Merge, reset, and conflict resolution are out
of scope for the first release.

Successful commands exit 0, operational failures exit 1, and invalid command
syntax exits 2. Errors go to stderr; command results go to stdout. Global
`--help` and `--version` remain available.

The profile is project-local and is never read from machine-wide Git settings.
Every commit stores a copy of the current name, username, and email so future
profile edits do not change existing commit metadata.

### Storage design

Repository state lives under `.minigit/`: `config` stores the profile,
`index/manifest` stores staged paths and operations, and `index/content/`
stores staged file bytes. `commits/<id>/metadata` and
`commits/<id>/snapshot/` store commit metadata and complete file snapshots.
`refs/heads/` stores branch-to-commit references; `HEAD` stores the current
branch. An empty branch reference represents the initial, unborn `main`
branch. Commit identifiers are monotonically increasing numeric IDs allocated
and persisted by the repository. Full snapshots are chosen for the MVP to
keep checkout and recovery understandable; space-efficient deltas are out
of scope.

The index manifest and commit metadata use a versioned, line-oriented
`key=value` format; the first `=` separates key and value. Backslash, line
feed, and carriage return in values are escaped as `\\`, `\n`, and `\r`.
Staged file bytes and snapshot contents are stored as raw bytes in separate
files, not encoded into the manifest. Readers must reject unsupported
versions, malformed records, duplicate required fields, and truncated data
with a clear error; they must not silently reset or overwrite repository
state. Single-file updates are written to a temporary file in the same
directory and renamed into place only after a successful write. Commit
creation and branch checkout must use a recovery journal containing enough
pre-operation state to roll back an interrupted update at the next run;
staged changes must remain available after rollback. Repository operations
are single-writer; simultaneous MiniGit processes are unsupported in the MVP.

### Data structures and algorithm requirements

- The staging area uses a dynamically resized array. Path lookup and duplicate
  detection use linear search: O(n) per lookup, O(n) space.
- The commit graph uses adjacency lists, with O(V + E) storage for V commits
  and E parent links. Iterative DFS through the stack module powers `log`;
  BFS through the queue module powers `log --all`. `log --all` removes
  duplicates reached from multiple branches and uses merge sort to produce
  descending numeric ID order.
- Stack storage is a dynamically resized array; queue storage is a circular
  dynamically resized array. Push/pop and enqueue/dequeue are O(1) amortized,
  with O(n) storage.
- Linear search is used for unsorted staged paths and commit IDs. Merge sort
  orders displayed commits in O(n log n) time and O(n) auxiliary space.
- Each data structure and algorithm must have focused tests and be exercised
  by at least one repository-level behavior. The implementation and tests must
  document expected complexity; modules that have no real caller are not MVP
  deliverables.

---

## Architecture and Development Principles

MiniGit is developed as a modular C application. `main.c` parses commands and
routes them to repository operations; data-structure modules expose reusable,
tested interfaces; persistence code is responsible for reading and writing
versioned repository records.

The development approach emphasizes:

- **Modularity:** Keep related functionality separated into dedicated modules.
- **Maintainability:** Use consistent interfaces and organized source files.
- **Reliability:** Validate operations and handle errors appropriately.
- **Efficiency:** Choose suitable data structures and algorithms.
- **Persistence:** Preserve repository information between application sessions.
- **Testability:** Verify individual components and integrated workflows.
- **Explicit scope:** Reject unsupported inputs and report errors rather than
  silently accepting incomplete or corrupted state.

---

## Testing and Quality Assurance

Testing will be performed throughout development. Each milestone must pass
its focused unit tests before the next dependent feature is started.
`make test` will run the C unit-test executables and the CLI integration
tests; no external test framework is required.

The test suite must cover:

- Dynamic-array growth, removal, empty state, and duplicate paths.
- Stack and queue ordering, empty operations, and allocation failures.
- Graph traversal order, empty graphs, invalid parent references, and cycles
  in malformed data.
- Search results for present/absent values and merge-sort order for empty,
  single-item, duplicate-key, and already sorted inputs.
- Profile validation, repository initialization, staging, deletion, commit
  metadata snapshots, history, and branch switching.
- Persistence across separate process runs, truncated/unknown-version data,
  failed writes, and preservation of existing data after a failed operation.
- CLI output streams and exit statuses for valid commands and invalid usage.

Integration tests use a fresh temporary working directory and remove it after
the test. No test may depend on the developer's global Git configuration or
modify files outside its temporary directory.

## Development Milestones

1. **CLI and test foundation:** command parser, usage text, error conventions,
   C unit-test harness, Makefile test targets, temporary-directory
   integration-test helpers.
2. **Profile and repository initialization:** profile validation, local config,
   `.minigit/` creation, versioned metadata reader/writer.
3. **Files and staging:** path validation, status, add/remove, dynamic array,
   persistent index.
4. **Commits and history:** full snapshots, increasing IDs, copied committer
   identity, adjacency-list graph, stack/queue traversals, `log`.
5. **Branches:** list/create/checkout, working-tree safety check, persistent
   branch references.
6. **Quality and release:** complete edge-case tests, sanitizer run, user
   documentation updated to match verified commands.

Each milestone is done only when its behavior is implemented, its focused
tests pass, its documented error cases are checked, and user-facing
documentation matches the actual command behavior. Until then, it remains
planned rather than complete.

Only verified test results will be reported as completed.

---

## Development Branch Strategy

The repository follows a development-oriented branch strategy:

| Branch | Purpose |
|---|---|
| `main` | Stable project overview and release-ready versions. |
| `dev` | Active development and feature integration. |

New features and improvements are intended to be developed on `dev` before being considered for integration into `main`.

---

## Contributing

Contributions and improvements are welcome.

To maintain consistency across the codebase:

1. Follow the existing modular project structure.
2. Keep functions focused on specific responsibilities.
3. Maintain consistent naming and coding conventions.
4. Test changes before submitting them.
5. Update relevant documentation when functionality changes.
6. Avoid introducing unrelated changes into a contribution.

---

## License

This project is distributed under the MIT License. See [LICENSE](LICENSE).

---

## Project Information

**Project Name:** MiniGit  
**Language:** C  
**Category:** Mini Version Control System  
**Development Repository:** [MahbubHS/MiniGit](https://github.com/MahbubHS/MiniGit)  
**Primary Development Branch:** `dev`

---

*MiniGit — Understanding and implementing the foundations of version control, one commit at a time.*
