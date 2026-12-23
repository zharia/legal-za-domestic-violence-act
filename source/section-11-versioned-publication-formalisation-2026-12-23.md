# Section 11(2) — source-versioned publication prohibition and directions

**Date:** 23 December 2026  
**Primary enactments:**
- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, original s 11(2), printed p. 16 (official PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf).
- Domestic Violence Amendment Act 14 of 2021, s 17, GG 45824, 28 January 2022, printed p. 52 (official PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf).
- Proclamation R.117, GG 48419, 14 April 2023; s 17 substitution effective 14 April 2023.

## 1. Amendment operation

Act 14/2021 s 17 substitutes DVA s 11(2). The operation makes two relevant textual changes:
- paragraph (a) changes “shall” to “may” in the prohibition on publishing information that might directly or indirectly reveal a party's identity; the publication prohibition remains absolute in effect;
- paragraph (b) deletes “further” from “any further information relating to proceedings” and changes “shall not” to “may not”. The court's direction power therefore extends to any information relating to proceedings, subject to interests of justice and the unchanged bona fide, non-identifying law-report exception.

The original Act's paragraph (b) was confined by the word “further”. The replacement removes that qualifier. This is a genuine scope change and must not be lost by modelling only the current wording.

## 2. Lean model

DomesticViolence/ProceedingsAndCosts.lean adds:
- Section11EffectiveDate / Section11DateBefore;
- Section11VersionedPublicationFacts;
- Section11VersionedPublicationProhibited;
- Section11VersionedCourtRestrictionPermitted;
- Section11VersionedCourtRestrictionLink / Section11VersionedCourtRestrictionLinkedPermitted.

The model keeps the absolute identity-publication prohibition separate from the discretionary direction route. Before 14 April 2023, the direction route requires the information to be “further” information; from 14 April 2023, the amended text allows the direction to cover non-further information. The interests-of-justice condition and DVA court qualification remain required. A bona fide law report that does not identify a party or witness remains exempt from a direction under s 11(2).

## 3. Regressions

DomesticViolence/Verification.lean now tests:
- the original-version direction route where the information is further;
- rejection, under the original version, of non-identifying information that is not further;
- acceptance under the substituted version of a direction covering non-further information;
- preservation of the bona fide non-identifying law-report exception.

The existing section 11(2)(a) identity prohibition remains independent of the court's discretionary direction power.

## 4. B1/B2 mapping and limits

B1 candidate units:
- DVA:s-11:L1791:2 — s 11(2);
- DVA:s-11:L1792:a — s 11(2)(a);
- DVA:s-11:L1795:b — s 11(2)(b).

The primary source confirms the s 17 substitution and commencement. These B1 IDs remain snapshot navigation IDs; the exact nested hierarchy and per-unit legal-effect disposition remain part of B1/B2. B2 AR-067 remains partial pending complete semantic review, exact source-unit audit and independent South African legal review.

## 5. Verification

**Verified code head:** `9dff84b12aa4c29073d9dd7439a949e35c9211cc`. Exact-head full CI [run 51438255005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51438255005) passed, including pinned Lean toolchain, full module build, proof-hole scan and executable model inventory. The preceding failed run `51438006504` exposed only stale Verification theorem arguments after the proof interface was narrowed; those arguments were corrected before the successful exact-head run.
