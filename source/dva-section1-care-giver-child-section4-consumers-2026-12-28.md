# DVA section 1 “care giver” and “child” — section 4 consumer composition — 28 December 2026

## Statutory anchors

- **s 1(1), “care giver”:** a person older than 18 who, in relation to a child, person with a disability or older person, takes responsibility for meeting the person's daily needs **or** is in substantial contact with that person. The two care-giving conditions are alternatives. The older-person qualification remains opaque under the DVA cross-reference.
- **s 1(1), “child”:** a person under 18 years.
- **s 1(1), “functionary”:** expressly includes a care giver.
- **s 2A(2):** uses the defined functionary for the reporting duty.
- **s 4(3)(a)–(b):** an application may be brought on behalf of the complainant by a functionary or another person with a material interest in the complainant's wellbeing; written consent is required except where the complainant is a child and the court considers the application to be in that child's best interests, or where the complainant is unable to provide the required consent in the court's opinion.
- **s 4(4):** any child, or any person on behalf of a child, may apply without the consent or assistance of a parent, guardian or any other person.

## Implementation

### Care giver → functionary → s 2A reporter

The existing section 1 functionary union uses `DVASection1CareGiverQualifies` on the care-giver route and requires the nested care giver's identity to equal the functionary identity. The section 2A reporting trigger requires that same functionary identity to equal the reporter identity.

Added `dva_s2a_care_giver_functionary_binds_same_reporter` and exported it through the Act-only core. It proves the same care giver evidence record qualifies and that the care giver identity equals the s 2A reporter identity.

### Care giver → section 4(3) functionary applicant

Added `DVAActOnly/Section4Applications.lean`. Its s 4(3) on-behalf application model has two routes: a DVA-defined functionary, or another person with a material interest in the complainant's wellbeing. The functionary route consumes `DVASection1FunctionaryDetailedQualifies` and binds the functionary identity to the applicant identity. A further theorem specialises this chain to the care-giver route and proves the nested care giver identity equals the same applicant identity.

The written-consent condition is represented with the two statutory exceptions. The child exception requires the child identity to equal the complainant identity, the DVA under-18 predicate and the court's best-interests opinion. The inability exception is a separate court-opinion input.

### Child → section 4(3)(b)(i) and section 4(4)

The s 4(3) child exception consumes the DVA child definition and same complainant identity. Section 4(4) is a separate application route with two alternatives: the child applies personally (applicant and child identities must match), or another person applies on behalf of the child. This route does not inherit the s 4(3) functionary/material-interest limitation or written-consent requirement; the model deliberately contains no parent/guardian/other-person consent or assistance precondition.

## Regressions

- s 4(3): positive functionary/care-giver applicant with written consent;
- s 4(3): positive child best-interests exception without written consent;
- s 4(3): positive inability-to-consent exception;
- s 4(3): positive other-person/material-interest route;
- s 4(3): negative no-consent/no-exception route;
- s 4(3): negative other-person route without material interest;
- s 4(3): negative child-best-interests evidence for a different complainant;
- s 4(4): positive child self-application and person-on-behalf routes;
- s 4(4): negative age 18 and mismatched self-applicant identity;
- s 2A: existing positive care-giver reporter and negative nested care-giver/functionary identity mismatch.

## Verification

Code commits: `93a144e4bc67464d343161c80f329c5e15faac90`, `26a95b6ecff0f45cd0ff966efc2167a80c1cf915`, `cf455b9484244d01a22d55d88d02018ebabf77ad`, `2344f9d8119ac624312563e3cd1c96eb1d900c5e`, `15029d41ad980ed87fc3064aea4381be20b3e03f`, `395ad3a717db25c06e4741340ce1a6c2643b63be`, `03eba80e84c15e86705e67d2e794b5335ddacf2d`, `0e4ce947798db8012212a5af6002e004b0d4537e`.

Exact-head full CI [52217169903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217169903) passed at code head `0e4ce947798db8012212a5af6002e004b0d4537e`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## A5 result

The care-giver definition's known DVA consumers are now composed through the functionary definition into ss 2A(2) and 4(3)(a), with identity continuity. The child definition's s 4(3)(b)(i) and s 4(4) routes are represented; the s 5(1A) Family Advocate/designated-social-worker routes and s 7(5)(c)/s 7(6) safeguards are also linked. The s 12 complainant bridge exercises the child-in-care complainant identity route. The s 18B(2) child-related topic coverage is gated by the DVA under-18 predicate. The parent/parental-responsibility domestic-relationship route is now joined to the same direct-complainant relationship record and common under-18 child through `DVAActOnly.ParentChildRelationshipComplainantLink.lean`; exact-head full CI [52651897426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52651897426) passed. The child A5 row remains partial pending complete source/version and all remaining operative consumer review.


## U-248 protected-person identity continuity — 2 January 2027

The care-giver and child consumer paths now use `DVASection1ProtectedPersonFacts` so the nested child/disability/older-person status evidence belongs to the same care recipient. The section 4 on-behalf and functionary routes retain their own actor/recipient joins. Source-unit mapping for care giver and child: `DVA:s1-def:L111:care-giver` and `DVA:s1-def:L115:child`; detailed tranche record: `source/stage1-section1-caregiver-child-clerk-close-relationship-semantic-tranche-2027-01-02.md`. Exact-head full CI [53250587463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250587463) passed the full Lean build and executable model inventory; full A5 per-use closure remains open.
