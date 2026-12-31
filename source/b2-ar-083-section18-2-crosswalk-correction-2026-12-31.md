# B2 crosswalk correction — AR-083 is current section 18(2)

**Date:** 31 December 2026  
**Plan stage:** 1 — Whole-Act provision audit  
**Scope:** current DVA s 18(2) only.

## Finding

The prior AR-083 row in `source/b2-actrule-93-row-crosswalk-2026-12-23.md` incorrectly pointed to `DVASection18AuthorisationValid` and `DVASection18AuthorisationIdentityLinkedValid`. Those predicates belong to s 18(1)'s trailing authorisation gate (AR-082), not s 18(2). The wrong routing obscured the actual current s 18(2) implementation.

## Correct active model

The correct active module is `DVAActOnly/MinisterConsumers.lean`:

- `DVASection18MinisterConsultationQualifies` requires the opaque NDPP qualification, DVA-defined Minister qualification, same Minister/consultee identity, consultation with the Directors of Public Prosecutions, prosecution-policy determination and issue of policy directives.
- `DVASection18DPPConsultationCoverageComplete` requires a complete, non-empty externally evidenced set and consultation with every identity in that set.
- `DVASection18CompleteConsultationQualifies` composes the Minister consultation with DPP consultation before policy determination and the Minister's participation in the determination.

No fixed DPP count or identities are invented. External office qualifications remain opaque. The s 18(1) authorisation predicates remain under AR-082.

## Correction

AR-083 in the B2 crosswalk now maps s 18(2) to `DVAActOnly/MinisterConsumers.lean` and the above predicates. The corrected row links to the existing source records:
- `source/dva-section1-minister-consumers-2026-12-28.md`
- `source/section-18-2-dpp-consultation-coverage-2026-12-28.md`

## Remaining acceptance

This corrects the B2 routing record; it does not by itself close s 18(2) nested-unit semantic acceptance, source/version reconciliation, positive/negative/boundary test audit, reverse traceability or independent legal review. The s 18(1) authorisation proviso remains unresolved under U-096.
