# Section 1 semantic tranche U-326 — respondent parent, two routes and common object

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53307508754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307508754) passed at `05b053f7866c31b2289acd78f52d0e26a039dbf8`, including executable model inventory.
**Scope:** Four source units: one parent, two alternative paragraph routes and one unnumbered common-object continuation.

## Canonical source units

| Canonical ID | Meaning |
|---|---|
| `DVA:s1-def:L509:respondent` | respondent parent |
| `DVA:s-1:L512:a` | respondent committed or allegedly committed an act of domestic violence against complainant |
| `DVA:s-1:L514:b` | respondent used or allegedly used a third-party actor to commit or allegedly commit an act of domestic violence against complainant |
| `DVA:s1-def:L516:common-object` | shared object: an act of domestic violence against complainant |

## Active model

Active predicates: `DVASection1RespondentQualifies` and `DVASection1RespondentThirdPartyRouteQualifies` in `DVAActOnly/RespondentAttribution.lean`. Source mapping: `DVAActOnly/RespondentSourceUnits.lean`. Existing source record: `source/stage1-section1-respondent-source-units-2027-01-02.md`.

The two paragraph routes are alternatives. Both require the same DVA domestic-relationship gateway. The common object is a single unnumbered continuation shared by both routes; it is not a third route. The third-party route requires the respondent's use/alleged use of an actor and binds actor, respondent and complainant identities to the third-party actor predicate. That predicate separately requires outsider status, respondent nexus and actor participation/aiding.

## Proof and regression evidence

- `dva_s1_respondent_has_two_routes` establishes the two-route inventory.
- `dva_s1_respondent_requires_domestic_relationship` projects the common domestic-relationship gateway.
- `dva_s1_respondent_requires_direct_act_or_third_party_use` projects the route disjunction.
- The source-unit module maps the two paragraph units exactly to the two route kinds and records the common object as one shared continuation.
- Existing third-party actor tests reject respondent, complainant and actor identity mismatches and absence of respondent use.
- The separate s 1(2)(c) deeming model requires the same respondent, complainant and actor and is not collapsed into the definition-parent route mapping.

## Acceptance gates

- [x] Parent, two alternatives and shared common object identified.
- [x] Common domestic-relationship gateway preserved.
- [x] Direct and third-party-use routes remain alternatives.
- [x] Third-party actor identity and attribution chain retained.
- [x] Existing source mapping and core projection inventoried.
- [x] Exact-head full CI including executable model inventory — CI 53307508754.
- [x] Documentation-synchronised exact-head full CI — CI 53307508754.

**Accounting:** U-326's four nodes are not added to the accepted 184-node semantic or 720-unit evidence numerators until exact-head full CI passes. The U-325 source-ID correction and U-083 legal interpretation hold remain separate.
