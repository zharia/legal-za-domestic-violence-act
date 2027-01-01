# A1 Gazette page-image coverage and residual verification register

> **Binding scope correction — 29 December 2026:** This register records Gazette page-image inspection only. Proclamations and other non-amending instruments are excluded by `docs/DVA_SCOPE_MANDATE.md` and cannot establish commencement dates. Any date below derived from a proclamation is historical and superseded; treat the effective interval as unresolved. The permitted-text version register is `source/dva-provision-version-interval-register.md`.

**Review date:** 20 December 2026  
**Branch:** main  
**Purpose:** distinguish page-image inspections actually recorded in the source audits from pages still requiring inspection and from textual comparisons still incomplete.  
**Status:** targeted page-image coverage complete for the bounded five-Act DVA source corpus; independent legal review remains open.

## Reading this register

“Inspected” below means a repository audit expressly records a visual/page-image check of that printed Gazette page. This register records what was actually inspected; it does not turn page-image coverage into a claim that every word has been independently retyped or compared. A PDF text layer, OCR result, amendment map, or section narrative is not page-image evidence. A1 acceptance follows the proportionate standard in the master collation ledger: exact provision-level collation of amended/inserted text, focused retained-text checks at partial amendment/version boundaries, targeted image checks for material or OCR-sensitive passages, and explicit disposition of identified discrepancies. A blanket character-by-character redline of every paragraph or fresh image inspection of every page is not required.

Printed Gazette page numbers are used, not PDF viewer indices. Where the existing audit only says that a range was inspected, the range is reproduced as stated. Where it gives individual page numbers, only those numbers are treated as evidenced.

## Page-image coverage by instrument

