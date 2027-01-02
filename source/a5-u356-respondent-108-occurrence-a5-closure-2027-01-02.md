# U-356 — respondent 108-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “respondent”, and all operative uses in the current amended DVA.

## 1. Exact occurrence accounting

The U-337 locator records **108** literal hits. All 108 occur in operative DVA section text; none occur in front matter/TOC or Schedule/Laws Amended text. The exact line locators, nearest subsection/paragraph marker paths, excerpts and per-line multiplicities are recorded in `source/a5-u336-high-volume-occurrence-locator-index-2027-01-02.md`.

| DVA section | Hits | Disposition |
|---|---:|---|
| s 1 | 11 | Respondent definition parent and direct-commission/third-party-use alternatives; covered by the accepted 184/184 semantic source-node audit and U-269/U-326 source/consumer mapping. |
| s 3 | 4 | Arrest-assistance and respondent attribution; arrest actor and respondent remain distinct identities. |
| s 4 | 2 | Direct/representative/child-in-care application routes; applicant identity is not conflated with respondent identity. |
| s 4A | 7 | Residence-monitoring notice/threshold; respondent and complainant/household roles remain distinct. |
| s 5 | 12 | Interim-order application and order conditions; respondent identity bound to application/order facts. |
| s 5B | 6 | Provider-directed particulars; respondent is not substituted for complainant/provider identity. |
| s 5C | 1 | Existing/reciprocal-order inquiry; each source-order respondent remains bound to its own order identity. |
| s 6 | 19 | Final-order route; same respondent/order identity and s 6 interim-order exclusion preserved. |
| s 7 | 14 | Prohibition/additional-condition, residence and payment routes; respondent attribution preserved. |
| s 8 | 12 | Warrant authorisation and breach response; respondent and warrant/order identities remain distinct. |
| s 9 | 9 | Weapon seizure/custody/return; respondent, weapon and custody identities remain separately bound. |
| s 10 | 3 | Variation/set-aside; respondent identity linked to the relevant order and application. |
| s 11 | 1 | Support-person comparator class; the support person is not asserted to be the respondent. |
| s 12 | 1 | Territorial connection; original and substituted respondent connections remain versioned and identity-bound. |
| s 13 | 3 | Service/fees; respondent beneficiary role requires same respondent/beneficiary identity and means condition. |
| s 15 | 1 | Mandatory costs against respondent; cost-order target identity equals respondent identity. |
| s 19 | 2 | Legal-aid recipient category; the DVA respondent recipient link uses the same DVA respondent/complainant definition link and respondent identity. |
| **Total** | **108** | **All 108 operative hits classified.** |

## 2. Primary-source and consumer crosswalk

The 17 section contexts above each have an admitted B1 primary-source reconciliation record, cross-referenced in `source/a5-u336-high-volume-definition-consumer-classification-2027-01-02.md`. The line-level occurrence locator and 93-row ActRule/source-path crosswalk identify the exact section and nearest statutory marker for every hit. The 11 s 1 definition hits are covered by the accepted 184/184 semantic source-node audit.

Each operative section has a DVA-only consumer/role disposition:
- s 3 arrest actor, s 4 applicant and s 5B provider/complainant are distinct from respondent;
- s 4A, s 5–6 and s 7 bind respondent to the relevant complainant, residence, application and order identities;
- s 5C binds each reciprocal/existing order to its own respondent;
- s 8 and s 9 preserve warrant, weapon and custody identities;
- s 10, s 12 and s 13 preserve application, territorial, service and beneficiary identity;
- s 11 is a support-person comparator class, not an individual respondent join;
- s 15 binds the cost-order target to respondent identity; and
- s 19 is an enumerated recipient category, not an assertion that the DVA supplies external legal-aid eligibility rules.

## 3. Definition and role boundaries

The DVA respondent is not collapsed into the complainant, applicant, support person or third-party actor. A third-party actor's relationship to the respondent is separate from the respondent's own DVA-defined relationship with the complainant. The s 6 interim-order exclusion remains explicit. External procedural enactments and unresolved effective intervals remain opaque; no external procedural law is imported.

## 4. Verification evidence

- U-269/U-326 accepted the respondent source parent, direct commission/third-party-use alternatives and common domestic-relationship gateway.
- U-337's 108-line occurrence locator and 17-section consumer classification are reconciled to the admitted B1 section collations.
- Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed full Lean build and executable model inventory.
- U-355 complainant term closure provides the parallel 210-hit method and primary-source/consumer crosswalk; the respondent denominator is separately 108.

## 5. A5 acceptance

- [x] All 108 hits line-indexed; all are operative DVA section hits.
- [x] All 17 section contexts assigned to primary-source collation and consumer/role disposition.
- [x] All 11 s 1 hits covered by accepted semantic source-node evidence.
- [x] Respondent kept distinct from arrest actor, applicant, complainant, support person and third-party actor.
- [x] Order, warrant, weapon, custody, service, fee and territorial identities preserved.
- [x] Positive/negative regressions and exact-head full CI evidence recorded.

**Accounting:** U-356 closes the bounded A5 “respondent” term. The accepted-term count advances from **39/52 to 40/52**, and the remaining queue decreases from **13/52 to 12/52**. Independent legal review and global effective-interval/source reconciliation remain separate.
