# Schedule — consequential amendments to other enactments

**Primary source:** Domestic Violence Act 116 of 1998, section 20 and Schedule, inserted by section 27 of Domestic Violence Amendment Act 14 of 2021, effective 14 April 2023.  
**Base Act source:** https://justice.gov.za/legislation/acts/1998-116.pdf  
**Amending Act:** https://justice.gov.za/legislation/acts/2021-014.pdf

The Schedule contains five provision-level amendment units across four amended enactments. All five have distinct inventory entries in `DomesticViolence/Schedule.lean`; their semantic coverage remains uneven.

1. **Criminal Procedure Act 51 of 1977, section 40(1)(q):** warrantless arrest ground where a person is reasonably suspected of committing a domestic-violence act as contemplated in section 1 of the DVA and the act constitutes an offence under any law. This is kept distinct from DVA section 3(1)/(2) arrest.
2. **Firearms Control Act 60 of 2000, Schedule 2 item 7(e):** includes any crime or offence in terms of the DVA or Protection from Harassment Act 17 of 2011 in the Schedule 2 list of offences giving rise to an unfitness enquiry by court. Item 7(e) is an offence-category limb, not a protection-order ground; unlike item 7(a)–(d), its wording does not carry the same express sentence-without-option-of-fine qualifier.
3. **Protection from Harassment Act 17 of 2011, section 1(2):** a person who may apply for harassment relief under the DVA is not prevented from also applying under the PHA.
4. **Protection from Harassment Act, section 10(5)(a):** preserves the restriction on refusing PHA relief solely because other remedies are available where the complainant is not in possession of, or not in the process of applying for, a DVA harassment protection order.
5. **Superior Courts Act 10 of 2013, section 47(1):** DVA applications are excepted from the general summons/notice-of-motion restriction against a judge; subpoena service retains its separate consent requirement.

The statutory Schedule has four parent enactment rows and five provision-level amendment units, with the Protection from Harassment Act amended in two provisions. The Lean inventory preserves four enactment groupings and five distinct amendment targets.

## Limitations

The external Acts are represented only at the DVA Schedule interface; their full current consolidated semantics and later amendments are not imported. A separate cross-statute version/commencement audit remains required. Regression examples are in `DomesticViolence/Verification.lean`. The CPA s 40(1)(q) person/act identity refinement passed exact-head full CI [51480026364](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480026364), code head `f24dec479f1aeb55f15dcb156036f0a62090ea20`; the other Schedule limbs remain partially formalised.


## Schedule inventory correction — 23 December 2026

The Schedule contains **five amended statutory provisions across four external enactments**. The four enactment-level groupings are Criminal Procedure Act s 40(1)(q); Firearms Control Act Schedule 2 item 7(e); Protection from Harassment Act ss 1(2) and 10(5)(a); and Superior Courts Act s 47(1). The Lean `scheduleAmendments` list has four enactment groupings; `allScheduleAmendmentTargets` has five provision-level targets. The earlier phrase “four consequential amendment targets” was imprecise and is corrected here. The distinctness theorem and Verification examples now assert five unique provision-level targets. This proves inventory consistency only, not the correctness or completeness of the Schedule semantics.

## Firearms Control Act Schedule 2 item 7(e) source-context correction (24 December 2026)

A previous repository model incorrectly treated item 7(e) as a protection-order ground. The enacted Schedule places it beneath item 7's “Any crime or offence—” chapeau. The DVA amendment substitutes item 7(e) to include crimes/offences in terms of the DVA or PHA. It is part of the FCA s 103(2) Schedule 2 unfitness-enquiry list, not the distinct FCA s 102(1)(a) final-protection-order ground. The corrected Lean model requires a DVA/PHA offence and binds the offence accused to the person subject to the enquiry. It does not add a protection-order requirement or import the item 7(a)–(d) sentencing qualifier into item 7(e).

Correction note: `source/schedule-fca-item-7e-offence-class-correction-2026-12-24.md`. Exact-head full CI [51480728687](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480728687) passed against code head `8d4fdd5418868d7aec5fc2db9be571960d897dcc`.
## FCA s 103(2) trigger boundary refinement — 24 December 2026

The FCA interface now models the s 103(2)(a) gateway in addition to the DVA Schedule's offence-class amendment: the person must have been convicted of the offence, the offence must not already be contemplated in s 103(1), and the convicted person must be the subject of the enquiry. The s 103(1) overlap is an explicit external-law input rather than an attempted formalisation of all FCA offences. This avoids treating every DVA/PHA offence as automatically entering the s 103(2) route.

