# Test Plan

## Current scaffold

Run `make test` to build MiniGit and verify:

- `--help` prints usage information and succeeds.
- `--version` prints the version and succeeds.
- An unsupported argument prints usage information and exits unsuccessfully.

## Planned components

As implementation progresses, add focused unit and integration tests for:

- Project-local profile configuration for name, username, and email.
- Initialization failure when any profile field is missing, and success when
  all required fields are configured locally.
- Commit metadata capturing the configured committer identity, unaffected by
  later profile changes.
- Repository initialization and invalid repository paths.
- File tracking and staging behavior.
- Commit creation, history, and graph relationships.
- Branch creation and switching.
- Persistence across process restarts and malformed stored data.
- Search and sorting behavior, including empty inputs and boundary cases.
