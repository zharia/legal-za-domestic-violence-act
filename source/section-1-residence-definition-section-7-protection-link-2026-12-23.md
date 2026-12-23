# Section 1 “residence” — section 7 protection-order consumer link

**Date:** 23 December 2026  
**Source:** DVA s 1(1) definition of “residence”; s 7(1)(c)–(e).  
**Lean:** `Definitions.lean` — `Residence`, `ResidenceRelation`, `IsDvaResidence`; `ProtectionOrders.lean` — `Section7ResidenceDefinitionLink`, `Section7SharedResidenceDefinitionLinked`, `Section7ComplainantResidenceDefinitionLinked`, `Section7ResidenceDefinitionLinkedCompliant`.  
**Status:** bounded consumer model and regressions implemented and exact-head CI-verified at code commit `4846b448ffc91178acc4025d1e83d6381cd4fd84` (run [51409803123](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51409803123)).

## 1. Operative uses

Section 7(1)(c)–(d) permits prohibitions on entering a residence shared by complainant and respondent, or a specified part of that shared residence. Section 7(1)(e) separately permits a prohibition on entering the complainant's residence. The section 1 definition applies to each place: it must be used as a place of residence by a natural person. The shared-place alternatives also require the relationship to be between the complainant and respondent in the proceeding.

## 2. Typed consumer link

`Section7ResidenceDefinitionLink` carries the underlying prohibition facts, complainant/respondent identities, the `Residence` evidence and the `ResidenceRelation` evidence.

- Shared-residence and specified-part prohibitions require a qualifying `IsDvaResidence`, a relation record for the same complainant/respondent pair, a matching residence ID, and the shared-residence fact.
- The complainant-residence prohibition requires a qualifying `IsDvaResidence`, a relation record for the same complainant and residence ID, and the complainant-use fact. It does not fabricate a shared-residence or best-interests requirement.
- Non-residence prohibitions do not require residence evidence.
- The underlying s 7 best-interests condition for shared-residence exclusions remains independently enforced by `Section7ProhibitionPermitted`.

## 3. Regressions

The Verification block covers:
1. a shared boat used as a natural person's residence and shared by the correct complainant/respondent;
2. rejection where residence evidence is absent;
3. rejection where the relation points to a different residence ID;
4. a complainant-only residence route that does not require shared occupancy or the shared-residence best-interests condition; and
5. a non-residence prohibition that does not require residence evidence.

The residual “other place” category is accepted only when it is used as a natural person's residence. The definition does not require exclusive occupancy.

## 4. Remaining residence-definition consumers

This closes the identified s 7(1)(c)–(e) consumer link only. The s 3A private-residence entry, s 4A joint-residence monitoring and s 1 domestic-relationship shared/formerly-shared-residence routes still require their own evidence/identity joins. The s 13(1)(a) service link is separately documented in `section-1-residence-definition-section-13-service-link-2026-12-23.md`. A5 remains partial.
