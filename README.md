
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
| Repository Management | Initialize and manage repositories. |
| File Management | Handle files tracked by the repository. |
| Staging Area | Prepare selected changes for committing. |
| Commit Management | Record revisions and maintain project history. |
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

The initial planning and project organization have established the foundation for implementation.

### Completed Foundation Work

- Defined the project's scope and overall objectives.
- Established a Git-inspired version control workflow.
- Identified the major functional modules.
- Designed a modular source-code organization.
- Separated implementation files and header interfaces.
- Established dedicated directories for documentation, testing, and repository data.
- Prepared the project structure for incremental development.

### Current Development Status

**Status: Foundation and implementation preparation**

The complete application is still under development. Individual components will be implemented, integrated, and tested progressively. This section will be updated as functionality becomes available.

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
│   └── TEST_PLAN.md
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

Once the application and corresponding build targets are implemented, the expected workflow will be:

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
./minigit
```

**Important:** The commands above describe the intended workflow. Build and execution commands may not work until the corresponding application components and Makefile targets have been implemented.

---

## Intended Usage Workflow

The planned MiniGit workflow follows the general principles of version control:

1. **Initialize** — Create a new MiniGit repository.
2. **Modify** — Add, edit, or remove project files.
3. **Stage** — Select changes to include in the next revision.
4. **Commit** — Record a snapshot of the selected changes.
5. **Review** — Inspect previous commits and project history.
6. **Branch** — Create separate development paths when needed.
7. **Continue** — Make further changes and preserve new revisions.

Exact command syntax and usage examples will be added after the command-line interface is implemented.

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

The project's licensing terms will be specified in the `LICENSE` file.

---

## Project Information

**Project Name:** MiniGit  
**Language:** C  
**Category:** Command-Line Version Control System  
**Development Repository:** [MahbubHS/MiniGit](https://github.com/MahbubHS/MiniGit)  
**Primary Development Branch:** `dev`

---

*MiniGit — Understanding and implementing the foundations of version control, one commit at a time.*
