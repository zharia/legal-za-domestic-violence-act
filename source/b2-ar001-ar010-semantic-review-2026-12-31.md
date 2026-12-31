## 31 December 2026 — current implementation checkpoint (supersedes earlier counts below)

**Latest accepted code head:** f16444dfcf8a8bac001ea86560e98d95026770ac on main. Exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The later documentation/crosswalk updates also passed exact-head full CI [53034081534](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53034081534).

**Prescribed-use status:** 72/72 distinct operative use-sites are joined across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The s 19(1)(a)/(d) references are regulation-authority scope descriptions, not additional consumer sites; s 19(1)(e) uses the verb “prescribe”. U-107's prescribed-use audit is closed. Fifteen negative Lean theorems protect the five latest s 9/10/13 joins.

**Semantic batch 1:** AR-001–AR-010 is accepted at the exact-head CI above. The batch corrected s 2A discretionary further-service semantics, designation identity/route evidence, s 2A/s 2B report and recipient identity links, s 2A(3) report-linked immunity, s 3 arrest/assistance separation, and s 3A suspicion identity continuity. The s 13 shared-residence end-to-end model now binds immediate service and personal hand-service to one service-event identity. The full review is recorded in source/b2-ar001-ar010-semantic-review-2026-12-31.md.

**Open issue U-124:** the s 3(3)(b) prescribed list, notice and explanation facts are not yet explicitly recipient-bound to the same DVA-defined complainant; the explanation is not explicitly bound to the same notice. The current actor/assistance interpretation is documented in the AR-010 review. U-124 requires identity-bound recipient and same-notice regressions before AR-010 can be treated as fully closed at the consumer-identity level.

**Remaining work:** continue AR-011–AR-020 (s 3A, s 4 and s 4A), then ten-rule batches through AR-093; complete the remaining section 1 definition-consumer audit beyond “prescribed”; reconcile all 693 nested units to predicates/proofs/tests and the 720-row reverse traceability register; finish semantic-vacuity and cross-section identity review; resolve bounded commencement/interpretation holds; obtain independent South African legal review. A successful Lean build is not legal completeness.

# Whole-Act semantic review — AR-001 to AR-010

**Date:** 31 December 2026  
**Batch:** 1 of the 93-rule semantic review.  
**Status:** ACCEPTED for AR-001–010. The adjacent AR-011/s 3A identity hardening is a separate next-batch change and is awaiting its own exact-head full CI.  
**Source:** current consolidated transcription, source/domestic-violence-act-116-of-1998.md, ss 2, 2A, 2B and 3.

## Review method

For each crosswalk row, compare the current statutory text with (1) the active Lean predicate and its conditions, (2) the event/person/matter identities used by the predicate, (3) conditional versus mandatory language, (4) positive, negative and boundary theorems, and (5) the current source/commencement boundary. A module existing or compiling is not itself semantic acceptance.

## Rule-by-rule disposition

