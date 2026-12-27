# B1 primary-source reconciliation — DVA s 1(1) "electronic communications service provider"

**Anchor:** DVA s 1(1), definition "electronic communications service provider"  
**Amending text:** Act 14 of 2021 s 2, GG 45824, printed pp. 8 and 10  
**Exact collation:** `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md`, definition 5  
**Hierarchy:** one unnumbered definition parent; no enacted paragraph children.  
**Status:** exact wording/current transcription match; typed Act-only provider/service model accepted in exact-head full CI 52181742744.

## Semantic decomposition

- Subject: an entity OR a person.
- Authorisation: licensed OR exempted from being licensed.
- External condition: the authorisation is in terms of Chapter 3 of the named external Act.
- Purpose/service: to provide an electronic communications service, linked to the DVA's own s 1 definition.

## Formalisation boundary

`DVAActOnly/ElectronicServiceProvider.lean` preserves distinct licensed and exempted routes, with separate opaque Chapter 3 qualification propositions. Its nested service facts must satisfy the DVA's own electronic communications service definition. No external licensing requirements or ECA content are imported.


Exact-head full CI [52181742744](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52181742744) passed at `ab6657a864b9cf562e5a5c06a1855510d2f53b95`.
