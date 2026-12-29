# DVA section 14 — legal representation

**Date:** 28 December 2026  
**Provision:** DVA s 14, retained text  
**Primary wording:** `source/domestic-violence-act-116-of-1998.md`, section 14. The bounded retained-text collation is `source/sections-10-to-14-retained-text-collation.md`.

## Statutory rule

Any party to proceedings in terms of the Act may be represented by a legal representative. The wording creates a permissive entitlement; it does not require a party to obtain representation.

## Lean implementation

Added `DVAActOnly/Section14LegalRepresentation.lean` and integrated it into `DomesticViolenceActCore.lean`.

The representation route is conditional on representation occurring. If it does, the model requires that the represented person is a party to proceedings, the representative qualifies as a legal representative (opaque status input), and the representation is linked to that party identity. The predicate does not impose representation on a party who does not choose it.

## Scope boundary

No professional-regulation statute, court rule, Legal Aid scheme, fee schedule or other external source is imported. The qualification of a legal representative remains an opaque input.

## Regressions

Positive party representation; negative non-party representation; negative representative/party identity mismatch.

## Verification

The module and core integration are committed on `main`. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed at code head `9656bfd1ff7d0a81781c7c676070dffac26eea74`, including the full DVA-only Lean build and executable model inventory. **Accepted.**


## Proceeding identity composition — 29 December 2026

The s 14 representation predicate now binds the represented party and the act of representation to the same proceeding identity, in addition to binding the representative to the same party identity. The conditional entitlement remains permissive: it does not require a party to obtain representation. Positive representation and negative non-party, wrong-party and wrong-proceeding regressions are included. Exact-head full CI [52553541455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52553541455) passed at code head `1115ee953f104e45602210c9bd371ead2a70699b`, including the DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory. **Accepted.**
