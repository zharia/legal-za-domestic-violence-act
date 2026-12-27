> **HISTORICAL / SUPERSEDED COMMENCEMENT ASSUMPTIONS — 27 DECEMBER 2026:** This record preserves prior implementation work and/or statutory-text collation. Do not treat its references to 14 April 2023 or 3 April 2024 as established commencement dates for DVA amendments. Act 14 of 2021 s 28(1) requires a proclamation except for the express s 19A publication rule in s 28(2); Act 15 of 2023 s 35(2) specifies commencement only for s 9 and does not state a commencement date for s 19's DVA amendment. The Act-only formalisation therefore leaves those effective dates unresolved and no longer uses date-gated predicates from the legacy Offences module. See [the date-free Act-only section 17 model](section-17-act-only-text-model-2026-12-27.md) and [the permitted-text amendment chronology](dva-amendment-commencement-permitted-text-2026-12-27.md).

---

# Judicial Matters Amendment Act 15 of 2023 — Domestic Violence Act impact

**Official Gazette:** Government Gazette 50430, 3 April 2024.  
**Amending provision:** section 19 of Act 15 of 2023.  
**Affected provision:** section 17(1)(d) of the Domestic Violence Act 116 of 1998.  
**Commencement:** 3 April 2024 (publication).

## Primary Gazette locator and temporal overlay

The operative text is section 19 of Act 15 of 2023, Government Gazette 50430, Government Notice 4597, printed page 22. The official Gazette PDF shows the exact substituted paragraph (d): the affidavit route is retained and the declaration route is added. The amendment commenced on publication, 3 April 2024; the Act's exception for section 9 does not affect section 19.

The resulting version sequence for DVA s 17(1)(d) is:
- **15 December 1999 to 13 April 2023:** the original s 17(1)(d) text applied; its document route was the specified s 8(4)(a) affidavit.
- **14 April 2023 to 2 April 2024:** Act 14/2021 s 22's substituted s 17 applied; paragraph (1)(d) still specified only the s 8(4)(a) affidavit.
- **From 3 April 2024:** Act 15/2023 s 19's substituted wording applies: s 8(4)(a) affidavit OR declaration relating to any application contemplated in the Act, plus wilfulness AND a false statement in a material respect.

The first interval statement describes the document-route element only; the exact historical wording and all other s 17 changes must be read from the relevant version of the principal Act. Do not apply the 2024 declaration route retrospectively.

## Operative amendment

Section 19 substitutes section 17(1)(d) so that the offence covers a person who, in an affidavit referred to in section 8(4)(a), **or in a declaration relating to any application contemplated in the Domestic Violence Act**, wilfully makes a false statement in a material respect.

The amendment therefore adds a second document route. It does not remove the affidavit route, and it does not criminalise an immaterial or non-wilful false statement under this paragraph.

## Model impact

`DomesticViolence/Offences.lean` now represents both:
- an affidavit under section 8(4)(a); or
- a declaration relating to any application contemplated in the Act,

together with the cumulative materiality and wilfulness requirements. Independent regression examples now exercise each document route, and reject an unrelated declaration, non-wilful conduct and a statement not false in a material respect.

## Source hierarchy

- Official Amendment Act PDF: https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf
- Official Justice Department factsheet: https://www.justice.gov.za/legislation/Factsheet-JMAAct-15-2023.htm
- Government Act entry: https://www.gov.za/documents/acts/judicial-matters-amendment-act-15-2023-english-afrikaans-03-apr-2024

The Justice Department factsheet expressly identifies the new false-declaration offence and states the Act's commencement date. The complete principal Act consolidation hosted by Justice still identifies its own update date as 14 April 2023; it must not be treated as incorporating this 2024 amendment.


## Temporal boundary and exact rule decomposition

The amended paragraph has three logically distinct elements:

1. **Qualifying document/application route:** an affidavit referred to in s 8(4)(a), OR a declaration relating to any application contemplated in the Act.
2. **Material falsity:** the statement is false in a material respect.
3. **Fault:** the person makes the statement wilfully.

The first element is disjunctive; the second and third are cumulative. A declaration unrelated to an application under the Act does not qualify. Neither material falsity without wilfulness nor wilfulness without material falsity completes this paragraph's offence definition.

Act 15 of 2023 was assented to on 26 March 2024 and published in GG 50430 on 3 April 2024. The Department's commencement factsheet states that the Act commenced on publication except for s 9, which does not concern this amendment. The substituted paragraph therefore applies from 3 April 2024. The current predicate must not be used as the temporal rule for conduct before that date; historical offence-law selection remains part of A1/A2.


## Exact Gazette image and current-text collation — 23 December 2026

A dedicated record, `source/section-17-1d-act15-exact-gazette-collation.md`, now captures the exact section 19 clause and a fresh visual inspection of GG 50430 printed p. 22. The Gazette confirms that only DVA s 17(1)(d) is substituted; the declaration alternative is underlined as an insertion, while the affidavit route and the wilfulness/material-falsity language remain. The terminal comma and current working transcription were checked. No discrepancy was found. The source unit is closed for this bounded collation; Act 15's wider DVA/other-Act content and A1's complete redline remain open.
