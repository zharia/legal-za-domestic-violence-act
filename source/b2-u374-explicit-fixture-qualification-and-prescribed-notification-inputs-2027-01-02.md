# U-374 — explicit qualification and prescribed-notification fixture inputs

**Date:** 2 January 2027  
**Workstream:** Batch 16E — semantic-vacuity / unused-fact assurance  
**Status:** ACCEPTED — exact-head full CI [53351215445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53351215445) passed at `e00bd3421c31b42faa57703fba4bd851f42180b2`  
**Scope:** DVA-only Lean fixtures and active predicates; no statutory text changed.

## Finding A — implicit professional-qualification assumptions

`DVAActOnly/Section2AFunctionaryReporting.lean` previously exposed `functionaryMedical` with a default qualification proposition of `True`, and `functionarySocialWorker` hard-coded the referenced-definition qualification as `True`. These are fixture constructors, not statutory rules, but their signatures allowed callers to omit an external qualification assumption and silently obtain a positive evidence object.

### Correction

- `functionaryMedical` now requires an explicit qualification proposition.
- `functionarySocialWorker` now requires an explicit qualification proposition.
- Added `functionaryBase`, which creates a route-specific evidence record with every optional qualification slot absent. Social-worker, care-giver and designated-person constructors now populate only their own evidence slot rather than constructing and discarding medical-practitioner evidence.
- Existing positive fixtures explicitly pass `True`; negative fixtures explicitly pass `False`.
- Added negative examples proving that an unqualified medical practitioner and an unqualified social worker do not satisfy `DVASection1FunctionaryDetailedQualifies`.

External professional registration/qualification criteria remain opaque evidence inputs. No external statute is imported or interpreted.

## Finding B — s 5(7)(b) prescribed-notification default

`DVASection5ClerkPostRespondentServiceFacts.notificationInPrescribedFormAndManner` previously defaulted to `True` when omitted. The s 5(7)(b) current-Act source requires the notification to be in the prescribed form and manner; s 5(7)(c) separately requires prescribed manner for service of the certified interim order and original warrant.

### Correction

- Removed the implicit `True` default; record construction must now state the prescribed-notification fact explicitly.
- Updated the sole active lifecycle fixture to state its positive value explicitly.
- The full `DVASection5PostRespondentServicePrescribedLinked` predicate continues to require the prescribed form evidence, prescribed manner evidence and complainant-service manner evidence when the respondent-service/return trigger occurs.
- Existing `dva_s5_7_b_post_service_rejects_unprescribed_notification` regression continues to reject the negative case. The prescribed-use source mapping is recorded in `source/dva-section1-prescribed-s5-consumer-closure-2026-12-31.md` and the service-lifecycle correction record `source/b2-batch16c-prescribed-service-lifecycle-corrections-2027-01-01.md`.

## Verification boundary

This is a bounded 16E correction, not completion of the global semantic-vacuity audit. The global audit still needs to review all 201 reachable modules for unused structure fields, implicit fixture assumptions, vacuous implications, disconnected metadata, duplicate/shadow declarations and source-to-predicate/test reverse use. It must also establish a unique consumer-edge denominator for U-157.

**Verification history:** CI [53350738248](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53350738248) first failed on the newly required s 5(7)(b) fixture field and simplification of the new neutral functionary constructor. CI [53350993241](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53350993241) then isolated the missing `functionaryBase` unfolding in the dependent `Reporting.lean` regressions. Those call sites were corrected in `e00bd3421c31b42faa57703fba4bd851f42180b2`; exact-head full CI [53351215445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53351215445) passed the 408-target Lean build and executable model inventory. No Batch 16E package-level completion is claimed by this bounded increment.
