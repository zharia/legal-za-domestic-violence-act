# Section 2B(2) — positive internal identity for a report actually made

**Date:** 1 January 2027  
**Source:** DVA s 2B(1)–(4), inserted by Act 14 of 2021 s 4.  
**Primary collation:** `source/sections-2a-2b-exact-gazette-collation.md`.

## Finding

`DVASection2BReportProcedureFacts` carried a report correlation identity and the section 2B procedure predicate constrained prescribed form, prescribed manner and reasons only when `reportMade` was true. The report identity was joined to the section 2B failure, recipient and protection records, but the procedure predicate itself did not reject the zero/unset sentinel on an actually made report.

## Correction

`DVASection2BReportProcedureCompliant` now requires `0 < reportIdentity` when `reportMade` is true. The requirement is conditional: a record representing no report does not acquire an artificial positive identity obligation. Added a positive extraction theorem, a zero-identity rejection theorem, and an active-core projection. The existing form, manner and reasons theorem retains its prior result shape.

## Source and legal boundary

Section 2B(2) requires the report to be made in the prescribed form, state the reasons and be submitted in the prescribed manner. The internal positive token is a model correlation device used to join records; it is not a statutory numeric identifier, proof of authentication, uniqueness rule or new reporting duty. Section 2B(4)'s offence remains tied to failure to comply with subsection (1); no separate offence is created for subsection (2).

## Verification

Code commits: `626a69bc615b0fb17acf433c7f08159a2e691327` (predicate and regression theorems) and `d6235dad1373cccc9321e4b3f3c0382f3289b519` (active-core projection). Exact-head CI is pending; do not close U-197 until the DVA-only import boundary, proof-hole scan, pinned toolchain, full Lean build and executable model inventory pass.
