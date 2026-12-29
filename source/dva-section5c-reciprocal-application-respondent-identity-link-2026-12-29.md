# s 5C(2) reciprocal-application respondent identity link — 29 December 2026

## Defect found

The s 5C(2) same-party predicate compared the current and other applications' outer complainant/respondent identities, and it qualified each complainant evidence record, but did not reconcile a direct complainant evidence record's embedded respondent identity with the respondent identity named by that application. Thus the outer parties could appear to be the same while the underlying direct complainant evidence concerned a different respondent.

## Correction

Added DVASection5CComplainantRespondentIdentityLinked. For a direct complainant evidence record, its respondent identity must equal the corresponding application respondent identity. DVASection5CPendingApplicationsDuty now requires this link for both applications before the same-party rule can trigger joint handling, adjournment for a section 6 hearing, and notification/service directions.

The child-in-care extension is preserved without inventing a separate section 1 respondent-identity requirement: its facts do not carry a distinct respondent identity, so the application-level respondent remains the explicit input for that route. A dedicated regression confirms that this route remains admissible. Two negative regressions deliberately retain the outer same-party identities while changing the respondent embedded in the current or other direct complainant evidence; each is rejected. The Act-only core exposes the respondent-evidence link.

## Verification

Code head: e8a4d9c4e773b17df4190ac67b5b2dc5379a871d.

Exact-head full CI [52606257755](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52606257755) passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build, executable model inventory and cleanup.

This closes only the s 5C(2) direct-evidence respondent-link defect. It does not complete the element-by-element source/version/semantic review of s 5C or Stage 1. The child-in-care respondent identity remains an explicit application fact rather than a value derived from the section 1 child-in-care evidence.
