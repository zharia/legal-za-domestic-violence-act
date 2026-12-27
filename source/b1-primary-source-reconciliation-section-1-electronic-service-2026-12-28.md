# B1 primary-source reconciliation — DVA s 1(1) "electronic communications service"

**Anchor:** DVA s 1(1), definition "electronic communications service"  
**Amending text:** Act 14 of 2021 s 2, GG 45824, printed pp. 8 and 10  
**Exact collation:** `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md`, definition 4  
**Hierarchy:** one unnumbered definition parent; no enacted paragraph children.  
**Status:** exact wording/current transcription match; Act-only model accepted in exact-head full CI 52180589278.

## Semantic decomposition

The definition requires:
1. any service;
2. the service consists WHOLLY OR MAINLY of conveyance;
3. conveyance is BY ANY MEANS;
4. the conveyed subject is electronic communication;
5. conveyance is OVER AN ELECTRONIC COMMUNICATION NETWORK; and
6. broadcasting services, as defined in the expressly named external Act, are excluded.

The statutory "wholly or mainly" is preserved as an explicit disjunction. The exclusion is a negative condition, not a positive classification route.

## Textual distinction

The DVA uses singular "electronic communication network" here, while the separate section 1 defined term is plural "electronic communications network". The model does not silently harmonise these textual forms. Their precise relation remains an explicit cross-definition audit item.

## Formalisation boundary

`DVAActOnly/ElectronicService.lean` represents the external broadcasting-service classification as an opaque proposition. It does not import or formalise the Electronic Communications Act.


Exact-head full CI [52180589278](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52180589278) passed at `2e52b8c06cc10d483a123207c5f2bfb40a733d1d`.
