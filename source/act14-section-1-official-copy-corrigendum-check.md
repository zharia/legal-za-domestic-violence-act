# Act 14 of 2021 s 2 — bounded official-copy and corrigendum check

**Review date:** 24 December 2026  
**Checklist:** A1/A2; related source discrepancy U-053  
**Provision:** DVA s 1, substituted by Act 14 of 2021 s 2  
**Primary instrument:** GG 45824, 28 January 2022, printed pp. 4–18.

## Question

The working s 1 collation records differences between the enacted Act 14 Gazette text and the Justice Department's consolidated Act updated to 14 April 2023. The question for this increment was whether the differences could be attributed to a later official corrigendum or replacement promulgated text, rather than silently treating the consolidation as authoritative.

## Sources checked

- Justice Department-hosted Act 14 of 2021 Gazette PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Office of the Chief Justice-hosted copy of the same Gazette: https://www.ocj.gov.za/legislation/acts/2021-014.pdf
- South African Government Act 14 of 2021 entry: https://www.gov.za/documents/acts/domestic-violence-amendment-act-14-2021-english-afrikaans-28-jan-2022
- Justice Department consolidated Act 116 of 1998, expressly updated to GG 48419 of 14 April 2023: https://www.justice.gov.za/legislation/acts/1998-116.pdf

The two departmental Gazette-hosted copies identify the same instrument, Gazette number, publication date, assent date and amendment convention. The enacted English text remains the signed text published in GG 45824. The official government Act entry identifies the same Act and its commencement split; it does not purport to be a corrigendum.

## Search result and disposition

The initial targeted search on 20 December 2026 and a repeat search on 24 December 2026 across official Justice, Office of the Chief Justice and South African Government source surfaces did not surface a separate corrigendum or later amending instrument correcting the s 2 wording differences listed in `source/section-1-statutory-text-collation.md`.

That is a bounded negative search result, not proof that no corrigendum exists in any Gazette archive or an unindexed record. Until a promulgated correction is produced, the signed English Gazette text is the controlling source for what Act 14 s 2 enacted. The Justice consolidation is a comparison aid and cannot silently displace the promulgated text.

The current transcription therefore continues to preserve the Gazette wording, including:
- “stalking” in the harassment definition, notwithstanding its deletion as a standalone defined term;
- “education psychological services”;
- “origin or destination of electronic communication”;
- “irrespective of whether”; and
- “in terms of a directive contemplated in section 18B”.

The punctuation markup in the “this Act” definition is rendered as the operative phrase “includes the regulations; and”.

## What this increment closes — and does not close

**Closed:** the targeted official-copy/corrigendum search step for the currently identified s 1 discrepancies. The discrepancy disposition is explicit: preserve the enacted Gazette text unless and until an actual official corrigendum or later amendment is located.

**Not closed:** the complete word-for-word redline of all pages of Act 14 s 2; the full original/2008/2021 historical s 1 text reconstruction; the remaining Act-wide A1 paragraph-level redline; the complete A2 historical interval model; A5 source-to-model semantics; or independent legal review.

No Lean code or tests changed. No CI result is claimed.



## 24 December 2026 targeted refresh

The official-source check was repeated on 24 December 2026. The Justice Department and Office of the Chief Justice copies continue to identify the enacted instrument as Act 14 of 2021 in GG 45824, published 28 January 2022. The South African Government's Act 14 entry continues to identify the same Gazette attachment and commencement split; its Acts index lists Act 14 as General Notice 788 in GG 45824. No separate official correction notice surfaced in the targeted searches of the Justice, OCJ and gov.za source surfaces.

The refresh re-confirmed the relevant Gazette wording in the published pages:
- printed p. 8 retains “stalking” in harassment para (a)(i), while the standalone stalking definition and the domestic-violence list item are shown as omissions;
- printed p. 8 reads “education psychological services”;
- printed p. 8 uses the singular “electronic communication” in the identity-number definition;
- printed p. 16 reads “irrespective of whether”; and
- printed p. 12 reads “in terms of a directive contemplated in section 18B”.

