---
title: Research, Ground, and Verify
description: Produce auditable knowledge work by tracing claims to appropriate sources.
type: knowledge-chapter
status: maintained
last_reviewed: 2026-08-14
related:
  - 01-frame-the-work.md
  - 02-structure-prompts.md
  - 03-curate-project-context.md
  - 05-iterate-and-reuse.md
---

# Research, Ground, and Verify

Fluent output is not the same as supported output. Design research tasks so a
reviewer can locate the evidence, inspect the interpretation, and see what remains
unknown.

## Match the research mode to the task

Use supplied documents when the answer must stay within an approved corpus. Use
web search when a focused question requires current public information. Use
Claude's Research feature for broader questions that benefit from multiple,
iterative searches across the web and connected internal sources.

Anthropic says Research requires web search to be enabled and can consume usage
limits faster than ordinary conversations because it retrieves multiple sources
and produces a comprehensive response. Do not use a broad research process when
one authoritative document answers the question.

## Define the evidence boundary

State which source classes are allowed and how conflicts should be handled:

```xml
<evidence_policy>
Use official regulator publications for legal requirements and vendor
documentation for product behavior. Use reputable reporting only to identify
disputed or recent developments. Do not treat search-result snippets as evidence.
For each material claim, cite the page that supports it. If sources conflict,
describe the conflict and do not choose silently.
</evidence_policy>
```

Add a cutoff date when freshness matters. Give Claude permission to report
"unknown" or "no supporting source found." Anthropic specifically recommends
allowing uncertainty as a way to reduce invented information.

## Ground before synthesizing

For document analysis, especially with long sources, Anthropic recommends asking
Claude to extract relevant word-for-word quotes before performing the analytical
task. A practical workflow is:

1. Retrieve the potentially relevant sources.
2. Extract the passages that bear on the question.
3. Record source identity and location with each passage.
4. Synthesize only from that evidence.
5. Audit each factual claim against its cited passage.
6. Retract, qualify, or research any unsupported claim.

This workflow separates finding evidence from interpreting it. It also exposes a
common failure: a real citation that does not actually support the sentence beside
it.

## Use a claim audit

Ask for a compact evidence table before approving an important deliverable:

| Claim | Source and location | Supporting passage | Status |
| --- | --- | --- | --- |
| Exact factual statement | Document, URL, page, or section | Short quotation | Supported, qualified, conflicting, or unsupported |

Review the source directly. A citation proves that a pointer exists; it does not
by itself prove that the source is authoritative, current, or correctly
interpreted.

Anthropic's native Citations feature for the API improves pointer reliability by
returning exact passages from supplied documents. Its documentation says those
pointers are valid references to the provided documents and that its evaluations
found more relevant cited quotes than prompt-only approaches. Current documented
limitations include text-only citations: images in PDFs cannot be cited. Native
citations make review easier; they do not replace source criticism or accountable
human judgment.

## Verify across sources when appropriate

Anthropic's prompting guidance for research recommends clear success criteria and
verification across multiple sources. Cross-checking is appropriate for a claim
that is recent, disputed, surprising, or consequential. It is not a vote: three
articles repeating one press release are not three independent confirmations.
Trace claims back to the primary source where possible.

For a claim audit, ask:

- Does the cited passage entail the whole claim or only part of it?
- Is the source authoritative for this kind of claim?
- Is its date and scope applicable?
- Are independent sources actually independent?
- Did the draft convert correlation into causation or possibility into certainty?
- What evidence would contradict the conclusion?

## Keep humans at decision boundaries

Anthropic notes that hallucination-reduction techniques reduce but do not
eliminate errors. Require qualified review for legal, medical, financial, safety,
employment, or similarly high-impact use. Claude can organize the record and flag
gaps; the responsible professional owns the decision.

After the evidence is sound, use [Iterate and reuse](05-iterate-and-reuse.md) to
improve the deliverable without weakening its support.

## Sources

- Anthropic, [Use research on Claude](https://support.claude.com/en/articles/11088861-using-research-on-claude-ai).
- Anthropic, [Reduce hallucinations](https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/reduce-hallucinations).
- Anthropic, [Citations](https://platform.claude.com/docs/en/build-with-claude/citations).
- Anthropic, [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices).

Sources reviewed August 14, 2026.
