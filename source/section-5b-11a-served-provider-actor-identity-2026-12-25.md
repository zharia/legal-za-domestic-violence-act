# Section 5B(11)(a) served-provider and actor identity continuity

**Date:** 25 December 2026  
**DVA anchors:** ss 5B(2), 5B(3)(a), 5B(11)(a), 17(3).  
**Model:** `DomesticViolence/Section5BServiceTiming.lean`.

## Gap

The calendar-verified failure route already joins the five/ten ordinary-court-day count to the direction and completed service event. Its actor was typed as either an electronic communications service provider or an employee, but the offence projection did not require the actor/provider relationship or prove that the provider assessed for non-furnishing was the provider actually served with the direction.

## Implementation

Added `Section5BFailureToFurnishIdentityLink` and `Section5BFailureToFurnishIdentityLinked`. The new wrapper retains the calendar-verified failure assessment and adds separate identity tokens for the directed provider, served provider, assessed provider, actor and actor's provider. It requires continuity from directed provider through actual service to the provider whose response is assessed. A provider actor must be the same provider; an employee actor must have the provider relationship evidenced. The new s 17(3) projection consumes this identity-bound predicate, while the older calendar-only projection remains available for compatibility and is not the identity-complete endpoint.

## Regressions

Positive provider route; s 17(3) projection; negative wrong-served-provider route; positive employee route with employer link; negative employee route without employer link. Exact-head CI pending.

## Boundaries

Identity tokens and the employment relation are evidence inputs, not authentication. This increment does not establish the content/availability of the requested information, actual records search, or whether an extension/cancellation application is legally effective beyond the existing response model. The service instrument and provider identity still require source-document provenance and the full s 5B scenario audit.


**Verification accepted:** exact-head full CI [51837372543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51837372543) passed for code head `90576f354a81a73c82ec4e1c08abcea491e249f2`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## Documentary provenance continuation — 25 December 2026

Added a second layer beyond the accepted served-provider/actor identity link. `Section5BDirectionServiceSourceEvidence` links the Form 16 direction source document/artifact, the Regulation 32 service-return source document/artifact, provider/direction/case identities and the actual service event to the Regulation 15 service join. On electronic service, a distinct transmission-proof source document/artifact is mandatory and tied to the same service event; on in-person service, the electronic-proof source is explicitly absent.

`Section5BProviderResponseSourceEvidence` optionally links a Regulation 16/Form 18 filing to its source document, artifact, ICMS capture, court submission, direction, provider, case and affidavit. The composite `Section5BFailureToFurnishDocumentaryProvenanceLink` joins these records to the existing calendar-verified failure and actor/provider identity link. A present Form 18 record does not prove complete/timely furnishing; absence of a response artifact does not prove non-response. Authenticity remains an explicit assessment input, not an inference from matching identifiers.

Positive and negative regressions were added for the in-person route, electronic-proof route, wrong service event, substituted direction artifact, Form 18 source linkage and an unpaired response-source record. Code commit `f081eb50c3a19a1e5459ab6174fdc8d612db3fc7`; exact-head full CI pending. This increment is not accepted until the full build and executable inventory pass.


### Verification correction — 25 December 2026

Exact-head run [51851901863](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851901863) passed the full module build but failed executable inventory. The new regression block was placed before the shared Regulation 15/16 fixtures and the initial test identities did not match the existing calendar failure fixture. The block was moved after the shared fixtures and aligned to direction identity 700, service event identity 800 and provider identity 11. Correction head: `22a8eb4334f6c93e69eeeee7c79c87ef2778a444`; corrected exact-head CI [51852228329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852228329) is queued. Acceptance remains pending.


### Second verification correction — 25 December 2026

Run [51852228329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852228329) passed the full Lean build but failed executable model inventory on proof simplification: the outer provenance fixture/base Reg 15 fixture were not unfolded in the positive service/source goals, and the unpaired optional Form 18 source proof needed direct option-pair elimination. Corrected with explicit simp inputs and direct elimination; commit `039f29b1ef1be4686ec427c9ab85d15acf1e93a0`. Exact-head verification pending.


### Remaining Form 19/Form 22 source join

This increment's optional response record is the Regulation 16/Form 18 filing. It does not yet directly join a relied-upon Regulation 17/Form 19 extension/cancellation application and Regulation 19/Form 22 outcome/service record into the documentary provenance packet. The existing `Section5BProviderApplicationDecisionIdentityLink` provides substantive direction/service/provider/application/decision identity continuity, but the source artifact/capture/return provenance is not yet joined to it. Next refinement: add the paired Form 19 and Form 22 source records, preserving extension granted/refused and cancellation allowed/refused as distinct outcomes. A mere application must not be treated as a granted extension or cancellation.


