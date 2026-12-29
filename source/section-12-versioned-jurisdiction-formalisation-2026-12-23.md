# Section 12(1)–(3) — source-versioned territorial jurisdiction

**Date:** 23 December 2026  
**Primary enactments:**
- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, s 12, printed p. 16 (official PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf).
- Domestic Violence Amendment Act 14 of 2021, s 18, GG 45824, 28 January 2022, printed p. 54 (official PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf).
- Proclamation R.117, GG 48419, 14 April 2023; s 18 substitution effective 14 April 2023.

## 1. Amendment operation and legal versions

Original s 12(1) gave jurisdiction to a court in the area where (a) the complainant resides, carries on business or is employed; (b) the respondent resides, carries on business or is employed; or (c) the cause of action arose. Original s 12(2) expressly removed any specific minimum-period requirement only in relation to subsection (1)(a). Original s 12(3) made a protection order enforceable throughout the Republic.

Act 14/2021 s 18 substitutes subsections (1) and (2), not subsection (3). The replacement adds study as a connection for both parties and expressly includes permanent or temporary residence for both parties. The substituted s 12(2) extends the no-specific-minimum-period rule to both subsection (1)(a) and (b). The cause-of-action gateway remains. Subsection (3), nationwide enforceability, remains the original rule.

## 2. Lean implementation

DomesticViolence/ProceedingsAndCosts.lean adds:
- Section12EffectiveDate / Section12DateBefore;
- Section12VersionedConnectionBasisAllowed;
- Section12VersionedJurisdictionFacts / Section12VersionedHasTerritorialJurisdiction;
- Section12NoMinimumPeriodRuleApplies.

Before 14 April 2023, a study-only connection is excluded; from 14 April 2023, study is admitted as a connection. The original no-minimum-period rule applies only to complainant connections; the substituted rule applies to complainant and respondent connections. The cause-of-action gateway is preserved independently. The existing nationwide-enforceability rule under s 12(3) remains distinct from the territorial-jurisdiction test.

The model reuses the existing Section12TerritorialBasis and Section12TerritorialConnection types. It does not invent a minimum duration or a minimum-period test for respondent connections under the original version; it records only which party class receives the statutory no-minimum-period rule in each version.

## 3. Regression coverage

DomesticViolence/Verification.lean now tests:
- exclusion of study-only connection under the original version;
- acceptance of study as a connection from 14 April 2023;
- original no-minimum-period rule for complainant only;
- no extension of that original rule to respondent connections;
- substituted no-minimum-period rule for respondent connections from 14 April 2023.

## 4. B1/B2 disposition

B1 candidates:
- DVA:s-12:L1804:1 — s 12(1);
- DVA:s-12:L1806:a — s 12(1)(a);
- DVA:s-12:L1809:b — s 12(1)(b);
- DVA:s-12:L1812:c — s 12(1)(c);
- DVA:s-12:L1817:2 — s 12(2);
- DVA:s-12:L1820:3 — retained s 12(3).

Act 14/2021 s 18, GG 45824, printed p. 54, confirms the substitution of (1) and (2) only. AR-068 remains partial pending full source-unit and semantic review.

## 5. Verification

**Verified code head:** `94f1069d160de1b1c88b0107d0effa644dac8caa`. Exact-head full CI [run 51442828612](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51442828612) passed, including pinned Lean toolchain, full formalisation build, proof-hole scan and executable model inventory. Earlier failed proof attempts were corrected before this exact-head run.


## 6. Active-core catalogue and version-table audit — 30 December 2026

The active DVA-only module `DVAActOnly/Section12Jurisdiction.lean` now proves that its current jurisdiction-basis list is duplicate-free and extensionally exact for substituted s 12(1): every listed basis is admitted and the superseded undifferentiated respondent-residence constructor is excluded. A corresponding theorem proves that the original-version-only catalogue is exactly the original respondent-residence basis. A further theorem exhaustively checks the no-specific-minimum-period rule across both text versions and both party classes: original complainant only; substituted complainant and respondent. These proofs guard against drift between the enumerated catalogue and the version predicate. This is a bounded consistency increment, not closure of AR-068; court-area/connection evidence, nested source-unit review, temporal interval qualification, complete semantic acceptance and reverse traceability remain open.

**Initial verification failure:** code commit `8c8e4ebb729d0c4c3aa20355cd9a187193ad0ab3` passed the full Lean build but failed the executable inventory because the first proof script did not discharge the extensional list-membership cases. This was a proof-script failure, not a counterexample to the statutory model. The first correction then exposed a second proof-script issue: `DVASection12BasisAllowed` is a proposition-valued definition, so `decide` did not synthesize a decision procedure without unfolding it. The review also caught a substantive specification error in the proposed theorem: the original-only list must be compared with the *difference* between original and substituted allowed bases, not with the full original set (which has eight bases). The corrected proof now unfolds the current catalogue and proves the original-only list exactly as original-allowed AND not substituted-allowed, in commit `222906f4a66c7c637b8ec8aa187adb6364686281`. The first corrective run [52634255226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52634255226) passed the Lean build but exposed a dependent s 4 regression whose proof attempted to reduce the now-explicit original-version table without unfolding its fixture. A second run [52635022877](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52635022877) confirmed the same dependency-proof issue after an insufficient simplification. The s 4 negative regression now unfolds the concrete fixture and jurisdiction facts. A subsequent failure exposed a deeper fixture mismatch: the outer `jurisdictionConnectingBasis` still named temporary residence while only the nested matching function had been changed to study. The test now binds both to `.complainantStudy`, so it genuinely exercises the original-version study exclusion rather than accidentally testing an allowed temporary-residence connection. Correction commit `4ab8b33b120412cd5e6b2baa4a244e7a1d8025f7`. The next run [52635417424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52635417424) passed the full build but exposed an overcomplicated original-only list proof that retained unresolved constructor disequalities. The proof now states the exact singleton membership equivalence directly and separately proves that respondent residence is admitted only by the original version; correction commit `e62b6a357dd39bab4255ab9247e8d0b39dccbbd4`. Exact-head full CI [52635666771](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52635666771) failed on the mismatched outer fixture basis. Run [52635912211](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52635912211) exposed stale two-argument tests after the no-minimum-period predicate was refined to take the actual statutory connection. The superseded broad predicate was removed in commit `557a0bb412241b57fba24e9a18350944cfe59534`; redundant two-argument examples were removed in `cb055fd1616d553eede1ca988bde13dc0c6700d1`. The remaining three-argument regressions explicitly cover original complainant residence/business, original respondent/study/cause-of-action exclusions, substituted complainant/respondent study routes and the exclusion of cause-of-action and the superseded respondent-residence constructor. Corrective exact-head full CI [52636451477](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52636451477) is queued; do not accept until all gates pass.
