# B2 nested-unit semantic review — AR-068, section 12

**Review date:** 30 December 2026  
**ActRule row:** AR-068, s 12(1)–(3)  
**Nested units:** `DVA:component:s-12`; `DVA:s-12:L1804:1`; `DVA:s-12:L1806:a`; `DVA:s-12:L1809:b`; `DVA:s-12:L1812:c`; `DVA:s-12:L1817:2`; `DVA:s-12:L1820:3`; `DVA:s-12:L1814:conclusion`.  
**Primary source/version records:** `source/section-12-exact-gazette-collation.md`; `source/b1-primary-source-reconciliation-section-12-2026-12-24.md`; `source/section-12-versioned-jurisdiction-formalisation-2026-12-23.md`.  
**Verification:** exact-head full CI [52658319219](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52658319219) passed all gates, including executable model inventory. Subsequent bounded respondent-residence regression CI [52658039014](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52658039014) also passed. The original catalogue exactness tranche is included in the later accepted run.

## 1. Source/version disposition

Original s 12(1)–(2) is the historical version. Act 14/2021 s 18 substitutes subsections (1) and (2) only; subsection (3) is retained. Act 14/2021 s 28(1) makes commencement of the substituted provisions proclamation-dependent. The effective interval is unresolved under the binding permitted-source boundary; no proclamation-derived date is assigned.

The original Act 116/1998 printed p. 16 image and Act 14/2021 printed p. 54 image were visually inspected against the versioned collation. The original text has eight territorial connections: complainant permanent/temporary residence, business and employment; respondent residence, business and employment; and cause of action. The substituted text has eleven: five complainant connections, five respondent connections and cause of action. The no-specific-minimum-period rule is limited to original s 12(1)(a), and extends to substituted paragraphs (a) and (b), not (c). Section 12(3)'s Republic-wide enforceability is retained.

## 2. Nested-unit disposition

| Nested unit | Source proposition and legal effect | Active model correspondence | Semantic/regression disposition |
|---|---|---|---|
| `DVA:component:s-12` | Section heading / navigation component only. | No independent predicate; its operative children are mapped below. | Correctly treated as non-operative structural root, not forced into a separate proposition. |
| `DVA:s-12:L1804:1` | Parent jurisdiction rule: a qualifying court in any listed territorial area has jurisdiction to grant a DVA protection order. | `DVASection12CourtHasJurisdiction`, `DVASection12BasisAllowed`, `DVASection12JurisdictionFacts.courtTextVersion`, and `DVASection1CourtQualifiesForVersion` in `DVAActOnly/Court.lean`. The court-definition version is a separate input from the s 12 territorial-text version. | Requires a court qualifying under the explicitly selected s 1 text state and at least one permitted s 12 connection matching the court area. Regressions prove the original family-court alternative is rejected under both later court definitions, and the district-magistrates-court class is admitted under the 2008 and 2021 states. Original and substituted catalogues are finite, duplicate-free and extensionally exact (8 and 11 respectively); each has an explicit length, no-duplicates and exact-membership theorem. |
| `DVA:s-12:L1806:a` | Complainant-side territorial alternatives. | `DVAActOnly/Section12ComplainantLink.lean`; `DVASection12ComplainantConnectionQualifies`. | All four original and five substituted bases have positive regressions. Same DVA-defined complainant identity, version permission and matching court-area connection are bound. Original-version study is rejected. |
| `DVA:s-12:L1809:b` | Respondent-side territorial alternatives. | `DVAActOnly/Section12RespondentLink.lean`; `DVASection12RespondentConnectionQualifies`. | All three original (residence, business, employment) and five substituted bases have positive regressions; the original undifferentiated residence constructor is separately rejected under the substituted version. Same DVA-defined respondent identity, linked complainant/relationship evidence, version permission and matching court-area connection are bound. Original-version study and split respondent-residence alternatives are rejected. |
| `DVA:s-12:L1812:c` | Independent cause-of-action territorial connection. | `DVASection12BasisAllowed` and `DVASection12CourtHasJurisdiction` with `.causeOfAction`. | Positive and court-area mismatch regressions. The route is not forced through either party-definition bridge. |
| `DVA:s-12:L1814:conclusion` | Unnumbered operative consequence: a court within an area identified by any paragraph (a)–(c) has jurisdiction to grant a protection order under the Act. | The existential allowed-and-matching-basis clause in `DVASection12CourtHasJurisdiction`; projection theorem `dva_s12_jurisdiction_requires_at_least_one_geographic_basis`. | The conclusion is explicitly represented and is not mistaken for a fourth territorial connection. |
| `DVA:s-12:L1817:2` | No specific minimum period is required for the specified party connections. | `DVASection12NoMinimumPeriodRuleApplies`, keyed by text version, party and actual basis. | Positive regressions cover every original complainant basis and every substituted complainant/respondent basis; negative boundaries reject original respondent connections, original study, and cause-of-action under both versions. This does not impose a residence duration threshold elsewhere. |
| `DVA:s-12:L1820:3` | Nationwide enforceability of a protection order made under the DVA. | `DVASection12EnforceabilityCompliant` and `dva_s12_3_DVA_protection_order_enforceable_throughout_republic`. | Positive and negative implication regressions. Kept distinct from jurisdiction to grant an order under subsection (1). |

