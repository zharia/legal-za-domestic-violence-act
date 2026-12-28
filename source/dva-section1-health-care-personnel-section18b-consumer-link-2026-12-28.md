# DVA section 1 "health care personnel" — section 18B(3) functionary consumer link — 28 December 2026

## Statutory consumer

The DVA section 1 definition of "health care personnel" is a route within the DVA's seven-route definition of "functionary". Section 18B(3) requires adequate disciplinary steps against a functionary or any other person who fails to comply with a directive.

## Act-only implementation

Added `DVASection18BFunctionaryConsumer.lean` and integrated it into `DomesticViolenceActCore.lean`.

`DVASection18BFunctionaryFailureLinked` composes the s 18B(3) conditional disciplinary-steps rule with the DVA's section 1 functionary definition when the actor is classified on the functionary route. The "other person" route remains independent and does not acquire functionary-only qualification conditions.

The health-care-personnel theorem explicitly follows the functionary route into `DVASection1HealthCarePersonnelQualifies`, preserving both cumulative DVA requirements:
- qualification under the referenced external definition; and
- membership of a category or class designated as a functionary under a DVA s 18B directive.

The referenced National Health Act definition and directive contents/designations remain opaque inputs. No external statutory test or directive content is imported.

## Regression coverage

- Positive: health-care-personnel functionary with both DVA conditions satisfied and same actor disciplined.
- Negative: mismatched functionary identity.
- Negative: missing s 18B directive designation.
- Positive: "other person" actor does not need functionary qualification.
- Negative: disciplinary steps attributed to a different person.

## Verification

Implementation commit: `be900e9ed593f8d30b9bc7428b2d911b20a8e148`.
The first health-care-personnel theorem was simplified in `caae26f57cf7f53706895ca6ca2ed989dfd2d4c9`. Core integration: `036a23716a77fffe0fde71052b9110b6ee230935`. Core integration CI exposed an untyped evidence binder in the health-care-personnel route theorem; the evidence type is now explicit in code commit `ab23ce623cb2e7d337cea65fc04bb59cd3ce9ac1`. Exact-head full CI [52391120854](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52391120854) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
