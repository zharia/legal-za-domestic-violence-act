# DVA s 1 “court” — exact historical text and interval collation

**Review date:** 20 December 2026  
**Checklist:** A1, A2  
**DVA unit:** s 1(1), defined term “court”  
**Status:** the three enacted text states and effective intervals are compared below. This closes the defined-term history tranche only; it is not the full s 1 redline.

## 1. Enacted text sequence

### Original Act 116 of 1998

The original s 1(iv) definition, GG 19537, printed folio 4, reads:

> “court” means any court contemplated in the Magistrates’ Courts Act, 1944 (Act No. 32 of 1944) or any family court established in terms of an Act of Parliament;

It became operative with the principal Act on 15 December 1999 under Proclamation R.97.

### Act 31 of 2008 — Schedule 1 item 1

Act 31 of 2008, Schedule 1, Act 116 of 1998 row, item 1, substitutes the definition. The promulgated amendment text is:

> “court” means any magistrate’s court for a district contemplated in the Magistrates’ Courts Act, 1944 (Act 32 of 1944) [, or any family court established in terms of an Act of Parliament].

Under the Gazette's amendment convention, the bracketed family-court alternative is omitted. The enacted replacement therefore:
- narrows the institutional description to a magistrate's court for a district;
- removes the alternative family-court route; and
- does **not** add courts for regional divisions to the DVA definition.

The Act commenced on 9 August 2010 under Proclamation R.41, so this definition operated from 9 August 2010 until the 2021 whole-section replacement commenced.

### Act 14 of 2021 — section 2

Act 14 of 2021 s 2 substitutes the whole of DVA s 1, expressly identifying the preceding text as amended by Act 31 of 2008. The new “court” definition reads:

> “court” means any magistrate’s court for a district contemplated in the Magistrates’ Courts Act, 1944 [(Act 32 of 1944)];

The bracketed statutory citation is omitted. The substantive district-court formulation is retained; the family-court alternative is not restored. The 2021 replacement commenced on 14 April 2023 under Proclamation R.117.

## 2. Version intervals

| Text state | Effective interval | Source operation |
|---|---|---|
| Original s 1(iv) definition | [15 Dec 1999, 9 Aug 2010) | Act 116 of 1998, original s 1(iv). |
| District magistrate's court definition, family-court alternative deleted | [9 Aug 2010, 14 Apr 2023) | Act 31 of 2008, Schedule 1 item 1, DVA row. |
| Same substantive definition, Act number citation omitted | [14 Apr 2023, current) | Act 14 of 2021 s 2, whole-section substitution. |

## 3. Reconciliation result

The repository's current transcription states that a “court” means any magistrate’s court for a district contemplated in the Magistrates’ Courts Act, 1944. This is consistent with the Act 14/2021 replacement. The version note must not imply that the regional-division jurisdiction introduced elsewhere in Act 31 of 2008 was automatically included in the DVA definition: the DVA Schedule row expressly says “for a district”. Nor may the original family-court alternative be carried forward after 9 August 2010.

The 2021 omission of “(Act 32 of 1944)” is a citation-only textual deletion. It does not restore the family-court alternative or broaden the defined institutional class.

No discrepancy in the current operative wording was identified in this three-version comparison. This finding is limited to the defined term “court”.

## 4. Source locators and evidence

- Original DVA 116 of 1998, GG 19537, printed folio 4, s 1(iv): https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf
- Act 31 of 2008, GG 31579, Schedule, Act 116 of 1998 row, item 1, printed folio 20: https://www.gov.za/sites/default/files/gcis_document/201409/315791201.pdf
- Act 14 of 2021, GG 45824, s 2, printed p. 6: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.97, GG 20469, 13 September 1999: https://www.gov.za/documents/domestic-violence-act
- Proclamation R.41, GG 33448, 2 August 2010: https://www.gov.za/sites/default/files/gcis_document/201409/3344841.pdf
- Proclamation R.117, GG 48419, 14 April 2023: https://www.gov.za/sites/default/files/gcis_document/202304/48419rg11571proc117.pdf

## 5. Boundary

This closes the exact historical text and interval comparison for one s 1 defined term. The other original definitions still require full character-level comparison across their applicable versions; the full Act 14 s 2 redline and A1 Gazette-page acceptance remain open. No independent legal opinion is expressed.


## Act-only formalisation — 28 December 2026

`DVAActOnly/Court.lean` now carries the three text states above as an explicit version enumeration. The original 1998 route is the disjunction of any court contemplated in the referenced Magistrates' Courts Act and any family court established under an Act of Parliament. Act 31/2008 and Act 14/2021 both use only the district magistrates' court route; a Lean theorem establishes that the 2008 and 2021 qualification predicates are extensionally identical. All external court classifications remain opaque. Core integration and executable inventory are committed; exact-head CI is pending. See `source/dva-section1-court-2026-12-28.md`.
