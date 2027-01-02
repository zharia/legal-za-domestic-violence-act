# Section 1 “sexual abuse” — definition parent and trailing non-limitation clause

**Issue:** U-268  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L518:sexual-abuse`  
**Trailing qualifier source unit:** `DVA:s1-def:L518:sexual-abuse-nonlimitation`  
**Implementation:** `DVAActOnly/SexualAbuseSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The unnumbered definition parent has four disjunctive effect routes:

1. conduct that abuses the complainant;
2. conduct that humiliates the complainant;
3. conduct that degrades the complainant; or
4. conduct that otherwise violates the complainant's sexual integrity.

The trailing unnumbered qualifier states that the conduct need not constitute a sexual offence under the referenced external Act. It is not an additional fifth effect route.

## Formalisation and evidence

Added a two-entry source-unit inventory, canonical source IDs, typed four-effect inventory, exact equality with the existing statutory effect text list, active-core projection and executable Main output. The non-limitation source unit is tied to the existing theorem proving that the DVA qualification is independent of whether the conduct constitutes an offence under the referenced external statute.

The external offence classification remains opaque and is not imported as a DVA threshold. Existing complainant identity and conduct-effect conditions remain unchanged.

## Acceptance

- [x] Parent and trailing non-limitation qualifier distinguished.
- [x] Four effect routes mapped as disjunctive alternatives.
- [x] External-offence non-limitation theorem linked to the qualifier.
- [x] Exact-image proof, active-core projection and executable inventory.
- [x] Exact-head full CI [53273726237](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273726237) passed at implementation head `171709cc3899c2b83317ec5af5e9095228c8273d`, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53273957156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273957156) passed. U-268 accepted.
