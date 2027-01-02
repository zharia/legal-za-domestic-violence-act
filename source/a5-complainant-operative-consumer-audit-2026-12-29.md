# A5 — DVA-defined complainant operative-consumer audit

**Date:** 29 December 2026  
**Status:** U-355 ACCEPTED — 210/210 literal hits classified; full code-head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed  
**Scope:** DVA Act 116/1998 and its amendments only. No external enactment supplies the definition or any additional complainant test.

## Source-first discovery boundary

The repository's whole-Act transcription was used only as a locator to identify sections containing the word “complainant”. Every accepted model link must be tied back to the primary Gazette/Act source units already admitted by the source manifest and section-level collations. The transcription is not treated as independent legal authority. A5 is not closed merely because a word search or a Lean build succeeds.

## Consumer links now represented

| DVA provision | Active model link | Disposition |
|---|---|---|
| s 2 | `DVAActOnly.Section2Assistance` | SAPS assistance/notice facts consume DVA complainant evidence and same-person identity. Exact-head CI passed within code head `b54bea35ab0d757fdc0c357d15c3d42d77324847`, run [52507473410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52507473410). |
| s 3(1)–(3) | `DVAActOnly.Section3ArrestAssistance` | Both arrest predicates consume DVA complainant evidence and bind the same person; s 3(3) inherits through the arrest route. Exact-head CI passed at `95e72...`, run [52508319679](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52508319679). |
| s 4(1)–(7) | `DVAActOnly.Section4Applications` and related section 4 modules | Direct, representative and child-in-care routes retain their previously accepted complainant links. The independent s 4(4) route additionally requires a DVA-defined court and same destination-court identity; exact-head CI [52507473410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52507473410) passed. |
| s 4A | `DVAActOnly.Section4AResidenceDefinitionLink` | Existing complainant identity link remains part of the joint-residence notice/threshold composition. |
| s 5–6 | `DVAActOnly.RespondentDomesticViolenceEvidenceLink` and `DVAActOnly.Section5And6ProtectionOrders` | The respondent/domestic-violence bridge now composes `DVASection1RespondentComplainantDefinitionLinkQualifies`; s 5 and s 6 bind the application identity to `DVASection1ComplainantPersonIdentity`. Direct complainants and child-in-care complainants are distinguished: respondent relationship/DV evidence remains tied to the primary complainant while the application identity can be the child. Positive and negative s 5/s 6 child-in-care regressions are included. |
| s 5B | `DVAActOnly.Section5BDirectedParticulars` | Provider-direction gateway now requires DVA complainant qualification and identity match. |
| s 7(1)(c)–(e), s 7(3) | `DVAActOnly.Section7ProhibitionRoutes`, `Section7SharedResidenceHousingPayments`, `Section7ResidenceDefinitionLink` | Prohibition context and shared-residence/payment route now carry DVA complainant evidence and same-person identity. |
| s 8(3) | `DVAActOnly.Section8WarrantLifecycle` | Further-warrant affidavit/recipient identity is bound to DVA complainant evidence. |
| s 10 | `DVAActOnly.Section10Variation` | Variation application requires DVA complainant qualification and identity match, including when the complainant is the applicant. |
| s 13(2) | `DVAActOnly.Section13ServiceAndFees` | When the fee beneficiary role is complainant, the model requires DVA complainant qualification, same-person identity and beneficiary identity. Respondent fee route remains separate. |


## U-336 occurrence reconciliation — complainant

The U-336 line-level locator records **210** raw hits in the repository consolidated transcription: **94** in s 1 definition text, **112** in operative DVA sections, **2** in front-matter/table-of-contents headings, and **2** in appended Schedule/Laws Amended text. The latter four are non-operative DVA occurrences. The 94 s 1 hits are covered by the accepted 184/184 semantic source-node audit; they are not additional semantic nodes. The 112 operative section hits are disposed as follows:

