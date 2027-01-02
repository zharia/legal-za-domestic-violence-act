# B1 primary-source reconciliation — section 1(1) “clerk of the court” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), defined term “clerk of the court”  
**Primary source:** Domestic Violence Act 116 of 1998, GG 19537, printed folio 2; Act 14 of 2021 s 2, GG 45824, printed folio 4  
**Version boundary:** original definition operative from 15 December 1999; current whole-section replacement operative from 14 April 2023 under Proclamation R.117 of 2023  
**Status:** B1 parent hierarchy and legal-effect classification reconciled using existing primary-source collation. No Lean code changed; no fresh page-image inspection is claimed.

## 1. Source history and enacted wording

The original Act defines “clerk of the court” by reference to a clerk appointed under section 13 of the Magistrates’ Courts Act, 1944, and includes an assistant clerk of the court so appointed. The historical identity ledger records this definition as original Act s 1(ii), GG 19537, printed folio 2.

Act 31 of 2008, Schedule 1 item 1, amended the DVA definition of “court”; it did not amend the “clerk of the court” definition. Act 14 of 2021 s 2 replaced the whole of DVA s 1, but its amendment markup makes no substantive change to this definition. The current transcription preserves the same appointment-based rule.

The source comparison reuses the existing historical identity ledger, current 52-term sequence reconciliation and exact s 1 collation. It does not assert a new Gazette-page image inspection or a complete Act-wide retained-text redline.

## 2. B1 hierarchy

Canonical source parent: `DVA:s1-def:L117:clerk-of-the-court`.

The definition is one continuous, unnumbered parent beneath s 1(1). It contains no enacted paragraph or subparagraph children. The words “and includes” introduce the assistant-clerk extension within the same definition; they do not create a separately labelled source unit.

The semantic decomposition is:

1. A clerk appointed under Magistrates’ Courts Act s 13 qualifies.
2. An assistant clerk qualifies only where that assistant is also appointed under s 13.
3. The statutory text does not extend the class to any person who informally performs clerical work or merely works at a court.

## 3. Legal-effect classification

This is a defined-person/status rule. It does not itself appoint a clerk, create a general administrative duty, confer judicial authority or establish the terms of employment. The appointment facts are external legal/administrative inputs.

The existing Lean predicate `IsDvaClerkOfCourt` represents the two statutory routes as alternatives: appointment as a clerk under s 13, or status as an assistant clerk so appointed. Existing consumer links use this predicate where the Act or an instrument assigns a duty to a clerk. This source note makes no claim of new Lean verification.

## 4. Version and commencement disposition

The textual identity is continuous across the original Act, the 2008 amendment interval and the 2021 whole-section replacement:

| Interval | Source operation | Disposition |
|---|---|---|
| 15 Dec 1999–8 Aug 2010 | Original DVA s 1(ii) | Definition introduced. |
| 9 Aug 2010–13 Apr 2023 | Act 31/2008 Schedule 1 item 1 | No change to this definition; the item changes “court”. |
| 14 Apr 2023 onward | Act 14/2021 s 2 whole-section substitution | Definition retained without substantive amendment marking. |

The 2021 replacement of the whole section does not mean every defined term was substantively changed. The unchanged clerk definition remains a distinct version-identity result.

## 5. Register disposition and remaining work

The existing nested source-unit register already contains the canonical parent candidate at transcription line 117. It is now recorded as a validated unnumbered definition parent; no internal child units or extra statutory component are invented. No locator count changes.

- [x] Confirm original source identity and current wording against the existing exact collation.
- [x] Confirm Act 31/2008 item 1 does not amend the clerk definition.
- [x] Confirm Act 14/2021 s 2 retains the definition without substantive amendment marking.
- [x] Validate one unnumbered parent and the assistant-clerk inclusion as internal text.
- [x] Classify the term as a status rule, not an appointment or duty.
- [ ] Complete the remaining section 1 parent/child and version dispositions.
- [ ] Complete A1 retained-text redline/discrepancy review and independent South African legal review.

**This closes one bounded B1 definition-parent tranche only. It does not close A1, B1, A5 or the Act as a whole.**

## 6. Related primary-source records

- Original Act 116/1998 historical identity ledger: `source/section-1-historical-definition-identity-ledger.md`.
- Act 14/2021 current sequence: `source/section-1-current-definition-sequence-reconciliation.md`.
- Whole s 1 text/version collation: `source/section-1-statutory-text-collation.md`.
- Official Act 14/2021 PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Original Act 116/1998 PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf
- Proclamation R.117/2023: https://www.gov.za/sites/default/files/gcis_document/202304/48419rg11571proc117.pdf


## Act-only formalisation acceptance — 28 December 2026

`DVAActOnly/ClerkOfCourt.lean` is integrated into `DomesticViolenceActCore` and the executable inventory. Both the clerk and expressly included assistant clerk require appointment under the DVA's referenced Magistrates' Courts Act s 13; the external appointment rule remains opaque. Exact-head full CI [52194164712](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52194164712) passed at `6e4b4d21a0edc1b846e3a224acc496e3cb9d15f8`, including the full DVA-only Lean build and executable inventory.


## Binding commencement-scope correction — 2 January 2027

The earlier 15 December 1999 and 14 April 2023 effective intervals assigned under Proclamations 97/R.117 are superseded. Under the binding DVA source reclassification in `source/primary-source-instrument-manifest.md`, proclamations are historical provenance only and are excluded from the permitted substantive corpus. The original Act s 22 and Act 14/2021 s 28(1) are proclamation-dependent; both effective intervals are **unresolved**. The enacted text and source unit `DVA:s1-def:L117:clerk-of-the-court` remain validated. Do not import proclamation-derived dates.
