# Section 5A(2)(b) warning → section 5A(3) offence identity continuity

**Date:** 25 December 2026  
**Checklist:** A5 — operative-event and person continuity  
**Anchors:** DVA s 5A(2)(b) and s 5A(3), inserted by Act 14 of 2021 s 7; commencement 14 April 2023 under Proclamation R.117/2023.  
**Source crosswalk:** `source/section-5a-exact-gazette-collation.md`; court-definition link: `source/section-1-court-definition-section-5a-witness-powers-link-2026-12-24.md`.

## Gap

The offence model represented the s 5A(3) trigger as a subpoena-or-warning Boolean disjunction and the four enumerated failure alternatives. The s 5A(2)(b) warning model separately represented attendance, non-subpoena status and a court warning, but the particular warned person and warning event were not joined to the person/event in the s 5A(3) offence record.

## Implementation

`Section5AWitnessWarningFacts` now carries optional `warnedPersonIdentity` and `warningEventIdentity`. `Section5AWitnessDutyFacts` carries optional `offenceSubjectIdentity` and `warningEventIdentity`. `Section5AWarningOffenceIdentityLinked` composes the existing qualified-court warning predicate and the complete s 5A(3) offence predicate, and requires:

- an actual s 5A(2)(b) warning to a person present in DVA proceedings who was not subpoenaed;
- the offence record to rely on the warned-person branch, not the separate subpoena branch;
- the warned-person identity and offence-subject identity to match; and
- the warning-event identity to be present and match across the warning and offence records.

This is a correlation/provenance link, not proof that a real warning was validly given or that a failure occurred.

## Regressions

Positive same-person/same-warning case; wrong warned-person identity; wrong offence-subject identity; warning-event mismatch; missing warning-event identity; and an offence record that improperly substitutes the subpoena branch for this warning-specific route. Existing subpoena-only offence semantics remain unchanged.

## CI status

Code head `1d69f51e3d9c295ba725cd54c264af2b9fbdcf48`; exact-head full CI [run 51819298604](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51819298604) was running when this note was written. Do not mark accepted until the executable model inventory passes.


## Accepted implementation

Exact-head full CI passed for code head `1d69f51e3d9c295ba725cd54c264af2b9fbdcf48` in [run 51819298604](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51819298604), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. U-100 is resolved for the bounded warning-to-offence identity link. The separate subpoena route remains unchanged; model identifiers do not authenticate real warnings or establish that an offence occurred.
