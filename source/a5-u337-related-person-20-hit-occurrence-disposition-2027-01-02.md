# A5 U-337 — related-person 20-hit occurrence disposition

**Date:** 2 January 2027
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53311126591](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53311126591) passed at `e8ca3595c5fd08b67bdf8328c724105db68dd554`.
**Candidate term:** related person
**Secondary locator:** 20 raw hits in the consolidated transcription. The hit list is used only to locate source occurrences; the source authority and legal meaning remain those in the admitted DVA/Gazette collations.

## Complete located occurrence set

| No. | Transcription locator | Statutory location | Classification / consumer |
|---:|---:|---|---|
| 1 | 230 | s 1(1), defined-term label “related person abuse” | Definition label/sub-string hit, not a separate operative use of “related person”; the operative paragraph uses are separately listed below. |
| 2 | 379 | s 1(1), harassment definition | Operative defined-term use; Harassment.lean, route-specific same-complainant/target identity |
| 3 | 412 | s 1(1), harassment definition, paragraph (h)(iii) | Operative defined-term use; Harassment.lean, related person is included in the belief-of-harm alternative. |
| 4 | 424 | s 1(1), harassment definition, paragraph (i)(iv) | Operative defined-term use; Harassment.lean, related person is included in the belief-of-harm alternative. |
| 5 | 495 | s 1(1), related-person definition | Definition parent; family OR household OR court-assessed close relationship |
| 6 | 498 | s 1(1), defined-term label “related person abuse” | Definition label/sub-string hit, not a separate operative use of “related person”; the operative paragraph uses are separately listed below. |
| 7 | 501 | s 1(1), related-person-abuse definition, paragraph (a) | Operative use; RelatedPersonAbuse.lean, threatened violence/property damage to a related person. |
| 8 | 503 | s 1(1), related-person-abuse definition, paragraph (b) | Operative use; RelatedPersonAbuse.lean, threat directed at a related person. |
| 9 | 506 | s 1(1), related-person-abuse definition, paragraph (c) | Operative use; RelatedPersonAbuse.lean, threat by a related person against the complainant. |
| 10 | 541 | s 1(1), sexual-harassment definition, paragraph (b)(ii) | Operative use; SexualHarassment.lean, related person is the subject of the content, complainant remains the harassment target. |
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

## Locator correction — 2 January 2027

The line-level source text was checked against the repository transcription. Three important distinctions are now explicit: line 230 is the “related person abuse” defined-term label; lines 498 and 230 are definition labels, not separate operative uses of the defined term “related person”; lines 412 and 424 are harassment paragraphs (h)(iii) and (i)(iv), not sexual-harassment provisions. The actual related-person operative routes in s 1 include the harassment paragraphs, the three related-person-abuse paragraphs and sexual-harassment paragraph (b)(ii). This correction prevents a heading/sub-string hit from being counted as an additional operative consumer.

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


## Primary-source occurrence crosswalk

| Locator | Exact statutory marker | Primary Gazette collation |
|---:|---|---|
| 230 | s 1(1)(fB), defined-term label “related person abuse” | Act 14/2021 s 2, printed pp. 14–16; section-1 Minister-through-sexual-harassment exact collation |
| 379 | s 1(1), harassment (a)(ii) | Act 14/2021 s 2, printed pp. 10–12; harassment/intimidation/physical-abuse exact collation |
| 412 | s 1(1), harassment (h)(iii) | Act 14/2021 s 2, printed pp. 10–12; same collation |
| 424 | s 1(1), harassment (i)(iv) | Act 14/2021 s 2, printed pp. 10–12; same collation |
| 495 | s 1(1), “related person” definition parent | Act 14/2021 s 2, printed pp. 14–16; Minister-through-sexual-harassment exact collation |
| 498 | s 1(1), defined-term label “related person abuse” | Act 14/2021 s 2, printed pp. 14–16; same collation |
| 501 | s 1(1), related person abuse (a) | Act 14/2021 s 2, printed pp. 14–16; same collation |
| 503 | s 1(1), related person abuse (b) | Act 14/2021 s 2, printed pp. 14–16; same collation |
| 506 | s 1(1), related person abuse (c) | Act 14/2021 s 2, printed pp. 14–16; same collation |
| 541 | s 1(1), sexual harassment (b)(ii) | Act 14/2021 s 2, printed pp. 14–16; same collation |
| 1563 | s 7(5)(a) | Act 14/2021 s 13(c), printed folio 48; section-7 exact Gazette collation |
| 1567 | s 7(5)(b) | Act 14/2021 s 13(c), printed folio 48; same collation |
| 1572 | s 7(5)(c), first related-person occurrence | Act 14/2021 s 13(c), printed folio 48; same collation |
| 1573 | s 7(5)(c), second related-person occurrence | Act 14/2021 s 13(c), printed folio 48; same collation |
| 1657 | s 8(5)(a) | Act 14/2021 s 14(b), printed pp. 48–50; section-8 exact Gazette collation |
| 1665 | s 8(5)(d) | Act 14/2021 s 14(b), printed pp. 48–50; same collation |
| 1683 | s 9(1)(a) | Act 14/2021 s 15, printed pp. 50 and 52; section-9 exact Gazette collation |
| 1687 | s 9(1)(b) | Act 14/2021 s 15, printed pp. 50 and 52; same collation |
| 1946 | s 18(1)(b)(i) | Act 14/2021 s 23(a), printed pp. 56–58; section-18 exact Gazette collation |
| 1948 | s 18(1)(b)(ii) | Act 14/2021 s 23(a), printed pp. 56–58; same collation |

The line numbers are locators in the repository transcription; the statutory marker and Gazette operation/page group are the source crosswalk. The existing exact-text collations reproduce the enacted wording and record their transcription comparison. This crosswalk does not determine commencement/effective intervals, which remain subject to the project mandate.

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
- [x] Each of the 20 line locators mapped to its exact statutory subsection/paragraph and controlling Gazette operation/page group.
- [x] Source-manifest/version record reconciled for s 1, s 7(5), s 8(5), s 9(1) and s 18(1) via source/dva-provision-version-interval-register.md; proclamation-dependent effective intervals are explicitly unresolved under the project mandate and are not inferred.
- [x] Exact-head documentation-synchronised full CI for this U-337 record — run 53311126591 passed all gates, including executable model inventory.

**Acceptance:** U-337 closes the related-person candidate term: all 20 located occurrences are classified, including the two definition-label substring hits, and the operative use groups are linked to their DVA-only consumers. The current A5 baseline advances from 25/52 to **26/52 accepted; 26/52 remain open**. U-083 remains a separate legal interpretation hold.
