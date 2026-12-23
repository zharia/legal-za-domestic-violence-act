# Sections 18(3)–(5) formalisation — 23 December 2026

**Source units:** DVA s 18(3), s 18(4)(a)–(b), s 18(5)(a)–(d).  
**Lean:** `DomesticViolence/Prosecution.lean`, `DomesticViolence/Verification.lean`.  
**Status:** implemented and exact-head CI verified for this bounded increment.

## 1. Section 18(3): national instructions

The new `Section18NationalInstructionsFacts` / `Section18NationalInstructionsCompliant` model requires:
- issuance by the National Commissioner;
- instructions necessary for SAPS members' execution of functions under the Act; and
- Gazette publication.

The separate `Section18MemberInstructionFacts` / `Section18MemberInstructionCompliant` predicate represents the obligation of a member to comply where an instruction applies. This avoids collapsing issuance/publication by the Commissioner into the member's subsequent compliance.

Proofs and regressions:
- `section18_3_requires_national_commissioner`;
- `section18_3_requires_necessary_instructions`;
- `section18_3_requires_gazette_publication`;
- `section18_3_members_must_comply_when_instruction_applies`;
- negative regression rejects a purported compliant instruction set without Gazette publication.

## 2. Section 18(4): misconduct, immediate notice and discipline

`Section18SAPSNonComplianceFacts` records the SAPS-member actor, failure of an Act obligation or national instruction, whether the failure was reported to SAPS, immediate Secretariat notification, alleged failure, a Secretariat direction otherwise, and institution of disciplinary proceedings.

`Section18SAPSNonComplianceCompliant` preserves three distinct consequences:
1. failure by a SAPS member to comply with an Act obligation or national instruction is classified as misconduct;
2. where such failure is reported to SAPS, the Secretariat must be informed immediately; and
3. where a member is alleged to have failed, SAPS must institute disciplinary proceedings unless the Secretariat directs otherwise in the specific case.

Proofs/regressions:
- `section18_4_failure_is_misconduct`;
- `section18_4_reported_failure_requires_immediate_secretariat_notice`;
- `section18_4_alleged_failure_requires_discipline_unless_secretariat_directs_otherwise`;
- negative regression rejects missing immediate Secretariat notice.

## 3. Section 18(5): Parliament submissions and periodic reports

`Section18ParliamentarySubmissionFacts` distinguishes the instrument and responsible office:
- prosecution policy / policy directives → National Director of Public Prosecutions;
- national instructions → National Commissioner of SAPS.

An issued instrument must be submitted to Parliament. The first instrument in the applicable class must be submitted within six months of commencement. The model does not assume an instrument was issued or that it was tabled; those are evidence inputs.

`Section18SecretariatSixMonthlyReportFacts` requires a six-month reporting interval, submission to Parliament, number and particulars of matters reported under s 18(4)(a), and recommendations.

`Section18NationalCommissionerSixMonthlyReportFacts` requires a six-month reporting interval, submission to Parliament, and the steps taken as a result of Secretariat recommendations. This deliberately follows the current substituted s 18(5)(d): Act 1/2011 substituted paragraph (d) as a whole, and the current text contains only subparagraph (iii). The deleted (i) and (ii) are not reintroduced.

Proofs/regressions:
- `section18_5_requires_correct_submitting_office`;
- `section18_5_issued_instrument_must_be_submitted`;
- `section18_5_first_instrument_has_six_month_deadline`;
- `section18_5c_secretariat_reports_every_six_months`;
- `section18_5c_secretariat_report_contains_required_matter`;
- `section18_5d_national_commissioner_reports_every_six_months`;
- `section18_5d_report_includes_steps_taken_on_recommendations`.

## 4. Verification

Exact-head workflow [51402859086](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51402859086) passed for code head `217e330b9d97fe29923bacc1e0d75b197b08add0`, including:
- proof-hole checks;
- full Lean build; and
- executable model inventory.

## 5. Scope boundary

This closes the code model for the identified s 18(3)–(5) duties, not proof that actual national instructions, disciplinary proceedings, submissions or reports exist. Their existence and contents require documentary evidence. Independent legal review and exact B1 source-unit joins remain open.
