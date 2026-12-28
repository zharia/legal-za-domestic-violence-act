# DVA section 1 “child” — section 5(1A) investigation consumers — 28 December 2026

## Statutory anchor

DVA s 5(1A) applies where circumstances permit. A court considering an application referred to in s 5(1) may cause an investigation to be carried out:

- **s 5(1A)(a):** by a Family Advocate contemplated in the Mediation in Certain Divorce Matters Act 24 of 1987, in whose area of jurisdiction the court is, regarding the welfare of any child affected by the proceedings; or
- **s 5(1A)(b):** by a designated social worker contemplated in s 47 of the Children's Act 38 of 2005, if it appears to the court that a child involved in or affected by the proceedings is in need of care and protection.

The named external Acts and their procedures/definitions remain opaque. The DVA's own “child” definition is applied. “Where circumstances permit” and “may cause” remain discretionary; the predicates describe an investigation actually caused, not a mandatory duty to cause one.

## Implementation

Added `DVAActOnly/Section5ChildInvestigation.lean`, imported into `DomesticViolenceActCore.lean`. The module provides two route-specific evidence models and a two-route inventory.

Both routes require:
- an application under s 4(1)(b), as considered under s 5(1);
- circumstances permitting the investigation;
- the same identity for the court considering the application and the court whose jurisdiction is tested;
- the same child identity in the proceedings and the child evidence;
- satisfaction of the DVA under-18 definition; and
- the court actually causing the investigation.

The Family Advocate route additionally retains the opaque qualification under the named external Act and the fact that the Family Advocate's area contains the court's jurisdiction. It requires the child to be affected by the proceedings.

The designated social worker route retains the opaque s 47 qualification under the named external Act and the court's opinion that the child involved in or affected by proceedings is in need of care and protection.

No external investigation procedure, social-worker designation criteria, child-protection threshold or legal effect is imported.

## Regressions

Positive examples cover both routes. Negative examples cover child identity mismatch, court identity mismatch, age 18, missing court opinion and missing designated-social-worker qualification.

## Verification

Code commits: `2189dcefa376f68d5c1759b3ac395d50628e223b`, `fbb4dfca19dcf1761b65c7f69ca78f287136e643`, `5522e50651ee8c15a34dfb0f726678a618b01ebb`, `541c435d49e26724f32d3d39893d8ebc9fe92e2a`.

Exact-head full CI [52217572453](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217572453) passed at code head `fbb4dfca19dcf1761b65c7f69ca78f287136e643`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## A5 result

The s 5(1A) child consumer now preserves both statutory investigator routes, the same child, the same court and the separate external qualifications as opaque references. The child A5 row remains partial pending full source/version/effective-interval reconciliation and independent review. Subsequent child-consumer work has also linked the DVA's statutory s 18B(2) minimum-topic requirements and the s 19(1)(c) child beneficiary class to the DVA under-18 definition. Actual directives, regulations and Legal Aid South Africa rules remain excluded.
