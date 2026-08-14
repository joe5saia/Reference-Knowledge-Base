---
title: Curate Reusable Project Context
description: Organize focused instructions and source material for sustained work in Claude Projects.
type: knowledge-chapter
status: maintained
last_reviewed: 2026-08-14
related:
  - 01-frame-the-work.md
  - 02-structure-prompts.md
  - 04-research-and-verify.md
  - 05-iterate-and-reuse.md
---

# Curate Reusable Project Context

A Claude Project can provide the same knowledge and instructions to multiple
chats. This is useful for recurring work that shares a source set, vocabulary,
audience, or output standard. It does not remove the need for a focused task brief
in each chat.

## Understand what persists

Anthropic documents two separate project-level inputs:

- **Project knowledge** contains uploaded documents, text, or code snippets and is
  available to chats in that project.
- **Project instructions** describe how Claude should behave and respond across
  project chats.

Claude does not have access to the project's name and description, according to
Anthropic's project-management documentation. Put context that affects the work
in project knowledge or instructions instead of relying on the display metadata.

Anthropic also notes that conversation context is not automatically shared across
project chats merely because the chats occupy the same project. Put reusable facts
in project knowledge rather than assuming that a statement made in one chat will
be available in another.

## Divide content by responsibility

Use project instructions for short, stable operating rules:

- the default audience and tone;
- the source hierarchy;
- how to represent uncertainty;
- required output sections;
- decisions that always require human approval.

Use project knowledge for reference material:

- current policies and glossaries;
- approved research and source documents;
- product or organizational facts;
- representative finished work;
- rubrics and templates that tasks repeatedly use.

Keep one-off requests in the current chat. This division is a repository
recommendation, not a product requirement; it keeps persistent instructions from
becoming a collection of exceptions.

## Design files for retrieval

When project knowledge approaches the context-window limit on paid plans,
Anthropic says Projects automatically enable retrieval-augmented generation
(RAG), expanding capacity by up to ten times. In RAG mode, Claude searches project
knowledge and retrieves relevant material instead of placing all content in the
working context at once.

Anthropic recommends:

- uploading the relevant content;
- using clear, descriptive filenames;
- grouping related documents in one project; and
- naming specific documents in a request when they should guide the answer.

Those practices are useful before RAG activates and become more important when
retrieval determines which passages Claude sees. Prefer
`customer-interview-synthesis-2026-q2.md` over `notes-final-v3.md`. Keep distinct
topics in distinct files so a filename and heading reveal what a passage is about.

## Maintain provenance and freshness

For each source, preserve enough metadata to answer:

- Who produced it?
- When was it published or last verified?
- Is it primary, secondary, or an internal interpretation?
- Which period, product, or policy version does it cover?
- Has a newer source superseded it?

This repository uses front matter and per-chapter source sections for that
purpose. A different system is fine if it remains visible and consistently
maintained.

Do not keep two conflicting files without labeling the difference. Remove or
clearly mark obsolete material according to your retention rules. Retrieval can
surface an old passage just as readily as a current one when the query resembles
it.

## Query project knowledge explicitly

For consequential work, name the intended source scope:

```xml
<source_scope>
Use onboarding-policy-2026-07.md as the authority for required steps. Use the
three interview transcripts only as evidence of user experience. If they
conflict, report the conflict rather than reconciling it silently.
</source_scope>

<task>
Identify the three largest gaps between the required process and reported user
experience. Cite both the policy section and interview passage for each gap.
</task>
```

This combines the prompt boundaries from
[Structure prompts](02-structure-prompts.md) with the evidence discipline in
[Research and verify](04-research-and-verify.md).

## Treat access as a governance decision

Team and Enterprise projects can be shared with view or edit permissions.
Anthropic's help documentation says editors can change project instructions and
knowledge as well as membership settings. Give edit access only to people who
should be able to alter the shared source base, and apply your organization's data
handling rules before uploading material.

If this GitHub repository is mirrored into a Claude Project, choose one system as
the source of truth and define a review process for synchronization. Otherwise a
corrected chapter in GitHub may coexist with a stale uploaded copy.

## Sources

- Anthropic, [How can I create and manage projects?](https://support.claude.com/en/articles/9519177-how-can-i-create-and-manage-projects).
- Anthropic, [Retrieval augmented generation (RAG) for projects](https://support.claude.com/en/articles/11473015-retrieval-augmented-generation-rag-for-projects).

Sources reviewed August 14, 2026.
