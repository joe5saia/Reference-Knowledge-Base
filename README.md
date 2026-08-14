---
title: Claude for Knowledge Work
description: Human-readable introduction to this example knowledge base.
type: repository-guide
status: maintained
last_reviewed: 2026-08-14
related:
  - index.md
  - 01-frame-the-work.md
  - 02-structure-prompts.md
  - 03-curate-project-context.md
  - 04-research-and-verify.md
---

# Claude for Knowledge Work

This repository is a small example of a GitHub-based reference knowledge base.
Its five chapters describe practical ways to use Claude for research, analysis,
writing, and other knowledge work. The repository is fictional, but its guidance
is based on official Anthropic documentation linked from each chapter and
reviewed on August 14, 2026.

Start with the [complete index](index.md), or follow the chapters in order:

1. [Frame the work](01-frame-the-work.md) — turn a request into a testable brief.
2. [Structure prompts](02-structure-prompts.md) — separate instructions, context,
   examples, and inputs clearly.
3. [Curate project context](03-curate-project-context.md) — build focused,
   maintainable project knowledge.
4. [Research and verify](04-research-and-verify.md) — ground claims in sources and
   audit important outputs.
5. [Iterate and reuse](05-iterate-and-reuse.md) — improve work against explicit
   criteria and preserve successful patterns.

## What this repository demonstrates

- Every Markdown file has YAML front matter, including no more than five related
  files.
- Every Markdown file appears in [`index.md`](index.md).
- Knowledge chapters link to related chapters and to primary sources.
- Repository instructions are shared in [`AGENTS.md`](AGENTS.md), while
  [`CLAUDE.md`](CLAUDE.md) imports those rules and adds Claude-specific guidance.
- No Markdown file may reach 1,000 lines.

## Scope and limitations

The chapters are operating guidance, not a guarantee that every response will be
correct. Model capabilities and product features change. Check the linked
Anthropic documentation before relying on feature availability, plan limits, or
model-specific behavior. Apply your organization's privacy, security, legal, and
review requirements to any material supplied to an AI system.

## Contributing

Read [`AGENTS.md`](AGENTS.md) before editing. Keep changes narrow, update the
index and related-file metadata together, cite primary sources for factual claims,
and update `last_reviewed` only after rechecking the relevant sources.
