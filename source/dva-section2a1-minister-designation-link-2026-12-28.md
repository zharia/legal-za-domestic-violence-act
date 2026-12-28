# DVA section 2A(1) — defined Minister to designated functionary — 28 December 2026

## Permitted statutory text

DVA s 2A(1): “The Minister may, by notice in the Gazette, designate any other person— (a) belonging to a class or category of persons; or (b) who is in the employ of any class or category of entities, as a functionary.”

The actor is the section 1(1) defined Minister. The designated person is “any other person” within one of the two stated alternatives. The act of designation is by notice in the Gazette.

## Implementation

Added `DVAActOnly/Section2AMinisterDesignationLink.lean`, imported into `DomesticViolenceActCore.lean`.

`DVASection2A1MinisterDesignationLinkQualifies` composes:
- `DVASection1MinisterQualifies` (Cabinet-member status and responsibility for administration of justice);
- identity equality between the defined Minister and the designating Minister;
- the section 2A(1) designation proposition and Gazette-notice condition;
- the designated person's identity with the person identity in the section 1 functionary evidence;
- the functionary's designated-under-s 2A(1) route; and
- the same designation record embedded in that functionary evidence.

The wrapper does not formalise Cabinet allocation, appointment law, Gazette instrument content, or any external definition. The two statutory designation routes remain the two alternatives already enumerated in `DVASection2A1DesignationRoute`.

## Regressions

Positive: a qualified defined Minister designates the same identified person through a Gazette notice and that person's functionary record carries the same designation.

Negative: designating-Minister identity mismatch; actor not satisfying the defined Minister qualification; no Gazette notice; designated-person identity mismatch.

## Verification status

Code commits: `c5a056e8e5bb44707c717c21c389b57eb2ae97c5`, `9b56c60ec8c048be0a18825ea06c348fc411f5c6`, `0149106cb92febd2296ac194d9ca7dfedb59c891`, `2e336bdc167cb068ecc4207612e1f237f10c91c9`, `64272c6a1b24b022c25fd50d845419243e6cb862`.

Initial exact-head CI [52214555718](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52214555718) compiled the full Lean build but failed the executable inventory because the negative designated-person regression accidentally changed both sides of the identity comparison. The regression now changes only the designated-person identity, leaving the functionary identity unchanged. Corrected code head: `64272c6a1b24b022c25fd50d845419243e6cb862`. Exact-head full CI [52214835334](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52214835334) is queued. **Acceptance remains pending** until all stages pass.

## Remaining Minister consumer audit

This increment closes only the s 2A(1) consumer. Other candidate DVA textual uses of “Minister” remain to be individually source-checked and linked where operative: ss 5B(9), 9(3)(b)(i), 18(2), 19(1) and 19A(2). No regulation/tariff/notice content or external instrument is to be formalised. Section 19A is within the DVA but must be assessed only on its own statutory text. The historical mixed-scope matrix entries for external instruments are not accepted as DVA consumers.
