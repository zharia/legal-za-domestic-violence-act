# Section 1 “prescribed” — ss 2, 2A, 2B and 3 consumer joins

**Date:** 31 December 2026  
**Status:** ACCEPTED — eight non-s 5B sites operationally joined.  
**Code head:** `03ff4a33dac5378552c4d80f66e44beea1ac2047`.  
**Exact-head full CI:** [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) — passed, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.  
**Current statutory source:** `source/domestic-violence-act-116-of-1998.md`, ss 2, 2A, 2B and 3.

## Source-derived use-sites

The current DVA text yields eight distinct prescribed use-sites in these sections:

| # | Source provision | Statutory requirement | Operational consumer |
|---:|---|---|---|
| 1 | s 2(1)(b) | Notice contains information as prescribed | `DVASection2PrescribedLinked` |
| 2 | s 2(1)(c) | Explain notice in prescribed manner | `DVASection2PrescribedLinked` |
| 3 | s 2A(2)(a)(i) | Functionary's report in prescribed form | `DVASection2AReportPrescribedLinked` |
| 4 | s 2A(2)(a)(ii) | Submit report in prescribed manner | `DVASection2AReportPrescribedLinked` |
| 5 | s 2B(2)(a) | Adult report in prescribed form | `DVASection2BReportPrescribedLinked` |
| 6 | s 2B(2)(c) | Submit adult report in prescribed manner | `DVASection2BReportPrescribedLinked` |
| 7 | s 3(3)(b)(i) | Provide prescribed accessible-shelter/public-health list | `DVASection3PrescribedLinked` |
| 8 | s 3(3)(b)(ii) | Hand notice containing information as prescribed | `DVASection3PrescribedLinked` |

These eight sites are included in the canonical `DVASection1PrescribedConsumerUse` inventory in `DVAActOnly/Definitions.lean`. That single master inventory contains 27 sites: the eight above plus the 19 s 5B sites. It has exact-length, duplicate-freedom and constructor-completeness proofs. Each `DVASection1PrescribedUseEvidence` record carries the canonical use-site tag, event identity, matter identity and section 1 prescribed evidence.

## Identity, trigger and source-boundary treatment

- **s 2:** notice-information evidence is bound to `noticeIdentity`; explanation-manner evidence is bound to the distinct `explanationIdentity`. Both are required only where the corresponding notice/explanation is reasonably possible. The existing assistance predicate continues to enforce chosen official language, notice delivery, explanation content and actor/recipient identity.
- **s 2A:** prescribed form and manner evidence are bound to the report identity in the procedure record, which is joined to the functionary/reporting facts and reporter identity. The evidence requirement is conditional on the s 2A reporting trigger.
- **s 2B:** prescribed form and manner evidence are bound to the same report identity. The wrapper also preserves equality between the failure-offence facts' report/reporter identities and the report-procedure facts. Evidence is required only where the report is made.
- **s 3:** the prescribed list and prescribed-information notice are bound to distinct list and notice identities. The list duty applies only through the enacted disjunction (no protection order **or** no pending application). Notice evidence is additionally conditional on reasonable possibility of handing the notice.
- Every evidence record must match the canonical use-site, operational event identity and matter identity; the matter must satisfy the current DVA s 1 definition (provided for by a regulation made under s 19).
- Prescribed forms, notice contents, list contents, regulations and external procedures remain opaque. The implementation does not invent their contents.

## Explicit source correction: s 3(3)(b)(iii)

Paragraph (iii) requires explanation of the notice, including DVA remedies and the applicable criminal-complaint right. It does **not** say that the explanation must be in a prescribed manner. No prescribed-use site is created for paragraph (iii), and no prescribed-manner condition is imposed on that explanation. The prescribed-information requirement belongs to paragraph (ii), the notice handed to the complainant.

## Regression and boundary coverage

- s 2: positive projections for both prescribed requirements; wrong-event and wrong-matter rejection for each; no-evidence boundary when neither notice nor explanation is reasonably possible.
- s 2A: positive form/manner projection; wrong-event and wrong-matter rejection for each; no-trigger boundary.
- s 2B: positive form/manner projection; wrong-event and wrong-matter rejection for each; no-report-made boundary, preserving report/reporter identity joins.
- s 3: positive list/notice projection; wrong-event and wrong-matter rejection for each; no-order/no-pending-application boundary.
- The s 3 source correction removes the unsupported prescribed-manner treatment of paragraph (iii).

## Remaining Act-wide work

This batch adds eight operationally joined sites outside s 5B. Together with the s 5B and s 4 sub-audits, 31/31 currently inventoried sites are operationally joined. The s 4 closure is recorded in `source/dva-section1-prescribed-s4-consumer-closure-2026-12-31.md`. The remaining source-first batches must classify and link the uses in s 4A, ss 5 and 5A, s 6, ss 8–10, s 13 and s 19, while reconciling every remaining section 1 definition consumer. The 65 literal occurrences outside the s 1 definition sentence are not presumed to be 65 independent use-sites.
