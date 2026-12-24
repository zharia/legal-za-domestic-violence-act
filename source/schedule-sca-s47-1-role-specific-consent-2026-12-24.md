# Superior Courts Act s 47(1) — role-specific subpoena consent and DVA exception

**DVA source unit:** `DVA:schedule:SCA:s47(1):L2209`  
**Parent unit:** `DVA:schedule:group:SCA:L2209`  
**Amending instrument:** Domestic Violence Amendment Act 14 of 2021, s 27 and Schedule, Government Gazette 45824, 28 January 2022, printed folio 66.  
**Effective date:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419.  
**Scope:** only the SCA s 47(1) interface created by the DVA Schedule.

## Enacted replacement and operative structure

Act 14 of 2021 substitutes SCA s 47(1). The replacement begins:

> “Except for an application made in terms of the Domestic Violence Act, 1998 …”

It then provides that no civil proceedings by way of summons or notice of motion may be instituted against a judge of a Superior Court, and separately provides that no subpoena in respect of civil proceedings may be served on such a judge except with the specified consent.

The opening DVA exception qualifies the summons/notice-of-motion prohibition. It does **not** qualify or waive the separate subpoena-consent requirement. The two clauses are therefore represented independently.

## Subpoena consent authority

The final consent phrase identifies a role-dependent authority:

| Judge on whom subpoena is served | Required consent authority |
|---|---|
| Ordinary judge of a Superior Court | Head of that court |
| Head of a court | Chief Justice |
| Chief Justice | President of the Supreme Court of Appeal |

The model represents these as three explicit judge-capacity and consent-authority constructors. A generic Boolean saying that “head-of-court or Chief Justice consent” was obtained was insufficient: it could not distinguish which authority the enacted text requires for the particular judge.

## Lean refinement

`DomesticViolence/Schedule.lean` now defines:

- `ScheduleSuperiorCourtsActJudgeCapacity`;
- `ScheduleSuperiorCourtsActConsentAuthority`;
- `ScheduleSuperiorCourtsActRequiredConsentAuthority`;
- `ScheduleSuperiorCourtsActSection47Facts`; and
- `ScheduleSuperiorCourtsActSection47Compliant`.

The previous name `ScheduleSuperiorCourtsActProceedingPermitted` was misleading. The predicate expresses compliance with the s 47(1) restrictions; it does not establish that a proceeding is otherwise authorised by law. The replacement name and documentation preserve that distinction.

The model requires:
1. a summons/notice-of-motion proceeding against a judge to fall within the DVA-application exception; and
2. a subpoena served on a judge to carry the consent authority required for that judge's statutory capacity.

A DVA application does not excuse a subpoena from the second requirement.

## Regression coverage

`DomesticViolence/Verification.lean` now covers:

- each of the three role-to-consent-authority mappings;
- a positive compliant subpoena case for each role;
- rejection of a non-DVA summons/notice-of-motion proceeding against a judge;
- rejection of a subpoena with an authority other than the role-specific authority; and
- rejection of a subpoena without the required authority even where the proceeding is a DVA application.

## Verification and limits

This is a source-bounded formalisation of the DVA Schedule amendment to SCA s 47(1), not a formalisation of the Superior Courts Act generally. It does not decide whether a proceeding is otherwise competent, whether a person has standing, or whether any other procedural or substantive requirement is met. Those matters are outside this DVA Schedule interface.

Source anchor: Act 14 of 2021, s 27 and Schedule, GG 45824, printed folio 66; B1 candidate unit `DVA:schedule:SCA:s47(1):L2209`. Commencement anchor: Proclamation R.117 of 2023, GG 48419, 14 April 2023.

The model and regressions are committed directly to `main`. Exact-head CI status is recorded in the active execution handoff and completion ledger after the workflow completes. Independent South African legal review remains outstanding.
