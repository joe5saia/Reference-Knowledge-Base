---
title: Frame the Work Before Prompting
description: Turn an ambiguous knowledge-work request into a clear, testable brief.
type: knowledge-chapter
status: maintained
last_reviewed: 2026-08-14
related:
  - 02-structure-prompts.md
  - 04-research-and-verify.md
  - 05-iterate-and-reuse.md
---

# Frame the Work Before Prompting

Good knowledge work starts with a definition of success, not with clever prompt
wording. Anthropic's prompt-engineering overview assumes that a user has defined
success criteria, has a way to test against them, and has a first prompt to
improve. Its current prompting guide likewise recommends clear instructions,
explicit constraints, relevant context, and sequential steps when order matters.

## Build a usable brief

Before asking Claude to research, analyze, or draft, write down five things:

1. **Outcome:** What decision or deliverable should exist at the end?
2. **Audience and use:** Who will read it, and what will they do with it?
3. **Inputs and evidence:** Which materials may Claude use? Which sources are
   authoritative?
4. **Constraints:** What scope, length, tone, format, deadline, or exclusions
   matter?
5. **Acceptance criteria:** What observable properties distinguish a useful result
   from a plausible-looking one?

The five-part brief is this repository's practical synthesis of Anthropic's
guidance. It is not a required Claude syntax. Its purpose is to expose missing
information before that information becomes a bad assumption.

## Make criteria observable

"High quality" is not directly testable. Replace it with checks that a reviewer
can answer:

- Does every recommendation trace to one of the approved sources?
- Does the memo distinguish facts, assumptions, and recommendations?
- Does the comparison cover all three named options using the same criteria?
- Is the executive summary no longer than 200 words?
- Are unresolved questions collected under a clearly labeled heading?

Use a small number of criteria that matter to the actual decision. A long generic
checklist can distract from the purpose of the work.

## Supply motivation, not just commands

Anthropic recommends explaining relevant context or motivation because it helps
Claude target the underlying goal. For example, "Limit the summary to 200 words"
specifies a constraint. Adding "because executives will read it before a
five-minute decision meeting" also clarifies what information deserves priority.

Include context that changes the answer:

- the reader's level of expertise;
- the decision being made;
- definitions specific to the organization;
- source hierarchy and cutoff date;
- known uncertainties or contested assumptions.

Omit biography, history, or detail that cannot affect the output. More context is
not automatically better context.

## A reusable task brief

```xml
<outcome>
Create a two-page decision memo recommending one of three scheduling tools.
</outcome>

<audience_and_use>
The operations director will use the memo to select a tool for a 40-person team.
</audience_and_use>

<evidence>
Use the attached requirements, vendor documentation, and current pricing pages.
State when a required fact is unavailable. Do not infer missing prices.
</evidence>

<constraints>
Compare security, calendar support, administration, accessibility, and annual
cost. Separate documented facts from recommendations.
</constraints>

<acceptance_criteria>
Every factual comparison cites a source. All three tools use the same criteria.
The recommendation names its decisive tradeoff and two remaining risks.
</acceptance_criteria>
```

XML is useful here because the brief combines several kinds of information. See
[Structure prompts](02-structure-prompts.md) for when tags help and how to name
them.

## Decide what Claude should not decide

Claude can synthesize evidence and make a recommendation under stated criteria.
The accountable person should still own value judgments, source approval,
confidentiality decisions, and high-stakes conclusions. Mark these boundaries in
the brief. For example: "Recommend an option, but do not send the memo or commit
funds. Flag legal claims for counsel."

## Before sending the prompt

Use Anthropic's practical test: could a capable colleague with little prior
context follow the request? If not, clarify the brief. Then plan how to review the
result in [Research and verify](04-research-and-verify.md) and how to improve it in
[Iterate and reuse](05-iterate-and-reuse.md).

## Sources

- Anthropic, [Prompt engineering overview](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/overview).
- Anthropic, [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices).

Sources reviewed August 14, 2026.
