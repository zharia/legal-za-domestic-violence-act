> **Binding source-boundary correction — 30 December 2026:** This record's earlier commencement dates and date-based version selectors are superseded. Act 14/2021 s 28(1) makes commencement proclamation-dependent; proclamations are excluded by the project mandate. Preserve the original and substituted statutory text versions, but do not assign an effective date or select a version from a date until supported by permitted source text. The active model quarantines the legacy date selector; the effective interval remains unresolved.

> **OUT OF SCOPE / QUARANTINED — historical legacy record:** This note describes a versioned model in `DomesticViolence/ProceedingsAndCosts.lean` that selects rules using proclamation-derived commencement dates. The legacy module is not imported by `DomesticViolenceActCore.lean`; it is excluded from the active DVA-only completion path under `docs/DVA_SCOPE_MANDATE.md`. Effective intervals that depend on a non-amending proclamation are unresolved and must not be used as legal authority. The active section 10 representation is `DVAActOnly/Section10Variation.lean`, which models the amended application/opposition/merits text without assigning an excluded commencement date.

# Section 10 — source-versioned formalisation (original 1998 text and Act 14/2021 substitution)

**Date:** 23 December 2026  
**Primary enactments:**
- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, printed p. 16 (official government PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf).
- Domestic Violence Amendment Act 14 of 2021, s 16, GG 45824, 28 January 2022, printed p. 52 (official Justice PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf).
- Excluded commencement proclamation; no effective date is assigned under the permitted-source boundary.

## 1. Source operation and legal versions

Act 14/2021 s 16 substitutes DVA s 10(1) and (2), not the whole section. Subsection (3) is retained.

| Unit | Original Act 116/1998 | Substituted text version (effective interval unresolved) |
|---|---|---|
| s 10(1)(a) | Complainant or respondent may apply in prescribed manner on written notice to other party and court concerned. | Re-enacted in the replacement subsection with the same essential application entitlement, and expressly refers to a protection order under s 6. |
| s 10(1)(b) | No corresponding express paragraph imposing the statutory opposition notice deadline and grounds/facts duty. | New duty: if the other party opposes, within 10 days after service of the s 10(1)(a) notice, give written notice to both the other party and the court, setting out grounds and facts. |
| s 10(2) | Court may grant variation/set-aside if good cause shown; complainant application may not be granted unless the court is satisfied it is free and voluntary. | Adds material change since original order and proper service on respondent as cumulative conditions alongside good cause; retains the complainant free-and-voluntary proviso. |
| s 10(3) | Clerk forwards prescribed notice to complainant and respondent if order varied/set aside. | Retained by Act 14/2021 s 16. |

The original text is located in the official Act 116/1998 PDF at the heading “Variation or setting aside of protection order”, printed p. 16 (PDF page 8). The substituted text is in Act 14/2021 s 16, printed p. 52. Act 14/2021 s 28(1) makes commencement proclamation-dependent; the proclamation is excluded, so the substituted text's effective interval remains unresolved.

## 2. Lean implementation

`DomesticViolence/ProceedingsAndCosts.lean` now distinguishes:
- `Section10VersionedOppositionFacts` / `Section10VersionedOppositionCompliant`: the express ten-day opposition procedure belongs to the substituted text version; it is not backdated to the original version. Positive and negative theorems cover both notice destinations (the **court** and the other party).
- `Section10VersionedMeritsFacts` / `Section10VersionedOrderPermitted`: the original version requires court-determined good cause and, for a complainant applicant, the free-and-voluntary condition. The substituted version additionally requires material change and proper service on the respondent.
- `Section10ApplicationOrderIdentityLink` / `Section10ApplicationOrderIdentityLinkedCompliant` now binds the application to an issued final order under s 6, identifies the applicant as the corresponding complainant/respondent, and binds notice to the other party and the court that issued the order. Positive complainant/respondent cases and negative wrong-recipient/interim-order regressions are in `Verification.lean`.
- The existing current-version application/merits role link remains in place. The versioned model uses the typed `GoodCauseAssessment.CourtDetermined` predicate rather than a bare applicant assertion.

The s 10(1)(b) recipient correction is material: the Gazette says “the other party and the court”. An earlier increment mistakenly modelled “the clerk and the other party”. That model and its verification were corrected; the earlier passing run for the mistaken recipient is not counted as verification of the correction.

## 3. Regression obligations

- Pre-14-April-2023 opposition rule is not backdated.
- In the substituted text version, the opposition procedure requires both destinations; missing court notice is rejected.
- On 13 April 2023, the original s 10(2) is not burdened with the later material-change or proper-service conditions.
- In the substituted text version, s 10(2) requires material change, court-determined good cause and proper service.
- Negative tests reject missing good cause under the original version and missing material change or proper service under the substituted version.
- The complainant-only free-and-voluntary proviso is retained in both versions.

## 4. B1/B2 disposition and limits

B1 candidates for s 10 are:
- `DVA:s-10:L1737:1` — s 10(1);
- `DVA:s-10:L1738:a` — s 10(1)(a);
- `DVA:s-10:L1742:b` — s 10(1)(b);
- `DVA:s-10:L1747:2` and children — s 10(2);
- `DVA:s-10:L1759:3` — retained s 10(3).

The Gazette substitution boundary is confirmed against Act 14/2021 s 16. B1 line IDs remain snapshot navigation IDs, not a replacement for the primary-source folio locator. AR-062–065 remain **partial** until all subunits are semantically audited and source/version joins are reconciled. This note does not claim a complete legal review of all section 10 procedural details or regulations.

## 5. Verification

**Verified code head:** `c0ea4bed8741c48aacd2fd7c77a5c356cfdd6170`. Exact-head full CI [run 51437413227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51437413227) passed, including pinned Lean toolchain, full module build, proof-hole scan and executable model inventory. Earlier failed intermediate proof attempts are retained as debugging history and are not counted as passes.


## Version-selector correction — 25 December 2026

A source-to-semantics review found that both versioned s 10 models had named their effective-date field conductDate. That field was being used to choose the pre-/post-14-April-2023 procedural rule. The underlying domestic-violence incident date is not the event that determines which s 10 variation/set-aside application procedure is being used. The field is now applicationDate in both Section10VersionedOppositionFacts and Section10VersionedMeritsFacts, and the verification examples now test the application-date boundary.

This correction removes the erroneous dependence on the date of the underlying conduct. It does **not** purport to settle every transitional question for an application already pending when the substituted text takes effect (date unresolved), or an opposition step taken after the substituted text takes effect in an application governed by the earlier text version. The present version selector uses the s 10 application date; pending proceedings that straddle commencement remain an explicit legal-review issue and must not be silently inferred from the date of domestic violence.

Code commits: bf0af10f8a27dcdb1e735ec4cd869afe9d675067 and e7bbd311ab6a032817650e2cd4126aabd34b1762. Exact-head CI [51773109284](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51773109284) is queued; acceptance pending.


## Exact-head acceptance — application-date selector

The application-date selector correction passed exact-head full CI in [run 51773324420](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51773324420), code head 75efba06e1fe647800b14bf6725e143d952c71d6. The first run exposed an over-broad verification rename that accidentally changed one unrelated s 17 conduct-date reference; that reference was restored. The corrected exact-head run passed whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Pending-proceedings transition treatment remains open for legal review.
