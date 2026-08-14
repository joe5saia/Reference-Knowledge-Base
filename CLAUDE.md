---
title: Claude Code Instructions
description: Claude-specific entry point for maintaining this knowledge base.
type: agent-instructions
status: maintained
last_reviewed: 2026-08-14
related:
  - AGENTS.md
  - README.md
  - index.md
  - 02-structure-prompts.md
---

@AGENTS.md

<repository_context>
  <purpose>
    Maintain a concise, factual knowledge base about using Claude for knowledge
    work. The numbered Markdown files are chapters; README.md is the human entry
    point; index.md is the complete file inventory.
  </purpose>

  <source_priority>
    Use current primary Anthropic documentation for Claude product behavior and
    prompting guidance. Treat existing prose as a claim to verify when the task
    asks for a factual update. Preserve source links and review dates.
  </source_priority>
</repository_context>

<editing_workflow>
  <before_editing>
    Read the target file, every file in its front-matter related list, and the
    relevant primary sources. Check index.md when any Markdown path may change.
  </before_editing>

  <while_editing>
    Keep one coherent topic per knowledge chapter. Make the smallest complete
    change. Clearly separate documented Anthropic behavior from repository
    recommendations. Do not duplicate the rules imported from AGENTS.md. Whenever
    AGENTS.md or CLAUDE.md is updated, update the other file in the same change so
    their instructions remain synchronized.
  </while_editing>

  <before_finishing>
    Verify front matter, links, the complete index, related-file limits, source
    support, and the 1,000-line ceiling. Run `scripts/check-markdown-index.sh` to
    confirm Markdown files are indexed. Report any claim that could not be
    verified instead of guessing.
  </before_finishing>
</editing_workflow>

<response_style>
  Explain maintenance results directly and concisely. Name changed chapters and
  verification performed. Surface stale sources, unresolved factual uncertainty,
  or broken repository invariants.
</response_style>
