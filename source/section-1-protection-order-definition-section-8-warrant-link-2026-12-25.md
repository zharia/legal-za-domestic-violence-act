# Section 1 protection-order definition → section 8(1) warrant link

**Date:** 25 December 2026  
**DVA anchors:** s 1(1), definition “protection order”; ss 5(2), 6 and 8(1).  
**Primary source:** Act 116 of 1998 s 1; Act 14 of 2021 s 2, GG 45824, printed p. 14; s 14, printed pp. 48–50.  
**Source context:** `source/b1-primary-source-reconciliation-section-1-protection-order-2026-12-25.md`; `source/section-8-exact-gazette-collation.md`.

## Gap

The section 1 definition is context-sensitive: an interim order issued under s 5 is within the general definition, but where s 6 uses the term “protection order”, an interim protection order is expressly excluded. `ProtectionOrderDefinitionAssessment` / `IsDvaProtectionOrder` represented this rule, but no operative model consumed the predicate. Section 8(1) is an explicit consumer: whenever an interim or final protection order issues, the court must authorise a prescribed warrant and suspend execution subject to compliance.

## Implementation

`DomesticViolence/ProtectionOrders.lean` adds `DvaProtectionOrderDefinitionLink` / `DvaProtectionOrderDefinitionLinked`. It binds the assessment to the same issued `ProtectionOrder` identity and enforces the correct section context:

- interim order: issued under s 5, not under s 6, and not assessed as a term used in s 6;
- final order: issued under s 6, not under s 5, and not treated as interim.

`Section8WarrantProtectionOrderDefinitionLink` composes this contextual definition link with the existing s 8 court/warrant link and binds the warrant to the same order identity. The definition gate activates only when the s 8(1) order-issued trigger is true.

## Regressions

Positive interim and final order routes; rejection of an interim order treated as used in the s 6 context; rejection of mismatched assessment/order identity; rejection of warrant/order identity substitution; and a no-order boundary proving that the contextual definition gate does not activate when neither s 5(2) nor s 6 order has issued.

## Boundaries

The model does not establish real-world issuance, service, authenticity or legal effect. The identity is a correlation token. This is a bounded section 8(1) consumer; other uses of “protection order” must be assessed separately rather than assumed covered by the generic link.

**Verification — accepted:** exact-head full CI passed for code head `36a60964ef9aff70bc590b887f956016fd6b1a8c` in [run 51830997026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51830997026), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. U-106 is resolved for this bounded s 8(1) consumer.


## Scope clarification — legacy versus Act-only consumer (29 December 2026)

The original implementation described above is in the legacy mixed-scope DomesticViolence/ProtectionOrders.lean and is not counted as the Act-only consumer. The DVA-only model is now in DVAActOnly/ProtectionOrder.lean and is consumed directly by DVAActOnly/Section8WarrantLifecycle.lean (s 8(1), general context) and DVAActOnly/Section5And6ProtectionOrders.lean (s 6(5), s 6 context). The s 8 route binds the definition facts to the same order identity and admits either an interim s 5 or final s 6 order outside s 6 context. The s 6(5) service route binds the same final-order identity and excludes an interim order. Exact-head full CI [52417886500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52417886500) has passed the full Lean build; executable inventory is still running.