Exact-head full CI [51481440044](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51481440044) passed against code head `3351c81af65c111e1545f89c9e79a61449f2678c`. Source note: `source/schedule-fca-item-7e-offence-class-correction-2026-12-24.md`.

## Superior Courts Act s 47(1) — role-specific subpoena consent (24 December 2026)

The DVA Schedule interface now models the separate s 47(1) clauses. A DVA application is excepted from the summons/notice-of-motion prohibition against a judge; this is not treated as a general grant of procedural authority. A civil subpoena remains subject to role-specific consent: head of that court for an ordinary judge, Chief Justice for a head of court, and President of the Supreme Court of Appeal for the Chief Justice. The DVA application exception does not waive this subpoena requirement.

The Lean predicate is `ScheduleSuperiorCourtsActSection47Compliant`, deliberately named as a subsection-compliance constraint rather than a proceeding-permission grant. Positive and negative tests cover each consent route, a non-DVA summons/notice-of-motion process, wrong/missing consent and the no-waiver boundary. Source unit `DVA:schedule:SCA:s47(1):L2209`; source note `source/schedule-sca-s47-1-role-specific-consent-2026-12-24.md`; exact-head full CI [51553349213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51553349213) passed against semantic code head `0c23db3777bcb43a0ddbd16c33298b08109b7959`.

The Schedule is still partial. PHA s 10(5)(a) is now substantively modelled; full Schedule source/version reconciliation remains open; all five units require complete A1/B1/B2 source-version and legal-effect reconciliation, and independent legal review remains outstanding.


## PHA s 10(5)(a) — competence qualifier and complainant identity (24 December 2026)

The revised interface distinguishes the two statutory refusal outcomes. The protection-order limb is not made subject to an additional competence qualifier; the condition/other-order limb applies only where the court is competent to impose or make the relief under PHA s 10. The two DVA-order gateway alternatives remain disjunctive, and the refusal must be merely on the ground that other legal remedies are available to the complainant.

The model binds the same complainant across DVA-order status, the other-remedy beneficiary and both refusal decisions. Positive and negative regressions cover both gateway alternatives, trigger boundaries, the competence qualifier and substituted-person mismatches. Source unit `DVA:schedule:PHA:s10(5)(a):L2191`; detailed note `source/schedule-pha-s10-5a-competence-and-identity-2026-12-24.md`; exact-head full CI [51554013413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51554013413) passed against code head `4edf9bb1b87485235fa51356fdac7fa6b21e97c8`.

All five Schedule limbs now have bounded Lean interfaces. Section 20/Schedule remains incomplete pending authoritative source/version/effective-date and B1/B2 legal-effect reconciliation, plus independent legal review.

## Active DVA-only implementation reconciliation — 29 December 2026

The active Lake targets are `DVAActOnly` and `DomesticViolenceActCore` (`lakefile.lean`). The legacy `DomesticViolence` aggregate is excluded from the Act-only build. Earlier references to legacy Schedule declarations therefore did not establish active-build coverage. The active `DVAActOnly.Schedule` module has now been extended with five provision-level DVA Schedule interfaces, imported by `DomesticViolenceActCore`:

- CPA s 40(1)(q): same suspected person and act, reasonable suspicion, DVA s 1 act and offence-under-law condition.
- FCA Schedule 2 item 7(e): DVA/PHA crime-or-offence class only. FCA conviction, s 103(1) exclusion and enquiry procedure remain external conditions and are deliberately not formalised as part of the DVA-only project.
- PHA s 1(2): same-person identity binding for the DVA-eligible applicant and PHA applicant.
- PHA s 10(5)(a): literal disjunctive proviso, both protected refusal outcomes, and competence only for the condition/other-order limb.
- SCA s 47(1): DVA summons/notice-of-motion exception and role-specific consent for civil subpoenas, with no DVA-application waiver of subpoena consent.

The module contains positive, negative and boundary theorems for these interfaces. The active core exposes the five-target inventory theorem. Exact-head full CI [52486463029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52486463029) passed, including the executable model inventory. This closes the active-code implementation gap for the five DVA Schedule contributions; it does not close the B2 element-by-element semantic acceptance or independent legal review. The FCA target Act is not formalised generally.
