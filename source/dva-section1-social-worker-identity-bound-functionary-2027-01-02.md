# DVA section 1 social-worker identity-bound functionary qualification — 2 January 2027

**Status:** Implemented; exact-head full CI pending at time of this record  
**DVA anchors:** s 1(1), definitions of “social worker” and “functionary”; ss 2A(1)–(2), 2B(1)–(2), 4(3), 18B(3)  
**Permitted source:** Act 116 of 1998 as amended by Act 14 of 2021 s 2, GG 45824, printed p. 16. The incorporated Social Service Professions Act qualification remains opaque.

## Defect

The active DVA-only `DVASection1FunctionaryDetailedEvidence` represented the social-worker route using `socialWorkerQualifies : Prop`. Unlike the other functionary routes, this proposition carried no person identity. A functionary record could therefore satisfy the social-worker branch without showing that the external registration qualification belonged to the person identified by that record.

This was a model-level identity-continuity gap. It did not establish that any real person's registration was false or absent.

## Correction

Added the canonical shared `DVASection1SocialWorkerFacts` in `DVAActOnly/Definitions.lean` (also used by the simple section 1 functionary evidence inventory) with:
- `personIdentity`;
- `qualifiesUnderReferencedDefinition`, retained as an opaque external qualification input.

The detailed functionary record now carries `socialWorkerEvidence : Option DVASection1SocialWorkerFacts`; the simpler `DVASection1FunctionaryEvidence.socialWorker` constructor also carries this typed record rather than a bare proposition. The social-worker route requires an evidence record, equality between its person identity and the functionary identity, and the opaque qualification predicate.

The correction does not formalise or import the Social Service Professions Act. It does not assert actual registration, authenticate evidence or determine professional status.

## Consumers updated

- `DVAActOnly/Section2AFunctionaryReporting.lean`: the social-worker reporter fixture now carries typed identity-bound evidence; all non-social-worker fixtures use `none`.
- `DVAActOnly/Section2BRecipientDefinitionLink.lean`: the individual social-worker recipient fixture now carries typed evidence and continues to bind the recipient identity and report/procedure stages.
- `DVAActOnly/Section4Applications.lean`: the care-giver representative fixture explicitly has no social-worker evidence.
- `DVAActOnly/Section18BFunctionaryConsumer.lean`: the health-care-personnel failure fixture explicitly has no social-worker evidence.
- `DVAActOnly/Section2AMinisterDesignationLink.lean`: the separately designated functionary fixture explicitly has no social-worker evidence.

## Regressions and proof surface

Added to `DVAActOnly/Functionary.lean`:
- an extraction theorem proving that a qualifying social-worker route contains typed evidence for the same person;
- a positive same-person qualification example;
- a negative mismatched-person example;
- a negative example where the opaque qualification is false.

Existing section 2A, 2B, 4(3) and 18B(3) consumers continue to consume `DVASection1FunctionaryDetailedQualifies`; no consumer is redirected to the legacy mixed-scope `DomesticViolence` modules.

## Acceptance boundary

This closes the identified identity-binding defect for the social-worker route in the active DVA-only functionary model. It is a bounded A5/U-157 consumer correction, not closure of the 52-term audit or the 184-node section 1 definition-unit audit. Source/version intervals, other definition consumers, Batch 16 global assurance, statutory interpretation/commencement holds and independent legal review remain separate gates.

**Implementation commits:** `2d53c312`, `1a8fd892`, `382831bd`, `17beff97`, `9ef50df0`, `bb0f7885`, `9653ce15`, `c5e3a9bc`, `0706dc78`, `7197407f`, `243143e0`, `3ebca747`, `564716b6`, `d2f3720c`, `de984411`.

**Verification:** implementation/source/docs head de984411b396a613777d1129b1257d84a247e251 passed exact-head full CI 53244045092; documentation-synchronised U-247 head 7d5c58ae1b5314b1df499b0e76556a8ab46489ed passed exact-head full CI 53244562174, including executable model inventory. U-247 is accepted.
