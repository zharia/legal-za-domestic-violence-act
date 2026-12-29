# B1 primary-source reconciliation — sections 2 to 3A

**Review date:** 24 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**Coverage:** DVA ss 2, 2A, 2B, 3 and 3A  
**Status:** focused source-unit tranche reconciled; not whole-register closure.

## 1. Source hierarchy and version control

The controlling enacted instruments for this tranche are:

- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, especially s 2, printed p. 8.
- Domestic Violence Amendment Act 14 of 2021, GG 45824, 28 January 2022:
  - s 3 substitutes only s 2(c), leaving s 2(a) and (b) from the principal Act in place;
  - s 4 inserts ss 2A and 2B after s 2;
  - s 5 substitutes s 3; and
  - s 6 inserts s 3A after s 3.
- Act 14/2021 s 28(1) makes commencement proclamation-dependent. Because proclamations are excluded by the binding source mandate, no commencement date is assigned to these provisions; s 6A is not treated as a special exception.

Primary Gazette copies:
- [Act 116 of 1998, GG 19537](https://www.parliament.gov.za/storage/app/media/Acts/1998/Act_116_of_1998_Domestic_Violence_Act.pdf)
- [Act 14 of 2021, GG 45824](https://www.justice.gov.za/legislation/acts/2021-014.pdf)

## 2. Hierarchy reconciled

The B1 nested source-unit register now records the controlling Gazette reference, amendment effect and parent-child relationship for all 41 labelled source-unit candidates in these five sections, plus their five section-component headings.

### Section 2

- s 2(a), (b) remain part of the original enacted section 2.
- Act 14/2021 s 3 substitutes paragraph (c), including the prescribed manner and remedies/right-to-lodge-a-criminal-complaint explanation.
- The three paragraphs remain direct children of section 2. No new subsection level is inferred.

### Section 2A

Inserted by Act 14/2021 s 4.

- s 2A(1)(a) and (b) are children of subsection (1).
- s 2A(2)(a), (b) and (c) are siblings under subsection (2).
- s 2A(2)(a)(i) and (ii) are children of paragraph (a).
- s 2A(2)(a)(ii)(aa) and (bb) are children of subparagraph (ii).
- s 2A(3)(a) and (b) are children of subsection (3).

The hierarchy preserves the legal distinction between the mandatory report/risk-assessment steps in paragraphs (a) and (b), and the discretionary further-services power in paragraph (c). The good-faith protection and confidentiality exception in subsection (3) are separate legal effects.

### Section 2B

Inserted by Act 14/2021 s 4.

- s 2B(2)(a)–(c) are children of subsection (2).
- s 2B(3)(a) and (b) are children of subsection (3).
- Subsections (1), (2), (3) and (4) are siblings under section 2B.

Subsection (1) expressly applies only outside s 2A(2) circumstances; subsection (4) attaches an offence to failure to comply with subsection (1). The source-unit register preserves that residual-route structure.

### Section 3

Substituted by Act 14/2021 s 5.

- Subsections (1), (2) and (3) are siblings under section 3.
- Section 3(3)(a), (b) and (c) are siblings under subsection (3).
- Section 3(3)(b)(i), (ii) and (iii) are children of paragraph (b).

The distinction between discretionary arrest under subsection (1) and mandatory arrest under subsection (2) is retained. Paragraph 3(3)(b) is a conditional gateway for the prescribed shelter/public-health list and the notice/explanation steps.

### Section 3A

Inserted by Act 14/2021 s 6.

- Subsections (1) and (2) are siblings under section 3A.
- Section 3A(1)(a) and (b) are children of subsection (1).
- Section 3A(2)(a) and (b) are children of subsection (2).

The subsection (1) entry power requires both the reported physical-violence offence condition and the reasonable-suspicion condition concerning a person who may furnish information in a private residence. Subsection (2)(b)'s force power is conditional on refusal of admission and limited to force reasonably necessary.

## 3. Heading distinction: section 3A

The Arrangement of Sections in Act 14/2021 uses the title **“Entering of private dwelling for purposes of obtaining evidence”**. The heading immediately preceding the inserted operative text of section 3A uses **“Entering of private residence for purposes of obtaining evidence”**. The source transcription's section-body heading follows the latter. These are two distinct locations in the enacted instrument, so the register records both rather than silently replacing one with the other.

## 4. Formalisation cross-check

The source-unit tranche aligns with existing typed model areas:

- section 2 assistance and conditional notice/explanation: `Section2AssistanceAssessment`;
- section 2A and 2B reporting: `DomesticViolence/Reporting.lean`;
- section 3 arrest thresholds and non-SAPS assistance: `DomesticViolence/ArrestAndEntry.lean` and the section 2/3 verification suite;
- section 3A private-residence entry: `DomesticViolence/ArrestAndEntry.lean`.

This is a source/hierarchy reconciliation, not a claim that every statutory element in these modules has been independently accepted. The existing typed models remain subject to their separate semantic and legal review.

## 5. Reconciliation result

- B1 section-component headings reviewed: **5**.
- B1 labelled source-unit rows reviewed and updated: **41**.
- Total B1 rows updated in this tranche: **46**.
- Parent-child relationships checked against the enacted text and amendment operation.
- The five section 3A arrangement/body headings retained distinctly.
- No new statutory paragraph was invented from an unnumbered continuation.
- A1 remains open; the B1 register still contains the remaining Act source units outside this tranche.

Register update commit: `42c0027b8863d4e2727aedf9af96cf5f3beaa100`.

## 6. Next work

Continue the B1/A1 reconciliation in provision order with sections 4 and 4A, paying particular attention to the nested (aa)/(bb) application routes, electronic lodgement, the section 4(3) representative-applicant consent exceptions, and the multi-stage section 4A safety-monitoring notice process. Preserve separate treatment for statutory text, amendment effect and commencement.


## 7. Section 2A(3) and 2B(3)-(4) semantic identity composition — 25 December 2026

The reporting-protection routes have since been strengthened to compose the validated statutory units with the same identified actor and report record:

- AR-004 / s 2A(3): `Section2AFunctionaryReportingProtectionLink` composes the s 2A(2) section 1 functionary qualification with the s 2A(3) report/protection link over the same `Section2AReportFacts`.
- AR-006 / s 2B(3): `Section2BReportingProtectionFailureOffenceLink` composes s 2B(3) protection and s 2B(4) offence conditions over the same `Section2BReportFacts` and qualified adult reporter.

The B1 candidate source-unit join already records the corresponding statutory locators:
- s 2A(3), (a), (b): `DVA:s-2a:L648:3`, `DVA:s-2a:L650:a`, `DVA:s-2a:L654:b`;
- s 2B(3), (a), (b): `DVA:s-2b:L676:3`, `DVA:s-2b:L678:a`, `DVA:s-2b:L682:b`;
- s 2B(4): `DVA:s-2b:L685:4`.

Exact-head full CI [51760592626](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760592626) passed for code head `2a9fec9c27912fafb7c5f54d5f00bbf0ff124c61`, including the full Lean build and executable model inventory. This closes the two declaration-level partial mappings in B2; it does not close the remaining B1/A1 source-authority or independent legal-review work.

## Addendum — unnumbered section 2 opening clause (29 December 2026)

The later whole-Act inventory registered the opening operative clause of DVA s 2 as a distinct unnumbered source unit: `DVA:s-2:trigger`, canonical path `s 2 unnumbered opening clause`, parent `s 2`. Its source is the original Act 116 of 1998, GG 19537, printed folio 8, immediately before s 2(a)–(c). This is not an additional numbered paragraph and does not contradict the earlier exclusion of a paragraph invented from an unnumbered continuation. It is a distinct opening operative clause in the enacted text and is now included in the 47-row section 2–3A mapping tranche: five component headings, 41 labelled source units and this one unnumbered opening clause.

The existing source/version dispositions for s 2(a)–(c), ss 2A–2B, s 3 and s 3A remain as recorded above. The unnumbered opening clause is sourced to the original Act, folio 8; s 2(c) to Act 14/2021 s 3, printed folio 18; ss 2A–2B to Act 14/2021 s 4, printed folios 18–20; s 3 to Act 14/2021 s 5, printed folio 20; and s 3A to Act 14/2021 s 6, printed folio 22. No commencement date is assigned: Act 116 s 22 and Act 14 s 28(1) are proclamation-dependent and the proclamations are excluded by the binding source mandate.
