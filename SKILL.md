---
name: samepic
description: Use when a user asks to generate, edit, restyle, composite, localize, extract, or batch-create raster images, especially when references, dimensions, viewpoints, identities, exact text, UI or game-asset constraints, or production acceptance criteria may be missing or conflicting.
---

# Samepic

## Core rule

Preflight every raster-image request before generation. Ask only for missing information that can make the result unusable, visually incompatible, or expensive to redo.

**REQUIRED SUB-SKILL:** Use `imagegen` only after the Samepic gate passes.

## Workflow

1. Classify the request:
   - **exploration**: concept, mood, or direction;
   - **production asset**: game, UI, marketing, or project-bound output;
   - **precision edit**: preserve identity, layout, text, or selected regions.
2. Label every input image: edit target, structure reference, style reference, content insert, or usage context.
3. Read [references/preflight-matrix.md](references/preflight-matrix.md).
4. Apply one gate:
   - **Green**: critical fields are known or safely inferable. State material assumptions and proceed.
   - **Yellow**: one to three high-impact fields are missing. Ask one round of at most three short questions.
   - **Red**: an edit target, required reference, exact text, production geometry, must-preserve invariant, permission, or non-conflicting specification is absent. Do not generate.
5. Split constraints:
   - structure/view/pose → guide, mask, template, or structural reference;
   - size/anchor/safe area → deterministic processing;
   - palette/outline/material language → clean same-class references;
   - subject/identity/story/detail → prompt.
6. Compile a concise prompt: use, subject, image roles, structure, style anchors, identity anchors, invariants, avoid list, output, acceptance.
7. Invoke `imagegen`.
8. Inspect the output before delivery: request accuracy, structure, style, technical specification, invariants, and real display size.
9. If it fails, identify the primary failure and change one main variable per iteration.

## Constraint budget

For fragile production assets, start near 6–8 hard constraints, 3–5 style anchors, and 2–3 identity anchors. This is a warning against overconstraint, not a quota. Leave harmless texture and decoration choices free.

## Question discipline

Do not ask about low-impact taste when a reference or safe assumption answers it. Do not repeat questions the user already answered. A second question round is allowed only when the first answer creates a new contradiction.

## Red flags

Stop if you are about to:

- treat “just try” as permission to skip production-critical fields;
- put exact geometry, dimensions, or alpha reliability only in prompt text;
- use a long negative list instead of a structure guide;
- generate many outputs and cherry-pick without reporting the pass rate;
- accept a beautiful image without real display size review;
- deliver first and inspect later.

Record the final prompt, assumptions, gate, and acceptance result for project-bound assets.
