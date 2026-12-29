> **Binding scope correction — 29 December 2026:** Act 15 of 2023 s 19 is a permitted amendment to DVA s 17(1)(d), and its exact amendment text remains in scope. The Gazette publication date (3 April 2024) is not a commencement date. Act 15 s 35(2) does not state a commencement date for s 19; the effective date is unresolved under the DVA scope mandate. The text-version change is formalised without a date selector in `DVAActOnly/Offences.lean`. See `source/dva-provision-version-interval-register.md`.

# DVA section 17(1)(d) — Act 15 of 2023 exact Gazette collation

**Review date:** 23 December 2026  
**A1 unit:** DVA s 17(1)(d) only  
**Status:** Exact amendment-clause and current-text collation complete; A1 remains open.

## Primary source and page-image verification

- Judicial Matters Amendment Act 15 of 2023.
- Government Gazette 50430, 3 April 2024, Government Notice 4597.
- Section 19, printed page 22 (PDF page 22 in the Gazette's printed pagination; zero-based PDF page index 21).
- Official Justice Department facsimile: https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf#page=22

The printed page image was inspected directly on 23 December 2026. It identifies the affected enactment as DVA 116 of 1998, section 17 as amended by section 22 of Act 14 of 2021. Section 19 then substitutes subsection (1), paragraph (d), not the whole of section 17. The Gazette's general explanatory note establishes that underlining denotes insertion. In the amendment text, the words “or in a declaration relating to any application contemplated in this Act” are underlined; the affidavit route and the wilfulness/material-falsity language are retained.

## Exact amendment operation

Section 19 directs substitution in DVA s 17(1) for paragraph (d). The enacted replacement is:

> “(d) in an affidavit referred to in section 8(4)(a), or in a declaration relating to any application contemplated in this Act, wilfully makes a false statement in a material respect,”

The source image confirms the amendment markup and punctuation, including the terminal comma inside the quotation. This is a paragraph-level substitution only.

## Version comparison

| Version | Paragraph (1)(d) document route | Effective interval |
|---|---|---|
| Original DVA s 17 | Original paragraph, as enacted in Act 116/1998 | commencement interval unresolved under permitted text |
| Act 14/2021 s 22 replacement | Affidavit referred to in s 8(4)(a) | commencement interval unresolved under permitted text |
| Act 15/2023 s 19 replacement | Affidavit referred to in s 8(4)(a), or declaration relating to any application contemplated in the Act | commencement date not specified by permitted text |

The new declaration route is a distinct later text version created by Act 15/2023 s 19. Its commencement date is not specified by permitted text; no prospective date or retroactivity boundary is inferred. This note does not resolve case-specific temporal or constitutional questions concerning conduct spanning commencement.

## Current working-text comparison

The current transcription in `source/domestic-violence-act-116-of-1998.md`, s 17(1)(d), reads:

> (d) in an affidavit referred to in section 8(4)(a), or in a declaration relating to any application contemplated in this Act, wilfully makes a false statement in a material respect,

It matches the Act 15 enacted replacement, including the disjunctive document routes, the preserved wilfulness and material-respect requirements, and the terminal comma. The amendment annotation correctly identifies substitution by s 19 of Act 15 of 2023. Its effective date is unresolved under the permitted source boundary. No transcription correction was required.

## Model boundary

The existing Lean offence model already represents the affidavit and declaration routes as alternatives and retains cumulative materiality and wilfulness conditions, with positive and negative regression examples recorded in the Act 15 amendment audit. This source collation does not alter Lean code or claim that legal interpretation, charging discretion or evidential sufficiency is formally resolved.

## A1 disposition

Closed for the exact Gazette clause, image inspection, paragraph-level amendment operation and current transcription comparison for s 17(1)(d). Commencement remains unresolved. Not closed for original s 17 full historical redline, the rest of Act 15/2023, the Act-wide retained-text redline, complete discrepancy disposition or independent legal review.

## Evidence

- Official Gazette facsimile, GG 50430, printed p. 22, Act 15/2023 s 19: https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf#page=22
- Exact text locator in PDF: printed page 22; amendment heading and s 19 at lines 1332–1338 of the extracted text.
- Working transcription: `source/domestic-violence-act-116-of-1998.md`, s 17(1)(d).
- Version crosswalk: `source/dva-provision-version-interval-register.md`.
