# DVA section 1(1) "electronic communications service provider" — Act-only formalisation — 28 December 2026

## Enacted wording

Inserted by Act 14 of 2021, section 2. Exact Gazette wording/current-transcription comparison is in `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md`, definition 5 (GG 45824, printed pp. 8 and 10).

The DVA defines an entity OR a person who is licensed OR exempted from being licensed in terms of Chapter 3 of the external Act to provide an electronic communications service.

## Lean formalisation

Added `DVAActOnly/ElectronicServiceProvider.lean`, integrated into the Act-only core and executable inventory. It preserves:
- provider kind: entity OR person;
- authorisation route: licensed OR exempted;
- separate opaque Chapter 3 qualification inputs for the licensed and exempted routes; and
- a typed nested `DVASection1ElectronicCommunicationsServiceFacts` record, so the provider qualification consumes a service satisfying the DVA's own section 1 service definition.

Positive regressions cover a person on the licensed route and an entity on the exempted route. Negative regressions reject absent Chapter 3 qualification and a service that fails the DVA service definition. The licensed and exempted predicates remain separate; neither is derived from the other.

## Scope boundary

Chapter 3 status and licensing/exemption criteria remain opaque because they are external content. No Electronic Communications Act provision or licensing test is imported. The service itself is linked to the DVA's own service definition only.

## Verification

The module and typed provider-to-DVA-service link are integrated. Exact-head full CI [52181742744](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52181742744) passed at code head `ab6657a864b9cf562e5a5c06a1855510d2f53b95`, including the typed nested DVA service evidence and full executable inventory.


## DVA s 17(3) actor integration — 28 December 2026

The section 1 provider definition is now connected to the s 17(3) provider/employee actor model. `Section17ECSPDefinedProviderLink` requires the offence/actor identity route, binds the DVA-defined provider's `providerIdentity` to the relevant service-provider identity, and requires `DVASection1ElectronicCommunicationsServiceProviderQualifies`. For an employee, the existing actor link first binds the employee identity to the employee role and the employing-provider identity to the relevant provider identity; the new link then requires that same employing provider to satisfy the DVA section 1 definition.

Positive regressions cover both a service-provider actor and an employee of that provider. Negative regressions reject a different provider identity and a provider whose nested DVA service qualification fails. Chapter 3 licensing remains opaque; no external licensing test is imported.

Implementation: `DVAActOnly/Section17ECSP.lean` and the exported core theorem in `DomesticViolenceActCore.lean`. Code commits: `4796159efd5b2582232ccadcca81c31d59140b9f`, `1cf87388ddaf591694b076328eeb72d590a28fc8`. Exact-head full CI [52208758638](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52208758638) was queued when this record was added; acceptance remains pending.
