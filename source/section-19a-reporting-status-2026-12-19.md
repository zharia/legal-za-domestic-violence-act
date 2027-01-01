# Section 19A — parliamentary submission and failure-report status

**Review date:** 19 December 2026  
**Status:** statutory timing model refined; actual report/return corpus not located and C6 remains open.

## 1. Controlling enacted source

Section 19A was inserted by section 26 of the Domestic Violence Amendment Act 14 of 2021, Government Gazette 45824, 28 January 2022. The section commenced on publication of that Amendment Act, 28 January 2022.

Primary source:  
https://www.justice.gov.za/legislation/acts/2021-014.pdf (section 26; Gazette printed page 62)  
Official consolidated Act: https://justice.gov.za/legislation/acts/1998-116.pdf (section 19A).

The Act provides two separate reporting regimes:

- **Section 19A(1): directives.** The directives under ss 18A and 18B were to be submitted to Parliament within 12 months of assent. A responsible Director-General who failed to submit within that period had to report the failure and reasons before the end of the month following the month in which the 12-month period expired, and thereafter at intervals Parliament determined. Late submission does not invalidate directives that are later submitted and thereafter issued.
- **Section 19A(2): regulations.** The Minister had to submit regulations necessary or required for proper implementation and administration within the same 12-month period. If that obligation was not met, the Minister had to report the failure and reasons by the same reporting deadline and thereafter at intervals Parliament determined. Late submission does not invalidate regulations later submitted and made.

## 2. Statutory calendar

- Assent: 25 January 2022; publication and section 19A commencement: 28 January 2022.
- Twelve-month submission period expires: 25 January 2023.
- Initial failure report deadline: before the end of February 2023 (represented as 28 February 2023 in the calendar model).

The exact statutory expression is “before the end of the month”; the Lean date is a calendar boundary representation, not an assertion that a report delivered at any time on 28 February necessarily satisfies the literal wording. Operational compliance must be tested as *no later than the instant before 1 March 2023*. This qualification is retained in this source record.

## 3. Responsible offices

For directives, the relevant issuing offices are:

1. Director-General: Justice and Constitutional Development (s 18A);
2. Director-General: Health (s 18B);
3. Director-General: Social Development (s 18B);
4. Director-General: Basic Education (s 18B);
5. Director-General: Higher Education and Training (s 18B); and
6. Director-General: Communications and Digital Technologies (s 18B).

For regulations within the statutory scope in s 19A(2), the responsible office is the Minister responsible for Justice and Constitutional Development.

The statute's reporting trigger is failure by the relevant office to submit the instrument within the twelve-month period. The reporting obligation is not modelled as an unconditional admission that every office failed. For s 19A(2), the scope question—whether regulations were necessary or required for proper implementation and administration—must also be established.

## 4. Evidence search and classification

### 4.1 Parliamentary questions

National Assembly Internal Question Paper No. 11 of 2026, dated 27 March 2026, contains questions 1875 and 1876 addressed respectively to the Ministers of Communications and Digital Technologies and Health. The questions ask whether those departments tabled s 18B directives and s 19A failure reports, and request reasons/plans if not.

Source:  
https://www.parliament.gov.za/storage/app/media/Docs/quest_inte/01pv5mf2hsc7spbtgagfglenlinbupgqd2.pdf (printed page 623; PDF page 31).

**What this proves:** the questions were placed on the National Assembly question paper.  
**What it does not prove:** the Ministers' answers, whether reports were tabled, whether the relevant DGs failed to submit by the deadline, or the contents and dates of any reports.

Targeted searches for the question identifiers NW2083E and NW2084E and for the statutory phrase “19A(1)(b)” did not locate an official answer or the underlying report. This is a bounded indexed search, not proof that no answer/report exists.

### 4.2 Other material excluded as proof

- A departmental annual report or presentation referring to draft/developed directives does not establish a section 19A failure report.
- A parliamentary question is not a ministerial answer.
- A later Gazette instrument does not prove that it was submitted to Parliament within the twelve-month period or that an initial failure report was made.
- A general GBVF progress report is not a section 19A report unless it is shown to be the required report by the responsible office and contains the failure and reasons required by the Act.

### 4.3 Search outcome

