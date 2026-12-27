# Section 16 — source-versioned appeal and review references

**Date:** 23 December 2026  
**Provision:** DVA s 16.  
**B1 candidate:** `DVA:component:s-16` (unnumbered section body).  
**Primary enactments:**
- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, printed p. 18 (official PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf).
- Domestic Violence Amendment Act 14 of 2021, s 21, GG 45824, 28 January 2022, printed p. 54 (official PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf).
- Proclamation R.117, GG 48419, 14 April 2023; s 21 substitution effective 14 April 2023.

## 1. Amendment operation

The original s 16 incorporated the appeal and review provisions contemplated in the Magistrates' Courts Act, 1944 and the Supreme Court Act, 1959. Act 14/2021 s 21 substitutes the Supreme Court Act reference with the Superior Courts Act, 2013 reference, while retaining the Magistrates' Courts Act reference. The substitution applies from 14 April 2023. The source change is a statutory cross-reference update; it does not itself restate or formalise the external appeal/review procedure.

## 2. Lean model

DomesticViolence/ProceedingsAndCosts.lean retains the current interface `Section16AppealReviewFacts` / `Section16ExternalProcedureInterface`, and adds:
- `Section16EffectiveDate` / `Section16DateBefore`;
- `Section16VersionedAppealReviewFacts`;
- `Section16VersionedExternalProcedureInterface`.

The versioned interface requires the Magistrates' Courts Act reference in both versions, the Supreme Court Act 1959 reference before 14 April 2023, and the Superior Courts Act 2013 reference from that date. The model does not import the external procedural rules or claim that an appeal has already been instituted. It does not prohibit other transitional or jurisdictional provisions from operating independently.

## 3. Regressions

DomesticViolence/Verification.lean tests:
- original s 16 reference set on 13 April 2023;
- substituted s 16 reference set on 14 April 2023;
- rejection of a post-commencement DVA proceeding that omits the Superior Courts Act 2013 reference.

## 4. B1/B2 disposition

B1 candidate `DVA:component:s-16` is the unnumbered section body. The original source is Act 116/1998, printed p. 18; the substitution is Act 14/2021 s 21, printed p. 54. Effective interval changes on 14 April 2023. AR-074 remains partial pending full B1/A1 source reconciliation and legal review of the bounded external-law interface.

## 5. Verification

**Verified code head:** `1661711995bbfad18b9e13a5e68b38e6a8be27cf`. Exact-head full CI [run 51443625486](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51443625486) passed, including pinned Lean toolchain, full formalisation build, proof-hole scan and executable model inventory.


### Regulation 33 stable register identity — 27 December 2026

The Regulation 33 register model now gives the register itself a positive identity, separate from the clerk identity and the matter/notice/outcome identities. Each `Regulation33RecordIdentityLink` carries that register identity; `Regulation33RegisterCollectionCompliant` requires every entry in a collection to belong to the same register as well as the same clerk. `Regulation33RegisterSourceEvidence` now carries the register identity and a separate identity recorded in the source record, both joined to the entry's register identity. Added regressions rejecting a row assigned to another register despite sharing the same clerk, a zero register identity, and source evidence naming a different register. This closes the prior gap where a collection was grouped only by clerk, allowing records from two separate registers maintained by the same clerk to be combined and treated as one. Exact-head CI pending.
