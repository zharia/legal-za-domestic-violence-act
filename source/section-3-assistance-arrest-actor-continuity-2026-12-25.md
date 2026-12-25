# Section 3(3) assistance-to-arrest actor continuity

**Date:** 25 December 2026  
**Scope:** DVA section 3(3), read with section 3(1)–(2)  
**Implementation:** `DomesticViolence/WholeAct.lean` — `Section3AssistanceArrestLink`, `Section3AssistanceArrestLinkedCompliant`; `DomesticViolence/Verification.lean` — positive projection and identity-mismatch regression.

## Statutory relationship

Section 3(3) assigns its additional assistance duties to a peace officer contemplated in subsection (1) or (2), who is not a member of SAPS and responds to the incident. The prior model represented the non-SAPS responding officer, the assistance conditions and the officer's section 1 peace-officer qualification/identity. It did not explicitly join that assistance event to the subsection (1) or (2) arrest-route facts. A standalone assistance record could therefore be model-compliant without demonstrating the statutory actor relationship to either preceding subsection.

## Formalisation increment

`Section3AssistanceArrestLink` now joins the section 3(3) assistance link to the arrest facts. Its compliance predicate requires:
- the existing section 3(3) assistance and peace-officer qualification/identity conditions;
- either the section 3(1) discretionary arrest predicate or section 3(2) mandatory arrest predicate; and
- equality of the peace-officer identity token across the arrest and assistance records.

The two arrest routes remain distinct: the s 3(1) reasonable-suspicion/offence-under-any-law test is not collapsed into the s 3(2) reasonable-grounds-belief/violent-offence test. The new join does not assert that every response produces an arrest; it states the actor relationship required when the section 3(3) assistance duty is represented as arising from a subsection (1) or (2) event.

## Verification

Regression projections establish that a compliant assistance link entails one of the two qualifying arrest routes and that a different officer identity is rejected. These are logical consequences of the model, not proof that an actual arrest, response, qualification or assistance event occurred.

## Limits retained

The Criminal Procedure Act peace-officer qualification remains an external evidenced input. The model does not formalise general CPA arrest powers, arrest execution, custody, bail, use-of-force outside section 3A, or the operational detail of section 18B. Source/commencement assurance and independent South African legal review remain open. The code change is not accepted until exact-head CI, including executable model inventory, passes.


## Follow-on audit — incident continuity (25 December 2026)

The first cross-record join closed officer identity but left a second correlation gap: the same officer can attend multiple domestic-violence incidents. A matching officer token therefore does not establish that a section 3(3) assistance record responds to the incident grounding the subsection (1) or (2) arrest route.

The current source text expressly describes the subsection (3) officer as one contemplated in subsection (1) or (2) who responds to an incident of domestic violence. The model now gives both `Section3ArrestFacts` and `Section3AssistanceFacts` an optional incident-correlation token. The composite link requires a present token on each record and equality between them, in addition to the existing same-officer join and either arrest route. Missing tokens do not silently match: `none` is not accepted as an incident identity.

Added projection and negative regression theorems for incident continuity. These are correlation keys within the formal model; they do not prove that a real-world event record is accurate or that two reports concern the same occurrence. The statutory wording does not prescribe a technical incident identifier, so this is a traceability requirement for the model, not a claim that the Act mandates a particular identifier scheme.

**Primary source:** Act 116 of 1998, s 3(1)–(3), as substituted by Act 14 of 2021 s 5, effective 14 April 2023. The official Justice consolidation states the separate discretionary and mandatory arrest thresholds and the subsection (3) cross-reference to a peace officer contemplated in either route. See https://justice.gov.za/legislation/acts/1998-116.pdf and https://www.justice.gov.za/legislation/acts/2021-014.pdf.

**Verification status:** code changes committed directly to `main`; exact-head full CI must pass before acceptance.


## Follow-on audit — supported arrest assessments (25 December 2026)

A further review of the section 3(1) and (2) predicates found that each required the correct decision-maker and a positive reasonable-suspicion/belief assertion, but neither required the associated evidential basis to be supported. The generic assessment types distinguish a bare determination from a supported determination; section 3A already consumes both. The omission allowed a record with no identified evidence source, no facts available at the decision and no relevant-factor consideration to satisfy either arrest threshold merely by setting the result proposition to true.

