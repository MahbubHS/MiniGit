# Architecture

MiniGit is organized as a small C application with a command-line entry point,
component implementations, and public interfaces:

- `src/main.c` owns argument parsing and the executable entry point.
- `src/*.c` contains component implementations.
- `include/*.h` contains component interfaces.
- `tests/` contains automated checks and the test plan.
- `data/` is reserved for project-managed persistent data.

The repository component will own a project-local user profile with required
name, username, and email fields. Repository initialization must validate that
all three fields have been configured locally; it must not silently fall back
to global Git configuration. The commit component will store a snapshot of
those fields as the committer identity on each commit. Profile command syntax
and serialization format remain design decisions for implementation.

Component interfaces are intentionally opaque at this stage. As features are
implemented, modules should expose only the operations needed by their callers
and report failures explicitly. Persistent data formats and command syntax
remain undecided until their respective features are developed.
