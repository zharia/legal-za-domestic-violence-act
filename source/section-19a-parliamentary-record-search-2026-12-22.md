# Section 19A parliamentary submission and reporting evidence search

**Search date:** 22 December 2026  
**Scope:** public, indexed primary and official sources for parliamentary submission/tabling of the section 18A directives (R. 3282) and any section 19A(1)(b) initial or continuing failure reports.

## Statutory checkpoints

Act 14 of 2021 was assented to on 25 January 2022. Section 19A(1)(a) required the directives in sections 18A and 18B to be submitted to Parliament within 12 months. Section 19A(1)(b) requires the responsible Director-General, if that deadline was missed, to report the failure and reasons before the end of the following month, and thereafter at intervals Parliament determines. Section 19A(1)(c) preserves the validity of directives submitted late and thereafter issued. Section 19A commenced on 28 January 2022; it was not deferred to the general 14 April 2023 commencement date.

The 12-month period therefore expired on 25 January 2023. The following month was February 2023; the statutory reporting boundary is before the end of that month. The model's 28 February date is a calendar boundary marker only, not a claim that any report at any time on that date necessarily satisfies the statutory phrase.

## Positive primary-source findings

- The official Act text in Government Gazette 45824, Act 14 of 2021, section 26, inserts section 19A and contains the deadline, failure-report and late-validity provisions.
- The Department of Justice's official 2023 Gazette index identifies R. 3282, GG 48419, 14 April 2023, as the section 18A directives.
- The official Justice-hosted R. 3282 PDF identifies the Director-General: Justice and Constitutional Development as issuer and reproduces the directives.
- The consolidated Act text records section 18A(2)'s separate rule that the Minister must submit the directives to Parliament before they take effect.

## Parliamentary record search and limitation

Searches were made across publicly indexed Parliament and Justice domains for R. 3282, section 18A, section 19A, and parliamentary submission/tabling language, including Parliament's ATC/document index. The results located the enacted Act and historical Bill/amendment papers, but did **not** locate a primary parliamentary tabling entry, committee referral, ATC notice, tabled report, or record establishing the actual submission date for R. 3282. Nor did the results locate a section 19A(1)(b) report of failure and reasons, or a parliamentary determination of later reporting intervals.

This is a bounded negative search result, not proof that no such records exist. Search indexing may omit records, and submission may be recorded under a different title, department, committee or correspondence reference. The Gazette publication of R. 3282 is not itself proof of submission to Parliament. Equally, absence of a located report is not proof that the statutory failure trigger occurred.

## Status and next evidence required

**Unresolved:** obtain the Minister's parliamentary submission record under section 18A(2), including the actual date; obtain the responsible Justice Director-General's section 19A(1)(b) initial report and reasons if the 25 January 2023 deadline was missed; and obtain any parliamentary decision setting later reporting intervals plus the corresponding reports.

The section 18A(2) pre-effect submission condition and section 19A(1)(a) 12-month deadline are distinct legal requirements. Evidence satisfying one must not be presumed to satisfy the other. C6 remains open; no finding of breach, compliance, or invalidity is made on this search alone.

## Sources

- Act 14 of 2021, GG 45824, 28 January 2022: https://www.gov.za/sites/default/files/gcis_document/202203/45824gen788.pdf
- Department of Justice, consolidated Domestic Violence Act: https://www.justice.gov.za/legislation/acts/1998-116.pdf
- Department of Justice, 2023 Gazette notices index: https://justice.gov.za/legislation/notices/notice2023.html
- Department of Justice, R. 3282 section 18A directives: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3282-DVAA-Directives-S18A.pdf
- Parliament's public website: https://www.parliament.gov.za/


## Model extension — section 19A(2) regulation reporting

The Lean model now carries the continuing-report condition for the Minister's s 19A(2) route as well as the s 19A(1) directive route. A regulation must first fall within the statutory necessity/implementation scope. If its 12-month submission deadline is missed, the model requires the initial failure-and-reasons report and, where Parliament determines later intervals, reports at each such interval. The new Minister identity link is implemented in Sanctions.lean and verified by regression cases.

This model extension does not establish that any particular regulation was necessary, that the Minister missed the deadline, or that a report was filed or omitted. The bounded public parliamentary evidence search remains as described above.


## Additional statutory actor distinction — section 18B / section 19A(1)(b)

The enacted text identifies five departmental Directors-General in section 18B(1), while the amended Act's section 1 defined term “Director-General” is the Director-General: Justice and Constitutional Development. Section 19A(1)(b) expressly refers to the Director-General responsible under section 18A or 18B. The five section 18B reporting actors are therefore represented by a separate departmental qualification type, not by reusing the Justice-only section 1 qualification. Primary enacted source: Domestic Violence Amendment Act 14 of 2021, s 24 (inserting s 18B) and s 25 (inserting s 19A), GG 45824, 28 January 2022, official Justice PDF.


## 1 January 2027 — U-152 model correction

The Act was assented to on 25 January 2022 and published on 28 January 2022. Section 19A commenced on publication under Act 14 s 28(2), but the statutory 12-month submission period is measured from assent and expires on 25 January 2023. The failure-report duty is before the end of February 2023. The formal model now stores 28 February as a calendar boundary marker only and separately requires `failureReportBeforeMonthEnd`; a date-only 28 February value is not treated as sufficient evidence of a timely report. Regressions cover the 25/26 January submission boundary, the month-end condition and late report dates. Exact-head full CI passed at `08a704e2b9db985e949d18f26385493cdf276be4` ([workflow 53107011196](https://github.com/zharia/legal-za-domestic-violence-act)).
