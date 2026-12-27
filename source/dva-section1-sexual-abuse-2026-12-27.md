# DVA section 1 sexual abuse — 27 December 2026

## Statutory definition

The DVA defines sexual abuse as any conduct that abuses, humiliates, degrades or otherwise violates the complainant's sexual integrity. The definition expressly applies irrespective of whether the conduct constitutes a sexual offence as contemplated in the externally referenced Criminal Law (Sexual Offences and Related Matters) Amendment Act, 2007.

## Act-only formalisation

DVAActOnly/SexualAbuse.lean represents the four statutory effect routes as independent propositions: abuse, humiliation, degradation, or another violation of sexual integrity. The definition is linked to the section 1 domestic-violence form inventory's sexual-abuse constructor.

The external sexual-offence classification is retained as an opaque fact field solely to demonstrate the DVA's express independence clause. It is not used in DVASection1SexualAbuseQualifies. No definition, offence element, threshold or other provision from the external Act is imported.

## Regressions

Positive cases cover each of the four DVA effect routes, including one where the external offence classification is false and one where it is true. Negative cases reject conduct with none of the four DVA effects, even where the external classification is true. A theorem proves that changing the external classification from true to false does not alter qualification.

## Verification

The module and core import are committed. Exact-head CI for the sexual-abuse module, core and executable inventory is pending. No acceptance is claimed until full Lean build and executable inventory pass.

## Exact-head verification accepted

Exact-head full CI [52165245832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52165245832) passed at code head `9c53b7edbec06c5fbd31f8d7be0c8535325769ca`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## Verification accepted

Exact-head full CI [52165034871](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52165034871) passed at code head `e29144daf1312693fd3c3c0854fe22560f8d901c`, including the SexualAbuse module, Act-only core import and executable inventory.
