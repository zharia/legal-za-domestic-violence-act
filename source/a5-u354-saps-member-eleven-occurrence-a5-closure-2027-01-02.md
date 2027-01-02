# U-354 — member of the South African Police Service eleven-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1) definition “member of the South African Police Service”; ss 2, 2A, 3A, 4A, 8, 9, 18 and 18B.

## 1. Exact occurrence inventory

The A5 secondary literal index records **11** occurrences:

| Locator | Statutory context | Disposition |
|---:|---|---|
| 453 | s 1 definition | Membership is as defined in s 1 of the South African Police Service Act, 1995. That external membership test remains opaque. |
| 612 | s 2 duty to assist and inform | Scene-assistance and rights-notice actor. |
| 649 | s 2A(1)(b) | Member of SAPS is one recipient class for the functionary-reporting provisions. |
| 731 | s 3A(1) | Member receives qualifying physical-violence report and may exercise the private-residence evidence-entry power subject to the statutory suspicion and procedure conditions. |
| 856 | s 4A(7) | Station commander may direct a member under their command to perform safety-monitoring actions for the specified period and conditions. |
| 1655 | s 8(5) | Same member assesses complainant/related-person harm after warrant handover. |
| 1668 | s 8(6) | Same member informs the complainant of the simultaneous-charge right and how to lay a charge. |
| 1676 | s 9(1) | Court orders a member to seize a weapon in the respondent's possession/control. |
| 1967 | s 18(4)(a) | Failure by a member to comply with DVA obligations or national instructions constitutes misconduct. |
| 2045 | s 18B(2)(d) | Member is one of two alternative scene-assistance actors; peace officer remains a distinct alternative. |
| 2051 | s 18B(2)(e) | Directive/public-education topic includes institutions where complaints may be lodged against a member. |

No other literal hit is recorded in the A5 index. Phrase variants such as “member of the Service” are recorded as related consumer contexts, not silently added to the 11-hit literal denominator.

## 2. Definition and external boundary

Canonical s 1 source parent: `DVA:s1-def:L445:member-of-the-south-african-police-service`, mapped by `DVAActOnly/InstitutionalDefinitionSourceUnits.lean` under U-289/U-333.

The DVA imports the membership referent from s 1 of the South African Police Service Act. That external membership test is an opaque input. No external membership-law content is imported, and no DVA-only model pretends to determine SAPS employment or appointment from first principles.

## 3. Consumer and role distinctions

The 11 literal occurrences are linked to the following DVA-only consumer families:

- s 2 assistance/rights notice;
- s 2A recipient route;
- s 3A report receipt, reasonable suspicion and private-residence entry procedure;
- s 4A(7) station-commander direction, same-member identity and monitoring conditions;
- s 8 warrant handover, s 8(5) harm assessment and s 8(6) charge-rights explanation, preserving the same member identity;
- s 9 weapon seizure;
- s 18 national-instruction compliance and misconduct;
- s 18B(2)(d) scene assistance; and
- s 18B(2)(e) complaint-institution/public-education topic.

The related s 3(3) “member of the Service” route and s 2B recipient variants are separately classified consumer contexts, not additional exact-string hits. A peace officer who is not a SAPS member is not reclassified as one; s 3(3) requires a distinct assisting SAPS member. Functionary, SAPS member and peace officer classes are not collapsed, even where a person may satisfy more than one class.

## 4. Proof and verification evidence

- U-289 maps the s 1 membership-definition parent to a DVA-only source unit; implementation CI [53283156031](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283156031) and documentation-synchronised CI [53283422903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283422903) passed.
- U-333 preserves the opaque external membership qualification and positive/negative qualification tests; full CI [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250) passed.
- `source/a5-act-only-definition-consumer-audit-2026-12-28.md` records the DVA-only consumer set and the external-membership boundary.
- `source/stage1-section1-institutional-professional-definition-source-units-2027-01-02.md` records the canonical source-unit mapping.
- Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed, including full Lean build and executable model inventory.

## 5. A5 acceptance

- [x] All 11 literal occurrences located and assigned.
- [x] s 1 source parent and external membership boundary mapped.
- [x] s 2, s 2A, s 3A, s 4A, s 8, s 9, s 18 and s 18B consumer families mapped.
- [x] Same-member identity preserved through s 4A and s 8 lifecycle consumers.
- [x] SAPS member, peace officer and functionary remain distinct role predicates.
- [x] Phrase variants are separately identified, not added to the exact-string denominator.
- [x] Positive/negative regressions and exact-head full CI evidence recorded.

**Accounting:** U-354 closes the bounded A5 “member of the South African Police Service” term. The accepted-term count advances from **37/52 to 38/52**, and the remaining queue decreases from **15/52 to 14/52**. The external SAPS Act membership test remains opaque.