The review located the enacted statutory text and the 2026 questions, but did not locate primary evidence of the initial failure reports, subsequent reports at intervals determined by Parliament, or the ministerial answers to questions 1875/1876. The absence of a located record is not evidence that no report exists.

## 5. Formal model

The existing compact deadline and late-instrument validity model is in `DomesticViolence/Sanctions.lean`. It is refined there with:

- six separately identified directive-reporting offices (the s 18A Director-General and the five s 18B Directors-General);
- a distinct Ministerial reporting office for regulations;
- conditional initial failure-report duties;
- continuing reports only at intervals Parliament has determined, without inventing a frequency;
- a scope condition for regulations necessary or required for proper implementation and administration; and
- separation of late submission/issue validity from the earlier failure-report obligation.

Regression tests are added in `DomesticViolence/Verification.lean`. The model does not assert that any particular office did or did not comply; that is a matter for the missing primary records.

## 6. Closure evidence required

C6 remains open until the source corpus includes, for each relevant office:

1. the instrument submission record or reliable evidence of non-submission by 25 January 2023;
2. if the deadline was missed, the failure report and reasons, with parliamentary receipt/tabling date before the end of February 2023;
3. any determination by Parliament of subsequent reporting intervals;
4. each report due at those determined intervals;
5. any late submission/issue or making record, separately from the failure reports; and
6. the Minister's answers to questions 1875 and 1876, or a documented parliamentary search establishing that no answer is published in the accessible record.

Do not infer breach by a particular DG or Minister solely from the question paper or from failure to locate a report.


### 4.4 Further National Assembly questions (March 2026)

National Assembly Internal Question Paper No. 10 of 2026, dated 20 March 2026, contains questions 1500 and 1501 to the Ministers of Basic Education and Higher Education. They ask whether their departments tabled the section 18B directives within the 12-month period and whether formal non-compliance reports were tabled.

Source:  
https://www.parliament.gov.za/storage/app/media/Docs/quest_inte/01pv5mf2a6d36pv4rux5gj3tkjgzfvztqc.pdf (printed page 499; PDF page 22).

Together with Question Paper No. 11 (questions 1875 and 1876 to Communications and Digital Technologies and Health), these questions cover four of the five section 18B departments. They are evidence of parliamentary scrutiny and unresolved questions, not answers, admissions or proof that any named DG failed to comply. No corresponding official answers or underlying section 19A reports were located in the targeted search.


### 4.3 Additional parliamentary questions — National Assembly Question Paper No. 10 of 2026

Question Paper No. 10, dated 20 March 2026, contains:
- Question 1500 (NW1688E), to the Minister of Basic Education; and
- Question 1501 (NW1689E), to the Minister of Higher Education.

Both ask whether the relevant department tabled the section 18B directives within the twelve-month period and whether a formal section 19A non-compliance report was tabled.

Official source (printed p. 499; PDF page 22):
https://www.parliament.gov.za/storage/app/media/Docs/quest_inte/01pv5mf2a6d36pv4rux5gj3tkjgzfvztqc.pdf

### 4.4 Combined scope of 2026 parliamentary scrutiny

Question Paper No. 10 (20 March 2026) asks Basic Education and Higher Education (questions 1500–1501). Question Paper No. 11 (27 March 2026) asks Communications and Digital Technologies and Health (questions 1875–1876). These four questions establish parliamentary scrutiny of four of the five s 18B issuing departments. They do not establish whether any department complied or failed, nor whether the relevant DGs filed reports.

The Social Development DG and the s 18A Justice DG are not addressed by these four questions. No conclusion is drawn about their compliance or reporting status.

### 4.5 Ministerial statement on prosecutorial directives is a separate instrument

On 3 December 2025, the Minister stated in the National Assembly that she had tabled the National Policy Directives on Domestic Violence for prosecutors during 2025. That statement concerns the section 18(2) prosecutorial directives, not the six section 18A/18B DGs' section 19A(1) submission/reporting regime, and not the Minister's separate section 19A(2) regulations regime.

Official source:
https://justice.gov.za/m_speeches/2025/20251203-Oral-Replies-Min.html

This statement is not treated as a substitute for the exact parliamentary paper, tabling date, full Part 28 text or any section 19A failure report.


