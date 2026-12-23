# Sections 5 and 5A — interim orders and witness attendance

**Primary source:** Domestic Violence Act 116 of 1998, sections 5 and 5A, as amended by Domestic Violence Amendment Act 14 of 2021, effective 14 April 2023.  
**Official consolidated text:** https://justice.gov.za/legislation/acts/1998-116.pdf  
**Amending Act:** https://justice.gov.za/legislation/acts/2021-014.pdf

## Section 5 — consideration and interim protection orders

| Provision | Formalised legal effect |
|---|---|
| s 5(1) | Court must consider the submitted section 4 application as soon as reasonably possible. Additional evidence may be considered; evidence received forms part of the record. |
| s 5(2) | Interim order must issue if prima facie evidence supports domestic violence, resulting actual/possible harm, and immediate necessity to protect against that harm. Respondent notice is not a precondition. |
| s 5(3)(a) | Cumulative service packet: certified application and supporting affidavits, record of evidence taken, and original interim order; served on respondent by clerk, sheriff or peace officer identified by court. |
| s 5(3)(b) | Order specifies return date and calls on respondent to show cause why it should not become final. |
| s 5(3)(c) | On issue, clerk immediately notifies complainant and captures order in repository. |
| s 5(4) | If no interim order issues, application/affidavits and prescribed show-cause notice are served; complainant is notified of non-issue and return date; return of service is captured. |
| s 5(5) | Ordinary return date at least ten days after service; respondent may anticipate with at least 24 hours' written notice to both complainant and court. |
| s 5(6) | Interim order takes effect only on service of its existence and content on respondent. |
| s 5(7) | After respondent service/return, clerk captures the return, notifies complainant and serves certified interim order and original arrest warrant on complainant. |
| s 5(8) | After complainant service/return, clerk captures that return and forwards certified order and warrant copies to the police station chosen by complainant. |
| s 5(9) | Interim order remains in force until set aside by a competent court. |

Section 5(1A) is also represented by separate Family Advocate and designated social-worker investigation gateways, preserving the circumstances-permit and child-welfare/child-protection thresholds and the external Mediation/Children's Act interfaces.

The earlier generic procedure model remains in place; `DomesticViolence/InterimOrders.lean` adds the section-specific evidentiary threshold, service/administration paths, date rules and effectiveness condition.

## Section 5A — attendance of witnesses

The court's subpoena power is discretionary and is conditioned on the person's evidence or the specified book/document/object appearing essential to a just decision. A person subpoenaed, or a person warned by the court to remain, is subject to the attendance/continued-attendance and production duties. The offence predicate is limited to a failure to comply with a duty specified by section 5A(3); it does not treat mere non-attendance by an unbound person as the offence.

## Boundaries

- The model treats prima facie evidence, harm, immediate necessity and essentiality to a just decision as explicit legal/factual inputs, not as conclusions the software can determine.
- It does not formalise every prescribed form field, sheriff/peace-officer service protocol, repository data schema or the complete Criminal Procedure Act interface.
- It does not close sections 6 onward or the broader final-order hearing process.
- Compilation and regression tests are not a substitute for independent South African legal review.

## Verification

`DomesticViolence/InterimOrders.lean` is imported into the aggregate. Compile-time regressions cover the three-part interim threshold, ordinary and anticipated return-date boundaries, service-based effectiveness, continuing force, subpoena essentiality and the witness offence trigger. Exact-commit CI is pending.


## A5 refinement — section 5A(3) witness-offence boundaries (23 December 2026)

The first model represented the offence trigger as one generic “fails to attend/remain/produce” fact. That abstraction did not expose the four separately enacted failure routes in s 5A(3)(a)–(d), and it did not distinguish a subsection (1) subpoena from a subsection (2) judicial warning. The model has been refined in `DomesticViolence/InterimOrders.lean`:

- the bound-person gateway is now the disjunction of a person subpoenaed under s 5A(1) or warned under s 5A(2);
- the failure limb is an explicit disjunction of failure to attend/remain at the proceedings, appear at the adjourned proceedings at the required place/date/time, remain at the adjourned proceedings, or produce the material specified in the subpoena;
- projection theorems expose both limbs; and
- Verification now contains negative regressions rejecting an unbound attendee and a bound person for whom none of the four failures occurred.

This narrows the offence predicate and makes the enacted alternatives auditable. It does not determine whether a person has a lawful excuse or decide factual guilt; s 5A(3) itself contains no “without sufficient cause” qualifier. Exact-head CI is required before this model change is treated as verified. The broader subpoena power's prescribed manner and all s 5A hearing scenarios remain for further review.


## A5 refinement — section 5A(1) subpoena scope and manner (23 December 2026)

The original subpoena predicate checked essentiality and issuance but did not make two express statutory limits visible: the power is exercised in proceedings under the Domestic Violence Act, and the subpoena must be caused to be issued in the prescribed manner. Added both conditions to `Section5ASubpoenaFacts` and `Section5ASubpoenaPermitted`. Verification now projects both requirements and includes negative regressions rejecting (i) a subpoena outside DVA proceedings and (ii) a subpoena not issued in the prescribed manner.

The predicate continues to treat essentiality to a just decision as an explicit court assessment, not an automated merits conclusion. The model does not prescribe the content of the procedural rules beyond the statutory cross-reference.


## Exact-head verification — section 5A refinements (23 December 2026)

The combined s 5A model and Verification changes now pass the pinned workflow. The four explicit s 5A(3)(a)–(d) offence branches and subpoena/warning gateway passed in [run 51312263080](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312263080) for combined code/Verification head `d3fff109fd6c4f169514fae2316cbb51958a31cb`. The additional s 5A(1) DVA-proceeding and prescribed-manner conditions passed in [run 51312729094](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312729094) for combined head `8d3b84fdfa37f2b1e609300347de8fed7e129a15`. Both runs completed the full build and executable inventory. Intermediate model-only commits triggered expected transient Verification failures because the corresponding Verification edits had not yet landed; the subsequent combined heads passed. This records those failures rather than concealing them.

## A5 — Section 5(1A)(b) social-worker definition-use link — 23 December 2026

The designated-social-worker investigation route now connects the selected person to the DVA s 1 definition of “social worker”. The model requires both Social Service Professions Act s 17 registration and the separate Children's Act s 47 designation, correlated to the same identity. The court's discretion and the existing circumstances-permit, child-welfare and contextual-application gates are retained. Exact-head CI passed in [run 51325640047](https://github.com/zharia/legal-za-domestic-violence-act). The s 2A/s 2B social-worker recipient routes remain open.
