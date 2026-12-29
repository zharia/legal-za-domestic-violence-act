# Stage 1 — seven unnumbered operative units: semantic/model mapping ledger

**Date:** 29 December 2026  
**Scope:** the seven separately registered unnumbered operative units in the B1 nested source-unit register.  
**Purpose:** connect each source unit to its operative proposition and active DVA-only model, without treating a declaration or passing build as whole-unit legal acceptance.  
**Status:** mapping advanced; the section 11 positive exclusion and section 17(1) connector regression increments have passed exact-head CI. Stage 1 remains open.

| Canonical statutory ID | Source-unit legal effect | Active DVA-only model anchor | Evidence / boundary |
|---|---|---|---|
| `DVA:s2:unnumbered-opening-clause` | Section 2 opening clause supplies the SAPS member actor and the scene/as-soon-as-reasonably-possible or reported-incident trigger. | `DVASection2AssistanceTrigger`; `DVASection2AssistanceCompliant`; `dva_s2_assistance_requires_scene_or_prompt_response_or_report_route`; same-incident and same-member/complainant identity theorems. | The model separates the scene/prompt-response route from the report route and binds each to the same incident. Existing positive route and negative wrong-incident/no-trigger regressions are in `DVAActOnly/Section2Assistance.lean`. Prescribed notice content/manner remain opaque inputs. |
| `DVA:s11(1)(a):unnumbered-interests-of-justice-exclusion-proviso` | Court discretion to exclude any person from any part of proceedings if satisfied exclusion is in the interests of justice. | `DVASection11AttendanceCompliant`; `dva_s11_exclusion_requires_interests_of_justice`. | The proviso is modelled independently of the attendee-class list and requires a DVA-defined court. Negative regressions reject absent interests-of-justice satisfaction and a non-qualifying court. A positive exclusion regression has been added; exact-head full CI [52542111094](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52542111094) passed at `f7dcc567296c1d2e6d61eec7c1940a7f23dd1740`. |
| `DVA:s12(1):unnumbered-jurisdictional-conclusion` | The court area satisfying any permitted territorial connection gives the court jurisdiction to grant a DVA protection order; the sentence is not a fourth connection. | `DVASection12CourtHasJurisdiction`; `dva_s12_jurisdiction_requires_DVA_defined_court`; `dva_s12_jurisdiction_requires_at_least_one_geographic_basis`. | The predicate joins a DVA-defined court with at least one version-allowed geographic basis. Positive/negative tests distinguish original and substituted s 12(1) bases. The substituted commencement interval remains unresolved under the permitted source boundary. |
| `DVA:s16:sole-unnumbered-operative-sentence` | Versioned incorporation of the applicable appeal/review provisions of the named court Acts into any DVA proceedings. | `DVASection16AppealReviewCrossReferenceCompliant`; `DVASection16ApplicableAppealReviewSources`; `dva_s16_cross_references_apply_to_DVA_proceedings`. | Positive original/current-version and negative wrong-version tests exist. External appeal/review procedures remain opaque; no commencement date is inferred from excluded proclamation material. |
| `DVA:s17(1):unnumbered-offence-consequence-connector` | Connects the four s 17(1)(a)–(d) offence routes to guilt and penalty on conviction; it is not a fifth offence paragraph. | `DVASection17Subsection1LiabilityApplies`; `DVASection17Subsection1ApplicablePenalty`; core projection `act_only_core_s17_1_unnumbered_offence_consequence_connector`. | The connector now explicitly requires the selected offence predicate and conviction, and selects the penalty using the same paragraph, text version and conviction history. Positive, no-conviction and no-offence regressions have been added; exact-head full CI [52542162486](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52542162486) passed at `48838849a93b5fba138386b217a1f5ff8ed732ec`. |
| `DVA:s17(3):unnumbered-actor-penalty-connector` | Introduces the separate provider and employee penalty branches under s 17(3). | `DVASection17_3PenaltyForActor`; `Section17ECSPOffenceActorRouteLinked`; `dva_s17_3_linked_penalty_uses_offence_actor`. | The model distinguishes the service-provider R10,000 fine ceiling from the employee six-month imprisonment ceiling and unspecified fine ceiling, and binds penalty actor to the same provider/employee offence identity. The four s 5B(11)(a)–(d) offence routes remain distinct. |
| `DVA:s20:sole-unnumbered-operative-sentence` | Incorporates each Schedule row to the extent stated in its third-column instruction. | `DVASection20ScheduleEntryIncorporated`; core projection `act_only_core_s20_schedule_entry_uses_exact_third_column_instruction`. | Positive and negative tests cover a listed CPA row, a mismatched instruction and a non-listed target. Exact-head full CI [52541958671](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52541958671) passed at `78941de9b3067cd609891f77740602bec4adf654`. External target enactments are not formalised generally. |

## Source authority

The B1 register supplies the exact source text, parent, source/version operation and source note for each of the seven IDs. The relevant provision-level primary-source reconciliations are:

- `source/section-2-primary-source-unit-reconciliation-2026-12-25.md`;
- `source/b1-primary-source-reconciliation-section-11-2026-12-24.md`;
- `source/b1-primary-source-reconciliation-section-12-2026-12-24.md`;
- `source/b1-primary-source-reconciliation-section-16-2026-12-24.md`;
- `source/b1-primary-source-reconciliation-section-17-2026-12-29.md`; and
- `source/b1-primary-source-reconciliation-section-20-and-schedule-2026-12-24.md`.

The exact source instruments remain limited to the DVA principal Act and the amending provisions identified by the existing primary-source instrument manifest. No external statute, proclamation, regulation, prescribed form, directive, National Instruction, case or commentary is used to close a DVA proposition.

## Acceptance still required

This ledger is a semantic/model map, not acceptance of the seven units. For each unit, Stage 1 still requires the full exact source/version disposition, all operative elements and exceptions, positive/negative/boundary evidence, a verified active declaration/proof anchor, reverse traceability, and the controlling source review. Any unresolved commencement interval or external interface remains explicitly unresolved. The remaining 686 nested-register units are not covered by this seven-unit ledger.

**Stage 1 remains IN PROGRESS — NOT ACCEPTED.**
