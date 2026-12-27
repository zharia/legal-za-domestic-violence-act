# DVA-internal offence composition for section 17(2) and (4) — 27 December 2026

## Scope

This increment uses only DVA ss 2B, 5A and 17 and their own text. No external enactment, regulation, form, case, directive or administrative instrument is imported.

## Section 17(2) → section 5A(3)

DVAActOnly/Section5AWitness.lean defines DVASection5AWitnessOffenceFacts and DVASection5AWitnessOffence. The offence is a conjunction of:

1. a person being subpoenaed under s 5A(1) or warned by the court under s 5A(2); and
2. at least one of the four enumerated s 5A(3) failures: failure to attend/remain at proceedings; failure to appear at adjourned proceedings; failure to remain at adjourned proceedings; failure to produce specified subpoenaed material.

The module proves the subpoena/warning gateway and enumerated-failure requirement, and rejects an offence where neither process route exists or none of the four failures occurs. DVAActOnly/Offences.lean now defines the s 17(2) offence as the exact s 5A offence predicate, retaining the six-month/fine/both penalty from s 17(2).

## Section 17(4) → section 2B(4)

DVAActOnly/Reporting.lean defines the s 2B(1) reporting trigger and s 2B(4) failure offence. The offence requires:

- the residual adult route (s 2A functionary circumstances do not apply);
- an adult reporter, represented as age 18 or older under the DVA's own child definition;
- a protected person in one of the DVA's three classes: child, person with a disability or older person;
- at least one of the three express epistemic bases: knows, believes or reasonably suspects that the person is or has been subjected to domestic violence; and
- failure to comply with the s 2B(1) reporting duty, represented by failure to report to a permitted recipient and/or failure to report as soon as possible.

The model intentionally does not import external definitions of social worker, SAPS member or older person. Those are retained only as DVA-defined qualification inputs. The prescribed form, prescribed manner and reasons requirements in s 2B(2) are not added to the s 2B(4) offence, because the offence clause refers to failure to comply with subsection (1).

DVAActOnly/Offences.lean now defines the s 17(4) offence as the exact s 2B(4) failure predicate, retaining the three-year/fine/both penalty in s 17(4).

## Core and executable inventory

DomesticViolenceActCore now asserts the four s 5A failure-route count and three s 2B protected-person classes. Main.lean exposes both inventories alongside the section 17 paragraph, version and penalty inventory.

## Verification

The initial s 17(1) predicate theorem exposed a dependent-elimination issue and was removed as redundant; version-specific paragraph (d) theorems remain. The s 5B failure mapping's first CI attempt used unavailable Function.Injective and was replaced with a direct constructor-equality theorem. The current integrated code is subject to exact-head CI; no success is claimed in this source record until the full DVA-only Lake build and executable inventory pass.