Official source surfaces:
- https://www.justice.gov.za/legislation/acts/2021-014.pdf
- https://www.ocj.gov.za/legislation/acts/2021-014.pdf
- https://www.gov.za/documents/acts/domestic-violence-amendment-act-14-2021-english-afrikaans-28-jan-2022
- https://www.gov.za/documents/acts

The repository's current Act transcription preserves these forms. The Lean model also retains the stalking route in `HarassmentMechanism.followingWatchingStalkingPursuingAccosting`; the residence model does not add an exclusive-occupancy condition. This is a consistency check, not a new semantic closure.

**Disposition:** the 24 December refresh strengthens the bounded negative-search evidence and confirms that the existing source transcription and identified Lean anchors continue to follow the enacted Gazette. U-053 remains open for any formal Department/Government Printer clarification or later promulgated correction; no correction is inferred from the consolidation. This is not an exhaustive search of every Gazette archive or unindexed record.

No Lean code or tests changed. No CI result is claimed for this source-only update.


## Final operative-text disposition — U-053 (24 December 2026)


The DOJ consolidated Act omits the word “stalking” from harassment para (a)(i), while the Act 14/2021 Gazette includes it. The same amending Gazette deletes the former standalone “stalking” definition and removes stalking as a separate item from the domestic-violence list. The issue is whether the Gazette leaves stalking within harassment or whether the consolidated omission represents a later change.

## Enacted markup and effect

The Act 14 Gazette's general explanatory note states that bold words in square brackets are omissions and solid-underlined words are insertions. In the substituted harassment definition, para (a)(i) reads “following, watching, stalking, pursuing or accosting”; “stalking” is not bracketed as an omission. The word therefore remains part of the enacted harassment mechanism.

That is distinct from two express deletions:
1. In the domestic-violence list, item (g) is printed as “[stalking] spiritual abuse”: standalone stalking is omitted and spiritual abuse occupies the item.
2. The former standalone definition beginning “‘stalking’ means repeatedly following, pursuing, or accosting the complainant” is enclosed in the Gazette's omission brackets and is deleted.

The DOJ consolidated PDF's harassment para (a)(i) reads “following, watching, pursuing or accosting”, omitting “stalking”. The consolidation is a useful official comparison text but is not the amending enactment. No later amending Act or corrigendum removing “stalking” from harassment was identified in the bounded official-source refresh.

## Disposition for the formalisation

**Resolved for operative-text selection:** follow the signed Act 14/2021 Gazette. Stalking remains one of the listed mechanisms within harassment, subject to the statutory unreasonableness and belief-of-harm/property-damage requirements. It is not a standalone defined term and is not a separate item in the current domestic-violence taxonomy.

The existing Lean model is aligned:
- `HarassmentMechanism.followingWatchingStalkingPursuingAccosting` retains the enacted mechanism;
- `HarassmentQualifies` requires the linked target, unreasonableness and the belief-of-harm/property-damage consequence;
- it does not impose the deleted “repeatedly” threshold on following/stalking; and
- existing positive and negative regressions exercise the mechanism and the harm-belief boundary in `DomesticViolence/Verification.lean`.

No Lean change is required for this source disposition.

## Residual publication-monitoring status

The discrepancy remains recorded as a secondary-publication variance because the DOJ consolidated PDF still omits the word. The bounded search found no promulgated correction; this is not a claim that every Gazette archive or unindexed record has been exhaustively searched. If an actual later corrigendum or amending enactment is located, the source disposition and version model must be revisited. That monitoring reservation does not make the enacted text ambiguous or prevent the current model from following the Gazette.

**A1 effect:** U-053 is closed for selection of the controlling enacted wording. A1 itself remains open for the B1 nested source-unit hierarchy/reconciliation, any other specifically identified retained-text ambiguity, and independent South African legal review. A5's full definition-use reconciliation also remains open.

