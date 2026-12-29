> **Permitted-source commencement correction — 29 December 2026:** Act 14 of 2021 s 28(1) makes commencement of this DVA amendment dependent on a presidential proclamation. The binding DVA scope mandate excludes proclamations and other non-amending instruments. Accordingly, the effective date/interval is **unresolved** in this formalisation. Any historical date or proclamation reference retained below is provenance only and is not admitted as commencement evidence. The enacted amendment operation and exact Gazette text remain valid source evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4A(5) — prompt court consideration and additional evidence

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(5), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Effective interval: unresolved under the permitted-source boundary; Act 14/2021 s 28(1) requires a proclamation, which is excluded. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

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

The initial s 4A(5) inventory attempt exposed incorrect nested-conjunction projections; those were replaced by explicit constructor decomposition. The linked s 4A(5)–(6) bridge also exposed a mismatch-regression proof error, which was corrected. Final integrated code head `d1a056edbafd89a62e28a5fe9fae227c67cb7c51` passed exact-head full CI [52409343741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52409343741), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Accepted.


## Commencement-source correction — 29 December 2026

The amendment operation is established by Act 14 of 2021 s 8. Its effective date is not stated in the permitted Act text: s 28(1) requires a presidential proclamation, which is excluded by the binding source mandate. The effective interval is therefore unresolved. No commencement date is asserted by this source note.
