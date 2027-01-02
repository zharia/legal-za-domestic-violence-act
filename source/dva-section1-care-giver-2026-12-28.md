# DVA section 1(1) "care giver" — Act-only formalisation — 28 December 2026

## Enacted text and source hierarchy

The DVA defines a care giver as a person **older than 18 years** who, in relation to a child, a person with a disability or an older person, either:
- takes responsibility for meeting that person's daily needs; OR
- is in substantial contact with that person.

This is one unnumbered definition parent with no labelled internal paragraphs. The two care/contact routes are semantic alternatives, not fabricated B1 child units. Exact Gazette/current-transcription collation and hierarchy are recorded in `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md` and `source/b1-primary-source-reconciliation-section-1-care-giver-2026-12-24.md`.

## DVA-only formalisation

Added `DVAActOnly/CareGiver.lean`, integrated into `DomesticViolenceActCore`.

The model preserves:
- strict age: 18 does not qualify; the age must be greater than 18;
- recipient class: child, person with a disability or older person;
- recipient identity continuity between the care relationship and the recipient's qualification evidence;
- daily-needs responsibility OR substantial contact; neither alternative is made cumulative.

Child and disability status reuse the DVA's own definitions. Older-person status remains an opaque cross-reference. No Older Persons Act or other external statute is imported.

## Functionary and s 2A consumer integration

The care-giver branch of `DVASection1FunctionaryDetailedEvidence` now consumes a nested `DVASection1CareGiverFacts` record. It requires the care-giver evidence identity to equal the functionary's person identity and requires the complete DVA care-giver qualification. The section 2A reporting helper now constructs the typed care-giver route. Positive and negative section 2A regressions cover the valid route and a mismatched functionary/care-giver identity.

## Regression coverage

Positive cases cover:
- an adult taking responsibility for a child's daily needs;
- an adult in substantial contact with a person with a qualifying disability;
- an adult taking responsibility for an older person whose DVA cross-reference qualification is supplied.

Negative cases cover age exactly 18, neither alternative being present, a child failing the DVA child definition, disability without the DVA functional limitation, and mismatched recipient identity. Functionary integration adds identity-mismatch rejection.

## Scope boundary

The older-person definition remains opaque. The model does not impose appointment, payment, residence or exclusive-care requirements absent from the DVA definition.

## Verification

Exact-head full CI [52193812557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52193812557) passed at `8530ceb03aefb0284bdda952318436147ef74632`, including the full DVA-only Lean build and executable inventory.


## U-248 and binding commencement scope — 2 January 2027

U-248 now binds the nested child/disability/older-person status evidence to the same care-recipient identity used by `DVASection1CareRecipientFacts`. The functionary and section 4 consumers use the identity-bound wrapper. The canonical source unit is `DVA:s1-def:L111:care-giver`; detailed source/predicate/proof/test mapping is in `source/stage1-section1-caregiver-child-clerk-close-relationship-semantic-tranche-2027-01-02.md`.

The earlier 14 April 2023 commencement assertion under Proclamation R.117 is superseded. Proclamations are excluded from the permitted substantive source corpus; Act 14/2021 s 28(1) makes s 2 commencement proclamation-dependent, so the effective date is unresolved. Do not import R.117. Exact-head full CI [53250587463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250587463) passed the complete build and executable model inventory at documentation head d0cea6d; the source tranche update receives its own exact-head verification.
