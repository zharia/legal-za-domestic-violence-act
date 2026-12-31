# B1 primary-source reconciliation — sections 21 and 22

**Review date:** 24 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**Provisions:** DVA s 21, *Repeal of laws and savings*; s 22, *Short title and commencement*  
**Primary source:** Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, printed folio 20  
**Version disposition:** Original text operative from 15 December 1999; no amendment to ss 21–22 identified in the bounded five-Act corpus (Acts 55/2003, 31/2008, 1/2011, 14/2021 and 15/2023)  
**Actual commencement:** unresolved within the permitted source corpus. Act 116/1998 s 22 requires a date fixed by presidential proclamation; proclamations are excluded by the binding DVA source mandate.  
**Existing collation:** `source/sections-21-to-22-retained-text-collation.md`  
**Status:** B1 hierarchy and legal-effect classification reconciled for both headings, s 21's two labelled subsections and the two distinct legal effects within s 22's single sentence. A1 global source-currency and independent legal review remain open.

## 1. Governing source and version boundary

The original Act's printed folio 20 contains ss 21 and 22. The existing retained-text collation compares both headings and operative text with the original Gazette. No amendment to either provision was identified in the bounded five-amending-Act corpus. This is a bounded lineage disposition, not a universal claim that no other historical or future instrument could affect the Act.

Section 21's heading is “Repeal of laws and savings”. Subsection (1) repeals only the specified provisions of the Prevention of Family Violence Act 133 of 1993. Subsection (2) is the associated deeming rule for applications, proceedings and interdicts under those repealed provisions.

Section 22's enacted heading is “Short title and commencement”. The single operative sentence has two distinct effects: it assigns the Act's short title and establishes that commencement occurs on a date fixed by the President by proclamation in the Gazette. Proclamation R.97 fixed the actual commencement date as 15 December 1999. The statutory commencement mechanism is established by s 22; the date-fixing proclamation is outside the permitted source corpus. No actual commencement date is asserted in this formalisation.

## 2. Hierarchy and legal-effect disposition

| Current B1 unit ID | Parent | Legal-effect class | Source disposition |
|---|---|---|---|
| `DVA:component:s-21` | Act | Component heading | Enacted heading; no independent operative rule. |
| `DVA:s-21:L2139:1` | s 21 | Express partial repeal | Repeals PFVA Act 133/1993 ss 1, 2, 3, 6 and 7. It does not repeal the whole PFVA. |
| `DVA:s-21:L2142:2` | s 21 | Transitional deeming / savings rule | Any application made, proceedings instituted or interdict granted under the provisions identified in subsection (1) is deemed made, instituted or granted under the DVA. The three matter classes remain distinct. |
| `DVA:component:s-22` | Act | Component heading | Enacted heading “Short title and commencement”; navigation only. |
| `DVA:s-22:short-title:L2147` | s 22 | Statutory short-title designation | Names the Act as the Domestic Violence Act, 1998. |
| `DVA:s-22:commencement-clause:L2147` | s 22 | Proclamation-based commencement mechanism | The Act comes into operation on a date fixed by the President by proclamation in the Gazette; Proclamation R.97 fixed 15 December 1999. |

The s 21(1) repeal is limited to five enumerated predecessor-Act provisions. The s 21(2) deeming rule is limited by reference to matters under the provisions repealed by subsection (1); it is not a general conversion of every matter under the PFVA.

### B2 interpretation reservation — express “pending” qualifier

The enacted wording of s 21(2) does **not** expressly use the word “pending”. It refers to any application made, proceedings instituted or interdict granted under the provisions in subsection (1). The model has therefore been adjusted to make predecessor-Act origin the text-level trigger for the deeming rule. `pendingAtCommencementOfDomesticViolenceAct` remains available in `Section21TransitionSavingsFacts` as contextual evidence, but it is not a statutory prerequisite in `Section21TransitionSavingsRule`.

This is a model-boundary correction, not a legal opinion that every concluded historical matter must be treated as presently enforceable. The Lean predicate now captures the enacted words without importing an unexpressed pending condition; any further temporal/legal consequence of the status of a particular application, proceeding or interdict remains for case-specific South African legal analysis. U-081 is closed as an unsupported model restriction; the underlying interpretive boundary remains disclosed for legal review.

## 3. Source and version controls

- s 21(1) and (2) are original Act text; no amendment was identified in the bounded five-Act corpus.
- s 22's heading and operative sentence are original Act text; no amendment was identified in the bounded five-Act corpus.
- The s 22 heading in the working transcription was corrected previously from “Short title” to the enacted “Short title and commencement”; the operative sentence already matched the Gazette.
- Section 22 requires a presidential proclamation to fix the actual commencement date. Because proclamations are excluded, the date remains unresolved here; do not infer it from assent or publication.
- The source-line IDs for the two s 22 effects share the same source line because the enacted sentence is compound; the B1 split is by distinct legal effect, not by a claim that the Gazette prints two sentences.

