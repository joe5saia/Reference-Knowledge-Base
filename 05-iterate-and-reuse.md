---
title: Iterate Against Criteria and Reuse What Works
description: Refine outputs systematically and preserve proven knowledge-work patterns.
type: knowledge-chapter
status: maintained
last_reviewed: 2026-08-14
related:
  - 01-frame-the-work.md
  - 02-structure-prompts.md
  - 03-curate-project-context.md
  - 04-research-and-verify.md
---

# Iterate Against Criteria and Reuse What Works

Iteration is useful when each pass has a purpose. "Make it better" invites random
variation; review against named criteria creates evidence about what should
change.

## Start with the simplest workflow

Use one clear prompt for a straightforward task. Anthropic recommends adding
complexity only when it demonstrably improves the result. A multi-stage workflow
is justified when you need to inspect an intermediate output, enforce a fixed
pipeline, isolate evidence gathering from synthesis, or apply a distinct review
step.

Before tuning wording, follow [Frame the work](01-frame-the-work.md): define
success criteria, decide how to test them, and write a first prompt. Prompt changes
cannot solve every problem. Missing source data, inappropriate tools, or an
unmeasurable goal require a different fix.

## Use draft, review, revise

Anthropic identifies self-correction as a common prompt-chaining pattern:

1. Generate a draft.
2. Review the draft against explicit criteria.
3. Revise it using the review.

Separate stages make it possible to inspect, log, or branch at each point. The
review prompt should return findings rather than a second untracked rewrite:

```xml
<task>
Review the draft against every criterion. Do not revise it yet.
</task>

<criteria>
  <criterion>Every factual claim has a source.</criterion>
  <criterion>The recommendation states its decisive tradeoff.</criterion>
  <criterion>The executive summary is 150 words or fewer.</criterion>
</criteria>

<output_format>
For each criterion, return pass, fail, or not_applicable; quote the relevant draft
text; and describe the smallest correction needed.
</output_format>
```

Then give the draft and review to a revision step. Instruct it to preserve parts
that passed and to make only corrections tied to findings. Re-run the checks after
revision.

## Combine different kinds of checks

A useful evaluation can include:

- **deterministic checks**, such as word count, required headings, link validity,
  or schema conformance;
- **evidence checks**, such as whether a quotation supports a claim;
- **rubric checks**, such as whether a recommendation addresses each named
  tradeoff; and
- **human review**, especially for judgment, tone, and high-impact decisions.

Prefer the cheapest reliable check. Do not ask a model to estimate a word count
when software can count it exactly. Do not treat a passing format check as evidence
that the analysis is correct.

## Preserve a pattern only after it works

When a workflow repeatedly succeeds, save the durable parts:

- the task brief and source policy;
- the output schema or template;
- one or more representative examples;
- the review rubric;
- known failure modes and escalation points.

Put stable, cross-task behavior in project instructions and supporting references
in project knowledge, as described in
[Curate project context](03-curate-project-context.md). Keep task-specific details
in the current prompt. A reusable workflow should reduce repeated explanation,
not freeze obsolete assumptions.

## Maintain a small evaluation set

Before changing a reused prompt, test both versions against a small set of
representative tasks, including edge cases. Anthropic recommends examples that are
relevant and diverse; the same qualities make an evaluation set useful. Compare
results against the same rubric, record regressions, and keep the simpler prompt
when the added instruction does not measurably help.

Model behavior changes over time. Anthropic's current guidance, for example,
notes that explicit self-check instructions can help many tasks but may cause
unnecessary over-verification with some newer models. Treat model-specific prompt
tuning as dated configuration: document why it exists and retest it when the model
or product changes.

## Close the loop with evidence

Before publishing:

1. Re-run deterministic checks.
2. Perform the claim audit from [Research and verify](04-research-and-verify.md).
3. Compare the final output with the original acceptance criteria.
4. Record unresolved assumptions instead of polishing them out of sight.
5. Obtain the required human approval.

The goal is not the largest number of passes. Stop when the artifact meets the
criteria, important evidence has been checked, and the accountable reviewer can
make the next decision.

## Sources

- Anthropic, [Prompt engineering overview](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/overview).
- Anthropic, [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices).
- Anthropic, [Building effective agents](https://www.anthropic.com/engineering/building-effective-agents).

Sources reviewed August 14, 2026.
