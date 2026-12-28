# DVA section 18(3)–(5) — Act-only SAPS and parliamentary reporting formalisation — 28 December 2026

## Scope

This increment models the statutory duties in DVA section 18(3)–(5). It does not import the SAPS Act, Civilian Secretariat for Police Service Act or National Prosecuting Authority Act. Those references remain opaque qualifications. It does not model national instructions, prosecution policy, policy directives, disciplinary codes or any other instrument's text or procedure.

Section 18(2) remains in `DVAActOnly/MinisterConsumers.lean`, where the DVA's consultation sequence and policy outputs are already linked to the section 1 Minister definition. This increment closes the remaining s 18(3)–(5) statutory structures in the Act-only core.

## Statutory coverage

### Section 18(3)

- The National Commissioner of SAPS is bound to the issuing identity.
- The reference to SAPS Act s 25 is an opaque qualification only.
- The issued instruction and Gazette-published instruction must be the same instruction.
- Where an instruction applies in execution of DVA functions, the member must be a DVA-defined SAPS member, the member identity must be consistent across the compliance record, and the applied instruction must be the issued instruction.
- No instruction content is represented.

### Section 18(4)(a)

- A failure by a DVA-defined SAPS member to comply with either an obligation imposed by the DVA or a national instruction under s 18(3) is classified as misconduct under the DVA's statutory rule.
- If that failure is reported to SAPS, the Secretariat must be informed immediately.
- The external SAPS Act meaning of misconduct and the Civilian Secretariat Act are not imported.

### Section 18(4)(b)

- An allegation must concern failure to comply with an obligation imposed by the DVA or the s 18(3) national instructions.
- Unless the Secretariat directs otherwise in a specific case, SAPS must institute disciplinary proceedings.
- The member identity is preserved through the disciplinary proceeding. The model does not require proof of the alleged failure before the proceedings duty can arise.

### Section 18(5)(a)–(b)

- Prosecution policy and policy directives are submitted by the NDPP.
- National instructions are submitted by the National Commissioner of SAPS.
- Once an instrument is issued, it must be submitted to Parliament.
- The first instrument of each statutory kind has a six-month deadline measured from commencement of the DVA. The model keeps this relative deadline and does not import a proclamation or substitute an absolute date.

### Section 18(5)(c)

The Secretariat's report is due every six months and must include the number and particulars of matters reported under s 18(4)(a), together with recommendations.

### Section 18(5)(d)

The 2011 amendment substituted paragraph (d) as a whole. The enacted replacement contains subparagraph (iii) only: steps taken as a result of Secretariat recommendations. The original subparagraphs (i) and (ii) are not imported. The model requires the National Commissioner's six-monthly report to Parliament to include that remaining statutory subject.

## Implementation

- New module: `DVAActOnly/Section18SAPSAndReporting.lean`.
- Core integration: `DomesticViolenceActCore.lean`.
- Existing s 18(2) Minister consumer remains in `DVAActOnly/MinisterConsumers.lean`.

The module includes issuer and instruction identity links, conditional member qualification/compliance, actual-failure notification, allegation-triggered discipline with the Secretariat exception, correct parliamentary submitting offices, relative six-month first-submission deadline, and six-monthly report-content requirements.

## Regressions

Positive and negative examples cover:
- correct and mismatched National Commissioner identity;
- issued/published instruction identity mismatch;
- qualified member, same member identity and same applied instruction;
- conditional boundary where no instruction applies;
- immediate Secretariat notice after a reported statutory failure;
- default discipline, wrong-member discipline and the Secretariat direction exception;
- correct/incorrect parliamentary submitting office;
- six-month report interval and required report contents.

## Source reconciliation

The exact amendment history for s 18(1), (2), (4)(a), retained s 18(3), s 18(4)(b), and s 18(5)(c)–(d) is documented in `source/section-18-exact-gazette-collation.md` and `source/section-18-act1-2011-exact-gazette-collation.md`. The 2011 replacement of s 18(5)(d) as a whole, leaving only subparagraph (iii), is documented in `source/section-18-5d-gazette-substitution-correction.md`.

## Verification

Implementation commits:
- `55ddba78d2698281b24f3f61a20f69bcc1fb8030` — new Act-only s 18(3)–(5) module.
- `0424c860c74bb30e219b31d3e4a03f4a5d96d1dc` — core integration.

Exact-head full CI [52334242650](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52334242650) passed at code head `0424c860c74bb30e219b31d3e4a03f4a5d96d1dc`; documentation-head full CI [52334439444](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52334439444) also passed. All required gates, including executable model inventory, passed. **Accepted.**
