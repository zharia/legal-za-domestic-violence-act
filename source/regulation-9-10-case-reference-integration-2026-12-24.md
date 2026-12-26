# Regulation 9–10 repository case-reference integration

**Primary instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, 14 April 2023, regulations 9(1)(b)–(c), 9(2)(a)–(c), and 10(1)–(7).  
**Official source:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Lean model:** `DomesticViolence/RegulationSemantics.lean`  
**Regression suite:** `DomesticViolence/Verification.lean`

## Source rule

Regulation 9 requires the clerk to capture both the application for a domestic violence safety-monitoring notice and the issued notice in the integrated electronic repository. Each required document is to be scanned or converted into a repository-compatible format, uploaded under the case number or unique reference allocated to the matter, and accompanied by the relevant party and practitioner particulars. Upload must occur as soon as possible after submission or filing.

Regulation 10 then governs the same safety-monitoring notice through service on the station commander, assignment to the SAPS member, respondent service, return of service/non-service, and Form 11 reporting. Regulation 10(6)(b) separately requires the clerk to upload and capture the notice and information relating to the return of service or non-service on the repository.

The legal workflow therefore cannot be adequately represented by independent booleans saying that a document was uploaded and that a service process occurred. At minimum, the repository application and notice records must belong to the same allocated matter reference as the safety-monitoring workflow.

## Model refinement

`Regulation9Capture` now carries an explicit `caseOrUniqueReference` value. `Regulation9Compliant` requires that reference to be non-empty in addition to the format, upload, metadata and timing requirements. This prevents an empty placeholder from satisfying the upload-under-reference rule.

`Regulation10IdentityLink` carries the case/unique reference used by the notice workflow.

The new `Regulation9To10RepositoryJoin` links:
- the Regulation 9 safety-monitoring application capture;
- the Regulation 9 issued safety-monitoring notice capture; and
- the Regulation 10 notice/service/report workflow.

Its compliance predicate requires the two captures to have their correct document kinds, requires both captures to use the same case/unique reference, requires that reference to equal the reference carried by the Regulation 10 workflow, and requires the underlying Regulation 9 and Regulation 10 models to be compliant.

## Regression coverage

The executable regression suite includes:
1. a valid application/notice/workflow join;
2. rejection where the application capture uses a substituted case reference;
3. rejection where the notice capture uses a substituted case reference;
4. rejection of an empty case/unique reference; and
5. rejection where the application and notice captures agree with each other but the Regulation 10 workflow carries a different case reference.

The model therefore tests the cross-boundary identity relation rather than merely asserting that each subsystem independently performed an upload.

## Verification

The initial join implementation exposed a projection-proof error and a test namespace/fixture issue. Both were corrected. The exact-head full CI run for code head `2e16628e2d7b71fd3b7045f51d96cb0c8f3d78e9` passed: [51559169397](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51559169397).

The non-empty-reference and workflow-mismatch refinements in the current commit are subject to their own exact-head CI run; do not treat the earlier successful run as verification of these later changes.

## Limits and next integration

This is a bounded cross-regulation join, not proof of the deployed ICMS implementation. It currently links the application and notice captures to the Regulation 10 workflow. It does not yet join the Regulation 9 respondent/station-commander return records to the same notice identity and matter reference, nor prove that actual ICMS writes preserve those values.

The next task is to extend the join to the respondent service/non-service return and station-commander service return, then connect Regulations 11–31 service events to the shared Regulation 32 service rules and returns. The complete Regulations 1–37 paragraph-level source-to-predicate audit remains open.


## Regulation 9–10 return-record integration — 24 December 2026

The repository join has been extended beyond the application and notice. It now includes separate Regulation 9 capture records for (i) the respondent service/non-service return and (ii) the station-commander service return. Each of the four records is bound both to the same non-empty case/unique reference and to the same safety-monitoring notice identity carried by the Regulation 10 workflow.

The model distinguishes a respondent service return from a respondent non-service return and requires the recorded outcome to match the workflow branch: successful service pairs with a service return; inability persisting despite complainant assistance pairs with a non-service return. The station-commander return remains a separate prescribed record.

Regression coverage now includes valid service and non-service joins, mismatched application/notice/respondent-return/station-return case references, mismatched notice identity, empty case reference, substituted Regulation 10 workflow reference and an outcome mismatch. Exact-head full CI [51563386198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51563386198) passed against code head `7620ca804fa5246aa9c776ea24a84f70838cd9a9`, including Lean build, proof-hole check and executable model inventory.

The remaining Reg 9–10 gap is Form 11/ICMS capture integration: the Form 11 report is modelled in Regulation 10, but the report and the clerk's ICMS capture are not yet joined as a repository record to the same case and notice identity. This model still does not prove the deployed ICMS implementation.


## Form 11 / ICMS case and notice identity integration — 24 December 2026

A separate `Regulation10Form11RepositoryCapture` now models the Form 11 report as an ICMS capture record. It carries the case/unique reference, notice identity, complainant identity and reporting-member identity, together with the Form 11 correspondence, 48-hour filing, one-form-for-every-contact, monitoring-outcome and ICMS-capture requirements.

`Regulation10Form11RepositoryCaptureLinked` binds those values to the Regulation 10 workflow. The extended `Regulation9To10RepositoryJoin` now requires the Form 11 capture to use the same case/unique reference and notice identity as the four Regulation 9 records and the Regulation 10 workflow, and to identify the same complainant and assigned member.

Regression coverage includes rejection of a Form 11 record with a substituted case reference, a substituted notice identity and a missing ICMS capture. The positive service and non-service repository joins both include Form 11 capture. Exact-head full CI [51564262344](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51564262344) passed against code head `df7b8c2d1a1aeb11132e5fd0dad391f9e3373c52`, including the Lean build, proof-hole check and executable model inventory.

This is a typed model of the required record linkage, not proof that the deployed ICMS stores or enforces those identities correctly. The next tranche is the Regulation 11–32 service join, beginning with interim-order service and the common service authority/return/electronic-proof rules.


## Regulation 9 designated actor refinement (26 December 2026)

Regulation 9(1) assigns repository capture to the clerk of the court. The capture record now also carries a positive clerk identity and an explicit clerk-of-court qualification; `Regulation9Compliant` requires both before the format, metadata, reference and timing requirements can satisfy the rule. Projection theorems expose the designated-actor and identity requirements. This is an accountability binding, not proof that the actual ICMS/repository operation occurred.