| Section | Hits | Consumer disposition |
|---|---:|---|
| s 2 | 6 | SAPS assistance/notice; same-person complainant identity in Section2Assistance |
| s 2A | 2 | functionary reporting trigger; protected-person evidence is bound to protectedPersonIdentity and the complainant-possibility proposition concerns that same person |
| s 3 | 8 | arrest assistance and same-person complainant evidence |
| s 4 | 8 | direct, representative and child-in-care application routes; application identity distinguished from primary complainant identity |
| s 4A | 12 | residence-monitoring notice/threshold composition |
| s 5 | 9 | interim-order application; complainant identity and child-in-care distinction |
| s 5B | 5 | electronic provider-direction gateway; DVA complainant qualification and identity match |
| s 5C | 2 | two complainants and both complainant identities bound in reciprocal/existing-order route |
| s 6 | 16 | final-order route; same complainant and child-in-care identity boundaries |
| s 7 | 16 | prohibition, shared-residence and payment routes |
| s 8 | 9 | further-warrant affidavit/recipient identity |
| s 10 | 3 | variation application and complainant/applicant identity |
| s 11 | 2 | attendee/support-person class; DVA wording does not require an individual complainant identity join |
| s 12 | 1 | territorial connection; original and substituted party-specific connections are identity-bound |
| s 13 | 3 | fee beneficiary role; complainant qualification, same-person identity and beneficiary identity |
| s 18 | 2 | prosecution safeguard; individual complainant qualification and same-person identity |
| s 18B | 6 | complainant is a category of required directive subject matter, not a specific case complainant |
| s 19 | 2 | complainant is an enumerated recipient category; DVA does not prescribe individual legal-aid eligibility/administration |

The exact line numbers, nearest subsection/paragraph marker paths, excerpts and per-line multiplicity are in `source/a5-u336-high-volume-occurrence-locator-index-2027-01-02.md`. The section-level source reconciliation files and consumer modules are cross-referenced in `source/a5-u336-high-volume-definition-consumer-classification-2027-01-02.md`. All 112 operative non-section-1 hits fall within sections with accepted B1 primary-source collations and have a typed consumer disposition; the 94 section 1 hits are covered by the accepted 184/184 semantic source-node audit. The two TOC and two Schedule/Laws Amended hits are non-operative DVA text. The two s 2A hits are included: the protected-person evidence is bound to `protectedPersonIdentity`, and the complainant-possibility proposition concerns that same protected person. Every occurrence line is assigned to a section/context and a consumer class or non-operative category. This is the bounded U-355 complainant term disposition. It does not close the other 12 A5 terms or certify independent legal interpretation.

## Current verification

The section 12 complainant/respondent territorial bridges were expanded to cover all original and substituted party-specific connections; exact-head full CI [52650612999](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52650612999) passed. The latest accepted integrated code head is `b4d7af62c233348d1cc2b619ae6d742c3cb3a3aa`; exact-head full CI [52651897426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52651897426) passed whitespace, proof-hole, Lake, full Lean build and executable model inventory after integrating the s 1 parent-child complainant relationship link.

## Remaining A5 consumer review

The residual section-level locator hits are now being disposed provision-by-provision. Section 5C(2) expressly consumes two DVA-defined complainants and binds both complainant identities in `DVAActOnly/Section5CExistingAndReciprocalOrders.lean`; its positive/negative scenario fixtures are recorded in the s 5C source note. Section 12(1)(a)'s five substituted and four original complainant territorial connections are now linked to the DVA s 1 complainant predicate and same-person identity in `DVAActOnly/Section12ComplainantLink.lean`; the respondent bridge covers all five substituted and three original respondent connections in `DVAActOnly/Section12RespondentLink.lean`. Original-version study is rejected for both parties; exact-head full CI [52650612999](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52650612999) passed. The s 1 parent/parental-responsibility route now joins both parties to the same under-18 child and the same relationship record used by the direct complainant in `DVAActOnly/ParentChildRelationshipComplainantLink.lean`; exact-head full CI [52651897426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52651897426) passed. Source notes: `source/dva-section12-complainant-territorial-connection-2026-12-29.md`; `source/dva-section1-parent-child-relationship-consumer-link-2026-12-30.md`. Section 11 uses complainant only as an attendee/support-person class and does not assert an individual complainant identity; its attendance model preserves the separate support-person count and no individual complainant join is required by the DVA wording. Sections 18B(2)(a)–(d) use complainant as a category of required directive subject matter, not a specific case complainant; those statutory topic classes are represented in `DVAActOnly/Section18BDirectives.lean`, while actual directive content remains excluded. Section 19(1)(c) names complainant as a recipient category; the category is enumerated in `DVAActOnly/Section19Regulations.lean`, and its individual legal-aid eligibility/administration is not prescribed by the DVA text. The s 18(1) prosecution safeguard is an individual complainant use and is already linked to `DVASection1ComplainantQualifies` and same-person identity by `DVASection18ComplainantIdentityLinked` in `DVAActOnly/Section18Prosecution.lean`. These are bounded consumer dispositions, not overall A5 closure. Remaining work: source-first B1 nested-unit reconciliation, verify every disposition against exact permitted source units, reconcile all 52 definition terms and reverse traceability, and complete independent legal review.
