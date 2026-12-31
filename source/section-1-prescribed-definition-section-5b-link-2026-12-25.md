> **LEGACY IMPLEMENTATION NOTE — NOT CURRENT-ACT COMPLETION EVIDENCE (31 December 2026):** This note describes the superseded `DomesticViolence/` model and an earlier two-use s 5B link. The active current-only model is `DVAActOnly/Section5BPrescribedDefinitionLink.lean`, which enumerates 19 s 5B form/manner use-sites and composes with the current s 1 predicate. Use `source/dva-section1-prescribed-s5b-current-consumer-2026-12-31.md` and the current A5 audit row as the authority. Do not use delegated-instrument content or historical commencement assertions from this legacy note.

# Section 1 “prescribed” definition → section 5B form and service manner

**Date:** 25 December 2026  
**DVA anchors:** s 1(1), definition “prescribed”; s 5B(1)(b) and s 5B(2).  
**Primary source:** Act 116 of 1998 s 1; Act 14 of 2021 s 10, GG 45824, printed pp. 38–42.  
**Related instrument:** Domestic Violence Regulations, GN R.3289, GG 48428, 14 April 2023; Form 16 and prescribed service provisions.

## Gap

The DVA defines “prescribed” as prescribed in terms of a regulation made under s 19. Section 5B(1)(b) requires the provider direction in the prescribed form, and s 5B(2) requires service in the prescribed manner where ordinary service can be effected. `PrescribedMatter` / `IsDvaPrescribed` existed, but the s 5B direction/service facts did not consume that definition.

## Implementation

`Section5BPrescribedDirectionDefinitionLink` and `Section5BPrescribedDirectionDefinitionLinkedCompliant` in `DomesticViolence/ElectronicCommunications.lean` bind the direction form to an `IsDvaPrescribed` qualification when a direction is issued, and bind the ordinary service manner to its own `IsDvaPrescribed` qualification when the provider can be served in that manner. The form and service-manner records have separate event and regulation correlation tokens.

Court-ordered alternative service remains separate. Where prescribed ordinary service cannot be effected, the model does not demand ordinary service-manner evidence; it preserves the court's alternative-service order and specified form condition.

## Regression coverage

Positive prescribed direction and ordinary-service case; negative unprescribed direction form; negative unprescribed service manner; mismatched form/direction identity; mismatched service/manner event; no-direction boundary; and court-ordered alternative-service boundary.

## Boundaries

This closes only the s 5B(1)(b)/s 5B(2) “prescribed” consumer. It does not claim that every occurrence of “prescribed” across ss 2–19 has been linked, that Form 16's full field inventory is exhausted, or that the regulation is current/valid in every historical interval. The model's regulation correlation values are evidence tokens, not authentication.

**Verification status:** code and regressions committed to `main`; exact-head full CI pending.
