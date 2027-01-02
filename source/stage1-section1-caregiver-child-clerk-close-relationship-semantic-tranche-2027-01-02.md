# Section 1 definition-unit semantic evidence tranche 2 — 2 January 2027

**Status:** ACCEPTED — exact-head full CI [53250874850](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250874850) passed at `b403f7be08a7f0143d5658c7e2a818a686f63d16`.

## Scope and accounting

This tranche enriches the 185-row section 1 source-unit matrix with source, predicate, proof/test, consumer and reverse-traceability evidence for four definition parents:

| Canonical source unit | Parent | Active DVA-only model |
|---|---|---|
| `DVA:s1-def:L111:care-giver` | care giver | `DVAActOnly/CareGiver.lean` |
| `DVA:s1-def:L115:child` | child | `DVAActOnly/Definitions.lean` |
| `DVA:s1-def:L117:clerk-of-the-court` | clerk of the court | `DVAActOnly/ClerkOfCourt.lean` and clerk consumer modules |
| `DVA:s1-def:L120:close-relationship` | close relationship | `DVAActOnly/Relationships.lean` |

The prior functionary/social-worker tranche covers four other definition-unit nodes. The two parent tranches cover 8/184 nodes (4.35%); U-251 adds five nested child units, bringing these three detailed semantic-evidence tranches to 13/184 (7.07%), with 171/184 outside these tranches. This is not a global accepted numerator. This is **not** a global accepted numerator: the 185-row matrix already provides structural source-to-module mapping, while the 184-node A5 per-use semantic/proof/test audit remains open. Many remaining nodes have partial model coverage but not this level of evidence.

The five close-relationship child units (a)–(e) are represented by five criterion constructors in the active model and separately mapped in U-251, `source/stage1-section1-close-relationship-child-units-2027-01-02.md`. U-251 passed exact-head full CI [53251314523](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251314523) and documentation-synchronised full CI [53251585249](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251585249). It does not resolve U-083.

## Source and commencement

The current section 1 text is the whole-section substitution in Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, 28 January 2022, printed folio 4 (replacement text pp. 4–18). The clerk definition also has original Act 116 of 1998, s 1, GG 19537, printed folio 2 lineage.

The binding source rule in `source/primary-source-instrument-manifest.md` and `docs/DVA_SCOPE_MANDATE.md` permits Act 116 and Acts amending it as substantive sources; proclamations are historical provenance only. Act 14/2021 s 28(1) makes commencement of s 2 proclamation-dependent, so the effective date is **unresolved**. The original Act s 22 proclamation-dependent interval for the historical clerk wording is also unresolved. Earlier care-giver and clerk B1 notes assigning 14 April 2023 under Proclamation R.117 are superseded. This tranche does not import R.117 or assign an effective date.

## Semantic, proof/test and consumer evidence

### Care giver — `DVA:s1-def:L111:care-giver`

- `DVASection1CareGiverQualifies` preserves age strictly greater than 18 and the statutory alternatives: responsibility for daily needs **or** substantial contact with a child, person with a disability or older person.
- `DVASection1CareRecipientFacts` binds status evidence to the recipient identity. U-248 additionally binds the nested child/disability/older-person evidence to that same recipient.
- Proof/test anchors: `dva_s1_care_giver_must_be_older_than_18`; `dva_s1_care_giver_recipient_status_evidence_belongs_to_same_person`; `dva_s1_care_giver_recipient_must_be_DVA_protected_class`; `dva_s1_care_giver_requires_daily_needs_or_substantial_contact`. Positive and negative cases cover both alternatives, protected-recipient classes, age 18 and mismatched recipient/evidence identities.
- Consumers: `Functionary.lean`, `Section2AFunctionaryReporting.lean`, `Section4Applications.lean`. The older-person qualification remains opaque; no Older Persons Act content is imported.

### Child — `DVA:s1-def:L115:child`

