# DVA section 4A(5) — prompt court consideration and additional evidence

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(5), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Commencement: 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

## Formalisation

Added `DVAActOnly/Section4AConsideration.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model composes the s 4A(2) application and s 4A(4) clerk-submission duty with the s 4A(5) court-consideration duty. It binds the same application through lodgement, submission and consideration, and binds the submission and consideration to the same court. The court must consider the submitted application as soon as is reasonably possible.

The additional-evidence power remains discretionary. The model admits no additional evidence, oral evidence or affidavit evidence. Any additional evidence actually considered by the court must be included in the record of proceedings. Evidence identities are unique within the modelled packet.

## Regression coverage

- The empty additional-evidence list remains a valid branch; the court is not required to receive additional evidence in every application.
- The projection theorem requires prompt consideration.
- The same-application and same-court identities are exposed.
- Evidence considered by the court must be included in the proceedings record.

## Boundary and verification

No external evidentiary law, prescribed instrument or procedural rule is imported. The model captures the statutory timing standard as an explicit fact; it does not calculate what is reasonably possible in a particular real-world case.

Integration commit: `cdc44e804002f89def1deb9c14712e6236cfc1d3`. Exact-head full CI is pending; this increment is not yet accepted.
