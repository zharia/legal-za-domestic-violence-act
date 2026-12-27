> **HISTORICAL / SUPERSEDED COMMENCEMENT ASSUMPTIONS — 27 DECEMBER 2026:** This record preserves prior implementation work and/or statutory-text collation. Do not treat its references to 14 April 2023 or 3 April 2024 as established commencement dates for DVA amendments. Act 14 of 2021 s 28(1) requires a proclamation except for the express s 19A publication rule in s 28(2); Act 15 of 2023 s 35(2) specifies commencement only for s 9 and does not state a commencement date for s 19's DVA amendment. The Act-only formalisation therefore leaves those effective dates unresolved and no longer uses date-gated predicates from the legacy Offences module. See [the date-free Act-only section 17 model](section-17-act-only-text-model-2026-12-27.md) and [the permitted-text amendment chronology](dva-amendment-commencement-permitted-text-2026-12-27.md).

---

# Section 17 — source-versioned offence elements and penalties

**Date:** 23 December 2026  
**Primary enactments:**
- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, original s 17, printed p. 18 (official PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf).
- Domestic Violence Amendment Act 14 of 2021, s 22, GG 45824, 28 January 2022, printed p. 56 (official PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf); effective 14 April 2023 under Proclamation R.117, GG 48419.
- Judicial Matters Amendment Act 15 of 2023, s 19, GG 50430, 3 April 2024, printed p. 22 (official Gazette copy: https://www.lssa.org.za/wp-content/uploads/2024/04/Act015-2023.pdf); s 19 commenced on publication, 3 April 2024.

## 1. Statutory versions

### Original s 17, before 14 April 2023
The original s 17 was not numbered as subsection (1). It created four offences: contravention of s 7; contravention of s 11(2)(a); failure to comply with a direction under s 11(2)(b); and a wilfully false statement in an affidavit under s 8(4)(a). Paragraph (a) carried a fine or imprisonment up to five years or both. Paragraphs (b), (c) and (d) carried a fine or imprisonment up to two years or both. There was no first/subsequent conviction distinction in the original penalty text.

### Act 14/2021 s 22, from 14 April 2023
Section 22 substituted s 17 in full. It retained the four s 17(1)(a)–(d) offence categories but divided penalties into first and second/subsequent conviction bands. For paragraph (a), the first-conviction maximum remains five years (fine, imprisonment or both); a second/subsequent conviction carries a ten-year maximum (fine or imprisonment). For paragraphs (b)–(d), the first-conviction maximum remains two years (fine, imprisonment or both); a second/subsequent conviction carries a four-year maximum (fine, imprisonment or both). The substitution also inserted subsections (2)–(4), linked respectively to offences under ss 5A(3), s 5B(11)(a)–(d), and s 2B(4). The s 17(3) cross-reference to s 5B(11)(a)–(d) matches the four offence-creating paragraphs; the former U-077 claim was a repository source-note/model error and is resolved. These inserted regimes are not backdated before 14 April 2023.

### Act 15/2023 s 19, from 3 April 2024
Section 19 substituted only s 17(1)(d), adding a declaration relating to any application contemplated in the Act as an alternative to the s 8(4)(a) affidavit. The declaration route must not be applied before 3 April 2024. Between 14 April 2023 and 2 April 2024, the Act 14/2021 affidavit-only wording applies.

## 2. Lean implementation

DomesticViolence/Offences.lean now includes:
- Section17OriginalFalseStatementFacts / Section17OriginalFalseStatementOffenceCommitted for the pre-14-April-2023 affidavit-only offence;
- Section17VersionedFalseStatementFacts / Section17FalseStatementVersionedOffenceCommitted for the Act 14/2021 and Act 15/2023 document routes;
- Section17OffenceParagraph, Section17OriginalPenaltyForParagraph, Section17AmendedPenaltyForParagraph, Section17VersionedPenaltyFacts and Section17VersionedPenaltyAllowed;
- Section17Subsections2to4Applicable for the Act 14/2021 inserted offence/penalty regimes.

The penalty version is keyed to the **date of the offence**, not the date of conviction. Conviction history selects the first/repeat band only within the amended version. Fine maxima are not invented where the Act leaves them unspecified. The existing actor-specific provider/employee penalty model remains in force and is directly linked by the enacted s 17(3) reference to s 5B(11)(a)–(d).

## 3. Regression coverage

Verification.lean tests:
- original affidavit-only paragraph (d) of unnumbered s 17 and rejection of declaration-only conduct;
- original paragraph (a) five-year and paragraphs (b)–(d) two-year ceilings without a repeat enhancement;
- amended paragraph (a) repeat-conviction ten-year ceiling and its fine/imprisonment modality;
- amended paragraphs (b)–(d) repeat-conviction four-year ceiling and fine/imprisonment/both modality;
- non-retroactivity of inserted subsections (2)–(4) before 14 April 2023;
- the existing 14 April 2023 affidavit-only and 3 April 2024 declaration boundary for s 17(1)(d).

## 4. B1/B2 disposition

B1 candidate source units for s 17(1)(a)–(d) and subsections (2)–(4) are in the B1/B2 join. The controlling amendment intervals are Act 14/2021 s 22 from 14 April 2023 and Act 15/2023 s 19 from 3 April 2024. AR-075–081 remain partial pending exact B1 hierarchy/locator reconciliation and full element-by-element semantic review. The s 17(3) reference to s 5B(11)(a)–(d) is verified against both official Gazette and consolidated sources; the earlier U-077 claim was resolved as a source-note/model error.

## 5. Verification

Exact-head full CI passed [run 51446739659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51446739659) against code head `f56089f29b80a037783ecbf1b11e9d60228224a0`. A later correction to the s 17(3) reference model and regression is documented in `section-17-s5b-cross-reference-verification-correction-2026-12-24.md`; fresh exact-head CI is required.


## Section 17(3) cross-reference audit — 23 December 2026

A direct re-check of Act 14/2021 s 22 (printed p. 56) confirms that the enacted s 17(3) reference is s 5B(11)(a)–(d), matching the four offence-creating paragraphs. The earlier assertion that the reference was s 5B(1) was a source-note error. `Offences.lean` and `Verification.lean` have been corrected to map the enacted reference to the four offence units. U-077 is resolved as a repository source-note/model error; see `section-17-s5b-cross-reference-verification-correction-2026-12-24.md`.


## Section 17(1) offence-class penalty selector — 25 December 2026

Added `Section17Subsection1PenaltyFor` to connect the offence class to the correct subsection (1) penalty branch using the conviction history:
- s 17(1)(a) selects the five-year first-conviction / ten-year subsequent-conviction profile;
- s 17(1)(b), (c) and (d) select the two-year first-conviction / four-year subsequent-conviction profile.

The selector retains the statutory modality distinction: for a second or subsequent paragraph (a) conviction the model does not permit both fine and imprisonment, whereas the paragraph (b)–(d) repeat band does. Projection theorems and regression examples cover all four offence classes and both conviction-history values. The selector chooses an existing penalty profile; it does not infer conviction history or sentence.

**Verification:** the first CI attempt exposed a Lean block-comment delimiter collision in descriptive prose; the comment was corrected without changing semantics. Exact-head CI for the corrected selector and its regressions is pending.


The regression examples had the same comment-delimiter collision as the model doc comment. Reworded the descriptive prose in Verification.lean; no propositions or expected penalty values changed. Corrected exact-head CI pending.


## Section 17(1) penalty selector verification — accepted

Exact-head full CI [51760269322](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760269322) passed for code head `c31b3652fbdf104b4840f074db2ee3d48b0398a2`, including the full Lean build and executable model inventory. This accepts the offence-class/conviction-history penalty selector and regressions for all four s 17(1) offence classes across first and repeat convictions.


## Integrated offence-date and penalty selection — 25 December 2026

Added `Section17VersionedSubsection1OffencePenaltyFacts` and `Section17VersionedSubsection1OffencePenaltyAllowed`. The integrated predicate now requires a valid subsection (1) offence and checks the penalty against the offence paragraph and offence date. The paragraph mapping is explicit: s 17(1)(a) maps to the distinct paragraph (a) band; paragraphs (b)–(d) map to the shared subsection (1)(ii) band. Regressions accept the original pre-14-April-2023 five-year paragraph (a) maximum, accept the amended repeat-conviction ten-year profile from 14 April 2023, and reject borrowing the paragraphs (b)–(d) four-year repeat profile for paragraph (a). Exact-head CI pending.


The first exact-head build found that two copied test records retained an obsolete field name from an earlier fixture. Removed the non-existent field; the actual model field `contravenesSection7ProhibitionConditionObligationOrOrder` remains the only proposition used. No statutory or penalty condition changed. Corrected exact-head CI pending.


## Versioned false-statement route in the integrated penalty predicate

A review of the integrated s 17(1) penalty interface exposed an important temporal boundary: the generic paragraph (d) fact predicate must not permit a declaration-only route before Act 15 of 2023 s 19 commenced on 3 April 2024. Added `Section17VersionedSubsection1OffenceCommitted`. Before 14 April 2023 it preserves the original affidavit-only route; from 14 April 2023 it uses the Act 14 versioned predicate, which permits the declaration alternative only from 3 April 2024. The integrated offence/penalty predicate now uses this version-aware offence check. Positive and negative regressions exercise 2 and 3 April 2024. Exact-head CI pending.


The first build of the version-aware integrated offence predicate exposed a declaration-order dependency: the new helper was above `Section17FalseStatementVersionedOffenceCommitted`. Moved the integrated helper and penalty record below that definition. No date boundary or offence condition changed. Corrected exact-head CI pending.


The corrected build passed, but the executable inventory then showed that the two non-paragraph-(d) penalty fixtures had not unfolded the new version-aware offence dispatcher. Added that dispatcher to the regression simplification sets. This preserves the same paragraph-specific offence conditions and date semantics; corrected exact-head CI pending.


## Integrated section 17(1) offence and penalty route — accepted

Exact-head full CI [51763297068](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51763297068) passed for code head `01bd409e43f30aa8099a8da0eb563850dc54098b`, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. The integrated predicate now joins offence class, offence date, conviction history and penalty profile. It also preserves the paragraph (d) temporal boundary: original affidavit-only before 14 April 2023, Act 14 affidavit-only from 14 April 2023, and the Act 15 declaration alternative from 3 April 2024. Regressions cover the original/amended paragraph (a) penalty distinction, reject cross-class penalty substitution, and reject/accept declaration-only cases on 2/3 April 2024.