| Rule | Current Act provision | Semantic result |
|---|---|---|
| AR-001 | s 2 | The SAPS assistance duty is triggered by scene attendance, response as soon thereafter as reasonably possible, or report to the member. Assistance, shelter and medical treatment remain conditional on circumstances/need. Notice and explanation are conditional on reasonable possibility; same complainant, officer, incident, notice and explanation identities are retained. No semantic defect found in this batch. |
| AR-002 | s 2A(1) | Ministerial designation is restricted to a qualifying Cabinet member responsible for administration of justice, requires Gazette publication, preserves the two statutory designation routes (person belonging to a designated class/category or employed by an entity within it), and binds the designated functionary to the designated-person identity. The route-specific class/employment evidence is explicit. |
| AR-003 | s 2A(2) | Functionary status, course-of-duty information, protected-person class, reasonable grounds after evaluation, report without delay, recipient and risk assessment are modelled. **Defect found and corrected:** the former DVASection2AMayProvideOrRefer predicate required a service or referral whenever the reporting trigger applied, turning the statutory “may” into a “must”; it also failed to require prior evaluation of the risk assessment when the discretionary power was exercised. The corrected facts include riskAssessmentEvaluatedBeforeFurtherServices; compliance requires this only if further services are provided or a referral is made. No service/referral is required merely because the reporting trigger applies. Positive, negative and no-action boundary examples were added. |
| AR-004 | s 2A(3) | Good-faith protection and identity confidentiality are linked to the same s 2A report, reporter and statutory route. Disclosure is permitted where the interests of justice require it; the model does not convert confidentiality into an absolute bar. |
| AR-005 | s 2B(1)–(2) | The adult-reporting route retains the knowledge/belief/reasonable-suspicion trigger, protected-person categories, permitted social-worker/SAPS recipients, “as soon as possible” timing and prescribed form/reasons/manner requirements. The s 2A(2) functionary route is excluded by the statutory circumstances test, not by whether the functionary happened to comply. |
| AR-006 | s 2B(3) | Good-faith immunity and identity confidentiality are attached to the same s 2B report and reporter; the interests-of-justice exception remains explicit. |
| AR-007 | s 2B(4), read with s 17(4) | The offence is failure to comply with s 2B(1), not a failure to comply with the form/reasons/manner provisions in s 2B(2). The offence gateway is excluded where the circumstances are those contemplated in s 2A(2); the penalty link remains separate and exact. |
| AR-008 | s 3(1) | The permissive arrest route requires a SAPS member, scene attendance, reasonable suspicion that the respondent committed an act of domestic violence that also constitutes an offence. The respondent need not be present at the scene. The model preserves “may arrest” as permission, not a duty. |
| AR-009 | s 3(2) | The mandatory arrest route requires the respondent to be present at the scene, reasonable grounds to believe the respondent committed an act of domestic violence, and an offence containing an element of violence against the complainant. The model preserves the mandatory “must arrest” consequence and does not collapse it into the s 3(1) discretion. |
| AR-010 | s 3(3)(a)–(c) | **Defect found and corrected:** the former assistance predicate required DVASection3ArrestRouteAvailable, importing the separate s 3(1)/(2) arrest thresholds into s 3(3). The current text instead imposes a separate assistance duty on a non-SAPS peace officer responding to a domestic-violence incident. The predicate now requires a qualifying non-SAPS peace officer responding to the same domestic-violence incident, assisted by a distinct qualifying SAPS member, but not either arrest threshold or the separate s 3(1)/(2) scene-attendance condition. A counterexample demonstrates s 3(3) compliance while neither arrest route is available and the s 3(1)/(2) scene-attendance fact is false. Medical arrangements, the exact “no order issued OR no application pending” gateway, prescribed list, conditional notice/explanation and further s 18B assistance remain intact. |

## Additional adjacent boundary correction — AR-011 / s 3A

The s 3A entry model was also hardened during this batch because its gateway had treated actual presence of the information-holder at the residence as a precondition. Section 3A(1)(b) requires reasonable suspicion that the information-holder is in a private residence; it does not require the suspicion to prove actual presence. The actual-presence predicate was removed from the gateway and execution conditions. The model now binds the reported incident and alleged offence to one incident identity, and binds the reasonable suspicion to the SAPS member's identity. A false actual-presence observation does not defeat the gateway; wrong incident/member identities do. The further refinement binding the suspicion to the exact information-holder and residence identities is included in accepted code head `f16444dfcf8a8bac001ea86560e98d95026770ac`.

This adjacent correction is recorded here for transparency; AR-011's full subsection semantic review remains in the next batch.

## Commencement and interpretation boundary

The semantic models describe the current consolidated statutory text. They do not assert that provisions with unresolved commencement are presently operative. The commencement status of inserted provisions under Act 14 of 2021, including the s 2A/s 2B/s 3A framework, remains a separate legal verification task. Likewise, the model does not decide the interpretation of “reasonable grounds”, “as soon as possible”, “reasonably possible” or the delegated instruments supplying prescribed form/manner/content.

## Verification and acceptance

**AR-001–010 exact-head full CI:** [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed at code head `f16444dfcf8a8bac001ea86560e98d95026770ac`. It passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The s 2A discretionary-service and s 3(3) independent-assistance corrections, s 2B recipient proof repairs, and s 3A same-information-holder/residence/SAPS-member suspicion identity joins are accepted at this exact head. The s 3A actual-presence observation remains non-gating.

## Remaining batches

- **Batch 2:** AR-011–020 — s 3A, s 4 and s 4A, including commencement separation and the private-residence reasonable-suspicion boundary.
- **Batch 3:** AR-021–030 — remaining s 4A and s 5 provisions, including conditionality and event identity.
- **Batch 4 onward:** continue in ten-rule groups through AR-093; each batch must include source reconciliation, semantic review, identity/trigger review, negative/boundary tests, reverse traceability and exact-head CI.
