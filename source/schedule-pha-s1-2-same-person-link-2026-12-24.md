# DVA Schedule — PHA s 1(2) same-person concurrent-remedy link

**Date:** 24 December 2026
**DVA source unit:** `DVA:schedule:PHA:s1(2):L2179` (parent `DVA:schedule:group:PHA:L2179`).
**Primary amendment:** Domestic Violence Amendment Act 14 of 2021, s 27 and Schedule, GG 45824, 28 January 2022, printed folio 66; effective 14 April 2023.
**Official source:** https://www.justice.gov.za/legislation/acts/2021-014.pdf

## Semantic gap

The amended PHA s 1(2) provides that the PHA does not prevent a person who may apply for relief against harassment under the DVA from applying for relief under the PHA. The existing model correctly avoided requiring that a second application actually be made. It did not, however, bind the DVA-eligible person to the PHA applicant. It could therefore combine one person's DVA eligibility with another person's PHA application.

## Lean refinement

`SchedulePHASection1Facts` now records `dvaEligiblePersonIdentity` and `phaApplicantIdentity`. `SchedulePHAConcurrentApplicationPermitted` requires, when the person may apply under the DVA, both that the person is not barred from applying under the PHA and that the PHA applicant is the same person. This is an identity link only; it does not require a second application to be filed or deem one filed.

`DomesticViolence/Schedule.lean` adds `schedule_pha_concurrent_application_preserves_same_person` and `schedule_pha_concurrent_application_rejects_substituted_person`. `DomesticViolence/Verification.lean` updates the positive PHA s 1(2) projection and adds a negative substituted-applicant regression.

## Verification

The initial model commit's CI failed because an older duplicate theorem declaration remained later in `Schedule.lean`; the duplicate was removed. The corrected final code head is `d37bf99c4039dd16233c339c1b8a297c71199bc6`. Exact-head full CI [run 51482184601](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51482184601) passed, including pinned Lean toolchain, proof-hole scan, full aggregate build and executable model inventory.

- Model commit: `86bbf2b031d7a50e2ff161c65171c3acc6442e4d`.
- Regression commit: `86907b69a31ebb04cde46b2dfba63d964cbf12b5`.
- Duplicate theorem removal: `d37bf99c4039dd16233c339c1b8a297c71199bc6`.
- Verified exact-head CI: [51482184601](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51482184601) — success.

## Remaining Schedule work

PHA s 10(5)(a) and Superior Courts Act s 47(1) still require further source/semantic review. Section 20/Schedule remains partial pending full source-unit and effective-date disposition, crosswalk validation and independent South African legal review.