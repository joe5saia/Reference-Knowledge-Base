#!/usr/bin/env bash

set -euo pipefail

repo_root="$(git rev-parse --show-toplevel)"
index_file="$repo_root/index.md"
missing=0

while IFS= read -r -d '' markdown_file; do
  relative_path="${markdown_file#"$repo_root/"}"

  if ! grep -Fq "]($relative_path)" "$index_file"; then
    echo "Missing from index.md: $relative_path" >&2
    missing=1
  fi
done < <(
  find "$repo_root" \
    -path "$repo_root/.git" -prune -o \
    -type f -name '*.md' \
    ! -name 'AGENTS.md' \
    ! -name 'CLAUDE.md' \
    ! -name 'README.md' \
    -print0
)

if ((missing)); then
  exit 1
fi

echo "All Markdown files are listed in index.md."
