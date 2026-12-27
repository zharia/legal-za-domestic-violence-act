# DVA section 2A functionary reporting trigger — 27 December 2026

## Scope

This module formalises DVA ss 1 and 2A(1)–(2) only. It does not import professional-registration legislation, the National Health Act, designation notices, directives, prescribed forms or any other external material.

## Section 1 functionary classes

DVASection1FunctionaryEvidence enumerates the six classes in the DVA definition—medical practitioner, health care personnel, social worker, public health establishment official, educator and care giver—plus a person designated under s 2A(1). Each external professional/public-service qualification is an opaque proposition; the additional-person route requires an opaque s 2A(1) designation proposition. The statutory class list is inventoried as seven routes.

## Section 2A(1)–(2) trigger

DVASection2AReportingTrigger requires all four conditions:

1. the reporter qualifies as a functionary under the DVA's section 1 definition or s 2A(1) designation route;
2. the information was obtained in the course of the functionary's duties;
3. the protected person may be a complainant; and
4. there are reasonable grounds after evaluation to believe or suspect that status.

The facts record a reporter identity. DVASection2AReportingCircumstancesApplyToReporter binds the trigger to the same reporter identity, so the s 2B residual adult route cannot be defeated by an unrelated person's functionary status.

Where the trigger applies, s 2A(2) compliance requires completing and submitting the report without delay and conducting the risk assessment. Further services or referral are represented separately as a permission, not incorrectly made a mandatory condition of s 2A(2) compliance.

## Section 2B residual route

DVAActOnly.Reporting now uses the same-reporter s 2A trigger to define the residual adult route under s 2B. A negative regression rejects s 2B when s 2A circumstances apply to that same reporter; a positive regression allows the s 2B route where the s 2A trigger belongs to a different reporter.

## Verification

The initial integration attempts exposed two mechanical issues: an old s 2B fixture still used the removed Boolean field, and the child-boundary theorems needed explicit unfolding of the section 1 child predicate. The fixtures and boundary proofs have been corrected. Exact-head CI for the integrated s 2A/s 2B model remains pending.


## Protected-person qualification added — 27 December 2026

The s 2A trigger now carries DVASection1ProtectedPersonEvidence and requires the corresponding section 1 qualification, not merely an unstructured proposition that a protected person may be a complainant. The model retains the separate may-be-a-complainant and reasonable-grounds-after-evaluation conditions. Positive fixtures cover a child and a person with a disability; a negative fixture rejects an 18-year-old as a child. The older-person constructor remains an opaque Older Persons Act qualification. The same-reporter s 2B residual exclusion now inherits this s 2A protected-person requirement.

Exact-head CI 52161644783 passed for the section 2B composition, including same-reporter s 2A exclusion and the section 1 qualification predicates. The additional protected-person condition in the s 2A trigger and its boundary regression are under exact-head runs 52161672383 and 52161698881; acceptance pending.


## Section 2A(1) Ministerial designation formalised — 27 December 2026

The DVA's exact two designation alternatives are now represented: a person belonging to a class or category of persons (s 2A(1)(a)); or a person in the employ of a class or category of entities (s 2A(1)(b)). Both require designation by the Minister by notice in the Gazette. DVASection2A1DesignationRoute is a closed two-route type; DVASection2A1DesignationFacts records Ministerial designation and Gazette publication. The section 1 functionary evidence constructor now requires these facts rather than a free-standing Boolean.

Regressions cover both positive routes, absence of Gazette notice and absence of Ministerial designation. The executable and core inventories expose the two-route count. The first integration failures were corrected: old fixtures were updated to the new structure, and the section 1 relationship fixtures now unfold their Prop-valued statutory predicates rather than relying on decide to synthesise Decidable instances. Exact-head workflow 52162964542 for code head 8fc10161aac1dc84785be0d9b07569f5efe21ca3 is in progress; the prior runs failed on those now-corrected issues. Acceptance remains pending.


## Section 2A(1) designation routes

The section 1 functionary evidence now enumerates the six DVA-defined classes and the additional-person route under s 2A(1). The designation record distinguishes (i) a person belonging to a class or category designated by the Minister and (ii) a person employed by a class or category of entities designated by the Minister. Both routes require ministerial designation and publication by notice in the Gazette. The designated-functionary regression now unfolds the designation-validity predicate explicitly; exact-head CI is pending.


## Section 2A(2)(a) recipient and report-procedure detail

DVASection2AReportRecipient is restricted to the two recipients stated by s 2A(2)(a)(ii): a social worker or a member of SAPS. DVASection2AReportProcedureFacts binds report identity and reporter identity to the functionary report and requires the prescribed form, reasons for belief/suspicion, prescribed manner and submission without delay. The actual prescribed form/manner remain opaque; no form or regulation is imported. DVASection2AFullCompliance composes the same-report/same-reporter link, the functionary trigger, the report-without-delay and risk-assessment duties, and the report-procedure conditions. Positive and negative fixtures cover both recipient classes, missing form/reasons, and mismatched report identity. Exact-head CI is pending after replacing the full-compliance fixture simplification with explicit computation.
