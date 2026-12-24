# Protected complainant qualification and reporting linkage — 25 December 2026

## Task 1 — evidence-bearing protected-person qualification

Added `VulnerableComplainantQualification` with an identity, protected-class constructor and typed evidence fields. Its predicate is class-specific:

- Child: an age in years satisfying the Act's under-eighteen definition.
- Person with disability: typed `DisabilityStatus` evidence whose moderate-to-severe limitation predicate is true. The existing impairment-domain enumeration is retained.
- Older person: an explicit `OlderPersonStatus` qualification under the Older Persons Act. No unsupported age threshold is introduced.

Regression coverage accepts each class and rejects age 18, a disability record without the required degree of limitation, and an unsuccessful imported older-person qualification.

## Task 2 — sections 2A and 2B consume the qualification

Added `Section2AProtectedComplainantLink` and `Section2BProtectedComplainantLink`. Each requires the existing report-to-definition link, a qualifying protected-person record, agreement between the report's protected-class label and the qualification, and exact equality between the complainant identity, qualification identity and section 1 classification target.

The regression suite includes positive s 2A and s 2B links, s 2A identity mismatch rejection and s 2B protected-class mismatch rejection.

## Verification and status

Implementation: `DomesticViolence/Reporting.lean`.
Regressions: `DomesticViolence/Verification.lean`.
Code head: `1c9f61f235b2405c5514d305edefffa885b99163`.

The preceding section 1-to-report definition increment passed exact-head workflow [51678117508](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678117508), including executable model inventory. The present code head has not yet received an exact-head CI result; acceptance is withheld.

## Limits and remaining work

The identity value is a model correlation key, not identity authentication. Disability and older-person qualification are represented as explicit evidence inputs; the model does not itself perform clinical or external statutory assessments. A1 source authority, A3 section 6A commencement and independent legal review remain open.


**CI correction record:** workflow [51678589072](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678589072) passed the Lean build but failed executable inventory because the new s 2B protected-complainant predicate preceded the s 2B report-definition predicate it consumes. Relocated that block after the s 2B report-definition declaration in commit `cb4c79ef1918a09642326dcbf2b3a19309a16f52`. Exact-head CI for the corrected source is pending; do not treat the earlier build as acceptance.


**Second CI correction record:** corrected-head workflow [51678734363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678734363) built the project but executable inventory found an orphaned section 2B documentation comment left at the old insertion point after relocating the declaration. Removed that orphan in commit `36b7edf12e7955b3ba4d1ea71804c22e04ddb21e`. The actual s 2B protected-person predicate is now after its s 2B report-definition dependency. Exact-head CI for this cleanup is pending; acceptance remains withheld.
