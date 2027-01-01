# Preamble and Arrangement — 18-unit source/model acceptance review

**Date:** 1 January 2027  
**Inventory:** `source/b1-preamble-and-schedule-source-units-2026-12-23.md`  
**Primary source:** Act 116/1998, GG 19537, long title/Preamble/enacting formula; Arrangement inserted by Act 14/2021 s 1, GG 45824.  
**Scope:** the 18 non-Schedule source units in the 27-row Preamble/Schedule register. The remaining nine Schedule units were accepted in Batch 10.

## Unit-by-unit matrix

| Canonical source-unit ID | Content unit | Source lines | Active DVA-only module | Model/evidence disposition |
|---|---|---:|---|---|
| `DVA:long-title:L34` | Long title | 34–35 | `DVAActOnly.Preamble` | dvaActLongTitle; exact source-text theorem; interpretive scope descriptor, no independent operative predicate. |
| `DVA:preamble:recognition:01:L39` | Recognition 1 | 39–43 | `DVAActOnly.Preamble` | PreambleRecognition.domesticViolenceIsSeriousSocialEvil |
| `DVA:preamble:recognition:02:L39` | Recognition 2 | 39–43 | `DVAActOnly.Preamble` | PreambleRecognition.highIncidenceInSouthAfricanSociety |
| `DVA:preamble:recognition:03:L39` | Recognition 3 | 39–43 | `DVAActOnly.Preamble` | PreambleRecognition.victimsAmongMostVulnerable |
| `DVA:preamble:recognition:04:L39` | Recognition 4 | 39–43 | `DVAActOnly.Preamble` | PreambleRecognition.domesticViolenceTakesManyForms |
| `DVA:preamble:recognition:05:L39` | Recognition 5 | 39–43 | `DVAActOnly.Preamble` | PreambleRecognition.actsOccurAcrossWideRangeOfDomesticRelationships |
| `DVA:preamble:recognition:06:L39` | Recognition 6 | 39–43 | `DVAActOnly.Preamble` | PreambleRecognition.existingRemediesProvedIneffective |
| `DVA:preamble:constitutional:01:L44` | Constitutional regard 1 | 44–45 | `DVAActOnly.Preamble` | PreambleConstitutionalRegard.equality |
| `DVA:preamble:constitutional:02:L44` | Constitutional regard 2 | 44–45 | `DVAActOnly.Preamble` | PreambleConstitutionalRegard.freedomAndSecurityOfPerson |
| `DVA:preamble:international:01:L45` | International regard 1 | 45–48 | `DVAActOnly.Preamble` | PreambleInternationalRegard.endingViolenceAgainstWomen |
| `DVA:preamble:international:02:L45` | International regard 2 | 45–48 | `DVAActOnly.Preamble` | PreambleInternationalRegard.endingViolenceAgainstChildren |
| `DVA:preamble:international:03:L46` | International regard 3 | 46–48 | `DVAActOnly.Preamble` | PreambleInternationalRegard.cedawCommitment |
| `DVA:preamble:international:04:L46` | International regard 4 | 46–48 | `DVAActOnly.Preamble` | PreambleInternationalRegard.conventionOnRightsOfChildCommitment |
| `DVA:preamble:purpose:01:L51` | Purpose 1 | 51–54 | `DVAActOnly.Preamble` | PreamblePurpose.maximumProtectionFromDomesticAbuse |
| `DVA:preamble:purpose:02:L51` | Purpose 2 | 51–54 | `DVAActOnly.Preamble` | PreamblePurpose.measuresForOrgansOfStateToGiveFullEffect |
| `DVA:preamble:purpose:03:L51` | Purpose 3 | 51–54 | `DVAActOnly.Preamble` | PreamblePurpose.stateCommitmentToEliminationOfDomesticViolence |
| `DVA:enacting-formula:L56` | Enacting formula | 56 | `DVAActOnly.Preamble` | dvaActEnactingFormula; exact source-text theorem; formal enactment context, no independent duty. |
| `DVA:arrangement-of-sections:L59` | Arrangement of Sections | 58–95 | `DVAActOnly.Arrangement` | 34-entry list; 33 numbered sections plus Schedule; length, uniqueness and Schedule-last theorems; navigation only. |

## Reconciliation

- 1 long title + 15 Preamble items + 1 enacting formula + 1 Arrangement row = **18 source units**.
- Preamble's 15 items are six recognitions, two constitutional regards, four international regards and three purposes. The DVA-only module has cardinality proofs for each group, a total 15-item theorem and a distinctness theorem for the three purposes.
- The long title and enacting formula are exact text constants with equality theorems. They are not converted into independent powers, offences, deadlines or remedies.
- The Arrangement is a navigational index, not operative law. The active DVA-only `Arrangement.lean` module enumerates 33 numbered section headings plus Schedule (34 entries), proves the inventory length, duplicate-freedom and Schedule-last property. It does not create legal effects.
- The 34 Arrangement entries are children of one Arrangement source unit, not 34 additional rows in the 720-row locator ledger.
- The Preamble and Arrangement modules are imported by `DomesticViolenceActCore.lean`.

## Reverse traceability

| Active module | Source-unit coverage | Reverse disposition |
|---|---|---|
| `DVAActOnly.Preamble` | Long title; 15 Preamble units; enacting formula | Exact text constants and typed Preamble inventories; interpretive context only. |
| `DVAActOnly.Arrangement` | Arrangement of Sections | 34-entry source-order inventory; non-operative navigation only. |

## Source/version and commencement boundaries

- Long title, Preamble and enacting formula are anchored in original Act 116/1998.
- The Arrangement was inserted by Act 14/2021 s 1. Act 14/2021 s 28(1) makes commencement proclamation-dependent; no commencement date is inferred under the admitted source boundary.
- The Schedule is a separate amendment instrument and was handled in Batch 10. The current 27-row Preamble/Schedule register is reconciled as 18 front-matter/Arrangement units plus nine Schedule parent/operative units.

## Acceptance status

**18/18 source units:** mapped to active DVA-only modules and explicit legal-effect dispositions.  
**Reverse traceability:** complete.  
**Active-core reachability:** Preamble and Arrangement are both imported.  
**Exact-head full CI:** passed at code head `085000b6a33b2141c6a8e10bb1ba8db727d0f794` ([workflow 53111730949](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53111730949)), including DVA-only boundary, proof-hole scan, full Lean build and executable model inventory.  
**Disposition:** accepted. The 18/18 source units are mapped, typed and reverse-traceable; the Arrangement's 34-entry child inventory is ordered, unique and Schedule-last.

## Additional nested-register structural node

| Canonical source-unit ID | Content unit | Source lines | Active DVA-only module | Evidence/disposition |
|---|---|---:|---|---|
| `DVA:component:preamble` | Preamble component heading | 38 | `DVAActOnly.Preamble` | Structural parent for the 15 typed Preamble items; no independent operative rule. |

The 18 source units in the separate Preamble/Schedule register plus this one nested-register component produce 19 front-matter locator rows. The separate 27-row Preamble/Schedule register remains 18 front-matter content units plus nine Schedule parent/operative units.