| Instrument | DVA-targeting pages / locator | Image inspection recorded in repository | Residual page-image work |
|---|---|---|---|
| Domestic Violence Act 116 of 1998, GG 19537 (2 Dec 1998) | Printed pp. 2–20; DVA ss 1–22 and original CPA consequential amendment | Original front matter and s 1: pp. 2, 4, 6; ss 2–3: p. 6; ss 4–9: pp. 8, 10, 12, 14, 16; ss 10–22: pp. 16, 18, 20. These page checks are recorded in original-act-gazette-reconciliation.md and the provision-specific collation notes. | No known uninspected printed page in the published Act text. The original Act's retained text is reconciled through existing section-level and provision-specific collation records; any specific retained fragment still needing a focused check must be identified by provision and version boundary in the master ledger. |
| Judicial Matters Second Amendment Act 55 of 2003, GG 26206 | s 19, printed p. 16; insertion of DVA s 5(1A) | Printed p. 16 is recorded as visually inspected in act55-2003-and-act1-2011-dva-amendment-audit.md. | The exact s 5(1A) insertion boundary and its later replacement by Act 14/2021 s 9 are recorded in the dedicated s 5(1A) and s 5 2021 collations. The current source/version operation is reconciled; no blanket comparison beyond that provision-level record is required. |
| Jurisdiction of Regional Courts Amendment Act 31 of 2008, GG 31579 | Schedule 1 item 1, DVA s 1 “court”, printed p. 5 | Printed p. 5 is recorded as visually inspected in act31-2008-dva-court-definition-audit.md and the section 1 lineage notes. | The DVA-targeting row and exact “court” substitution are recorded in the dedicated 2008 audit and s 1 court-definition lineage. Act 31/2008 s 11(1) requires a proclamation, so its commencement interval is unresolved under the permitted source boundary. |
| Independent Police Investigative Directorate Act 1 of 2011, GG 34298 | Schedule 1 item 1(a)–(b), DVA s 18(4) and s 18(5)(c)–(d), English text, printed pp. 34 and 36 | Printed pp. 34 and 36 were freshly inspected on 23 Dec 2026 in act55-2003-and-act1-2011-dva-amendment-audit.md and the s 18(5)(d) correction note. | Exact replacement text and current working text are compared in `section-18-act1-2011-exact-gazette-collation.md`; the section 18 retained-text collation and the 2011/2021 version boundary are separately recorded. Any remaining semantic or interpretation question is carried in the unresolved-issues register, not left as an undefined redline task. |
| Domestic Violence Amendment Act 14 of 2021, GG 45824 | s 2, DVA s 1, printed pp. 4–18 | Complete printed pp. 4–18 sequence, plus printed p. 2 for the amendment legend, is expressly recorded as inspected in the section 1 collation/checklist. | Historical collation of all 24 original defined-term identities and exact-text records for all 31 new 2021 definitions are complete. The current ordered 52-definition sequence and s 1(2)(a)–(c) have separate exact collation records. Remaining definition-to-operative-use semantics are tracked under A5, not as a blanket word-level source exercise. |
| Domestic Violence Amendment Act 14 of 2021, GG 45824 | ss 3–8, DVA ss 2(c), 2A–2B, 3, 3A, 4 and 4A, printed pp. 18–26 | Printed pp. 18, 20, 22, 24 and 26 are expressly recorded as inspected in act14-2021-sections-3-to-8-amendment-audit.md. The exact collation `sections-2a-2b-exact-gazette-collation.md` additionally records visual inspection of p. 18 for the complete s 2A insertion and p. 20 for the complete s 2B insertion; p. 20 also shows the transition to substituted s 3. The page 22 image is additionally recorded in `section-3a-exact-gazette-collation.md` as the visual check for the complete s 3A insertion; that provision's current transcription comparison found no discrepancy. | The provision-level insertion/substitution operations and current text are reconciled in the dedicated ss 2A–4A records. Retained-text checks are bounded to the affected subsections and recorded version boundaries; no blanket line-by-line comparison is required. |
| Domestic Violence Amendment Act 14 of 2021, GG 45824 | ss 9–18, DVA ss 5–12, printed pp. 28–54 | The section 9–18 audit expressly records printed pp. 28, 40, 42, 44, 46, 48, 50, 52 and 54 as inspected. This pass has now additionally inspected the missing intervening pages 30, 32, 34, 36 and 38 directly from the official Gazette PDF page images (web page-image evidence refs: turn757014view0–turn757014view4). | The intervening pages 30, 32, 34, 36 and 38 were visually inspected in this pass. Page 30 contains the end of substituted s 5 and its clerk duties; p. 32 begins inserted s 5A and s 5B; p. 34 continues s 5B; p. 36 contains the s 5B cost/inquiry and offence provisions, including “taken into consideration”; p. 38 completes s 5B and begins s 5C. The full printed pp. 28–54 sequence is now image-inspected. The provision-level text collations and targeted corrections are recorded in the s 5–5C notes; no blanket line-by-line comparison is required. |
| Domestic Violence Amendment Act 14 of 2021, GG 45824 | ss 19–28 and Schedule, DVA ss 13, 15–20 and Schedule, printed pp. 54–66 | Printed pp. 54, 56, 58, 60, 62, 64 and 66 are expressly recorded as inspected in act14-2021-sections-19-to-28-amendment-audit.md. | The relevant amendment operations, Schedule rows and provision-level text are reconciled in the dedicated ss 19–28 and Schedule records. Existing page-image checks are reused; targeted source/transcription comparison is required only where an identified ambiguity or discrepancy remains. |
| Judicial Matters Amendment Act 15 of 2023, GG 50430 | s 19, DVA s 17(1)(d), printed p. 22 | Printed p. 22 is recorded as the primary Gazette locator and page image in judicial-matters-amendment-act-15-2023-domestic-violence.md. | The exact replacement clause and current paragraph are collated and interval-indexed; printed p. 22 is recorded as visually inspected. The paragraph-only operation and its text-version boundary are explicit; no further blanket redline is required. |

## Commencement-source boundary

