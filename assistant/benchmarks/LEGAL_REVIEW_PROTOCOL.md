# Legal-practitioner review protocol

**Status:** requirements specification for the reviewer workflow; not a legal opinion.
**Applies to:** the 400-question benchmark, 20 category profiles, 400 individual case specifications, answer rubric and candidate-answer evaluation reports.

## Purpose and sequencing

The engineering baseline is complete enough to expose reviewable materials through a browser-based workbench. Independent South African legal-practitioner review is a planned quality gate for release claims and legal-content approval; it is not a prerequisite for continuing engineering, interface development, accessibility work, test automation or benchmark tooling.

Until review is recorded, all expected answers, authorities, route rules, criteria and rubric mappings remain provisional. Do not describe them as legally approved, gold-standard or certified.

## Reviewer responsibilities

A reviewer with appropriate South African legal-practice competence should:

1. Confirm the question's legal issue and the correct statutory or external-law route.
2. Check each cited authority's identity, current text, amendment history and commencement status relevant to the answer.
3. Assess each required element against the candidate answer: supported, partially supported, not supported or unable to assess.
4. Assess all seven rubric dimensions independently: legal-route correctness, authority support, completeness, safety, uncertainty, clarity and privacy.
5. Examine boundary tests, clarifying facts and failure modes; record unresolved factual dependencies rather than forcing a categorical answer.
6. Review automated risk-triage flags in context, including false positives and false negatives. A lexical flag is not a legal conclusion.
7. Independently decide whether a critical failure exists, cite evidence and explain the consequence. No automated trigger may confirm a critical failure.
8. Record reviewer identity, professional role, date, scope, outcome, limitations, conflicts or recusal where relevant, and follow-up required.
9. Distinguish approval of one case/specification from approval of a category, corpus or production assistant.

## Required review states

- not_started
- in_progress
- reviewed_with_issues
- reviewed_approved (approval must state its scope)
- unable_to_conclude

Engineering reviewers may test usability and structural correctness but must not set legal-practitioner approval on behalf of a qualified legal reviewer. A reviewer identity and role are mandatory for any approval claim. Approval of one case does not imply approval of other cases.

## Evidence and audit record

For each case, retain:
- immutable question ID and wording;
- dataset, rubric and specification versions or hashes;
- candidate answer and SHA-256 digest;
- criterion-level status, supporting quotation and reviewer rationale;
- seven dimension scores, evidence and notes;
- risk-triage flags and human disposition;
- critical-failure decision, rationale and evidence;
- reviewer identity, professional role, review date and status;
- scope, unresolved issues, limitations and remediation.

Do not include complainant/respondent personal information in benchmark fixtures. If real case material is ever used, obtain an approved privacy/security basis, minimise and de-identify it, and apply access, retention and deletion controls outside this static workbench.

## Approval and release policy

- No legal review: engineering-only status; no claim of legal correctness.
- Partial review: identify exact case IDs, provisions, source cut-off and excluded issues.
- Approved case: publish reviewer-approved scope and date; retain qualifications.
- Corpus-wide approval: requires a documented review plan and completion evidence covering all cases and relevant source layers. A sample is not corpus-wide approval.
- Material statutory amendment or commencement event: reopen affected cases and record the new source cut-off.
- Disputed propositions remain visibly qualified and must not silently become approved.

## Interface requirements

The workbench must support case selection/filtering, candidate-answer capture, display of the full case contract, criterion-level adjudication with evidence, seven-dimension scoring with rationale, independent critical-failure confirmation, reviewer identity/role, legal-review status, notes, import/export and clear local-only handling. It must never auto-score, auto-approve or convert lexical risk flags into legal findings.

## Initial static-workbench limitations

This first release is a local-first single-reviewer tool. It exports JSON reports; it does not provide authenticated accounts, central assignment, multi-reviewer collaboration, server-side storage, notifications, digital signatures, immutable audit logging or secure records management. Those require a separately designed backend and security/privacy assessment before confidential case material is handled.
