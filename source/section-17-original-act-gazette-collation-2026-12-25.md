> **Binding scope correction — 29 December 2026:** This is a DVA text/source collation record. Any commencement date or interval below that depends on a proclamation or other non-amending instrument is superseded and must be treated as unresolved under `docs/DVA_SCOPE_MANDATE.md`. The permitted Act/amending-Act text operation remains in scope; external instruments and dates are not used. See `source/dva-provision-version-interval-register.md` for the controlling text-version treatment.

> **HISTORICAL / SUPERSEDED COMMENCEMENT ASSUMPTIONS — 27 DECEMBER 2026:** This record preserves prior implementation work and/or statutory-text collation. Do not treat its references to 14 April 2023 or 3 April 2024 as established commencement dates for DVA amendments. Act 14 of 2021 s 28(1) requires a proclamation except for the express s 19A publication rule in s 28(2); Act 15 of 2023 s 35(2) specifies commencement only for s 9 and does not state a commencement date for s 19's DVA amendment. The Act-only formalisation therefore leaves those effective dates unresolved and no longer uses date-gated predicates from the legacy Offences module. See [the date-free Act-only section 17 model](section-17-act-only-text-model-2026-12-27.md) and [the permitted-text amendment chronology](dva-amendment-commencement-permitted-text-2026-12-27.md).

---

# Section 17 — original Act 116 of 1998 source collation

**Review date:** 25 December 2026  
**Primary source:** Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, printed p. 18.  
**Official source:** [Parliament-hosted Gazette PDF](https://www.parliament.gov.za/storage/app/media/Acts/1998/Act_116_of_1998_Domestic_Violence_Act.pdf), printed p. 18 (PDF page 10).

## Original statutory structure

The original section 17 was one unnumbered section with paragraphs (a)–(d). It did **not** contain subsection (1), the later penalty subparagraphs (i) and (ii), or subsections (2)–(4).

The original offence routes were:
- paragraph (a): contravention of a prohibition, condition, obligation or order imposed under section 7;
- paragraph (b): contravention of section 11(2)(a);
- paragraph (c): failure to comply with a direction under section 11(2)(b);
- paragraph (d): a wilfully false statement in a material respect in an affidavit referred to section 8(4)(a).

The offence and penalty sentence applied two classes:
- paragraph (a): fine or imprisonment not exceeding five years, or both;
- paragraphs (b), (c) and (d): fine or imprisonment not exceeding two years, or both.

The original provision had no separate first-conviction and second-or-subsequent-conviction bands. It also had no offence/penalty routes for the later s 5A(3), s 5B(11)(a)–(d) or s 2B(4) references.

## Textual lineage preserved

The original Gazette paragraph (d) reads **“in an affidavit referred to section 8(4)(a)”**. The later Act 14 of 2021 whole-section substitution uses **“in an affidavit referred to in section 8(4)(a)”**. The added “in” belongs to the replacement text; the original wording is not silently normalised in this historical record.

Act 14 of 2021 s 22 substituted section 17 in full. Its replacement:
- numbered the principal offence provision as subsection (1);
- retained paragraphs (a)–(d), with the affidavit-only paragraph (d) at that stage;
- introduced separate first and repeat conviction bands under subsection (1)(i) and (ii);
- inserted subsections (2), (3) and (4), with cross-references to ss 5A(3), 5B(11)(a)–(d) and 2B(4).

Act 15 of 2023 s 19 later substituted only s 17(1)(d), adding the declaration relating to any application contemplated in the Act. That amendment took effect on 3 April 2024.

## Formalisation cross-check

The current Lean model preserves the historical distinction:
- `Section17OriginalFalseStatementOffenceCommitted` accepts only the affidavit route before 14 April 2023.
- `Section17FalseStatementVersionedOffenceCommitted` models the Act 14 affidavit-only route from 14 April 2023 and the Act 15 declaration alternative from 3 April 2024.
- `Section17OriginalPenaltyForParagraph` preserves the original five-year/two-year penalty classes without repeat-conviction bands.
- `Section17VersionedPenaltyAllowed` and the integrated `Section17VersionedSubsection1OffencePenaltyAllowed` enforce the historical/current penalty boundary by date, offence class and conviction history.

Exact-head full CI [51763297068](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51763297068) passed for the integrated offence/date/penalty implementation, including the declaration commencement regressions.

## Scope and limits

This is a focused historical source collation for section 17, not a character-by-character redline of the principal Act. The original Gazette locator and the page text above are the controlling historical reference for this section. The Act-wide A1 source-authority programme, remaining B1 source-unit reconciliation, full element-by-element legal-semantic review and independent South African legal review remain open.


## Latest repository-head verification — 25 December 2026

The current `main` head `04123e190eef5c64dd6118975e78ad769daa2f70` passed full CI [51763821950](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51763821950), including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. This run includes the consolidated section 17 source note, the original 1998 Gazette collation and the corrected B2 AR-004/AR-006 status summary.
