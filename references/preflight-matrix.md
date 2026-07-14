# Samepic preflight matrix

## Critical fields

| Request class | Required before generation | Usually inferable |
|---|---|---|
| Exploration | subject, purpose, basic frame | mood details, secondary decoration |
| Production asset | intended use, reference roles, output ratio or runtime size, structure/view, subject bounds, format/alpha, identity anchors, acceptance scene | minor decoration, texture variation |
| Precision edit | edit target, exact change region, must-preserve invariants, exact text when present | harmless background details only when explicitly allowed |

Ask a question only when the missing answer can make the result unusable, visibly incompatible, or expensive to redo.

## Gate matrix

| Gate | Condition | Action |
|---|---|---|
| Green | Critical fields known or safely inferable | State assumptions, compile, generate |
| Yellow | One to three high-impact fields missing | Ask one round of at most three questions |
| Red | Target/reference/invariant/exact text/permission missing, or constraints conflict | Stop until resolved |

## Enforcement mechanism

| Constraint | Preferred mechanism |
|---|---|
| camera, visible faces, silhouette, pose | structural image, guide, mask, template |
| canvas, dimensions, footprint, anchor, safe margin | deterministic post-processing or project code |
| palette, outline, lighting, material language | 3–8 clean same-class references |
| subject identity, narrative, accessories | prompt |
| transparency | follow `imagegen` transparency workflow and validate alpha |
| exact wording | quoted verbatim text plus post-generation inspection |

Prompt wording is not a substitute for deterministic control.

## Constraint budget

- Hard constraints: typically 6–8 for a fragile production asset.
- Style anchors: usually 3–5.
- Identity anchors: usually 2–3.
- Free variables: texture placement, small wear, secondary decoration, safe color variation.

Reduce soft constraints when each iteration fixes one detail but breaks another. Never remove runtime compatibility rules merely to increase visual variety.

## Prompt compiler

Delete unused lines and compile in this order:

```text
Use case and asset type:
Primary request:
Input images and roles:
Structure, view, composition, scale:
Style and material anchors:
Identity anchors:
Must-preserve invariants:
Avoid:
Output specification:
Acceptance context:
```

Do not repeat the same constraint as several synonyms. For edits, repeat invariants on every iteration.

## Post-generation review

1. Request accuracy: subject, count, action, exact text.
2. Structure: viewpoint, visible faces, pose, silhouette, anatomy, composition.
3. Style: palette, outline, lighting, materials, detail density.
4. Technical output: dimensions, crop, alpha, safe margin, anchor.
5. Invariants: protected identity, layout, background, or object regions remain intact.
6. Real display size: review in the actual game/UI/marketing context, not only zoomed in.

Project-bound work remains a candidate until these checks pass.

## Rationalization counters

| Rationalization | Required response |
|---|---|
| “The user said just try.” | Exploration may proceed; production-critical unknowns still block. |
| “The prompt already says no perspective.” | Exact geometry needs a structure control, not only words. |
| “It looks great enlarged.” | Review at real display size before acceptance. |
| “Two good results exist among twenty.” | Report the batch pass rate; do not cherry-pick stability. |
| “We can inspect after delivery.” | Inspect before calling any result final. |

## Red flags

- Mixed reference sheets without image-role labels.
- Exact style matching without clean same-class references.
- Production sprites without runtime size, footprint, or anchor.
- Precision edits without must-preserve invariants.
- Text-heavy images without verbatim copy.
- Long negative prompts replacing masks, templates, or deterministic checks.
- Final status declared before output inspection.
