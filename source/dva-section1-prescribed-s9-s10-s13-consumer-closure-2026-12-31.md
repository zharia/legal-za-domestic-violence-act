## 31 December 2026 — current implementation checkpoint (supersedes earlier counts below)

**Latest accepted code head:** f16444dfcf8a8bac001ea86560e98d95026770ac on main. Exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The later documentation/crosswalk updates also passed exact-head full CI [53034081534](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53034081534).

**Prescribed-use status:** 72/72 distinct operative use-sites are joined across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The s 19(1)(a)/(d) references are regulation-authority scope descriptions, not additional consumer sites; s 19(1)(e) uses the verb “prescribe”. U-107's prescribed-use audit is closed. Fifteen negative Lean theorems protect the five latest s 9/10/13 joins.

**Semantic batch 1:** AR-001–AR-010 is accepted at the exact-head CI above. The batch corrected s 2A discretionary further-service semantics, designation identity/route evidence, s 2A/s 2B report and recipient identity links, s 2A(3) report-linked immunity, s 3 arrest/assistance separation, and s 3A suspicion identity continuity. The s 13 shared-residence end-to-end model now binds immediate service and personal hand-service to one service-event identity. The full review is recorded in source/b2-ar001-ar010-semantic-review-2026-12-31.md.

**U-124 — CLOSED:** the s 3(3)(b) prescribed-list recipient, notice recipient and explanation recipient are bound to the same DVA-defined complainant, and the explanation is bound to the same notice. Four negative regressions reject wrong list recipient, notice recipient, explained notice and explanation recipient. Exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed every stage, including executable model inventory. The earlier open-issue wording below is superseded; the wider AR/Stage 1 semantic and reverse-traceability gates remain separate.

**Remaining work:** continue AR-011–AR-020 (s 3A, s 4 and s 4A), then ten-rule batches through AR-093; complete the remaining section 1 definition-consumer audit beyond “prescribed”; reconcile all 693 nested units to predicates/proofs/tests and the 720-row reverse traceability register; finish semantic-vacuity and cross-section identity review; resolve bounded commencement/interpretation holds; obtain independent South African legal review. A successful Lean build is not legal completeness.

# Section 1 “prescribed” — sections 9, 10 and 13 consumer closure

**Date:** 31 December 2026  
**Status:** ACCEPTED — all five s 9/10/13 use-sites are operationally joined.  
**Accepted code head:** `f16444dfcf8a8bac001ea86560e98d95026770ac`.  
**Scope:** the current DVA text only. Prescribed procedures and instruments remain opaque; no regulations, forms, National Instructions or external enactments are imported.

## Source-derived use-sites and active joins

| # | Current Act provision | Defined-term use | Active consumer |
|---:|---|---|---|
| 1 | s 9(4)(a) | Clerk notification of a final protection order to the station commander and National Commissioner in the prescribed manner | `DVASection9FinalOrderNotificationPrescribedLinked` |
| 2 | s 10(1)(a) | Application to vary or set aside an s 6 order in the prescribed manner | `DVASection10ApplicationPrescribedLinked` |
| 3 | s 10(3) | Clerk forwards the prescribed notice to complainant and respondent after variation/set-aside | `DVASection10OutcomeNoticePrescribedLinked` |
| 4 | s 13(1)(a) | Immediate service on the affected person at the listed location in the prescribed manner | `DVASection13OrdinaryServicePrescribedLinked` |
| 5 | s 13(1)(c) | Court's inability-to-effect-service finding refers to the prescribed manner; evidence is bound to the attempted document service | `DVASection13AlternativeServicePrescribedLinked` |

The wrappers compose the existing operational predicates with typed section 1 evidence. Event identities are read directly from the operational facts: s 9 notification event from `DVASection9ClerkFinalOrderNotificationFacts`; s 10(3) notice identity from `DVASection10ClerkNoticeForwardingFacts`; s 13 ordinary-service event from `DVASection13ServiceFacts`; and, after U-224, s 13(1)(c) prescribed-manner evidence is anchored to the positive `alternativeServiceOrderIdentity` on `DVASection13AlternativeServiceOrderFacts`. The distinct `serviceAttemptEventIdentity` remains the later alternative-service execution event and is positive only when that service is effected. The evidence matter identity is checked against the actual protection order or service document. The base predicates continue to enforce their statutory actors, recipients, triggers, notice/service facts and court conditions.

## Identity and boundary controls

- **s 9(4)(a):** notification evidence is bound to a notification event and the same s 6 protection-order identity used by the clerk notification predicate.
- **s 10(1)(a):** application-manner evidence is bound to the application notice and the existing s 6 order.
- **s 10(3):** prescribed-notice evidence is bound to a notice event and the same varied/set-aside protection order; the existing predicate requires forwarding to both parties.
- **s 13(1)(a):** ordinary-service evidence is bound to the service event and document identity; the existing predicate requires immediate service on the affected person by a qualified DVA route.
- **s 13(1)(c):** prescribed-manner evidence is bound to the court-order/finding event and document identity, not the later alternative-service execution event. U-224 adds a positive order-event identity and a positive regression in which no alternative execution has yet occurred; the court's statutory discretion does not acquire a prior-attempt prerequisite. The ordered alternative itself remains opaque.

## Section 19 disposition

The two literal adjective occurrences in s 19(1)(a) and s 19(1)(d) describe the scope of the Minister's regulation-making power (“forms” and “matters” required to be prescribed under the Act). They are **regulation-authority scope references**, not new downstream procedural consumers or independently executable duties. They are retained as explicit dispositions in the Act-wide occurrence inventory. The s 19(1)(e) verb “prescribe” is not an occurrence of the defined adjective “prescribed”. The definition continues to constrain what counts as prescribed: it must be provided for by a regulation made under s 19. Regulation contents and validity are not modelled.

## Master inventory

The five constructors extend the master `DVASection1PrescribedConsumerUse` inventory from 67 to **72**. The exact-length, duplicate-freedom and constructor-completeness proofs remain in `DVAActOnly/Definitions.lean`. The active core imports `DVAActOnly.Section9To13PrescribedLink`.

## Acceptance boundary

**Exact-head full CI:** [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory, including the 15 identity-boundary regression theorems.

This increment closes the five s 9, s 10 and s 13 consumer sites. Fifteen negative theorems now reject wrong use-site, event and matter/document identities across the five joins. This closes U-107's prescribed-use inventory. It does not close the 93-rule semantic review, 693 nested-unit semantic/proof/test acceptance, 720-row reverse traceability, unresolved commencement intervals or independent legal review.
