# Section 17(2) — witness offence commencement overlay

**Date:** 25 December 2026  
**Code commits:** `e582275c6aa72e4bfa1a92f73703ed40196c2f4d`, `549d91585117889d14f16ed651a5f8b0c32d6d9a`

## Formalisation increment

The underlying section 5A(3) witness offence already requires both (1) a person subpoenaed under section 5A(1) or warned under section 5A(2), and (2) at least one enumerated failure to attend/remain or produce specified subpoenaed material. Section 17(2) supplies the corresponding penalty route.

The section 17 wrapper previously aliased the section 5A offence without carrying the commencement date of the replacement section 17. Added `Section17VersionedWitnessOffenceFacts` and `Section17VersionedWitnessOffenceCommitted`. The new predicate requires the full section 5A(3) offence and that conduct is on or after 14 April 2023, the commencement of the Act 14 of 2021 replacement section 17.

Positive and negative regressions exercise the commencement boundary on 14 and 13 April 2023 respectively.

## Legal boundary

The wrapper does not alter the underlying section 5A(3) offence or its enumerated failures. It prevents the section 17(2) penalty regime from being applied before its commencement. It does not determine retrospective-application questions in a particular prosecution, admissibility, credibility or criminal proof.

## Verification

Exact-head CI is pending for code head `549d91585117889d14f16ed651a5f8b0c32d6d9a`.


## Consolidation

This standalone note records the initial s 17(2) wrapper tranche. The final shared commencement implementation for s 17(2), (3) and (4), including the declaration-order and date-definition placement corrections, is documented in `source/section-17-2-to-4-commencement-overlays-2026-12-25.md`. The combined note supersedes the pending verification statement above.
