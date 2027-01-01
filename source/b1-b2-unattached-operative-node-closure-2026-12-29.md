# B1–B2 attachment closure for remaining unnumbered and nested operative nodes

**Date:** 29 December 2026  
**Scope:** Existing DVA-only semantic modules and the 93-row B2 ActRule crosswalk. No statutory text or Lean predicate changed in this increment.

## Attachment corrections

The row-level manifest contained 18 unattached nodes outside the section 1 definition parents and component roots. Each was already represented by an active DVA-only predicate or interface. They are now attached as follows:

| Statutory node | AR attachment | Existing active representation |
|---|---|---|
| s 2 unnumbered opening trigger | AR-001 | `DVASection2AssistanceCompliant` |
| s 11(1)(a) interests-of-justice proviso | AR-066 | `DVASection11AttendanceCompliant` |
| s 12(1) jurisdictional conclusion | AR-068 | `DVASection12CourtHasJurisdiction` |
| s 17(1) heading and offence-consequence connector | AR-075–078 | `DVASection17Subsection1LiabilityApplies`, `DVASection17Subsection1ApplicablePenalty` |
| s 17(1)(i), (aa), (bb) penalty nodes | AR-075 | Current-only `DVASection17CurrentPenaltyFor`, with the paragraph and conviction-history selection exposed by `DVASection17Subsection1ApplicablePenalty` |
| s 17(3) actor/penalty connector | AR-038 and AR-080 | `DVASection17_3PenaltyForActor`, `Section17ECSPOffenceActorRouteLinked` |
| s 18(1) shared-scope clause and trailing authorisation qualifier | AR-082 | `DVASection18ProtectedProsecutionQualifies`, `DVASection18AuthorisationValid`, broad/narrow decision predicates |
| s 20 operative sentence and Schedule (a), (b), (b)(i), (b)(ii) | AR-091 | `DVASection20ScheduleEntryIncorporated`, `dvaScheduleEntries` |
| s 22 short title and commencement mechanism | AR-093 | `DVASection22ShortTitle`, `DVASection22CommencementSatisfied` |

The two s 17(1) shared nodes are attached to all four paragraph rows; the s 17(3) connector is attached to both rows that consume the provider/employee penalty route. These are deliberate multiple attachments, not duplicate source IDs.

## Updated output metrics

The row-level output relation now has **483 attached IDs**, **210 unattached IDs**, **22 multiply attached IDs**, and **zero unknown IDs**, across 693 nested-register nodes. The 93 AR rows and 676-row historical input membership are unchanged. Two attached nodes (the s 14 and s 16 operative sentences) were added after the 676-row input snapshot; 481 of the 676 historical input IDs are now attached, leaving 195 unattached within that historical input.

## Acceptance boundary

This closes the identified unnumbered/nested attachment gaps for these 18 units. It does not assert that every legal proposition is independently source-verified or that reverse traceability is complete. Section 18's broad/narrow authorisation reading remains open; section 20 effective intervals remain unresolved; the 210 remaining unattached nodes are predominantly section 1 definition parents, component roots and other non-AR-anchor units requiring separate disposition. Stage 1 remains open.


## s 5B(5)(a) and final operative-node attachment status

The s 5B(5)(a) predicate now also binds the identity of the affidavit received by the court to the affidavit whose provider and information are modelled; a negative regression rejects substitution of a different received affidavit. Exact-head full CI [52576567647](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576567647) passed at `bc33a3a58355db6168a79e183ff012eb3b7b86af`. The current 693-node attachment relation has 483 attached, 210 unattached and 22 multiply attached IDs; the 210 unattached nodes are 184 section 1 definition nodes and 26 component roots.


## Independent historical-input verification — 1 January 2027

The 676-row input membership was independently parsed and compared with the historical register fetched at commit `9702a29a13676f5b11770272186eaea76f0106c2`. The historical register blob SHA matches the recorded `d3a7f82f9b4924e01e1d2082818430b380c84739`. Verification results:

- Historical snapshot: 686 rows, 686 unique canonical IDs.
- Input manifest: 676 rows, 676 unique IDs, zero duplicates.
- Every input ID exists in the historical snapshot and the current register.
- Exact historical set difference: the ten supplemental nodes listed in this manifest; no other exclusions.
- Category arithmetic: 35 component headings + 589 labelled source-unit candidates + 52 section 1 definition parents = 676.
- Current nested register: 693 rows/unique IDs; exactly seven later-added units beyond the historical 686-row snapshot, all listed separately in this manifest.
- No missing historical input IDs; no overlap error between the historical input and the seven later-added nodes.

**Disposition:** historical input membership/provenance is closed. The original generator executable is not stored in this repository; this verification proves the exact input set against its historical source snapshot and deterministic category rule, not byte-for-byte execution of an unavailable generator binary.
