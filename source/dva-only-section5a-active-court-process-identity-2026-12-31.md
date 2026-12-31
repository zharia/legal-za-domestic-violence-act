# Active DVA-only s 5A court, process, person and material identity — U-130

**Date:** 31 December 2026  
**Scope:** active `DVAActOnly` core, ss 5A(1)–(3) and s 17(2).  
**Status:** implemented; exact-head full CI pending.

## Defect in the active core

The active `DVAActOnly/Section5AWitness.lean` was materially weaker than the earlier identity notes suggested:

1. `DVASection5AWitnessWarningPermitted` was expressed as an implication. When no warning was given, it was vacuously true and could therefore supply the process limb of an s 5A(3) offence.
2. The active subpoena and warning facts did not require a DVA-defined court or bind the issuing/warning court to the proceeding.
3. The active s 5A(3) offence facts did not bind the offence subject to the subpoenaed/warned person, the failure to the same proceeding, or the failure to the same subpoena/warning event.
4. The material-production failure was a Boolean with no identity link to the book, document or object specified by the subpoena.
5. The active warning route could satisfy the material-production failure limb despite there being no subpoena for that material.

The earlier U-100/U-101/U-102 identity notes and their successful CI runs concern the legacy `DomesticViolence` model, not the active `DVAActOnly` module imported by `DomesticViolenceActCore`. They remain historical implementation records; they do not close the active-core defect.

## Active-core correction

The active `DVAActOnly/Section5AWitness.lean` now:

- requires a qualified DVA section 1 court and same court identity for both subpoena and warning routes;
- makes an actual court warning a conjunctive requirement, alongside DVA proceedings, attendance and the statutory “not subpoenaed as a witness” condition;
- binds the offence subject, failure proceeding and failure-process identity to the same person/proceeding/subpoena or warning;
- requires the warning branch to have no subpoena identity and prohibits the warning branch from establishing failure to produce specified subpoenaed material;
- requires a production-failure event to identify the same material as the subpoena; and
- preserves all four enumerated failure routes and the s 17(2) penalty interface.

## Regression coverage

Positive subpoena and warning offence fixtures; no-warning/no-subpoena boundary; wrong offence subject; wrong warning event; wrong subpoena event; wrong subpoena court; wrong warning court; wrong specified-material identity; missing specified-material identity on a production failure; and rejection of a production failure on the warning-only route.

This is formal model continuity, not proof of valid service, receipt, actual attendance duty, culpability or commission of a criminal offence.

## Verification

The implementation is recorded at code commit `99810ca9e8e42d485a6b893e633b6d59d8be0e10`, with a further regression increment at `70a846ff8e83587220ad0f23b9d33162b232630b`. Exact-head full CI for the complete active-core correction, including the executable model inventory, is pending. U-130 remains open until that run passes.
