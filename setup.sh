#!/bin/bash
# Stride Workflow Setup Script
# Run this in your project root to install the Stride workflow

set -e

PROJECT_DIR="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Setting up Stride workflow in: $PROJECT_DIR"

# Copy stride skills and agents
if [ -d "$PROJECT_DIR/stride" ]; then
  echo "Warning: stride/ directory already exists. Skipping copy."
else
  cp -r "$SCRIPT_DIR/stride" "$PROJECT_DIR/stride"
  echo "Copied stride/ skills and agents"
fi

# Create .stride.md from template if it doesn't exist
if [ -f "$PROJECT_DIR/.stride.md" ]; then
  echo "Warning: .stride.md already exists. Skipping."
else
  cp "$SCRIPT_DIR/.stride.md.template" "$PROJECT_DIR/.stride.md"
  echo "Created .stride.md — edit this with your project's build/test commands"
fi

# Create .stride_auth.md from template if it doesn't exist
if [ -f "$PROJECT_DIR/.stride_auth.md" ]; then
  echo "Warning: .stride_auth.md already exists. Skipping."
else
  cp "$SCRIPT_DIR/.stride_auth.md.template" "$PROJECT_DIR/.stride_auth.md"
  echo "Created .stride_auth.md — add your API token here"
fi

# Add .stride_auth.md to .gitignore if not already there
if [ -f "$PROJECT_DIR/.gitignore" ]; then
  if ! grep -q ".stride_auth.md" "$PROJECT_DIR/.gitignore"; then
    echo ".stride_auth.md" >> "$PROJECT_DIR/.gitignore"
    echo "Added .stride_auth.md to .gitignore"
  fi
else
  echo ".stride_auth.md" > "$PROJECT_DIR/.gitignore"
  echo "Created .gitignore with .stride_auth.md"
fi

echo ""
echo "Setup complete! Next steps:"
echo "  1. Edit .stride.md with your project's build/test/lint commands"
echo "  2. Edit .stride_auth.md with your Stride API token"
echo "  3. Add the Stride section to your CLAUDE.md (see CLAUDE.md.snippet)"
echo "  4. Commit the stride/ directory and .stride.md"
