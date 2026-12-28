# DVA section 1 “care giver” — functionary and section 2A reporting consumer — 28 December 2026

## Enacted definition

DVA s 1(1) defines a care giver as any person older than 18 years who, in relation to a child, a person with a disability or an older person, takes responsibility for meeting that person's daily needs, **or** is in substantial contact with that person.

The disjunction is material: responsibility for daily needs and substantial contact are alternatives, not cumulative requirements. The recipient must be one of the three DVA-recognised classes. The older-person qualification remains opaque under the DVA's cross-reference; no Older Persons Act content is imported.

## Exact DVA consumer

The section 1 “functionary” definition expressly includes a care giver. Section 2A(2) then imposes the functionary reporting trigger/duty. The Act-only model already represented the care giver route inside the detailed functionary union; this increment closes the full identity chain from the care giver evidence through functionary status to the section 2A reporter.

## Implementation

Added `dva_s2a_care_giver_functionary_binds_same_reporter` to `DVAActOnly/Section2AFunctionaryReporting.lean` and exported it from `DomesticViolenceActCore.lean` as `act_only_core_s1_care_giver_to_s2a_functionary_reporter`.

The theorem requires:
1. the section 2A reporting trigger;
2. the functionary route to be the DVA's care-giver route;
3. the functionary evidence to carry a care-giver record;
4. that record to satisfy `DVASection1CareGiverQualifies`; and
5. the care giver's person identity to equal the same reporter identity required by section 2A.

The underlying `DVASection1CareGiverQualifies` predicate retains the strict age condition (older than 18), DVA recipient qualification, same care-recipient identity, and the two alternative care-giving routes.

Existing section 2A examples provide positive care-giver reporting and reject a mismatch between the functionary identity and nested care-giver identity. No extra relationship, consent, or care-duty condition has been introduced.

## Verification

Code commits: `93a144e4bc67464d343161c80f329c5e15faac90`, `26a95b6ecff0f45cd0ff966efc2167a80c1cf915`.

Exact-head full CI [52216535824](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52216535824) passed at code head `26a95b6ecff0f45cd0ff966efc2167a80c1cf915`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## A5 result

The “care giver” definition's current DVA consumer is closed through the section 1 functionary route and the downstream section 2A reporter identity. This closes only this definition's identified DVA consumer path; A5 remains partial for the remaining section 1 definitions.
