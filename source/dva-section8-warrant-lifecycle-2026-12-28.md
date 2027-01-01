# DVA section 8(1)–(3) — warrant authorisation and lifecycle

**Date:** 28 December 2026  
**Provision:** DVA s 8(1)–(3); s 8(1) substituted by Domestic Violence Amendment Act 14 of 2021, s 14(a), with effect from 14 April 2023  
**Primary source:** DVA 116 of 1998, as amended; Act 14 of 2021, GG 45824, printed folio 48

## Statutory structure

- **s 8(1):** whenever a court issues a protection order under s 5(2) or s 6, it must make an order authorising issue of a warrant of arrest in the prescribed form and suspending execution of that warrant subject to compliance with any s 7 prohibition, condition, obligation or order.
- **s 8(2):** the warrant remains in force unless the protection order is set aside or the warrant is cancelled after execution.
- **s 8(3):** the clerk must issue the complainant a second or further warrant where the complainant files a prescribed-form affidavit stating that the further warrant is required for protection and the existing warrant has been executed and cancelled or lost/destroyed.

## Lean implementation

Added `DVAActOnly/Section8WarrantLifecycle.lean` and integrated it into `DomesticViolenceActCore.lean`.

### Subsection (1)

The model distinguishes the protection-order source (s 5(2) or s 6), the court, the mandatory warrant-authorisation order and the mandatory execution-suspension order. If a warrant is issued, its identity and prescribed-form condition are retained, and execution suspension is linked to compliance with the s 7 terms.

### Subsection (2)

The warrant status model binds the warrant to its protection order. It remains in force while the protection order has not been set aside and the warrant has not been cancelled after execution. Cancellation under this paragraph requires prior execution.

### Subsection (3)

The further-warrant duty is triggered by a complainant affidavit in the prescribed form stating that a further warrant is required for protection, together with either statutory existing-warrant state: executed and cancelled, or lost/destroyed. The model requires a DVA-defined clerk attached to the protection-order court and binds the new warrant to the same complainant, respondent and protection order, with a distinct warrant identity.

## Scope exclusions

The prescribed forms and the external Magistrates' Courts Act section 13 appointment rule remain opaque. No external warrant form, court procedure or administrative instrument is formalised.

## Verification

Implementation commits include `ce4d134ab1cf55996ec78c849ff2dfb81994cacf`, `450c8672d8adc645427dfb7fe02e4005e2ce26a4`, `e1db6b9c8c69cb4520ecb444c578b4b59a9516e2`, and `148f7a99eee298110f64b44c61d1c08b23472c0c`. Core integration commits include `6ed3e16ec56ee1838917d50b34bba2876374351b` and `93abf179fce871159ffdd611487f5e5cde2623b8`. The s 8(3) model composes the existing `DVASection8FurtherWarrantDutySatisfied` with protection-order court and same-party identity joins rather than duplicating the existing clerk-duty structure.  
Exact-head full CI [52297023445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52297023445) passed at code head `7813146e117cd4f75d47577f4252fa50c9542529`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Primary source

Domestic Violence Act 116 of 1998, s 8; Domestic Violence Amendment Act 14 of 2021, s 14(a), GG 45824, printed folio 48: https://www.justice.gov.za/legislation/acts/2021-014.pdf


## A5 complainant affidavit identity — section 8(3) (29 December 2026)

The s 8(3) trigger requires the complainant to file the prescribed affidavit. The existing further-warrant lifecycle bound the protection order, existing warrant, new warrant recipient, respondent and court, but did not record the affidavit's filer identity. Added `affidavitComplainantIdentity` to `DVASection8FurtherWarrantIdentityFacts` and require it to equal the same `complainantIdentity` when the s 8(3) trigger is satisfied. Added a projection theorem and a negative regression rejecting an affidavit attributed to another person. The no-trigger route remains unaffected. Implementation commit: `35bef3091bbbf16cdb0d88435f1d8d95748f56e5`. Exact-head full CI pending.


