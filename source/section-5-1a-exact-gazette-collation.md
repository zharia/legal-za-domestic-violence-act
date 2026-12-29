> **Binding scope correction — 29 December 2026:** This is a DVA text/source collation record. Any commencement date or interval below that depends on a proclamation or other non-amending instrument is superseded and must be treated as unresolved under `docs/DVA_SCOPE_MANDATE.md`. The permitted Act/amending-Act text operation remains in scope; external instruments and dates are not used. See `source/dva-provision-version-interval-register.md` for the controlling text-version treatment.

# Section 5(1A) — exact Gazette collation across the 2003 insertion and 2021 substitution

**Review date:** 23 December 2026  
**Checklist:** A1 — principal Act source authority and currency  
**Target:** Domestic Violence Act 116 of 1998, s 5(1A)  
**Status:** Bounded source collation complete for this subsection only. A1 remains open.

## 1. Source chain and operative intervals

| Version | Enacted operation | Primary source locator | Effective interval |
|---|---|---|---|
| Original 1998 Act | No s 5(1A) | GG 19537, 2 Dec 1998, s 5 | 15 Dec 1999 to 30 Mar 2005 |
| 2003 insertion | Act 55 of 2003 s 19 inserts a new s 5(1A) after s 5(1) | GG 26206, 31 Mar 2004, printed folio 16 | 31 Mar 2005 to 13 Apr 2023 |
| 2021 replacement | Act 14 of 2021 s 9 substitutes s 5 in full, expressly identifying it as amended by Act 55 of 2003 | GG 45824, 28 Jan 2022, printed folios 28–30; s 5(1A) on printed folio 28 | From 14 Apr 2023 |

Act 55 of 2003 s 19 commenced on 31 March 2005 under Proclamation R.13, GG 27406, 22 March 2005. Act 14 of 2021 s 9 commenced on 14 April 2023 under Proclamation R.117, GG 48419. The 2021 instrument's s 9 heading expressly records the prior Act 55 of 2003 amendment; the 2021 operation is a whole-section substitution, not a freestanding insertion alongside the 2003 text.

## 2. 2003 insertion — exact source meaning and operation

Act 55 of 2003 s 19 directs insertion after s 5(1). The underlined insertion on GG 26206 printed folio 16 is subsection (1A). Its operative sequence is:

1. “Where circumstances permit”;
2. “where a Family Advocate is available”;
3. the court “may” act, in the circumstances prescribed in the Mediation in Certain Divorce Matters Act 1987;
4. the court must be considering an application contemplated in s 5(1);
5. an investigation is carried out by the Family Advocate for the court's area of jurisdiction;
6. the investigation concerns the welfare of any minor or dependent child affected by the proceedings; and
7. the Mediation Act applies with the changes required by context.

The court's power is discretionary. The availability and prescribed-circumstances conditions are distinct from the “where circumstances permit” condition. The source does not make the investigation mandatory.

## 3. 2021 whole-section substitution — exact amendment boundary

Act 14 of 2021 s 9 substitutes s 5 of the principal Act. On GG 45824 printed folio 28, the amendment markup shows the old s 5(1A)(a) wording as omitted and the replacement subsection as follows in structure:

- The lead-in retains “Where circumstances permit”, identifies the court as considering an application under subsection (1), and preserves “may cause an investigation to be carried out”.
- Paragraph (a) retains the Family Advocate route, but removes the separate “where a Family Advocate is available” and prescribed-circumstances wording. It replaces “any minor or dependent child” with “any child affected by the proceedings in question”.
- Paragraph (b) adds an alternative investigation by a designated social worker under s 47 of the Children's Act 2005, where it appears to the court that a child involved in or affected by the proceedings is in need of care and protection.
- Both paragraphs retain the contextual-application language for their respective incorporated Acts.

This is not merely an editorial rearrangement. It changes the statutory conditions and adds a second investigation route. The 2003 wording is historical after 13 April 2023 and must not be carried forward as if still operative.

## 4. Current working-text comparison

The current working transcription in `source/domestic-violence-act-116-of-1998.md`, under s 5(1A), matches the 2021 enacted structure:

- common “where circumstances permit” gateway and discretionary “may”;
- Family Advocate paragraph with the “any child” formulation;
- separate designated-social-worker paragraph and its care-and-protection threshold;
- contextual application of the Mediation Act and Children's Act respectively.

No discrepancy was identified in this bounded s 5(1A) comparison. The enacted 2021 markup, rather than the secondary consolidation alone, is the authority for the historical deletion and insertion operations.

## 5. Model and legal-review boundary

No Lean predicate was changed by this source-collation task. It closes only the A1 source-text collation for s 5(1A), not the substantive semantic audit of the Family Advocate/social-worker routes, nor any general formalisation of the Mediation Act or Children's Act. Any external-law work remains limited to the exact provisions incorporated by DVA s 5(1A).

## 6. Evidence and remaining A1 work

- Act 55 of 2003, s 19, GG 26206, printed folio 16: https://www.justice.gov.za/legislation/acts/2003-055.pdf
- Proclamation R.13, GG 27406, 22 March 2005; commencement 31 March 2005.
- Act 14 of 2021, s 9, GG 45824, printed folio 28: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117, GG 48419, 14 April 2023.
- Working comparison: `source/domestic-violence-act-116-of-1998.md`, s 5(1A).

The full Act-wide retained-text redline, remaining amendment-unit comparisons, complete discrepancy disposition and independent South African legal review remain open. This subsection-level result does not close A1.

## 7. Subsequent A5 semantic consumer link — section 1 social worker / section 5(1A)(b)

The A1 source-collation finding above remains unchanged: the 2003 insertion and 2021 whole-section substitution, current wording and commencement intervals were checked against the enacted sources. A separate A5 semantic increment was added on 23 December 2026. The designated-social-worker route now requires both the section 1 DVA definition (registration under Social Service Professions Act s 17) and the distinct designation contemplated by Children's Act s 47, with same-person correlation. See `Section5DesignatedSocialWorkerDefinitionLink` in `DomesticViolence/InterimOrders.lean` and the section 1 textual-use inventory. Exact-head Lean CI passed in [run 51325640047](https://github.com/zharia/legal-za-domestic-violence-act). The external Acts remain qualification evidence inputs; no general external-Act formalisation is claimed.