Proclamations 97, R.13, R.41, R.3 and R.117 are outside the permitted substantive source corpus. They are not used to establish any DVA text version's effective date. The relevant Act/amending-Act commencement clauses are retained as the only permitted authority:

- Act 116/1998 s 22: commencement date unresolved;
- Act 55/2003 s 34: commencement date unresolved;
- Act 31/2008 s 11(1): commencement date unresolved;
- Act 1/2011 s 37: commencement date unresolved;
- Act 14/2021 s 28(1): commencement dates for the DVA amendments unresolved; s 28(2) alone expressly commences s 19A on publication, 28 January 2022;
- Act 15/2023 s 35(2): no permitted commencement date for DVA s 17(1)(d) is established; effective date unresolved.

The A1 page-image register does not treat excluded proclamations as source evidence.

## Consolidated residuals

1. **Act 14/2021 ss 9–18 page-image coverage — closed:** printed pp. 28, 30, 32, 34, 36, 38, 40, 42, 44, 46, 48, 50, 52 and 54 are now expressly evidenced as visually inspected. The five intervening pages were inspected on 20 Dec 2026 and are recorded in the section 9–18 audit and the s 5A–5C collation note.
2. **Provision-level text collation:** the identified amended/inserted provisions have dedicated exact-operation and current-text collation records. The A1 master ledger identifies any retained fragment or version boundary requiring focused additional verification. No blanket line-/token-level redline of every paragraph is required.
3. **Original Act retained text:** original Act pages are covered by existing page-image audits and section-level retained-text collations. Any specific unverified fragment must be identified by provision and legal effect; an undefined whole-Act comparison task is not an acceptance criterion.
4. **Pre-2021 amendments:** Act 55/2003 and Act 1/2011 have bounded page-image and exact provision-level text collation. Act 31/2008's DVA row is image-checked and its exact definition lineage is separately recorded.
5. **Section 1 textual completion:** the 24 original identities, 31 new 2021 definitions, current 52-definition sequence and s 1(2)(a)–(c) have separate exact collation records. Definition-to-operative-use semantics remain in A5.
6. **Discrepancy disposition:** identified transcription and source-locator defects have recorded corrections. The remaining A1 task is to reconcile any specifically identified variance in the master discrepancy/version register; no generic or unbounded discrepancy exercise is required.
7. **Independent legal review:** the repository contains no independent South African legal review sign-off. A source transcription audit by the implementer is not independent legal review.

## Section 6 provision-level collation — 20 December 2026

Act 14/2021 s 11, substituting DVA s 6, has now received a dedicated exact collation in `source/section-6-exact-gazette-collation.md`. The official page images for printed pp. 40 and 42 were inspected directly. The full replacement was compared with the working transcription, including the subsection (3)(b) repeated inner paragraph labels. No discrepancy was identified. This upgrades the page-image evidence to a bounded provision-level text collation for s 6 only; other text on those pages and the wider ss 5–12 redline remain open.

## A1 status — 1 January 2027

**Targeted page-image/source-evidence coverage: COMPLETE for the bounded five-Act DVA corpus.** The provision-level version register has 35 current components and 49 operation rows; B1 source-unit mapping/reverse traceability is complete at 720/720. The page-image and discrepancy registers contain the targeted visual checks and current dispositions. No blanket character-by-character redline or reinspection of already verified pages is required.

**A1 overall sign-off remains open only for independent South African legal review and its U-083/U-096 interpretive questions.** Commencement dates that require excluded proclamations or are unstated remain explicitly unresolved; this is a source-boundary hold, not an unrecorded page-image task. No Lean code or test changed in this register.


## Section 4 provision-level collation update — 20 December 2026

The original Act 116/1998 s 4 page image (GG 19537 printed p. 8) and Act 14/2021 s 7 page images (GG 45824 printed pp. 22–24) have now been used in a dedicated complete s 4 source collation: `section-4-exact-gazette-collation.md`. The original wording, enacted omission/insertion markup and current working transcription were reconciled; no discrepancy was identified. This upgrades the recorded work from page-image coverage to a bounded provision-level text collation for s 4 only. It does not close the remaining text on those pages or adjacent s 4A.


