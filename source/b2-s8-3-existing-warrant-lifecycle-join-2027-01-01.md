# Batch 16B/16C — section 8(3) further warrant bound to the existing issued warrant lifecycle

**Date:** 1 January 2027  
**Provision:** DVA s 8(3)  
**Module:** `DVAActOnly/Section8WarrantLifecycle.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 8(3) further-warrant identity predicate already required a positive existing-warrant identity, matching protection-order identity, complainant and respondent identities, and a distinct further-warrant identity. It did not require the identified existing warrant to resolve to the same warrant in a compliant s 8(1) authorisation / s 8(2) status lifecycle, nor prove that this warrant had actually been issued. The section 8(3) trigger could therefore be satisfied using detached prior-warrant metadata.

## Correction

Added `DVASection8FurtherWarrantExistingLifecycleCompliant`. When the s 8(3) affidavit trigger is satisfied, it requires a compliant existing s 8 warrant lifecycle, an actually issued warrant, equality of the existing-warrant identity and protection-order identity, and equality of the issuing-court identity. The condition is deliberately conditional on the s 8(3) trigger; it does not impose a prior-warrant lifecycle requirement on an untriggered further-warrant branch.

Added:
- extraction theorem `dva_s8_3_further_warrant_uses_same_previously_issued_warrant_lifecycle`;
- negative theorem rejecting a substituted existing-warrant identity;
- positive executable fixture composing the existing s 8(3) facts with the issued s 8 warrant lifecycle; and
- active-core projection `act_only_core_s8_3_further_warrant_uses_same_existing_issued_warrant`.

## Verification

Implementation commits:
- `0846f3c4b9666bacc3a6f4328baf2ade65da4ac6` — conditional existing-warrant lifecycle composition and extraction/negative theorems.
- `2515b34abab1e198257245842e1d0075992ddbbe` — active-core projection.
- `9de010008d04e05d6b61712c9c23ab1f38367f06` — positive composed regression fixture.
- `2ae9a44ac6a64d7b25e18b13a1d95a737f4a9f55` — negative regressions reject an unissued prior warrant and substituted order/court identities.
- `0a83facab60f747f29cef3760020866ceabccbfe` — corrected the court-mismatch theorem's conjunction projection after the first full-inventory failure.

The first exact-head run [53206124281](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206124281) exposed an invalid, unnecessary simp identifier in the positive fixture; the formalisation build otherwise completed before the model inventory failed. Removed the invalid identifier in repair commit `3674058da052e3541d266077e2352bf4ce90d69c`. The first repair run still exposed an invalid conjunction projection in the court-mismatch theorem; corrected the projection in `0a83facab60f747f29cef3760020866ceabccbfe`. Exact-head full CI [53206570859](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206570859) has passed the DVA-only boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution and full Lean build; executable model inventory is still in progress. U-215 remains unaccepted pending that final gate.

## Remaining work

This closes only the prior-warrant identity/lifecycle composition gap. Continue auditing whether the s 8(3) existing warrant and further warrant are tied to the source-sensitive s 5(2)/s 6 order lifecycle and whether the affidavit prescribed-use record is bound to the same triggered event. Global Batch 16A–16F, U-157, statutory interpretation/commencement holds and independent qualified South African legal review remain open. Project status remains **IN PROGRESS — NOT COMPLETE**.
