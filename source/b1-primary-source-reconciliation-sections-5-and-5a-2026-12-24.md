# B1 primary-source reconciliation — sections 5 and 5A

**Review date:** 24 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**Coverage:** DVA s 5 (including current s 5(1A)) and s 5A  
**Status:** bounded Gazette source and hierarchy tranche reconciled; semantic Lean coverage remains a separate B2/A5 task.

## 1. Governing instruments and version sequence

- Domestic Violence Act 116 of 1998, GG 19537, printed pp. 8–10: original s 5.
- Judicial Matters Second Amendment Act 55 of 2003, s 19, GG 26206, printed p. 16: inserted the former s 5(1A); Act 55 s 34 requires proclamation commencement, and the date is not established by permitted text.
- Domestic Violence Amendment Act 14 of 2021, s 9, GG 45824, printed pp. 28–30: substituted s 5 in full, expressly including its prior amendment by Act 55/2003. The former 2003 subsection is therefore displaced, not cumulatively retained. Current s 5(1A) is the 2021 version.
- Act 14/2021 s 10, GG 45824, printed pp. 32–34: inserted s 5A after s 5.
- Act 14/2021 s 28(1) makes commencement of ss 5 and 5A proclamation-dependent; no date is established by permitted text and no s 6A exception is inferred.

The existing A1 records `section-5-1a-exact-gazette-collation.md`, `section-5-2021-p28-exact-gazette-collation.md`, `section-5a-5c-gazette-page-image-collation.md` and `sections-5-to-5c-combined-source-status.md` provide the targeted textual and page-image comparison. This tranche reuses that evidence; it does not repeat a full-page character audit.

## 2. B1 source-unit hierarchy

The B1 register now marks 36 labelled source units in s 5 and 11 labelled source units in s 5A as primary-source reconciled. Their component headings remain separately identified. The parent-child structure is:

### Section 5

- `s 5(1)` and `s 5(1A)` are sibling subsections. In current s 5(1A), paragraphs (a) and (b) are sibling alternative investigation routes beneath the subsection.
- `s 5(2)(a)` and `s 5(2)(b)` are sibling threshold limbs. Within (a), subparagraphs (i) and (ii) are cumulative facts: domestic violence and resulting harm. The opening subsection also requires that issuing the order be immediately necessary to protect the complainant. Do not collapse this into a single undifferentiated prima facie test.
- In `s 5(3)(a)`, subparagraphs (i)–(iii) are the separate documents/record to be served. Paragraphs (b) and (c) are siblings of (a): the show-cause/return-date direction and the clerk's immediate notification/repository-capture duties.
- `s 5(4)(a)`–(c) are sibling duties for the no-interim-order branch. This branch is distinct from s 5(3), which is triggered when an interim order is issued.
- `s 5(5)(a)) and (b) are sibling return-date and notice-capture rules. The minimum ten-day return-date rule and the respondent's earlier-date route on at least 24 hours' written notice are distinct temporal conditions.
- `s 5(6)` is an independent effectiveness rule: the interim order takes effect upon service of its existence and content on the respondent.
- `s 5(7)(a))–(c) are sibling post-respondent-service duties; `s 5(7)(c)(i)) and (ii) are the two documents to be served on the complainant.
- `s 5(8)(a)) and (b) are sibling duties triggered by service/return of the documents in s 5(7)(c); repository capture and forwarding certified copies to the complainant's chosen police station must remain distinct.
- `s 5(9)` is the continuing-duration rule: the interim order remains in force until set aside by a competent court.

### Section 5A

- `s 5A(1)` is a discretionary court power to subpoena a person or require a book, document or object, in the prescribed manner and at any stage, where the evidence appears essential to the just decision.
- `s 5A(2)(a)` concerns a person subpoenaed under subsection (1); `s 5A(2)(b)` is a separate route for a person already attending who is warned by the court. Subparagraphs (i) and (ii) are cumulative conditions for the latter route.
- `s 5A(3)(a))–(d) are sibling failure modes under the offence-opening clause: failure to attend/remain, failure to appear after adjournment at the specified place/date/time, failure to remain after adjournment, or failure to produce the specified subpoenaed material. The offence consequence is attached to the subsection's opening language, not to paragraph (d) alone.

## 3. Legal-effect and model boundary

This is source identity and hierarchy work, not a claim that every legal effect is already faithfully represented in Lean.

For B2/A5, the next semantic review must keep distinct:
1. court duties and evidential discretion in s 5(1);
2. discretionary child-welfare investigation routes in s 5(1A);
3. the cumulative interim-order gateway in s 5(2);
4. the issued-order and no-order procedural branches in ss 5(3) and 5(4);
5. return-date timing and written-notice alternative in s 5(5);
6. service-dependent commencement of interim-order effect in s 5(6);
7. respondent and complainant service-return sequences in ss 5(7)–(8);
8. duration until set-aside in s 5(9);
9. the court's subpoena discretion and essential-evidence threshold in s 5A(1);
10. the distinct attendance obligations in s 5A(2); and
11. the four offence-triggering failures in s 5A(3).

The repository's current `s 5(7)` and `s 5(8)` capture duties refer to the integrated electronic repository. They are statutory text and are not silently suspended here; however, this note does not assert that the separate s 6A repository-establishment provision has commenced or that an operational repository exists.

## 4. Dispositions and limitations

- The current s 5 and s 5A source units are reconciled against the enacted amendment operations and the existing targeted Gazette collation records.
- The 2003 former s 5(1A) is historical and must not be mistaken for the current subsection.
- The current subsection (1A) routes are governed by the 2021 whole-section substitution.
- No source anomaly is normalised into different statutory wording.
- This does not close A1 globally, the 589-unit B1 register, B2 semantic acceptance, U-055/s 6A commencement, or independent South African legal review.
- No Lean source was changed and no new Lean CI was run in this documentation/register-only increment.

## 5. Primary authorities

- [Domestic Violence Act 116 of 1998, GG 19537](https://www.justice.gov.za/legislation/acts/1998-116.pdf)
- [Judicial Matters Second Amendment Act 55 of 2003, GG 26206](https://www.justice.gov.za/legislation/acts/2003-055.pdf)
- [Domestic Violence Amendment Act 14 of 2021, GG 45824](https://www.justice.gov.za/legislation/acts/2021-014.pdf)
- Act 55/2003 s 34 (proclamation-required commencement; date not established by permitted text).
- Act 14/2021 s 28(1) (proclamation-required commencement; date not established by permitted text).
