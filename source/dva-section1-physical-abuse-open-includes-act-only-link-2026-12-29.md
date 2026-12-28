# A5 Act-only consumer audit — physical abuse open-texture completion

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “physical abuse”, as substituted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed p. 14. Effective 14 April 2023 under Proclamation R.117 of 2023. Exact original/current wording and the express replacement of “means any act or threatened act of” with “includes—” are recorded in `source/section-1-harassment-intimidation-physical-abuse-exact-collation.md`.

## Finding

The Act-only model in `DVAActOnly/DomesticViolenceForms.lean` correctly represented the nine enumerated physical-abuse mechanisms, including complainant-directed conduct and the three substance-administration alternatives' qualifying-substance/no-consent gates. It did not preserve the expressly inclusive opening word **“includes”**. No separate residual constructor was found in the DVA-only physical-abuse model or the mixed-scope legacy model.

## Act-only correction

Added the `.otherIncluded` mechanism and the explicit field `otherConductFallsWithinPhysicalAbuseMeaning` to `DVASection1PhysicalAbuseFacts`. The residual route consumes only that externally supported characterisation. It does not invent an additional test, and does not change the nine enumerated mechanisms or their existing conditions. The inventory of nine continues to count the expressly enumerated routes, not the open residual route.

The section 1 umbrella already consumes `DVASection1PhysicalAbuseQualifies` and derives the complainant identity from the same typed facts. Added positive/negative umbrella regressions for supported/unsupported residual characterisation and complainant-identity mismatch.

## Operative consumer

The typed physical-abuse predicate is consumed by the section 1 domestic-violence umbrella, which is in turn consumed by complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence. Added a positive s 5(2) regression proving the open physical-abuse route reaches the interim-order prima-facie evidence gateway through the same respondent/complainant link.

No direct physical-abuse-specific statutory predicate beyond the typed form and umbrella was identified in the Act-only code search. The generic statutory consumers are documented above; no consumer is inferred merely from a module import.

## Scope boundary

The open route is an external characterisation input; the model does not decide whether particular conduct is physical abuse. The nine enumerated mechanisms retain their exact existing gates. No other statute, regulation, prescribed form or case-law test is imported.

## Verification

Code changes: `DVAActOnly/DomesticViolenceForms.lean`, `DVAActOnly/DomesticViolenceUmbrella.lean`, `DVAActOnly/Section5And6ProtectionOrders.lean`. The first inventory attempt exposed a stale theorem that assumed every physical-abuse route was complainant-directed. The theorem has been narrowed to the nine enumerated mechanisms; the open residual route now depends on its own external characterisation. Exact-head full CI [52412128373](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52412128373) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at corrected code head `cadafc02d9bb01cc303dafb0dc8591bf861fb412`. Accepted.
