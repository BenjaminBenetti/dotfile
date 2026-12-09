#!/bin/bash

# Install settings.local.json custom overrides
SCRIPT_DIR="$(dirname "$0")"
TARGET_DIR="/workspaces/CloudDevEnvironment/.claude"
TARGET="$TARGET_DIR/settings.local.json"

# Seed only. Fleet shares this file across instances and installs it before
# dotfiles run, so an existing copy is the current one: overwriting it would
# publish these defaults to every instance and drop choices made since.
mkdir -p "$TARGET_DIR"
if [ ! -e "$TARGET" ] && [ ! -L "$TARGET" ]; then
  cp "$SCRIPT_DIR/settings.local.json" "$TARGET"
fi
