# U-353 — residence 29-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1 residence definition; ss 3A, 4A, 7 and 13.

## 1. Exact occurrence inventory

The A5 secondary literal index records **29** occurrences in five statutory contexts:

| Context | Exact source locators | Count | Disposition |
|---|---|---:|---|
| s 1 definitions | 212, 246, 247, 263, 399, 514, 515 | 7 | The canonical residence definition and its private/shared/place-of-residence cross-definition uses. |
| s 3A — entering a private residence to obtain evidence | 729, 737, 738, 743, 744, 746, 748 | 9 | Private-residence entry conditions, place/property identity and warrant/evidence context. Some lines contain more than one literal hit; the A5 index count of nine is controlling. |
| s 4A — domestic violence safety monitoring notice | 816, 848, 863, 868, 873 | 5 | Residence evidence and same-place identity for the safety-monitoring notice. |
| s 7 — court's powers in respect of protection order | 1486, 1490, 1492, 1496, 1497, 1498 | 6 | Residence-based prohibitions and occupation/use conditions, all bound to the same residence identity. |
| s 13 — service of documents | 1834, 1837 | 2 | Residence/service-location and shared-residence service conditions. |
| **Total** |  | **29** | **All 29 literal hits classified.** |

## 2. Definition and source mapping

Canonical s 1 source parent: `DVA:s1-def:L208:residence`. The DVA definition includes private residence and other places of residence used by a natural person. The active predicate `DVASection1ResidenceQualifies` requires the place to be used as a place of residence by a natural person; it does not equate “residence” with every property or every address.

The s 1 domestic-relationship/shared-residence use remains separately typed. U-083's close-relationship interpretation hold is not resolved by this closure.

## 3. Section-specific consumers

- **s 1 cross-definition uses:** `DVAActOnly/Section1DomesticRelationshipResidenceLink.lean` binds complainant, respondent/other party and residence identity; the natural-person-use theorem is in `DVAActOnly/RemainingSection1SourceUnits.lean`.
- **s 3A private-residence entry:** `DVAActOnly/Section3APrivateResidenceEntry.lean` requires qualifying residence evidence, private-residence status, incident/complainant identity, and the statutory entry/warrant conditions.
- **s 4A safety-monitoring notice:** `DVAActOnly/Section4AResidenceDefinitionLink.lean` and `Section4A7MonitoringDirections.lean` bind the residence evidence to the same respondent, complainant and property identity.
- **s 7 court powers:** `DVAActOnly/Section7ResidenceDefinitionLink.lean` binds the court prohibition/occupation conditions to the qualifying residence identity.
- **s 13 service:** `DVAActOnly/Section13ResidenceDefinitionLink.lean` and `Section13SharedResidenceEndToEnd.lean` bind service location and shared-residence service to the same residence facts and identity.

The five contexts remain distinct. A private-residence entry power is not collapsed into a safety-monitoring notice; court prohibition/occupation is not collapsed into document service; and shared residence is not treated as synonymous with every residence.

## 4. Proof and verification evidence

- U-290/U-329 map the s 1 residence source parent and the natural-person-use condition.
- U-329's semantic tranche preserves the private/shared residence distinction and inclusive examples without importing external property law.
- The section-specific modules above contain positive and negative regressions for non-residential property, wrong-person/wrong-property identity, absent private-residence evidence, missing warrant/entry conditions, wrong monitoring-notice residence, and service at an unrelated location.
- Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed, including full Lean build and executable model inventory.

## 5. A5 acceptance

- [x] All 29 literal hits assigned across s 1, s 3A, s 4A, s 7 and s 13.
- [x] s 1 natural-person-use condition preserved.
- [x] Private residence, shared residence and general residence kept distinct.
- [x] All section-specific property/place identities preserved.
- [x] U-083 close-relationship interpretation hold explicitly left open.
- [x] Positive/negative regressions and exact-head full CI evidence recorded.

**Accounting:** U-353 closes the bounded A5 “residence” term. The accepted-term count advances from **36/52 to 37/52**, and the remaining queue decreases from **16/52 to 15/52**. U-083 remains an independent interpretation hold; this closure does not resolve it.
