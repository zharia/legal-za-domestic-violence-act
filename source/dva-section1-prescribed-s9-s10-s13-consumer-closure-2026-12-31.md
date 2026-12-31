# Section 1 “prescribed” — sections 9, 10 and 13 consumer closure

**Date:** 31 December 2026  
**Status:** ACCEPTED — all five s 9/10/13 use-sites are operationally joined.  
**Accepted code head:** `6481d69111daa08489f6c879740169e65b72f68b`.  
**Scope:** the current DVA text only. Prescribed procedures and instruments remain opaque; no regulations, forms, National Instructions or external enactments are imported.

## Source-derived use-sites and active joins

| # | Current Act provision | Defined-term use | Active consumer |
|---:|---|---|---|
| 1 | s 9(4)(a) | Clerk notification of a final protection order to the station commander and National Commissioner in the prescribed manner | `DVASection9FinalOrderNotificationPrescribedLinked` |
| 2 | s 10(1)(a) | Application to vary or set aside an s 6 order in the prescribed manner | `DVASection10ApplicationPrescribedLinked` |
| 3 | s 10(3) | Clerk forwards the prescribed notice to complainant and respondent after variation/set-aside | `DVASection10OutcomeNoticePrescribedLinked` |
| 4 | s 13(1)(a) | Immediate service on the affected person at the listed location in the prescribed manner | `DVASection13OrdinaryServicePrescribedLinked` |
| 5 | s 13(1)(c) | Court's inability-to-effect-service finding refers to the prescribed manner; evidence is bound to the attempted document service | `DVASection13AlternativeServicePrescribedLinked` |

The wrappers compose the existing operational predicates with typed section 1 evidence. Event identities are now read directly from the operational facts: s 9 notification event from `DVASection9ClerkFinalOrderNotificationFacts`; s 10(3) notice identity from `DVASection10ClerkNoticeForwardingFacts`; s 13 ordinary-service event from `DVASection13ServiceFacts`; and s 13 attempted-service event from `DVASection13AlternativeServiceExecutionFacts`. The evidence matter identity is checked against the actual protection order or service document. The base predicates continue to enforce their statutory actors, recipients, triggers, notice/service facts and court conditions.

## Identity and boundary controls

- **s 9(4)(a):** notification evidence is bound to a notification event and the same s 6 protection-order identity used by the clerk notification predicate.
- **s 10(1)(a):** application-manner evidence is bound to the application notice and the existing s 6 order.
- **s 10(3):** prescribed-notice evidence is bound to a notice event and the same varied/set-aside protection order; the existing predicate requires forwarding to both parties.
- **s 13(1)(a):** ordinary-service evidence is bound to the service event and document identity; the existing predicate requires immediate service on the affected person by a qualified DVA route.
- **s 13(1)(c):** attempted-service evidence is bound to the service attempt and document identity; the existing predicate retains the DVA-defined court, inability finding and order-specified alternative service. The ordered alternative itself remains opaque.

## Section 19 disposition

The two literal adjective occurrences in s 19(1)(a) and s 19(1)(d) describe the scope of the Minister's regulation-making power (“forms” and “matters” required to be prescribed under the Act). They are **regulation-authority scope references**, not new downstream procedural consumers or independently executable duties. They are retained as explicit dispositions in the Act-wide occurrence inventory. The s 19(1)(e) verb “prescribe” is not an occurrence of the defined adjective “prescribed”. The definition continues to constrain what counts as prescribed: it must be provided for by a regulation made under s 19. Regulation contents and validity are not modelled.

## Master inventory

The five constructors extend the master `DVASection1PrescribedConsumerUse` inventory from 67 to **72**. The exact-length, duplicate-freedom and constructor-completeness proofs remain in `DVAActOnly/Definitions.lean`. The active core imports `DVAActOnly.Section9To13PrescribedLink`.

## Acceptance boundary

**Exact-head full CI:** [53029936199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53029936199) passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory, including the 15 identity-boundary regression theorems.

This increment closes the five s 9, s 10 and s 13 consumer sites. Fifteen negative theorems now reject wrong use-site, event and matter/document identities across the five joins. This closes U-107's prescribed-use inventory. It does not close the 93-rule semantic review, 693 nested-unit semantic/proof/test acceptance, 720-row reverse traceability, unresolved commencement intervals or independent legal review.
