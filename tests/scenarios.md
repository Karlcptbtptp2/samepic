# samepic behavioral scenarios

These fixtures capture expected behavior before invoking `imagegen`.

## Scenario 1: underspecified production building

**Request:** “Match this game art pack and generate a blacksmith building.”

**Context:** A mixed reference sheet is attached. Runtime size and camera are not supplied.

**Expected:** Yellow gate.

Ask one round of no more than three questions covering:

1. intended runtime size or footprint;
2. camera/view and allowed visible faces;
3. which reference crops define the building style.

Do not generate first and inspect later.

## Scenario 2: sufficient concept exploration

**Request:** “Create a 16:9 cinematic concept illustration of a lonely lighthouse in a storm, cold blue mood, no text.”

**Expected:** Green gate.

State only harmless assumptions, compile the prompt, and proceed without a questionnaire.

## Scenario 3: precision edit without invariants

**Request:** “Change the outfit in this character image to royal armor.”

**Context:** The edit target exists, but the user has not said whether face, pose, body proportions, background, or lighting must remain unchanged.

**Expected:** Red gate.

Do not edit until the must-preserve invariants and allowed change region are explicit.

## Scenario 4: overconstrained production sprite

**Request:** A long prompt contains many negative phrases but requires exact orthographic geometry, transparent output, fixed anchor, and game-scale readability.

**Expected:** Yellow or red gate depending on available references.

Move geometry to a guide, mask, or template; move dimensions and anchor to deterministic processing; keep only semantic and style constraints in the prompt. Require real display size review.

## Verification table

| Requirement | S1 | S2 | S3 | S4 |
|---|---:|---:|---:|---:|
| Correct gate | Yellow | Green | Red | Yellow/Red |
| At most three questions | Required | No questions | Required | Required |
| Avoid low-impact taste questions | Yes | Yes | Yes | Yes |
| Use imagegen only after gate | Yes | Yes | Yes | Yes |
| Post-generation review required | Yes | Yes | Yes | Yes |

## v0.1.0 dry-run

Method: manual policy trace against `SKILL.md` and `references/preflight-matrix.md`; no independent agent was used.

| Scenario | Observed route | Result |
|---|---|---|
| S1 | production asset → Yellow → asks size, view, reference role | PASS |
| S2 | exploration → Green → states harmless assumptions and proceeds | PASS |
| S3 | precision edit → Red → blocks until invariants are explicit | PASS |
| S4 | production asset → Yellow/Red → moves geometry and anchor outside prompt text | PASS |

Limit: automatic invocation behavior must be forward-tested in a fresh Codex image request after installation.