## 4. Existing Lean correspondence — source disposition is not B2 closure

Existing model anchors include:
- `section21RepealedProvisions` and its exact-five/distinctness proofs;
- `Section21SavedMatter` and `Section21TransitionSavingsFacts`;
- `Section21TransitionSavingsRule` and its origin/pending/deeming regressions;
- the original-Act commencement chronology and Proclamation R.97 source evidence in `DomesticViolence/TransitionAndCommencement.lean` and `DomesticViolence/AmendmentChronology.lean`.

The s 21 model now treats predecessor-Act origin as the text-level trigger and retains pending status only as contextual evidence. The s 22 source split does not require two separate runtime events; it records the two legal effects of the one statutory sentence. This source note does not claim independent validation of every case-specific transitional consequence.

## 5. Acceptance and remaining boundary

- [x] Reconcile s 21 heading and both labelled subsections against original Act 116/1998, GG 19537, printed folio 20.
- [x] Classify the five-provision partial repeal separately from the three-class deeming/savings rule.
- [x] Reconcile s 22 heading and split its single operative sentence into short-title and proclamation-based commencement effects.
- [x] Preserve the statutory proclamation-based commencement mechanism and classify the actual date as unresolved under the permitted-source boundary.
- [x] Confirm no amendment to ss 21–22 in the bounded five-Act corpus.
- [x] Flag the model's additional pending-at-commencement condition as a B2/legal-interpretation issue, not an enacted textual requirement.
- [x] Resolve U-081 at the model boundary by removing the unexpressed pending-at-commencement prerequisite while retaining pending status as contextual evidence; independent legal review of case-specific consequences remains open.
- [ ] Complete A1 global source-currency/discrepancy disposition and independent legal review.

**Original source-only tranche:** no Lean code changed and no Lean CI was run at that time. The later model-boundary correction is recorded in Section 7 below.

## 6. Primary authorities

- Domestic Violence Act 116 of 1998, GG 19537, printed folio 20: https://www.parliament.gov.za/storage/app/media/Acts/1998/Act_116_of_1998_Domestic_Violence_Act.pdf
- Existing retained-text collation: `source/sections-21-to-22-retained-text-collation.md`.


## 7. U-081 model-boundary disposition — 26 December 2026

The original rule made deeming follow only from the conjunction of predecessor-Act origin and pending-at-commencement status. The enacted s 21(2) text names the predecessor provisions and the three saved matter classes but does not state that additional pending condition. The rule is now text-first: predecessor-Act origin implies the stated deeming effect. The pending fact remains recorded in the facts structure but is not a gate in the statutory predicate. Positive coverage confirms the deeming consequence can be derived when the pending fact is false; the three matter classes remain separately represented.

This closes U-081 as a model-boundary/source-fidelity defect. It does not decide the case-specific legal consequences of a concluded application, completed proceedings or discharged interdict; those require legal interpretation of the transitional provision and relevant procedural law. No broader transitional rule is inferred.

## Active DVA-only implementation correction — 29 December 2026

The active Lake target is now `DVAActOnly.ClosingProvisions`, imported by `DomesticViolenceActCore`. This supersedes the legacy `DomesticViolence/TransitionAndCommencement.lean` references for active-build purposes.

The active s 21 model enumerates exactly the five repealed predecessor-Act provisions (ss 1, 2, 3, 6 and 7). Its s 21(2) savings predicate covers an application made, proceedings instituted or an interdict granted under the predecessor Act. **It does not require the matter to have been pending at commencement**: the enacted s 21(2) text contains no such condition. The earlier 23 December “pending-at-commencement” model was an over-narrow legacy interpretation and is not active-build evidence. This aligns the active model with the source-only U-081 disposition in `source/b1-primary-source-reconciliation-sections-21-and-22-2026-12-24.md`.

The active s 22 model records the exact short title and requires both a date fixed by the President by proclamation and publication in the Gazette. The date remains an optional input because the permitted Act text requires a presidential proclamation and Gazette publication but does not supply the actual date. No proclamation-derived date is imported or inferred.

Exact-head full CI [52488202835](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52488202835) passed at code head `9f435adbd915e12d35c129a820ccbc71760aeac0`, including the full Lean build and executable model inventory. The active s 21–22 code increment is verified; independent legal review and global source/version acceptance remain open.