## Section 4A provision-level collation update — 20 December 2026

Act 14/2021 s 8, printed pp. 24 and 26, has now received a dedicated complete source-text collation: `section-4a-exact-gazette-collation.md`. Both page images were inspected, including the subsection (6) continuation across the page break. The inserted text was checked against the current transcription; no discrepancy was identified. The page-image register's existing visual-coverage evidence is now supplemented by a provision-level text disposition for s 4A. No earlier DVA s 4A version exists.



## Section 7 provision-level collation update — 20 December 2026

Act 14/2021 s 13, printed pp. 44, 46 and 48, has now received a dedicated amendment-operation collation in `section-7-exact-gazette-collation.md`. The four operations on DVA s 7 (subsections (1)–(2), new subsection (4A), subsection (5), and subsection (7)) were compared with the current transcription and visually inspected against the page images. No correction was required. This closes the bounded s 7 amendment tranche only; it does not certify all retained wording in s 7 or the surrounding pages.



## Section 8 provision-level collation update — 20 December 2026

Act 14/2021 s 14, printed pp. 48–50, has received a bounded amendment-operation collation in `section-8-exact-gazette-collation.md`. The official Gazette text was compared with the current transcription, using the existing page-image coverage record for the Act 14 ss 9–18 sequence. Two transcription discrepancies were corrected: the missing full stop in s 8(5)(d) and the extraneous word “criminal” in s 8(6). This entry does not claim a new image capture or full retained-text certification for subsections (2)–(3).

## Section 9 provision-level collation update — 20 December 2026

Act 14/2021 s 15, printed pp. 50 and 52, now has a dedicated whole-section source collation in `section-9-exact-gazette-collation.md`. The operative replacement was checked against the official Gazette text layer and the current DVA s 9 transcription. No discrepancy was identified. The earlier s 9 entry relied on the then-understood image-coverage record. A subsequent text-layer check exposed a duplicated “be” in the official PDF text layer at s 9(2), absent from the consolidated transcription. The PDF screenshot endpoint was inaccessible in this pass; the printed-image status is unresolved, and no fresh page-image inspection is claimed. The s 9 collation file and progress record have been qualified accordingly.

## Section 10 provision-level collation update — 20 December 2026

Act 14/2021 s 16, printed p. 52, now has a dedicated collation in `section-10-exact-gazette-collation.md`. Subsections 10(1) and (2) were checked against the official Gazette text layer and current transcription; no discrepancy was identified. Subsection 10(3) is retained. The PDF screenshot endpoint was inaccessible during this pass, so this entry does not claim fresh page-image inspection for the precise s 10 amendment text.

### Qualification to the section 9 visual-verification record

The section 9 collation's Gazette text-layer result contains a duplicated “be” in the subsection 9(2) amendment text (“must be be kept”). The consolidated transcription has one “be”. The page-image screenshot could not be retrieved to determine whether the duplication appears in the printed image or is a text-layer artefact. The prior s 9 collation and progress record have been qualified accordingly; the visual status is unresolved, not verified.

## Section 11(2) provision-level collation update — 20 December 2026

Act 14/2021 s 17, printed p. 52, has now received a dedicated amendment-text collation in `section-11-exact-gazette-collation.md`. The existing page-image coverage record already lists printed p. 52 as visually inspected; this pass relies on that record and does not claim a fresh image inspection. The substituted s 11(2)(a)–(b) wording matches the working transcription. This upgrades the record for the identified subsection only; s 11(1) is retained and its complete independent redline remains part of the wider A1 retained-text requirement.

## Section 12(1)–(2) provision-level collation update — 20 December 2026

