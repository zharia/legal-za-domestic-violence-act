# Section 12(1)–(3) — source-versioned territorial jurisdiction

**Date:** 23 December 2026  
**Permitted primary enactments:**
- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, s 12, printed p. 16 (official PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf).
- Domestic Violence Amendment Act 14 of 2021, s 18, GG 45824, 28 January 2022, printed p. 54 (official PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf).

**Temporal limitation:** The permitted corpus establishes the amendment operation but does not establish the effective interval for the s 12 substitution. Proclamation R.117 is a non-amending commencement instrument excluded by the binding scope mandate; no proclamation-derived date is imported into the active model.

## 1. Amendment operation and legal versions

Original s 12(1) gave jurisdiction to a court in the area where (a) the complainant resides, carries on business or is employed; (b) the respondent resides, carries on business or is employed; or (c) the cause of action arose. Original s 12(2) expressly removed any specific minimum-period requirement only in relation to subsection (1)(a). Original s 12(3) made a protection order enforceable throughout the Republic.

Act 14/2021 s 18 substitutes subsections (1) and (2), not subsection (3). The replacement adds study as a connection for both parties and expressly includes permanent or temporary residence for both parties. The substituted s 12(2) extends the no-specific-minimum-period rule to both subsection (1)(a) and (b). The cause-of-action gateway remains. Subsection (3), nationwide enforceability, remains the original rule.

## 2. Lean implementation

DomesticViolence/ProceedingsAndCosts.lean adds:
- Section12EffectiveDate / Section12DateBefore;
- Section12VersionedConnectionBasisAllowed;
- Section12VersionedJurisdictionFacts / Section12VersionedHasTerritorialJurisdiction;
- Section12NoMinimumPeriodRuleApplies.

Under the original text, a study-only connection is excluded; under the substituted text, study is admitted for both parties. The original no-minimum-period rule applies only to complainant paragraph (a) connections; the substituted rule applies to complainant paragraph (a) and respondent paragraph (b) connections. The cause-of-action gateway is preserved independently. The existing nationwide-enforceability rule under s 12(3) remains distinct from the territorial-jurisdiction test.

The model reuses the existing Section12TerritorialBasis and Section12TerritorialConnection types. It does not invent a minimum duration or a minimum-period test for respondent connections under the original version; it records only which party class receives the statutory no-minimum-period rule in each version.

## 3. Regression coverage

DomesticViolence/Verification.lean now tests:
- exclusion of study-only connection under the original version;
- acceptance of study in the substituted text version; effective interval unresolved;
- original no-minimum-period rule for complainant only;
- no extension of that original rule to respondent connections;
- substituted no-minimum-period rule for respondent connections in the substituted text version; effective interval unresolved.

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

The active DVA-only module `DVAActOnly/Section12Jurisdiction.lean` now proves that the substituted jurisdiction catalogue has eleven distinct entries and is extensionally exact for substituted s 12(1). The original text has a separate eight-entry catalogue; the sole original-only constructor is undifferentiated respondent residence. The section 4 representative-lodgement negative regression now changes both the outer jurisdiction basis and the nested area-matching function to `.complainantStudy`, so it actually tests the original-version study exclusion.

The no-specific-minimum-period predicate is now connection-specific: it takes the text version, connected party and actual jurisdiction basis. The original rule applies only to complainant paragraph (a) connections (residence, business and employment); the substituted rule applies to complainant paragraph (a) and respondent paragraph (b) connections, including study. It does not apply to the cause-of-action connection. Separate positive/negative fixtures cover these distinctions.

**Accepted code head:** `cb055fd1616d553eede1ca988bde13dc0c6700d1`. Exact-head full CI [52636451477](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52636451477) passed all gates, including the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

The verification history caught and corrected: an overbroad original-only catalogue theorem; use of a proposition-valued definition with an unsuitable `decide` proof; a dependent s 4 fixture that changed only the nested matching function and not the outer basis; and stale two-argument duration tests after the predicate became connection-specific. The failed attempts remain in GitHub Actions history; the accepted head above is the corrective passing head.

This is a bounded consistency and regression increment, not closure of AR-068. Complete nested source-unit and semantic review, court-area/connection evidence, reverse traceability, independent legal review and the effective interval under the permitted-source boundary remain open.
