# Section 5B(6) provider challenge and evidence continuity

**Date:** 24 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, s 5B(6), as inserted by Act 14 of 2021 s 10 and effective 14 April 2023. This increment is confined to the Act-level provider challenge and evidence-record contracts.

## Task 1 — provider identity across the removal-order challenge

The initial s 5B(6)(a) model already linked the removal/disable-access order recipient to the provider whose service hosts or discloses the relevant communication. The challenge model, however, treated service on the provider, the provider's application, and notification of the court's outcome as separate booleans.

Added `Section5BRemovalChallengeProviderIdentityLink`. It now requires continuity between:
- the provider to whom the removal order was directed;
- the provider on whom the order was served;
- the provider applying to vary or set aside that order; and
- where the court varies or sets aside the order, the provider informed of the outcome.

The link also retains the existing fourteen-day application limit, prescribed-affidavit filing condition, prompt court consideration, and good-cause requirement for variation/set-aside. Outcome notification is required by the linked predicate only on the variation/set-aside branch.

Regression coverage includes a compliant same-provider challenge and rejection of an application by a different provider.

## Task 2 — further affidavit identity in the challenge record

The existing s 5B(6)(c) predicate required an additional affidavit actually received by the court to form part of the record, but did not correlate the received affidavit with the record item.

Added `Section5BRemovalChallengeEvidenceLink` and `Section5BRemovalChallengeEvidenceLinkedCompliant`. Where further affidavit evidence is received, the model now requires both record inclusion and identity equality between the affidavit and the record entry. A positive case and a wrong-record-item negative regression are included.

This is an item-correlation contract only. It does not prove authorship, authenticity, admissibility, truth, evidential weight, or the accuracy of a real court record. It does not make the court's request for further evidence mandatory.

## Files and commits

- `DomesticViolence/ElectronicCommunications.lean`: `e5e9adc0de69d8024dc4a5b237f84f39a05697b0`
- `DomesticViolence/Verification.lean`: `ef01425b9255bd62debe934d0d13ad37d8e20964`

## Verification

Exact-head CI for `ef01425b9255bd62debe934d0d13ad37d8e20964` has not yet been confirmed. The prior passing workflow [51672818537](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51672818537) applies to the earlier code head `d13fa8c8fa5796652ce042cbad96d31451620e96`, not this increment. Acceptance is withheld pending exact-head whitespace, proof-hole, Lake, Lean build, and executable model inventory results.

## Remaining boundaries

The model still does not establish real-world provider identity, actual service, actual court notification, or operational compliance. Prescribed forms/manner and external tariff details remain dependencies rather than invented Act-level content. Whole-Act source authority, commencement, and bidirectional traceability remain open.

## Conditionality refinement

A follow-up review corrected the provider identity contract so that its identity equalities activate only when the provider actually applies to vary or set aside the removal order. With no application, the identity fields are inactive and do not create a fictional procedural obligation. Outcome-recipient continuity remains conditional on the court issuing a variation/set-aside order. A regression accepts an uninvoked challenge route with otherwise unrelated identity tokens.

Code commits: `d95066c9f3797ed7e5b0f890dff6aedcdfb5f925` and `21ac9eaf39fe161a3ed08cb1a54daf60bfad4710`. The exact-head CI for the refined code is pending.

