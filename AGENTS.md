---
title: Repository Maintenance Instructions
description: Canonical rules for maintaining this knowledge base.
type: agent-instructions
status: maintained
last_reviewed: 2026-08-14
related:
  - README.md
  - index.md
  - CLAUDE.md
---

# Repository Maintenance Instructions

These rules apply to every file in this repository. They are the canonical
maintenance instructions for humans and AI agents.

## Purpose

Maintain a concise, source-backed reference about best practices for using Claude
for knowledge work. Favor durable operating principles over product promotion or
exhaustive feature catalogs.

## Markdown contract

- Keep every Markdown file below 1,000 lines. Split a file before it reaches the
  limit.
- Begin every Markdown file with valid YAML front matter containing `title`,
  `description`, `type`, `status`, `last_reviewed`, and `related`.
- Set `related` to a YAML list of zero to five existing Markdown paths. Use
  repository-relative paths and update reciprocal links when they help readers.
- Treat each numbered knowledge file as a chapter about one coherent topic.
- Use descriptive filenames. Preserve numeric prefixes for the intended reading
  order.
- Link related chapters in the prose where a reader needs prerequisite or
  follow-up material; front matter alone is not a substitute for useful
  navigation.

## Index contract

- List every Markdown file in `index.md`, including `index.md`, `README.md`,
  `AGENTS.md`, and `CLAUDE.md`.
- Give each entry one relative link and one short description.
- Do not add introductory prose, tables, or maintenance notes to the index; it is
  a file list only, apart from required front matter.
- Keep a flat list while the repository has at most 25 Markdown files.
- When the count exceeds 25, group entries into descriptive sections with no more
  than 25 file entries per section.

## Source and writing standards

- Prefer current, primary Anthropic documentation for claims about Claude.
- Link sources at the end of the chapter that relies on them. Record the date the
  sources were reviewed.
- Distinguish documented product behavior from this repository's recommended
  workflow. Do not present an inference or house rule as an Anthropic claim.
- Avoid unsupported superlatives, benchmark claims, and promises of accuracy.
- State relevant limitations. For high-stakes decisions, require qualified human
  review rather than treating model output or a citation as proof.
- Use clear language, short sections, concrete examples, and reusable templates.
- Never add credentials, personal data, confidential source material, or other
  secrets to examples or repository history.

## Change workflow

1. Read the target chapter, its related files, and its current primary sources.
2. Make the smallest change that keeps the chapter internally coherent.
3. Update links, front matter, and `index.md` if files are added, removed, or
   renamed.
4. Set `last_reviewed` only when the chapter's cited claims have actually been
   checked against current sources.
5. Check all Markdown files before finishing:

   ```sh
   find . -path ./.git -prune -o -name '*.md' -print | sort
   find . -path ./.git -prune -o -name '*.md' -print0 | xargs -0 wc -l
   scripts/check-markdown-index.sh
   ```

6. Confirm that links resolve, front matter parses, every Markdown file is indexed,
   and no `related` list contains more than five items.

## Files that require coordinated updates

- Adding or removing a chapter requires an `index.md` update and usually a
  `README.md` reading-order update.
- Whenever `AGENTS.md` or `CLAUDE.md` is updated, update the other file in the
  same change so their instructions remain synchronized.
- Changing a repository rule requires reviewing both `AGENTS.md` and
  `CLAUDE.md`. Keep shared rules here rather than duplicating them.
- Changing a chapter's scope requires reviewing its `related` metadata and inline
  cross-links.
