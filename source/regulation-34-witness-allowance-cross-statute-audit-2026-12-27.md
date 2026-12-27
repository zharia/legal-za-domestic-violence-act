# Regulation 34(2): witness financial assistance cross-statute audit

**Date:** 27 December 2026  
**Primary DVA source:** Government Gazette 48428, Regulation 34(2), Regulation 34(1).  
**Cross-statute source:** Magistrates' Courts Act 32 of 1944, section 51bis.  
**Status:** Section 51bis civil-witness allowance branch formalised; broader Regulation 34(2) incorporation remains open for any other applicable Magistrates' Courts Act witness provisions.

## Source rule

Regulation 34(2) provides that the Magistrates' Courts Act provisions apply to financial assistance for a witness attending proceedings under the Domestic Violence Act. Section 51bis authorises a tariff of allowances for witnesses in civil proceedings and for a person necessarily required to accompany such a witness on account of youth or infirmity (including infirmity due to old age or another infirmity). Section 51bis(3) preserves the court's power to order that no allowance, or only a portion of the prescribed allowance, be paid.

Official sources:

- [Domestic Violence Regulations, 2022, GG 48428 (14 April 2023), Regulation 34](https://justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf)
- [Magistrates' Courts Act 32 of 1944, section 51bis](https://www.justice.gov.za/legislation/acts/1944-032.pdf)
- [Department of Justice witness-fees guidance](https://justice.gov.za/vg/witness.html)

## Formal model

Implemented in `DomesticViolence/RegulationSemantics.lean`:

- `Regulation34WitnessAllowanceClaimant` distinguishes the witness from a necessary companion.
- `Regulation34WitnessAllowanceEvent` binds the claimant to a positive case, proceeding and witness identity; requires attendance at the identified DVA proceeding; and limits this tariff branch to a proceeding classified as civil.
- A companion must be a different identified person and must be necessarily required on the statutory youth/infirmity ground. Mere accompaniment is insufficient.
- The section 51bis tariff instrument and provision are identified separately and joined to their record identities. The source locator, source origin, authenticity assessment and effectiveness on the attendance date must be recorded.
- The tariff amount is a parameter supplied by the evidenced applicable instrument; no historical amount is hard-coded as permanent law.
- The court's statutory discretion is represented: a no-allowance order requires zero payable; a partial-allowance order requires an amount below the prescribed tariff; absent either reduction, the prescribed amount is used.

Positive and negative regressions are in `DomesticViolence/Verification.lean`. They cover the witness path, necessary-companion path, missing companion ground, a non-civil proceeding incorrectly routed through the section 51bis civil-witness tariff, a positive payment despite a no-allowance order, a purported partial award equal to the full tariff, stale tariff effectiveness, a mismatched tariff-record key and an unrelated source instrument.

## Boundary and outstanding work

This is deliberately a bounded model of the section 51bis civil-witness tariff branch. It does not claim that section 51bis exhausts every Magistrates' Courts Act provision potentially relevant to witnesses in every category of DVA proceeding. The broader Regulation 34(2) cross-reference still requires a proportionate review of the other potentially applicable witness provisions and any relevant current tariff instruments. External payment, actual attendance and the authenticity of source documents remain facts to be evidenced by the implementing system, not facts proved by Lean.

The initial Lean failures were caused by using an `if` expression over proposition-valued court-decision fields, for which Lean correctly demanded unavailable decidability instances. The predicate was rewritten as propositional implications, preserving the three legal branches without introducing a false decidability assumption. Failed runs 52048061072, 52048116117, 52048190115 and 52048225332 remain in Actions history. At code head `5f18b4756d611c7a5fd654b6d87d2dd6c0d21fe7`, the pinned Lean build and proof-hole scan passed; executable model inventory run 52048474339 was still running when this note was written.