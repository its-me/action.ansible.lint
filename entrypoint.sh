#!/bin/sh
set -eu

# ansible-lint runs from the workspace root, so its configuration is picked
# up from there and file paths in GitHub annotations match the repository.
cd "$GITHUB_WORKSPACE"

# Split ARGS on whitespace only, without glob expansion.
set -f
# shellcheck disable=SC2086
exec ansible-lint $ARGS
