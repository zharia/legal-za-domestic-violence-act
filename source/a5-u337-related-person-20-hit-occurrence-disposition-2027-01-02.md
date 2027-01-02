# A5 U-337 — related-person 20-hit occurrence disposition

**Date:** 2 January 2027
**Status:** STAGED — documentation-synchronised exact-head CI pending
**Candidate term:** related person
**Secondary locator:** 20 raw hits in the consolidated transcription. The hit list is used only to locate source occurrences; the source authority and legal meaning remain those in the admitted DVA/Gazette collations.

## Complete located occurrence set

| No. | Transcription locator | Statutory location | Classification / consumer |
|---:|---:|---|---|
| 1 | 230 | s 1(1), related-person-abuse definition | Operative definition component; RelatedPersonAbuse.lean and domestic-violence umbrella |
| 2 | 379 | s 1(1), harassment definition | Operative defined-term use; Harassment.lean, route-specific same-complainant/target identity |
| 3 | 412 | s 1(1), sexual-harassment definition | Operative defined-term use; SexualHarassment.lean, related person is content subject, complainant remains harassment target |
| 4 | 424 | s 1(1), sexual-harassment definition | Operative defined-term use; same sexual-harassment content route and identity binding |
| 5 | 495 | s 1(1), related-person definition | Definition parent; family OR household OR court-assessed close relationship |
| 6 | 498 | s 1(1), related-person definition | Definition continuation; court-assessed close-relationship route |
| 7 | 501 | s 1(1), related-person definition | Definition continuation; court assessment criteria |
| 8 | 503 | s 1(1), related-person definition | Definition continuation; court assessment criteria |
| 9 | 506 | s 1(1), related-person definition | Definition continuation; court assessment criteria |
| 10 | 541 | s 1(1), sexual-harassment definition | Operative defined-term use; same related-person content subject |
| 11 | 1563 | s 7(5), address protection | Operative use; Section7AddressProtection.lean, same complainant/protected-person/order identities |
| 12 | 1567 | s 7(5), address protection | Operative use; related-person protected-person route |
| 13 | 1572 | s 7(5), child safeguards | Operative use; Section7ChildSafeguards.lean, same protected-person identity and child conditions |
| 14 | 1573 | s 7(5), child safeguards | Operative use; same protected-person identity and inquiry/non-disclosure conditions |
| 15 | 1657 | s 8(5), breach considerations | Operative use; Section8BreachResponse.lean, related-person risk subject |
| 16 | 1665 | s 8(5), breach considerations | Operative use; related-person prior-harm subject; independently typed from risk subject |
| 17 | 1683 | s 9(1), weapon seizure | Operative use; Section9WeaponSeizure.lean, related-person threat target |
| 18 | 1687 | s 9(1), weapon seizure | Operative use; related-person best-interests subject; may differ from threat target |
| 19 | 1946 | s 18(1), prosecution aggravation | Operative use; Section18Prosecution.lean, related-person grievous-harm/dangerous-wound aggravator |
| 20 | 1948 | s 18(1), prosecution aggravation | Operative use; related-person weapon-threat aggravator |

## Semantic and identity disposition

The section 1 definition has three alternatives: family membership OR household membership OR a court-assessed close relationship. The separate shared/formerly-shared-residence requirement belongs to the domestic-relationship definition's close-relationship route and is not imported into the related-person definition.

Consumer-specific identity boundaries are retained:
- harassment and sexual-harassment routes distinguish complainant target from related-person subject where the statutory wording does so;
- s 7(5) binds the related person to the protected-person identity and the same protection order;
- s 8(5)(a) risk subject and s 8(5)(d) prior-harm subject are separately typed; no unsupported same-person requirement is imposed;
- s 9(1)(a) threat target and s 9(1)(b) best-interests subject remain separate; no unsupported same-target requirement is imposed; and
- s 18(1)(b)(i)–(ii) aggravating facts each require a related person relative to the same complainant, without requiring the separate aggravating features to concern one person.

## Evidence and legal boundary

Primary-source and semantic source records:
- source/section-1-related-person-definition-audit.md;
- source/b1-primary-source-reconciliation-section-1-related-person-2026-12-25.md;
- source/dva-section1-related-person-act-only-consumer-audit-2026-12-29.md;
- source/section-1-related-person-definition-section-7-address-protection-link.md.

The consumer audit records no additional operative “related person” use in ss 3, 11 or 17. The current DVA-only implementation has positive and negative identity regressions; exact-head full CI 52420449603 passed at its implementation head. The latest integrated implementation head CI 53309476159 also passed the complete Lean workflow and executable inventory.

**U-083 remains open.** This per-occurrence disposition does not resolve the legal meaning of “with regard to” and the five close-relationship criteria. The formal model retains the existing alternatives and court-assessment input without inventing a cumulative statutory test.


## Primary Gazette collation map

The exact enacted wording for each section group is available in the repository's Gazette collations:

| Located occurrences | Controlling enacted source | Gazette operation / locator |
|---|---|---|
| s 1 rows 1–10 | section 1 exact-text collations: harassment/intimidation/physical abuse; social worker through weapon; Minister through sexual harassment; and the related-person B1 record | Act 14/2021 s 2 substitutes s 1 in full; printed pp. 4–18. Relevant files include source/section-1-harassment-intimidation-physical-abuse-exact-collation.md, source/section-1-new-definitions-minister-through-sexual-harassment-exact-collation.md and source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md. |
| s 7 rows 11–14 | source/section-7-exact-gazette-collation.md | Act 14/2021 s 13; printed folios 44, 46 and 48. |
| s 8 rows 15–16 | source/section-8-exact-gazette-collation.md | Act 14/2021 s 14; printed pp. 48–50. |
| s 9 rows 17–18 | source/section-9-exact-gazette-collation.md | Act 14/2021 s 15; printed pp. 50 and 52. |
| s 18 rows 19–20 | source/section-18-exact-gazette-collation.md | Act 14/2021 s 23; printed folios 56–58; s 18(1) wording and retained/amended boundaries recorded. |

These are the controlling Gazette text records for the relevant statutory groups. The outstanding task is narrower than locating the source: map each of the 20 transcription line locators to the exact Gazette paragraph and record the current-text/source-manifest crosswalk in this U-337 register. The amendment's proclamation-dependent effective interval remains unresolved under the project source mandate and is not inferred here.

## Acceptance gates

- [x] 20 located hits enumerated by section and source line.
- [x] All operative section groups linked to current DVA-only consumer modules.
- [x] Definition alternatives and route-specific identity joins recorded.
- [x] Distinct risk, prior-harm, threat and best-interests subjects preserved.
- [x] Existing positive/negative consumer regressions identified.
- [x] U-083 interpretation hold explicitly retained.
- [x] Controlling Gazette collation identified for each of the five statutory section groups.
- [ ] Each of the 20 line locators mapped to its exact Gazette paragraph and source-manifest entry.
- [ ] Exact-head documentation-synchronised full CI for this U-337 record.

**Accounting:** U-337 is staged and adds zero to the accepted A5 term numerator until the two remaining gates pass. Current baseline remains 24/52 accepted and 28/52 open.
