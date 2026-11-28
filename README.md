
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

The planned system is organized around the following functional areas:

| Component | Responsibility |
|---|---|
| Repository Management | Initialize and manage repositories, including each project's local user profile. |
| File Management | Handle files tracked by the repository. |
| Staging Area | Prepare selected changes for committing. |
| Commit Management | Record revisions, maintain project history, and capture the committer profile. |
| User Profile | Store the required name, username, and email locally for each project. |
| Branch Management | Create and manage independent development branches. |
| Stack | Support operations requiring last-in, first-out behavior. |
| Queue | Support operations requiring first-in, first-out behavior. |
| Commit Graph | Represent relationships between commits. |
| Searching | Locate relevant repository information. |
| Sorting | Organize repository data efficiently. |
| Persistence | Store and retrieve repository information. |

*Note: These describe the intended system capabilities. Features will be identified as implemented once their functionality has been completed and verified.*

---

## Development Progress

**Status: Initial scaffold**

The project currently builds a command-line executable that supports `--help`
and `--version`. The source and header files for the planned components are
present as starting points; repository initialization, staging, commits,
branches, and persistence are not implemented yet.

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

The planned MiniGit workflow follows the general principles of version control:

1. **Set profile** — Save the required name, username, and email in the
   project's local configuration.
2. **Initialize** — Create a MiniGit repository; initialization requires all
   profile fields.
3. **Modify** — Add, edit, or remove project files.
4. **Stage** — Select changes to include in the next revision.
5. **Commit** — Record a snapshot and the configured committer identity.
6. **Review** — Inspect previous commits and project history.
7. **Branch** — Create separate development paths when needed.
8. **Continue** — Make further changes and preserve new revisions.

This workflow is planned; command syntax and repository operations will be
added as their components are implemented. The profile is project-local, not
inherited from machine-wide Git settings.

---

## Architecture and Development Principles

MiniGit is being developed using a modular architecture in which each component has a clearly defined responsibility.

The development approach emphasizes:

- **Modularity:** Keep related functionality separated into dedicated modules.
- **Maintainability:** Use consistent interfaces and organized source files.
- **Reliability:** Validate operations and handle errors appropriately.
- **Efficiency:** Choose suitable data structures and algorithms.
- **Persistence:** Preserve repository information between application sessions.
- **Testability:** Verify individual components and integrated workflows.

---

## Testing and Quality Assurance

Testing will be performed throughout development to ensure that individual modules and the complete application behave as expected.

The planned testing approach includes:

- Unit testing of individual components.
- Integration testing of connected modules.
- Validation of file and repository operations.
- Commit and branch workflow testing.
- Error-handling and edge-case testing.
- Persistence and data-recovery verification.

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
**Category:** Command-Line Version Control System  
**Development Repository:** [MahbubHS/MiniGit](https://github.com/MahbubHS/MiniGit)  
**Primary Development Branch:** `dev`

---

*MiniGit — Understanding and implementing the foundations of version control, one commit at a time.*
