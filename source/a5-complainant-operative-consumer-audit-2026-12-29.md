# A5 — DVA-defined complainant operative-consumer audit

**Date:** 29 December 2026  
**Status:** Partial closure; remaining operative consumer scan open  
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

## Current verification

Latest code head for the above batch: `1194036488f5ef7981f2b1a46958cc5a7ebb2759`. Exact-head workflow [52511405872](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52511405872) has passed whitespace validation, proof-hole rejection, Lake resolution and the full Lean build. Executable model inventory is still running; this batch is not accepted until that step passes.

## Remaining A5 consumer review

The remaining section-level locator hits requiring explicit disposition are s 5C, s 11, s 12, s 18, s 18B and s 19, plus any complainant use discovered in the B1 nested source-unit register. For each, decide from the enacted text whether the occurrence is (a) an individual complainant identity that must be linked, (b) a category-level statutory reference, or (c) already linked transitively through a section 4/5/6 order/application. Record the exact source-unit and active model/proof or a reasoned non-individual disposition. Do not close A5 until this residual set is resolved and the complete 52-term definition-consumer matrix is reconciled.