## Verification correction

The first exact-head run [52435617183](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52435617183) passed whitespace, proof-hole, Lake and Lean build checks but failed executable inventory because the new negative example preceded its private fixture declaration. Moved the negative affidavit-filer substitution example after the fixture at `2c74289a19a986dfd6d0e41d8d4e2fcd1d031a9a`. Exact-head CI for the corrected placement is pending.


## Acceptance of s 8(3) complainant affidavit identity

Exact-head full CI [52435855688](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52435855688) passed at code head `2c74289a19a986dfd6d0e41d8d4e2fcd1d031a9a`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The affidavit filer is bound to the same complainant when the further-warrant trigger applies; the mismatched-filer negative regression passes. **Accepted.**


## Section 8(1) source/context regression audit — 29 December 2026

The source text expressly covers protection orders issued under s 5(2) or s 6. The section 1 `issueSource` enum distinguishes `.section5Interim` from `.section6Final`; `termUsedInSection6` is a use-context flag, and the s 8 use must not be treated as a s 6 use-context. Existing positive fixtures already covered both source variants. Added a negative regression rejecting a s 8 context record incorrectly marked `termUsedInSection6 := True`. The first attempt's executable inventory failed on a fixture unfolding typo; the corrected code commit `8599a4c05a6f5928e683dea3f6e01f58daa2eaf7` passed exact-head full CI [52619939691](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52619939691), including the DVA-only boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. No statutory source defect was found. This closes only the context-boundary regression increment, not AR-055 or the full s 8 lifecycle semantic/source/version/reverse-traceability review.


## Section 8(1)–(2) regression follow-through — 29 December 2026

The s 8(1) model retains positive fixtures for both s 5 interim and s 6 final protection-order sources. A negative use-context boundary test passed exact-head full CI [52619939691](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52619939691). Further s 8(1) tests reject omission of either mandatory authorisation or execution-suspension order, and affirm that execution is not suspended when s 7 terms are not complied with; exact-head full CI [52620398219](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52620398219) passed. Section 8(2) now has a positive set-aside termination route in addition to the existing cancellation-after-execution route; exact-head full CI [52620894695](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52620894695) passed at `048457eb09915e5a44f78edacbbd531472168a8e`. These are bounded regression acceptances only; the full AR-055 source/version/semantic/reverse-traceability review remains open.


 
## Supersession — section 8(1) section 6 final-order route restored (1 January 2027)

The 29 December 2026 “source/context regression audit” above contained an incorrect interpretation. It treated `termUsedInSection6 := True` as an invalid s 8 use-context, even though the enacted s 8(1) expressly covers protection orders issued in terms of s 5(2) **or s 6**. The older negative regression therefore over-constrained the s 6 route and is superseded.

The correct distinction is the s 1 source constructor: `.section5Interim` must not be marked as a section 6 use-context; `.section6Final` is valid in that context. U-191 removes the extra negative condition from the s 8(1) predicate, changes the section 6 fixture to `termUsedInSection6 := True`, converts the former negative regression to positive, and adds a negative regression for a section 5 interim order incorrectly marked as section 6 context. See `source/b2-s8-1-final-order-coverage-2027-01-01.md`. This correction supersedes the conclusion in the historical paragraph above; it does not erase the record of the prior modelling error.


 
**U-191 acceptance — 1 January 2027:** The correction is implemented in `DVAActOnly/Section8WarrantLifecycle.lean`, `DVAActOnly/Section8BreachResponse.lean` and the active-core projection. The primary section 6 fixture and breach-response fixture now use `termUsedInSection6 := True`; the section 5 interim fixture remains false. The wrong-order regression also uses the valid section 6 context, and a separate negative regression rejects an interim order marked as section 6 context. Exact-head full CI [53195627093](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53195627093) passed at code head `341666ad568b3103953b86c10ae26501db194156`, including the full Lean build and executable model inventory. **U-191 closed.**
