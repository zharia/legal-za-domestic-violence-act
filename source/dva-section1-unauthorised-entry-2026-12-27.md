# DVA section 1 unauthorised entry — Act-only formalisation — 27 December 2026

## Scope and source

This increment formalises paragraph (i) of the DVA definition of "domestic violence", as substituted by Act 14 of 2021, section 2. The exact source is collated in `source/section-1-domestic-relationship-domestic-violence-exact-collation.md`, Act 14/2021 s 2, GG 45824, printed pp. 6–8.

## Two statutory alternatives

(i)(i) Entry into the complainant's permanent OR temporary residence, without the complainant's consent, where the parties do not share the same residence.

(i)(ii) Entry into the complainant's workplace OR place of study, without the complainant's consent, where the parties do not share the same workplace OR place of study.

The premises type determines the applicable non-sharing condition. The definition does not require that the respondent remain at the premises, damage property, or cause a separate harm outcome. The concluding harm/reasonable-belief clause in the domestic-violence definition is textually attached to residual paragraph (j), not paragraph (i), and is not imposed here.

## Formalisation

Added `DVAActOnly/UnauthorisedEntry.lean`. Four premises classes are represented: permanent residence, temporary residence, workplace and place of study. Qualification requires entry, absence of complainant consent, and the correct non-sharing condition for that premises class.

Actor attribution uses the reusable DVA respondent-attribution type: direct respondent or a third-party actor used by the respondent. The third-party-actor qualification remains an opaque DVA-internal predicate pending its dedicated definition formalisation. No external statute is imported.

## Regressions

Positive/negative fixtures cover all four premises classes, absence/presence of consent, the premises-specific non-sharing condition, entry occurrence, and direct/third-party actor attribution.

## Verification

The module is integrated into `DomesticViolenceActCore`; the executable reports four premises classes. Exact-head full CI is pending.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports four premises classes. Exact-head full CI [52173302218](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52173302218) passed at code head `9525024b37c868185ad802f9889dbae55e7f2d76`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