### 4.6 Statutory terminology correction in the 2026 question papers

Question Papers 10 and 11 describe the matter as “directives of section 19A and section 18B”. That phrasing is not a precise statement of the Act. Section 19A does not confer a directive-issuing power; it regulates submission of the section 18A/18B directives and the Ministerial/DG failure-report duties. The substantive directives are issued under section 18A and section 18B; section 19A governs their parliamentary submission and the consequences/reporting of failure. The repository's formal model follows the Act's allocation of powers, not the question papers' shorthand.


## 7. Section 19A(1)(b) — section 1 Director-General identity link (22 December 2026)

The existing temporal model and source review above are now connected to the section 1 definition for the Justice Director-General responsible for section 18A directives. `Section19A18AReportingDefinitionLink` in `DomesticViolence/Sanctions.lean` requires the same person represented by the s 18A reporting office to satisfy `DirectorGeneralQualification` / `IsDvaDirectorGeneral`. Its linked-compliance predicate retains the conditional initial failure-report duty; it does not turn the failure trigger into an assumption that the office missed the deadline.

The new verification cases preserve the 25 January 2023 submission deadline and the before-end-of-February 2023 reporting boundary, verify the six distinct directive-reporting offices and s 18A allocation, project the statutory office qualification, and reject an unqualified actor. They also preserve the distinction between late submission/issuance validity and the independent failure-report duty.

The reporting date field's 28 February 2023 value is a calendar boundary representation only. The statutory words are “before the end of the month”; operational compliance is tested against the instant before 1 March 2023, not by treating the whole of 28 February as an automatically compliant reporting window.

This does not establish actual submission, non-submission, an initial failure report, or any subsequent Parliament-determined reporting interval. C6 remains open until primary records are located for each relevant office.


## 8. Section 19A(1)(b) — distinct section 18B departmental office qualification

The five Directors-General responsible for section 18B directives are not the section 1-defined “Director-General”, whose definition is specifically the Director-General: Justice and Constitutional Development. The model therefore uses `Section18BDepartmentalDirectorGeneralQualification` and `Section19A18BReportingDefinitionLink` rather than reusing `IsDvaDirectorGeneral`. The selected reporting office must match its own Health, Social Development, Basic Education, Higher Education and Training, or Communications and Digital Technologies qualification. Same-office-holder correlation is explicit. The initial and Parliament-determined continuing reporting duties remain conditional on the statutory missed-submission trigger.

Verification includes a positive end-to-end linked-compliance fixture for each of the five office constructors, a mapping equality for each qualification field, and a negative cross-department substitution case. Exact-head CI passed in [run 51275146377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275146377), including the executable model inventory.

## 9. Section 19A(2) — section 1 Minister definition-use link

`Section19ARegulationReportingDefinitionLink` connects the responsible reporting Minister to `MinisterQualification` / `IsDvaMinister` and the same responsible-Minister identity recorded on the reporting facts. The identity and qualification gates activate only where regulations are necessary or required for proper implementation and administration. The projection preserves the full statutory alternative: timely submission, or (after failure) the initial failure-and-reasons report and continuing reports at intervals Parliament has determined.

Exact-head CI passed in [run 51275146377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275146377). The later aggregate Lean run [51321763182](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51321763182) also passed on a later Lean code tree. These results verify compilation and configured model regressions only; they do not establish that a submission or report was actually made. The primary-record search boundary and outstanding evidence are unchanged; see C6 and the preceding source-search sections.


## 1 January 2027 — U-152 model correction

The Act was assented to on 25 January 2022 and published on 28 January 2022. Section 19A commenced on publication under Act 14 s 28(2), but the statutory 12-month submission period is measured from assent and expires on 25 January 2023. The failure-report duty is before the end of February 2023. The formal model now stores 28 February as a calendar boundary marker only and separately requires `failureReportBeforeMonthEnd`; a date-only 28 February value is not treated as sufficient evidence of a timely report. Regressions cover the 25/26 January submission boundary, the month-end condition and late report dates. Exact-head full CI passed at `08a704e2b9db985e949d18f26385493cdf276be4` ([workflow 53107011196](https://github.com/zharia/legal-za-domestic-violence-act)).