## 3. Semantic boundary and residual risk

The model does not import the Magistrates' Courts Act or external court-area law. Whether a particular institution qualifies as a DVA court remains represented by the DVA section 1 qualification facts, with external institutional criteria opaque. Whether a particular residence, business, employment, study place or cause-of-action location lies within a court area is an evidence proposition, not inferred geography. The explicit text-version parameter does not decide the date on which the substituted text became operative.

The s 12 party bridges now bind their selected location to the same DVA-defined party identity. They do not establish external evidential sufficiency for the location itself. The cause-of-action route remains a distinct location proposition. The s 12(2) predicate is connection-specific and does not create a duration rule for paragraph (c). The s 12(3) rule is an enforceability proposition, not a grant-jurisdiction shortcut.

## 4. Acceptance state

This review maps all eight AR-068 nested units to source/version operations and active Lean declarations, and records bounded positive/negative regression coverage. It does not close AR-068 or Stage 1. Remaining gates are:
- exact-head full CI, including executable inventory;
- full source/version and effective-interval reconciliation under the permitted corpus;
- evidential adequacy and court-area proof obligations for concrete cases;
- bidirectional source-unit-to-declaration/proof/test traceability; and
- independent South African legal review.

No external commencement instrument or external court-area law is imported.


## 5. Verification update — 30 December 2026

The nested review's respondent bridge was tightened after identifying that the original undifferentiated respondent-residence basis lacked its own bridge-level positive test and its amended-version rejection lacked an explicit test. Both are now present and exact-head CI [52658039014](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52658039014) passed. The original eight-entry catalogue now has explicit duplicate-free and extensional-exactness theorems; exact-head CI [52658319219](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52658319219) passed. These close the identified bounded regression gaps, not AR-068 or Stage 1. Remaining AR-068 gates: complete source/version and effective-interval disposition within the permitted corpus; evidence adequacy for real court-area connections; bidirectional source-unit-to-declaration/proof/test traceability; and independent South African legal review. The substituted commencement interval remains unresolved by design.


## 6. Independent court-definition version correction — 30 December 2026

A deeper consumer audit found that the section 12 parent predicate and both party bridges had silently selected the latest section 1 court definition. This conflated the original section 1 definition, Act 31 of 2008 Schedule 1 item 1, and Act 14 of 2021 s 2. The model now carries `courtTextVersion` independently from `textVersion` in `DVASection12JurisdictionFacts`. The parent jurisdiction predicate, both party bridges and the core theorem use `DVASection1CourtQualifiesForVersion` with that explicit field. Section 4 and section 4 capture fixtures were updated; historical section 12 fixtures use the 2008 court definition, while substituted section 12 fixtures use the 2021 court definition. Direct regressions cover original family-court inclusion, later removal, and the district-magistrates-court criterion in the 2008 and 2021 texts.

Intermediate exact-head CI failures identified omitted `courtTextVersion` record fields and a stale core theorem return type. The final exact-head full CI [52676418166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52676418166) passed every gate, including full Lean build and executable inventory. The version-conflation defect is accepted as a bounded correction. AR-068 remains open for the remaining source/effective-interval/evidence and bidirectional traceability gates, plus independent South African legal review.