- `DVASection1Child ageInYears := ageInYears < 18` is the direct DVA definition.
- Proof/test anchors: `dva_s1_child_is_under_eighteen`, `dva_s1_age_seventeen_is_child`, `dva_s1_age_eighteen_is_not_child`; positive/negative protected-person examples include ages 17 and 18.
- Consumers include protected-person and care-recipient qualification, care giver, child exposure, domestic/parent-child relationships, ss 2A/2B reporting, emergency maintenance, s 4 on-behalf applications, s 7 and later child-protection/aid routes.
- U-248's `DVASection1ProtectedPersonFacts` binds the child's status evidence to the identity used by the reporting, care and maintenance consumers. No proclamation-derived commencement date is imported.

### Clerk of the court — `DVA:s1-def:L117:clerk-of-the-court`

- `DVASection1ClerkOfCourtRole`, `DVASection1ClerkOfCourtFacts` and `DVASection1ClerkOfCourtQualifies` represent the clerk and assistant-clerk roles and the referenced s 13 appointment condition.
- Proof/test anchors: `dva_s1_clerk_of_court_has_two_included_roles`; `dva_s1_clerk_of_court_requires_section13_appointment`; positive clerk/assistant-clerk and negative unappointed cases.
- Consumer modules: `ClerkConsumers.lean` (ss 4/4A), `ClerkConsumersSections5And6.lean`, `ClerkConsumersSections7To13.lean`, `CaptureConsumers.lean`, and the s 13 ordinary-service lifecycle joins. Each operative consumer binds the qualification facts' `personIdentity` to the relevant clerk/actor/capturing-clerk identity. The detailed provision map is `source/dva-section1-clerk-in-scope-consumer-audit-2026-12-28.md`.
- The Magistrates' Courts Act appointment test remains opaque. Both historical and current effective intervals remain unresolved under the permitted source boundary.

### Close relationship — `DVA:s1-def:L120:close-relationship`

- `DVASection1CloseRelationshipCriterion` represents the five enacted factors: degree of trust; dependence and commitment; length of association; frequency of contact; degree of intimacy.
- `DVASection1CloseRelationshipAssessment`, `DVASection1CloseRelationshipAssessmentConcernsParties` and `DVASection1CloseRelationshipAssessmentValid` bind the assessment to the same complainant/respondent pair and require a non-empty set of considered factors plus a court evaluative conclusion.
- Proof/test anchors: `dva_s1_close_relationship_has_five_criteria`; `dva_s1_close_relationship_requires_nonempty_criteria_and_court_evaluation`; `dva_s1_relationship_close_route_requires_court_assessment_and_shared_residence`; `dva_s1_related_person_close_route_does_not_require_shared_residence`. Regressions cover empty criteria, absent court evaluation, party mismatch, route-label-only assertions and the distinct shared-residence condition.
- Shared residence is required by the close-relationship route to a domestic relationship, not by the separate related-person route. The five other domestic-relationship routes remain distinct.
- U-083 remains open: the model does not require all five factors to be considered or positively proved and does not invent judicial weighting. This is a provisional formalisation, not a final legal interpretation.

## Reverse traceability and limits

The active modules carry canonical source-unit IDs in their comments; `Main.lean` prints the four mappings in the executable inventory and states that Act 14/2021 s 2 commencement remains unresolved under the permitted source boundary. The 185-row matrix remains the structural source-to-module map; this tranche enriches four rows with semantic/proof/test evidence.

No B1–B2 AR attachment count changes: 693 nested-register units remain structurally mapped (483 AR-attached, 210 unattached, 22 multiply attached, zero unknown); the 210 unattached units remain 184 section 1 definition units plus 26 component roots. These four semantic mappings do not attach definition nodes to AR rows.

**Acceptance boundary:** A5 rows 2–5 remain Partial pending complete per-use consumer closure, source/effective-interval reconciliation and independent review. The overall 184-node A5 audit and whole-Act Stage 1 remain open. U-083, external appointment/older-person qualifications and proclamation-dependent commencement holds remain open.

**Next batch:** continue the remaining section 1 parent and nested units in enacted order after U-251's exact-head verification.