Act 14/2021 s 18, printed p. 54, has now received a dedicated amendment-text collation in `section-12-exact-gazette-collation.md`. The existing page-image coverage record lists printed p. 54 as visually inspected within the complete ss 9–18 sequence; this pass relies on that record and does not claim fresh image inspection. Both substituted subsections match the current working transcription. Subsection 12(3) remains unamended. This records a bounded collation only; complete retained-text redline and Act-wide A1 remain open.

## Section 13(1) provision-level collation update — 20 December 2026

Act 14/2021 s 19, printed p. 54, has received a dedicated amendment-text collation in `section-13-exact-gazette-collation.md`. The existing page-image coverage record lists printed p. 54 as visually inspected in the complete ss 9–18 page sequence; this pass relies on that record and does not claim fresh image inspection. The substituted s 13(1)(a)–(c) wording matches the current working transcription. Subsection 13(2) remains unamended. This records a bounded amendment collation only; complete retained-text redline and Act-wide A1 remain open.

## Section 15 whole-section substitution collation update — 20 December 2026

Act 14/2021 s 20, printed p. 54, has received a dedicated whole-section substitution collation in `section-15-exact-gazette-collation.md`. The existing page-image coverage record lists printed p. 54 as visually inspected in the complete ss 9–18 sequence; this pass relies on that record and does not claim fresh image inspection. The replacement heading and both subsections match the current working transcription. This records a bounded whole-section collation only; complete Act-wide retained-text redline and A1 remain open.

## Section 16 whole-section substitution collation update — 20 December 2026

Act 14/2021 s 21, printed p. 54, has received a dedicated whole-section collation in `section-16-exact-gazette-collation.md`. The existing page-image coverage register records p. 54 as visually inspected; this pass relies on that existing record and does not claim fresh image inspection. A transcription correction was made to include “(Act 32 of 1944)” and “Act No. 10 of 2013” in accordance with the enacted amendment. The consolidated PDF's omission of the first parenthetical citation is recorded as a source-publication variance. A1 remains open.

## Section 17 whole-section substitution collation update — 20 December 2026

Act 14/2021 s 22, printed p. 56, has received a dedicated whole-section collation in `section-17-exact-gazette-collation.md`. The existing register records printed p. 56 as visually inspected. The later Act 15/2023 s 19 paragraph amendment is separately recorded at printed p. 22, also previously image-inspected in the relevant Act 15 source audit. This pass relies on those existing records and does not claim fresh image inspection. The current transcription matches the Act 14 replacement with the later Act 15 s 17(1)(d) overlay. A1 remains open.


## Section 18 amendment-operation collation update — 20 December 2026

Act 14/2021 s 23, printed folios 56–58, has a dedicated bounded collation in `section-18-exact-gazette-collation.md`. Earlier Act 1/2011 Schedule 1 item 1, printed folios 34–36, is also recorded for the historical amendments to subsection (4) and subsection (5)(c)–(d). This pass relies on official Gazette text-layer locators and does not claim fresh page-image inspection. The bounded Act 14 replacements in subsections 18(1), (2) and (4)(a) match the working transcription. The retained subsections and their earlier version history remain part of the wider A1 reconciliation.


## Sections 18A–18B insertion collation update — 20 December 2026

Act 14/2021 s 24, printed folios 58–60, has a dedicated insertion collation in `sections-18a-18b-exact-gazette-collation.md`. This pass relies on official Gazette text-layer locators and does not claim fresh page-image inspection. The section 18B(2)(e) transcription was corrected from “South African Police Services” to “South African Police Service”. The complete inserted provisions were reconciled at text level; visual page-image verification remains governed by the existing coverage evidence and is not newly asserted here.


## Sections 19–19A collation update — 20 December 2026

Act 14/2021 ss 25–26, printed folios 60–62, have dedicated bounded collations in `sections-19-19a-exact-gazette-collation.md`. The working transcription matches the enacted section 19 replacement and section 19A insertion; no correction was required. This pass used Gazette text-layer locators and did not freshly inspect the printed page images. The page-image status for these folios is therefore not upgraded by this entry. The permitted-text commencement is established only for s 19A on publication, 28 January 2022. The s 19 effective interval is unresolved under Act 14 s 28(1). A1 remains open.