The discretionary and mandatory arrest predicates now additionally require `OpenTexturedEvidenceBasis.Supported` for their respective assessments. This requires an identified source, facts available at the decision and consideration of relevant factors. It does **not** require the `reasonsRecorded` field: that field is not part of the shared `Supported` predicate, and no separate statutory reasons-recording duty is inferred here. The two arrest routes remain distinct and retain their different thresholds and offence classes.

Added negative regressions for unsupported positive suspicion and unsupported positive belief, and strengthened the projection theorems to expose the basis condition. This is an evidential-support invariant for the formal record, not a judicially settled definition of reasonable suspicion or reasonable grounds. The open-textured legal standard remains a human/legal assessment.

**Verification:** exact-head CI pending for the assessment-support increment.


## Verification repair — theorem projection shape (25 December 2026)

The first full CI attempt for the new supported-basis predicates built the main modules but failed in the executable model inventory because the strengthened projection theorems still destructured the former shorter conjunction shape. The predicates themselves compiled; the failure was in the theorem projection terms. Rewrote those proofs with explicit `rcases` destructuring so the newly inserted supported-basis component is exposed in the correct position. This correction is committed as `a1406f3beed3a2a2ec96a83e65d503917ce3eaa6`. The exact-head full CI run for the corrected head is pending; the initial failure is not represented as a pass.


## Verification repair — verification projections (25 December 2026)

The corrected module theorem proofs exposed the same changed-conjunction issue in two older `Verification.lean` projection examples: the s 3(1) example omitted the new supported-basis component, and the s 3(2) example expected the former shorter theorem result. Both examples now expose the supported-basis proposition; the discretionary example uses explicit conjunction destructuring. Correction commit: `9560d11a52c45f158481dbf9ac8fba45cc688edd`. Exact-head CI pending.


## Actor-route boundary clarification (25 December 2026)

The cross-record structure is named for the arrest provisions, but `Section3MayArrest` and `Section3MustArrest` encode the legal circumstances authorising or requiring arrest; they are not evidence that an arrest was actually effected. Section 3(3) refers to a peace officer contemplated in subsection (1) or (2), so the join identifies the officer through those statutory circumstances and binds the responding assistance to the same incident. The model does not require proof of a completed arrest. The code comment in `WholeAct.lean` now states this boundary expressly. The official consolidated text and Act 14 of 2021 s 5 support the distinction between the two arrest routes and the cross-reference in subsection (3).


## Incident-token absence regressions (25 December 2026)

Added explicit negative regressions for each side of the cross-record join: an assistance record with no incident token cannot satisfy the composite link, and an arrest-route assessment with no incident token cannot be repaired by a present token on the other record. This complements the positive shared-token projection and distinct-token rejection. Commit: `322588f1fc90410ee4b5b4ac26e3242e0946ddbf`; exact-head full CI pending.


## Accepted code verification and follow-on tests (25 December 2026)

Exact-head full CI passed at code head `5de82047ea8e3a49839bee660bc175081b8dde2c` in [run 51775102401](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775102401), including the full Lean build and executable model inventory. This accepts the incident-continuity join, supported-basis arrest predicates, verification projection repairs and actor-route boundary clarification. A subsequent test-only extension explicitly rejects a missing incident token on either side; code head `322588f1fc90410ee4b5b4ac26e3242e0946ddbf` is undergoing its own exact-head CI and is not yet accepted.


## Section 3(3)(b) disjunction correction (25 December 2026)

A separate source-to-model review found a polarity error in `Section3NoOrderOrPendingApplication`. The enacted wording is disjunctive: the prescribed shelter/health list and conditional rights-notice duties apply where no protection order has been issued **or** where no application is pending. The former Lean predicate required both absences (`¬ issued ∧ ¬ pending`), narrowing the trigger. It now preserves the statutory disjunction (`¬ issued ∨ ¬ pending`).

Added regressions for both single-absence cases: no order despite a pending application, and an issued order despite no pending application. A further fixture verifies that the trigger is false only when an order exists and an application is pending. This change is based on the express “or” in Act 14 of 2021 s 5's substituted s 3(3)(b), GG 45824, printed pp. 20–21. See the official Act: https://www.justice.gov.za/legislation/acts/2021-014.pdf.

**Verification:** exact-head full CI pending for code head `1dbccb481849e01c9ba4af7944a64ec79c43046e`.


The B1 nested-source-unit register row `DVA:s-3:L704:b` has also been updated to state the express disjunction and point to `Section3NoOrderOrPendingApplication`.
