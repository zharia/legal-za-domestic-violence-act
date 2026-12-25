# Section 5A(1) subpoena → section 5A(3) offence identity continuity

**Date:** 25 December 2026  
**Checklist:** A5 — operative-event and person continuity  
**Anchors:** DVA s 5A(1) and s 5A(3), inserted by Act 14 of 2021 s 7; commencement 14 April 2023 under Proclamation R.117/2023.  
**Source crosswalk:** `source/section-5a-exact-gazette-collation.md`; court-definition link: `source/section-1-court-definition-section-5a-witness-powers-link-2026-12-24.md`.

## Gap

After the warning-specific U-100 link, the subpoena route still had only a Boolean `personSubpoenaedUnderSubsection1` in the offence record. The s 5A(1) subpoena facts did not identify the same subpoenaed person or particular subpoena event in the s 5A(3) offence record.

## Implementation

`Section5ASubpoenaFacts` now carries optional `subpoenaedPersonIdentity` and `subpoenaEventIdentity`. `Section5AWitnessDutyFacts` carries the offence subject and subpoena-event tokens. `Section5ASubpoenaOffenceIdentityLinked` composes the existing prescribed-manner/essentiality/court-qualified subpoena route with the complete s 5A(3) offence predicate and requires:

- an actually issued s 5A(1) subpoena;
- the offence record to rely on the subpoenaed-person branch, not the separate warning branch;
- the subpoenaed-person identity to equal the offence-subject identity; and
- the subpoena-event token to be present and equal across the subpoena and offence records.

This is event/person continuity, not proof of service, valid receipt, actual attendance duty, culpability or the alleged failure.

## Regressions

Positive same-person/same-subpoena case; wrong subpoenaed-person identity; wrong offence subject; subpoena-event mismatch; missing event token; and warning-branch substitution. The s 5A(2)(b) warning route remains separate and is already linked under U-100.

## CI status

Code head `8609c8a0600ca95616e1af0a1f5f33859af78e60`; exact-head full CI [run 51819827563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51819827563) was queued when this note was prepared. Do not mark accepted until the executable model inventory passes.


## Accepted implementation

Exact-head full CI passed for code head `8609c8a0600ca95616e1af0a1f5f33859af78e60` in [run 51819827563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51819827563), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. U-101 is resolved for the subpoena-to-offence identity link. This does not prove service, receipt, culpability or an actual offence.