## Section 20 and Schedule collation update — 20 December 2026

Act 14/2021 s 27, printed folios 64–66, has a dedicated bounded collation in `section-20-schedule-exact-gazette-collation.md`. The current DVA transcription matches the enacted section 20 replacement and all five Schedule amendment units across four external statutes. No operative wording correction was required. The working transcription's Schedule table heading was structurally malformed (truncated and duplicated column labels) and is corrected to the three column headings in the enacted Schedule. This pass uses Gazette text-layer locators only; printed page images were not freshly inspected and no visual-verification claim is added. Section 27 and the Schedule have a proclamation-dependent commencement under Act 14 s 28(1); their effective interval is unresolved. The external statutes' full current text and subsequent amendment history remain outside this DVA collation. A1 remains open.


**Section 9(2) text-layer discrepancy resolved (20 Dec 2026):** the official Gazette image of Act 14/2021 printed p. 50 was inspected directly. It reads “must be kept by the South African Police Service” with one “be”; the duplicated “be be” exists only in the PDF text layer. The current transcription is correct. The image-level finding and disposition are recorded in section-9-exact-gazette-collation.md. This resolves the specific s 9(2) discrepancy, not the whole-Act discrepancy gate.


## Act 15/2023 s 19 — DVA s 17(1)(d) image verification (23 December 2026)

**Printed p. 22, GG 50430:** freshly inspected the Gazette facsimile image at PDF page index 21. The heading identifies the 2021-amended DVA s 17; s 19 substitutes only subsection (1)(d). The underlined insertion is the alternative declaration relating to any application under the Act. The affidavit route, wilfulness and material-falsity language remain. The current working paragraph and punctuation match. Exact comparison: `source/section-17-1d-act15-exact-gazette-collation.md`. This closes the image check for this specific clause, not all Act 15 content or A1.


## Superseding discrepancy-status reconciliation — 23 December 2026

Earlier entries above are retained as an audit trail. The following later findings control the present status:

- **s 9(2):** the earlier unresolved text-layer duplication (“be be”) is superseded by the direct printed-image inspection in `section-9-exact-gazette-collation.md`. The image shows one “be”; the duplicate is a PDF text-layer artefact and the working transcription is correct.
- **s 3(2), s 3(3)(b)(iii)–(c):** two working-transcription defects (“who” rather than “whom”; paragraph (c) joined to paragraph (b)(iii)) were corrected and are detailed in `sections-2-and-3-historical-text-lineage-audit.md`. The exact-collation note has been updated to match.
- **s 18:** the DVA Schedule row in Act 1/2011 is on printed pp. 34 and 36; p. 38 begins the next statutory row. The corrected locator and fresh image inspection are recorded in `section-18-act1-2011-exact-gazette-collation.md`.

The consolidated current discrepancy/variance status is `a1-consolidated-discrepancy-and-publication-variance-register-2026-12-23.md`. No older entry is silently deleted; superseded statements remain visible for audit history.


## Act 14 of 2021 ss 19–28 — targeted English pages 54–62 (25 December 2026)

Inspected the official Gazette PDF page images for printed English pages 54, 56, 58, 60 and 62, covering the amendments to DVA ss 12–20, inserted ss 18A/18B/19A, and Act s 28 commencement material. The s 20/Schedule English pages 64 and 66 were inspected in the separate Schedule audit. The alternating Afrikaans pages are the translation; the Gazette identifies the English text as the signed text. The page 60 image was successfully inspected after one transient screenshot retrieval failure. Source: https://www.gov.za/sites/default/files/gcis_document/202203/45824gen788.pdf. This closes the targeted page-image criterion for this tranche, not a full redline or Act-wide A1 closure.
