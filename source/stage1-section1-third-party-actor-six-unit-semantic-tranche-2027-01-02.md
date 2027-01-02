# Section 1 semantic tranche U-325 — third-party actor parent and five nested units

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53307508754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307508754) passed at `05b053f7866c31b2289acd78f52d0e26a039dbf8`, including executable model inventory.
**Scope:** Six detailed source units: one parent, three top-level limbs and two nested paragraph-(c) alternatives.

## Canonical source-unit hierarchy

| Canonical ID | Requirement |
|---|---|
| `DVA:s1-def:L563:third-party-actor` | third-party actor parent |
| `DVA:s-1:L565:a` | actor is not and has not been in a domestic relationship with the complainant |
| `DVA:s-1:L567:b` | actor conspired with OR was procured by OR used by the respondent |
| `DVA:s-1:L570:c` | actor conduct parent |
| `DVA:s-1:L572:i` | actor committed or allegedly committed domestic violence against complainant |
| `DVA:s-1:L575:ii` | actor aided or allegedly aided respondent in committing domestic violence against complainant |

**Source-ID defect corrected:** the prior source-unit module and U-270 note used `DVA:s-1:L573:i`. The B1 nested-unit register and B2 matrix both identify paragraph (c)(i) at line 572. The Lean ID, exact-ID theorem and source note now use `DVA:s-1:L572:i`. The corrected value is not inferred from an offset; it is reconciled to the repository's validated primary-source line register.

## Active model and semantic contract

Active predicate: `DVASection1ThirdPartyActorQualifies` in `DVAActOnly/RespondentAttribution.lean`. Source mapping: `DVAActOnly/ThirdPartyActorSourceUnits.lean`. The three top-level limbs are cumulative:
1. the actor is an outsider, requiring absence of all six DVA domestic-relationship routes for the same complainant/actor pair;
2. respondent nexus, with conspired OR procured OR used alternatives; and
3. actor conduct, with committed/allegedly committed OR aided/allegedly aided alternatives.

Paragraph (c)(i) and (c)(ii) are siblings, not cumulative. The actor, respondent and complainant identities remain bound. The separate s 1(2)(c) deeming predicate is not collapsed into the definition; it requires same respondent, complainant and actor, respondent use of the actor, and a qualifying third-party actor.

## Proof/test evidence

- `dva_s1_third_party_actor_has_three_respondent_nexus_routes` and `dva_s1_third_party_actor_has_two_participation_routes` establish the internal alternative inventories.
- `dva_s1_third_party_actor_requires_absence_of_all_six_relationship_routes` and `dva_s1_third_party_actor_outsider_evidence_requires_all_six_identity_bound_routes` preserve the all-six-route outsider test.
- `dva_s1_third_party_actor_requires_respondent_nexus` and `dva_s1_third_party_actor_requires_participation_or_aiding` project the two remaining cumulative limbs.
- The source module has a three-entry top-level inventory, two-entry nested inventory, exact-image theorem for paragraph (c) and now an exact two-ID theorem for `L572:i` and `L575:ii`.
- Existing positive and per-route negative fixtures, plus actor/respondent/complainant mismatch tests, remain in the active model.
- The s 1(2)(c) attribution model has separate positive and negative respondent, complainant, actor and use-by-respondent regressions.

## Acceptance gates

- [x] Six canonical source units and three cumulative limbs identified.
- [x] Respondent-nexus and participation alternatives preserved.
- [x] Outsider test requires absence of all six relationship routes for the same identities.
- [x] Corrected paragraph (c)(i) source ID reconciled to B1/B2.
- [x] Exact-ID theorem, active-core projection and executable Main inventory updated.
- [x] Exact-head full CI including executable model inventory — CI 53307508754.
- [x] Documentation-synchronised exact-head full CI — CI 53307508754.

**Accounting:** U-325's six nodes are not added to the accepted 184-node semantic or 720-unit evidence numerators until the corrected source ID and complete exact-head CI pass. U-083's close-relationship interpretation and all global A5/source/effective-interval/legal-review gates remain separate.
