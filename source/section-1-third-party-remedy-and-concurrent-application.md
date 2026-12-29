# DVA section 1(2)(a)–(b) — third-party remedy and concurrent application

**Review date:** 20 December 2026  
**Checklist:** A5 (targeted operative-text increment); A1/A2 remain open  
**DVA anchors:** s 1(2)(a)–(b)  
**Amending source:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed pp. 16–18; commenced 14 April 2023 under Proclamation R.117/2023.

## Statutory operation

Section 1(2)(a) preserves a complainant's ability to seek relief under the Protection from Harassment Act 17 of 2011 against a third-party actor where the conduct would amount to domestic violence if committed by a respondent and constitutes harassment under that Act.

Section 1(2)(b) permits the paragraph (a) application to be made simultaneously with an application under DVA s 4.

These are two distinct routes: paragraph (a) preserves the external remedy subject to cumulative DVA counterfactual and PHA harassment conditions; paragraph (b) permits concurrent filing with a DVA protection-order application. Neither paragraph imports the PHA wholesale into the DVA formalisation.

## Lean interface

`DomesticViolence/Model.lean` now defines:

- `Section1ThirdPartyHarassmentRemedyFacts` and `Section1ThirdPartyHarassmentRemedyAvailable`, requiring (i) a qualifying third-party actor, (ii) conduct that would amount to domestic violence if committed by a respondent, and (iii) conduct constituting harassment under the PHA.
- `Section1ConcurrentApplicationFacts` and `Section1ConcurrentApplicationRouteAvailable`, requiring a paragraph (a) application that is both made and qualifies, a DVA s 4 application, and that the applications are made simultaneously by the complainant represented in the shared facts record.

The PHA qualification is an explicit external-law input. This repository does not determine whether conduct meets the PHA's substantive definition, formalise PHA procedure or remedies generally, or infer the truth of factual allegations. The predicate expresses the DVA's gateway only.

## Regression coverage

`DomesticViolence/Verification.lean` includes positive cases for both routes and negative cases rejecting each missing paragraph (a) condition, absence of the s 4 application, and non-simultaneous filing.

## Source and commencement boundary

The operative wording is the new s 1(2)(a)–(b) enacted by Act 14 of 2021 s 2. Act 14 of 2021 s 28(1) makes commencement proclamation-dependent, and the substituted s 1 effective interval is unresolved under the binding source mandate. U-053 is closed for DVA formalisation: the enacted Gazette wording controls and the secondary Justice consolidation is excluded.

## Limits and remaining A5 work

This increment closes neither A5 nor A1/A2. Remaining A5 work includes full definition-to-use reconciliation throughout the Act, effective-dated interfaces for incorporated enactments, historical definition versions, and review of every declaration against the enacted source. U-053 is closed for DVA formalisation; no external clarification or erratum search is required or used. Independent South African legal review remains required.


## Section 1(2)(b) — concurrent application identity and paragraph (a) composition — 27 December 2026

The earlier model accepted a free-standing proposition that a paragraph (a) application had been made and qualified. It did not require the paragraph (a) remedy facts themselves to satisfy s 1(2)(a), nor did it bind the DVA s 4 application to the same complainant.

`Section1ConcurrentApplicationFacts` now carries the actual `Section1ThirdPartyHarassmentRemedyFacts` and the complainant identity of the s 4 application. The route requires the paragraph (a) remedy to qualify under its linked third-party actor evidence, an s 4 application, simultaneous filing, and identity equality between the complainant in both applications. It does not require the third-party actor and DVA respondent to be the same person; the statute does not say that.

Regression coverage includes the positive composed route, a non-qualifying paragraph (a) application, absent s 4 application, non-simultaneous filing and mismatched complainant identity. The PHA merits condition remains external.

**Code commits:** remove unlinked route in Model.lean `9a25849e2fc04ae64798920406cf276d05c18c5a`; typed composition in Definitions.lean `59041d4cd061aecfcf82f139626cfe1813c8dc7e`; regressions / code head `d70bcc009274d6ef2ee165bc6a89c6dd8c676338`.

**Verification:** exact-head full CI [52155708593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52155708593) is queued. Earlier run [52155153097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52155153097) built the full Lean graph but failed during executable inventory in two existing Regulation 35 Legal Aid child-decision examples (Verification.lean lines 25470 and 25504). The section 1(2)(a) declarations compiled; the unrelated fixture failures are not accepted as verification and have not been altered as part of this DVA task. Do not mark either increment accepted until the current exact-head run completes successfully.


**Exact-head verification result — 27 December 2026:** run [52155708593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52155708593) completed with failure after the full Lean build passed. Executable model inventory failed in two pre-existing Regulation 35 Legal Aid child-decision examples at Verification.lean lines 25486 and 25520; the failing examples concern guardian-means and guardian-recovery branches, not the section 1(2)(a)–(b) regressions. No errors were reported in the new section 1 examples or the Definitions module. The whole-repository workflow is therefore not accepted; Legal Aid fixtures are left untouched and separately attributed. DVA increment acceptance remains withheld pending a green full-head workflow.


## Section 1(2)(a) respondent/actor attribution closure — 27 December 2026

The paragraph (a) remedy consumes the six-route, identity-linked third-party actor definition and a RespondentDefinitionProtectionOrderLink for the same complainant. The respondent's statutory third-party-use limb must be satisfied. A ThirdPartyAttributionOutsiderLink must then join that same respondent to that same actor and complainant, reuse the same outsider evidence, and align the statutory OR alternatives (conspired/procured/used; committed/aided) with the third-party actor assessment. The PHA harassment test and counterfactual DVA-conduct test remain separate conditions and the PHA itself is not formalised.

Positive and negative regressions cover the composed respondent/actor/complainant record, the six outsider routes, identity mismatch and absent/inconsistent attribution. Code head c7c1a4cfc8ce594af38ccd88b4673c3bc84294cd; exact-head full legacy verification run [52157767061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157767061) passed whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The current Act-only core head [023856e469b5cad89837f538abffd9e6a64388fe](https://github.com/zharia/legal-za-domestic-violence-act/commit/023856e469b5cad89837f538abffd9e6a64388fe) also passed exact-head workflow [52158046272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52158046272).
