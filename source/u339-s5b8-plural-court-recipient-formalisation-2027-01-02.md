# U-339 — s 5B(8) plural “courts” consumer formalisation

**Date:** 2 January 2027  
**Status:** ACCEPTED — exact-head full CI passed  
**Scope:** s 5B(8)(a) provider capability to furnish information to the courts; s 5B(8)(d) availability of the provider register and amendments to all courts.

## Defect identified

The expanded U-336 singular/plural occurrence locator identified plural “courts” recipients in s 5B(8)(a) and s 5B(8)(d). The existing model in DVAActOnly/Section5BProviderRegisterAndCosts.lean represented both statutory obligations as untyped propositions:
- a provider could be asserted able to furnish s 5B(1)(b) information without a court-indexed capability condition; and
- the register could be asserted available to all courts without explicitly binding that universal recipient class to the DVA s 1 “court” definition.

This left the plural defined-term consumer path insufficiently typed.

## Implementation repair

**s 5B(8)(a):**
- DVASection5BProviderRegisterEntryFacts now carries canProvideInformationToCourt : DVASection1CourtFacts → Prop.
- DVASection5BProviderRegisterEntryQualifies requires the provider's capability for every DVASection1CourtQualifies court.
- dva_s5b8_register_entry_requires_information_for_every_DVA_court projects the universal condition.
- DomesticViolenceActCore.lean exposes act_only_core_s5b8_provider_register_entry_supports_every_DVA_court.

**s 5B(8)(d):**
- DVASection5BProviderRegisterAvailabilityFacts now carries per-court list availability and a universal allDvaCourtsHaveList condition.
- DVASection5BProviderRegisterAvailabilityDutySatisfied requires availability for every DVA-qualified court, in the prescribed manner and without undue delay.
- dva_s5b8d_availability_requires_every_DVA_qualified_court projects the condition.
- DomesticViolenceActCore.lean exposes act_only_core_s5b8d_provider_register_availability_covers_every_DVA_court.

Main.lean now reports both obligations in the executable model inventory.

## Source and legal boundary

- U-336 locator lines 1183 and 1204 identify the plural “courts” occurrences in s 5B(8)(a) and s 5B(8)(d).
- The section 1 “court” definition remains the current district-magistrates-court definition; no external Magistrates' Courts Act qualification is imported.
- The source/version register records s 5B as inserted by Act 14/2021 s 10. Its proclamation-dependent effective interval remains unresolved; no commencement date is inferred.
- The court-definition closure note is updated at section 2C to record both plural consumers.

## Acceptance gates

- [x] Both plural statutory consumers identified.
- [x] Provider capability in s 5B(8)(a) bound to every DVA-qualified court.
- [x] Register availability in s 5B(8)(d) bound to every DVA-qualified court.
- [x] Active-core projections added.
- [x] Executable Main inventory lines added.
- [x] Court-definition consumer closure note updated.
- [x] Exact-head full CI, including executable model inventory — [53313680974](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53313680974) passed at `161507c27fd289a2d46d2dc7d98b732e8e03bae7`.

**Accounting:** U-339 is an implementation repair to the accepted court consumer map. It does not add a new A5 candidate term. It must pass exact-head full CI before the repair is accepted.