### Third verification correction — 25 December 2026

Run [51852488500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852488500) passed the module build but failed executable inventory on the in-person mode source branch, a negative event proof, and an unpaired optional-response proof missing its introduction. Corrected by unfolding the base Reg 15 fixture, reducing the event mismatch directly, and introducing/eliminating the option-pair hypothesis. Correction commit `75bba3a3be2cd5d3f5a3aa3fded302cbffb12208`; exact-head CI [51852766212](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852766212) running.


### Fourth verification correction — 25 December 2026

Run [51852766212](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852766212) passed the module build but failed executable inventory on direct proof discharge for the event mismatch, source-artifact mismatch and unpaired response pair. Rewrote those regressions to unfold the predicates, extract the exact equality/option proposition and eliminate the contradiction. Correction commit `ac9f2d6f2df9128146943003a8652e1755f89f44`; exact-head CI pending.


### Further timing-provenance gap

The current failure assessment field `requiredInformationFurnished` must be made explicit as furnishing **within the applicable period**. The source packet's Form 18 evidence does not yet retain a filing date/time joined to the service-date court-day calendar. A late Form 18 must not be treated as curing a failure that accrued at the deadline. Next refinement: preserve the response timestamp, tie it to the same direction/service event and calendar evidence, and derive/record whether it fell within the default five ordinary court days or a validly extended period. The extension outcome itself must be linked to Form 19/Form 22 source records. A missing response artifact is not proof that no response occurred.


### Fifth verification correction — 25 December 2026

Run [51852993777](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852993777) passed the module build but failed executable inventory on the unsupported tactic and missing base Form 16 source fixture unfolding in the electronic branch. Corrected with simplification and the explicit shared source fixture. Correction commit `8a81628232df998c3e002f520cb24abf66597759`; exact-head CI pending.


### Sixth verification correction — 25 December 2026

Run [51853243808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853243808) passed the full Lean build but left one negative service-event mismatch proof open. Replaced the simplifier step with direct equality elimination in `ee507d83e57cae7016539be821d5690eba963cc1`; exact-head CI pending.


## Bounded increment accepted — 25 December 2026

Exact-head full CI [51853434677](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853434677) passed for `ee507d83e57cae7016539be821d5690eba963cc1`, including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The Form 16/Regulation 32/Form 18 source provenance layer is accepted at the model/verification level. This acceptance does not close the full s 5B(11)(a) chain: Form 19/Form 22 application-decision source provenance and Form 18 filing timestamp/calendar semantics remain open.


### Response timestamp/calendar refinement — 25 December 2026

The failure-assessment proposition is now explicit as `requiredInformationFurnishedWithinApplicablePeriod`. Form 18 source evidence carries response date/time and court-record copies plus a response-date calendar using the same service-date anchor. `Section5BProviderResponseTimelinessLinked` checks the five-day default or a validly extended ten-day period. A day-six Form 18 under the default period remains late even though the filing is source-linked. Code commit `d63705ff870be9b90a29b24f76b47a70d51559f0`; exact-head CI pending.


### Response-time proof correction — 25 December 2026

Run [51853926174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853926174) passed the full module build but failed executable inventory on calendar validity simplification and composite proof reuse. Added named Form 18 source-link/timeliness theorems and explicitly reduced the calendar fixture validity hypothesis. Correction commit `e69e14d71308d9f15261b72b50210091485a06ee`; exact-head CI [51854233211](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854233211) queued.


### Response-time calendar proof correction — 25 December 2026

Run [51854233211](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854233211) passed the full Lean build but left one court-day count proof open because the calendar fixture was unfolded in the goal but not in the count hypothesis. Corrected by unfolding both count and validity hypotheses. Commit `fbe6cda4969a142d3af96dc2aaafa83858905714`; exact-head CI pending.


### Response-time proof correction — wrapper fixture (25 December 2026)

Run [51854539506](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854539506) passed the full Lean build but left the response calendar proof open because the calendar-verified failure wrapper was not unfolded to the calendar fixture. Added the wrapper fixture to the simp set in `f30df15165eef57571391293fdfb5fcd9396ee74`; exact-head CI pending.


### Form 18 response timestamp/calendar accepted — 25 December 2026

Exact-head full CI [51854827630](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854827630) passed for `f30df15165eef57571391293fdfb5fcd9396ee74`, including executable inventory. Response date/time and court-record copies are linked to a valid response-date calendar with the same service-date anchor; the five-day default and valid-extension ten-day result are derived. The Form 19/Form 22 source evidence types compile but their scenario verification remains outstanding.
