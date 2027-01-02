# Section 1 functionary — complete seven-route s 18B(3) consumer coverage

**Issue:** U-297  
**Date:** 2 January 2027

## Gap and correction

The s 18B(3) consumer predicate already consumed `DVASection1FunctionaryDetailedQualifies`, and its consumer-specific regression suite covered the health-care-personnel and educator routes. The other five DVA functionary routes were qualified in the base functionary module but did not have a direct positive end-to-end regression through the s 18B(3) failure/disciplinary-step consumer.

U-297 adds positive s 18B(3) consumer fixtures for the remaining routes: medical practitioner; social worker; public-health-establishment official (employment AND Director-General: Health directive designation); care giver (same-person care giver and child care-recipient qualification); and an additional person designated under s 2A(1) (ministerial designation, class-membership route and Gazette publication).

Together with the existing health-care-personnel and educator fixtures, all seven DVA functionary routes now have a positive end-to-end s 18B(3) consumer regression. The generic actor-identity rejection and the separate “any other person” branch remain unchanged.

## Boundary

External professional/occupational qualifications, the s 18B directive's designation content and Gazette facts remain opaque inputs. No external enactment is imported and no additional functionary class is inferred. The section 18B(3) adequate-disciplinary-steps condition remains bound to the same actor.

## Verification

U-297 remains unaccepted until exact-head full CI passes the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, full Lean build and executable model inventory.

## Exact-head acceptance

U-297 is accepted. Exact-head full CI [53296897363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296897363) passed all gates, including the full Lean build and executable model inventory, at implementation head `458cedbed7a227d9e5ffea02b81961c254e94049`.
