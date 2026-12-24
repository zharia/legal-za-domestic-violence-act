# Section 2A occupational qualification and section 2B identity safeguards — 25 December 2026

## Task 1 — section 2A occupational eligibility

The current `Reporting.lean` model contains `Section2AFunctionaryDefinitionLink` and `Section2AFunctionaryDefinitionLinkedCompliant`. The link binds the reporter identity in the section 2A report record to a `FunctionaryQualification` satisfying the section 1 `IsFunctionary` predicate. This is the operative qualification route; the report's `reporterIsFunctionary` proposition is not accepted as a substitute for the typed statutory qualification.

The link deliberately does not collapse distinct statutory elements. Whether information was obtained in the course of duties, whether it was evaluated, whether the functionary determined reasonable grounds, and whether the report was made without delay remain separate conditions in `Section2ACompliant`.

The verification inventory includes projection of the qualification and rejection of a reporter-identity mismatch. Existing section 1 qualification routes retain their own typed evidence and designation gates; this linkage does not create a blanket occupational category.

## Task 2 — section 2B reporter, complainant and recipient-stage safeguards

The model keeps three identities conceptually distinct:

- the adult reporter, linked to `Section2BAdultReporterQualification` and the inclusive age threshold of 18;
- the protected complainant, linked through `Section2BProtectedComplainantLink` to the qualifying protected class and section 1 definition target;
- the recipient at each procedural stage.

The initial recipient under section 2B(1) is either an individual social worker, whose professional qualification and identity are checked, or the South African Police Service as an institution. The later prescribed-submission recipient under section 2B(2)(c) is an individually qualified social worker or SAPS member. `Section2BRecipientDefinitionLink` checks both stages independently and does not impose identity equality between them.

No equality condition is imposed between the adult reporter and the protected complainant. The Act's adult-reporter route does not, on the modelled text, require the reporter to be a different person from the protected person. Nor is the adult reporter conflated with either recipient. The identity joins are local to the legal relationship that requires them: reporter-to-age evidence, complainant-to-protected-status/definition evidence, and each individual recipient-to-professional qualification.

## Verification checkpoint

The protected-person qualification increment and its declaration-order/documentation corrections are accepted at exact-head workflow [51678849950](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678849950), for code head `36b7edf12e7955b3ba4d1ea71804c22e04ddb21e`. All stages passed: whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory.

This checkpoint verifies the repository model and inventory, not actual identity authentication, occupational appointment, professional registration, age documentation, recipient receipt, or the truth of a report.

## Remaining boundaries

The prescribed forms and manner remain external instrument/source tasks; this note does not claim the full sections 2A–2B source-authority audit is closed. A1 primary-source authority, A3 section 6A commencement and independent legal review remain open. The Act as a whole remains partially formalised.
