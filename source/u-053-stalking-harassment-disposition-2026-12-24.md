# U-053 — enacted harassment wording and the stalking term (24 December 2026)

**Checklist:** A1/A2, s 1 source authority; related A5 definition-use audit.  
**Amending instrument:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, 28 January 2022.  
**Controlling source:** signed English Gazette text, especially the general explanatory note at printed p. 2, the harassment definition at printed pp. 10–12, and the standalone stalking-definition/list amendments at printed pp. 8 and 16.  
**Comparison source:** DOJ consolidated Act 116 of 1998, updated to GG 48419 (14 April 2023), s 1 harassment definition.

## Question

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

**Scope disposition (29 December 2026):** U-053 is closed for DVA formalisation. Act 14 of 2021 s 2 is the permitted enacted source and controls the wording; the Justice consolidation is a secondary comparison text and is excluded from the source corpus. No external clarification, corrigendum search or consolidation repair is required or used. The recorded variance is retained solely as historical publication provenance. A1's separate source coverage/discrepancy and Stage 1 semantic gates remain open.

## Primary-source anchors

- Act 14/2021, GG 45824, printed p. 2: amendment markup convention.
- Act 14/2021, GG 45824, printed pp. 10–12: harassment para (a)(i) retains “stalking”; the former “repeatedly” qualifier is bracketed.
- Act 14/2021, GG 45824, printed p. 8: domestic-violence list item (g) deletes “[stalking]” and inserts “spiritual abuse”.
- Act 14/2021, GG 45824, printed p. 16: former standalone stalking definition is bracketed as an omission.
- DOJ consolidated Act 116/1998, updated to GG 48419, s 1: harassment para (a)(i) omits “stalking”.

No new Lean CI is claimed because this is a source-authority disposition of an existing, already-tested Lean mechanism.
