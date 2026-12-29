> **Binding scope correction — 29 December 2026:** This is a DVA text/source collation record. Any commencement date or interval below that depends on a proclamation or other non-amending instrument is superseded and must be treated as unresolved under `docs/DVA_SCOPE_MANDATE.md`. The permitted Act/amending-Act text operation remains in scope; external instruments and dates are not used. See `source/dva-provision-version-interval-register.md` for the controlling text-version treatment.

# Section 20 and Schedule — semantic coverage increment (23 December 2026)

## Scope and source

This increment is limited to Domestic Violence Act 116 of 1998, section 20 and its Schedule. The Schedule is part of the Act and is not to be treated as an incidental external-law appendix.

The current comparison consolidation is the SAFLII text updated to 3 April 2024, cross-checked against the official amendment instruments and the repository's primary-source chronology. The Schedule states that the laws listed in its table are amended to the extent indicated. The amendment targets represented in the current Schedule model are:

| Schedule target | Lean model |
|---|---|
| Criminal Procedure Act 51 of 1977, s 40(1)(q) | `ScheduleCPASection40Facts`, `ScheduleCPASection40Ground` |
| Firearms Control Act 60 of 2000, Schedule 2 item 7(e) | `ScheduleFirearmsOffenceBasis`, `ScheduleFirearmsUnfitnessEnquiryFacts`, `ScheduleFirearmsUnfitnessEnquiryGround` |
| Protection from Harassment Act 17 of 2011, s 1(2) | `SchedulePHASection1Facts`, `SchedulePHAConcurrentApplicationPermitted` |
| Protection from Harassment Act 17 of 2011, s 10(5)(a) | `SchedulePHASection10Facts`, `SchedulePHARefusalProhibited` |
| Superior Courts Act 10 of 2013, s 47(1) | `ScheduleSuperiorCourtsActSection47Facts`, `ScheduleSuperiorCourtsActSection47Compliant` |

## Change made

Added an explicit `ScheduleAmendmentTarget` inductive type and `allScheduleAmendmentTargets` inventory in `DomesticViolence/Schedule.lean`, with a decidable count theorem. This makes the five distinct amendment limbs machine-enumerable and prevents the Schedule from disappearing into a single generic “consequential amendment” label.

The semantic predicates above remain separate. In particular, the PHA concurrent-application route is not collapsed into the PHA refusal restriction, and the CPA warrantless-arrest amendment is not conflated with the DVA's own s 3 arrest powers.

## Limits and outstanding verification

This increment does **not** formalise the whole of the Criminal Procedure Act, Firearms Control Act, Protection from Harassment Act or Superior Courts Act. It models only the interfaces created by the DVA Schedule. The model still needs a paragraph-level source-to-predicate audit for each of the five limbs, source-version/effective-date confirmation against the relevant amending instruments, and explicit positive, negative and boundary regressions for every Schedule rule. The inventory theorem proves only that five targets are enumerated; it does not prove their legal semantics or their source fidelity.

Section 20's operative rule and the Schedule are therefore **partially formalised**, not complete. This bounded increment does not change B1/B2 or whole-Act completion status.

## Primary and comparison sources

- Official principal Act, Government Gazette 19537, 2 December 1998: https://www.gov.za/documents/domestic-violence-act
- Domestic Violence Amendment Act 14 of 2021, Government Gazette 45824, 28 January 2022: https://www.gov.za/documents/acts/domestic-violence-amendment-act-14-2021-english-afrikaans-28-jan-2022
- Consolidated comparison text updated 3 April 2024: https://www.saflii.org/za/legis/consol_act/dva1998178/
- Repository source chronology: `source/domestic-violence-act-116-of-1998.md` and `DomesticViolence/AmendmentChronology.lean`.

## Subsequent semantic refinement — PHA Schedule limbs

The Schedule review identified two under-specified PHA predicates and corrected them in code:

- PHA s 1(2) now models the DVA-eligible person's freedom from a bar to applying under the PHA. It does not incorrectly imply that the person must actually make a second application.
- PHA s 10(5)(a) now keeps the two protected outcomes distinct: refusal to issue a protection order, and refusal to impose a condition or make another order. Both are prohibited where the statutory proviso applies and the refusal is merely because other legal remedies are available.

The regressions now extract both protected outcomes for both statutory gateway alternatives. This is a semantic refinement of the Schedule interfaces, not proof of the external PHA as a whole.



## Schedule inventory correction and regression update — 23 December 2026

Clarified the distinction between four amended enactments and five amended statutory provisions. Added `schedule_amendment_targets_are_distinct` in `DomesticViolence/Schedule.lean`, and added Verification regressions for both the four enactment-level groupings and five distinct provision-level targets. The existing PHA dual-outcome tests and CPA/FCA/Superior Courts tests remain. The Schedule remains partially formalised pending primary-source paragraph crosswalk and full negative/boundary coverage for all five limbs.

## CPA s 40(1)(q) — suspicion subject and act identity join (24 December 2026)

The CPA interface has been refined to bind the reasonable-suspicion assessment to the same person and same alleged act that are classified as (i) an act of domestic violence contemplated in DVA s 1 and (ii) an offence under any law. The statutory test remains suspicion-based: the model does not require proof that the person actually committed the act. This closes a mismatch in which a suspicion about one person/incident could previously be joined to a different act's legal classifications.

Positive component projection and negative regressions reject a substituted suspected person and substituted suspected act. Source unit: `DVA:schedule:CPA:s40(1)(q):L2159`; parent: `DVA:schedule:group:CPA:L2159`. Source note: `source/schedule-cpa-s40-person-act-identity-link-2026-12-24.md`. Exact-head full CI [run 51480026364](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480026364) passed against code head `f24dec479f1aeb55f15dcb156036f0a62090ea20`. The Schedule remains partial.
## Correction — Firearms Control Act Schedule 2 item 7(e) (24 December 2026)

A source-context audit found that the former model misclassified item 7(e) as a protection-order ground. The DVA Schedule substitutes the paragraph to include a crime or offence in terms of the DVA or Protection from Harassment Act. It is nested under item 7's “Any crime or offence—” chapeau and forms part of the FCA Schedule 2 list for an unfitness enquiry under s 103(2). It is not the separate final-protection-order ground in FCA s 102(1)(a).

The Lean model is corrected to `ScheduleFirearmsOffenceBasis`, `ScheduleFirearmsUnfitnessEnquiryFacts` and `ScheduleFirearmsUnfitnessEnquiryGround`. It requires a crime/offence in one of the two named statutory classes, a conviction, that the offence is not already contemplated in FCA s 103(1), and identity continuity between the convicted person and enquiry subject. It does not require a protection order and does not import the sentence-without-option-of-fine qualifier used in item 7(a)–(d), which item 7(e) does not repeat. The s 103(1) overlap remains an explicit input rather than an attempted formalisation of the entire FCA.

Primary confirmation: Act 14/2021 s 27 and Schedule, GG 45824, printed folio 66; consolidated FCA Schedule 2 item 7, https://www1.saflii.org/za/legis/consol_act/fca2000192.pdf. The DVA amendment is effective 14 April 2023. Detailed correction and verification record: `source/schedule-fca-item-7e-offence-class-correction-2026-12-24.md`. The initial offence-class correction passed exact-head full CI [run 51480728687](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480728687). The subsequent conviction and s 103(1) boundary refinement passed exact-head full CI [run 51481440044](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51481440044) against code head `3351c81af65c111e1545f89c9e79a61449f2678c`. The prior order-based model is superseded and must not be relied upon.
## PHA s 1(2) — same-person concurrent-remedy link (24 December 2026)

The PHA s 1(2) model now binds the person who may apply for harassment relief under the DVA to the same person applying under the PHA. This prevents a substituted applicant while retaining the statutory permissive effect: no second application is compelled or deemed to have been made. The positive projection and negative substituted-person regression are in `DomesticViolence/Verification.lean`.

Source unit `DVA:schedule:PHA:s1(2):L2179`; source note `source/schedule-pha-s1-2-same-person-link-2026-12-24.md`. Exact-head full CI [run 51482184601](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51482184601) passed against code head `d37bf99c4039dd16233c339c1b8a297c71199bc6`. PHA s 10(5)(a) and Superior Courts Act s 47(1) remain for further review.

## Superior Courts Act s 47(1) — role-specific subpoena consent (24 December 2026)

The prior generic consent Boolean has been replaced by typed judge-capacity and consent-authority alternatives. The statutory mapping is: ordinary judge → head of that court; head of court → Chief Justice; Chief Justice → President of the Supreme Court of Appeal. The DVA application exception applies to the summons/notice-of-motion prohibition only; the subpoena-consent clause remains independent. The compliance predicate is not a general authorisation of proceedings.

Source unit `DVA:schedule:SCA:s47(1):L2209`; detailed source note `source/schedule-sca-s47-1-role-specific-consent-2026-12-24.md`. Positive regressions cover all three role/authority mappings. Negative regressions reject non-DVA summons/notice-of-motion process, wrong/absent subpoena consent, and an attempted DVA-exception waiver of subpoena consent. Exact-head full CI [51553349213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51553349213) passed against semantic code head `0c23db3777bcb43a0ddbd16c33298b08109b7959`.

The PHA s 10(5)(a) limb and the full source-unit/effective-date audit remain open. The Schedule and section 20 are not complete.


## PHA s 10(5)(a) — competence and complainant continuity (24 December 2026)

The revised PHA s 10(5)(a) predicate applies the competence qualifier only to refusal to impose a condition or make another order under PHA s 10; refusal to issue a protection order remains a separate protected outcome. The two DVA-order gateway alternatives are disjunctive. The same complainant identity is bound across DVA-order status, the other-remedy beneficiary and both refusal outcomes. “Merely on the grounds” remains a causal limitation, not a general bar to refusal on any other lawful ground.

Source unit `DVA:schedule:PHA:s10(5)(a):L2191`; model `SchedulePHASection10ComplainantLinked` / `SchedulePHARefusalProhibited`; detailed note `source/schedule-pha-s10-5a-competence-and-identity-2026-12-24.md`. Positive, negative and boundary regressions passed exact-head full CI [51554013413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51554013413), code head `4edf9bb1b87485235fa51356fdac7fa6b21e97c8`.

All five amendment units now have bounded Lean interfaces. A1/B1/B2 source-unit hierarchy, authoritative effective intervals and complete legal-effect disposition remain open; the Schedule is not declared complete.

## Active DVA-only implementation reconciliation — 29 December 2026

The active Lake targets are `DVAActOnly` and `DomesticViolenceActCore` (`lakefile.lean`). The legacy `DomesticViolence` aggregate is excluded from the Act-only build. Earlier references to legacy Schedule declarations therefore did not establish active-build coverage. The active `DVAActOnly.Schedule` module has now been extended with five provision-level DVA Schedule interfaces, imported by `DomesticViolenceActCore`:

- CPA s 40(1)(q): same suspected person and act, reasonable suspicion, DVA s 1 act and offence-under-law condition.
- FCA Schedule 2 item 7(e): DVA/PHA crime-or-offence class only. FCA conviction, s 103(1) exclusion and enquiry procedure remain external conditions and are deliberately not formalised as part of the DVA-only project.
- PHA s 1(2): same-person identity binding for the DVA-eligible applicant and PHA applicant.
- PHA s 10(5)(a): literal disjunctive proviso, both protected refusal outcomes, and competence only for the condition/other-order limb.
- SCA s 47(1): DVA summons/notice-of-motion exception and role-specific consent for civil subpoenas, with no DVA-application waiver of subpoena consent.

The module contains positive, negative and boundary theorems for these interfaces. The active core exposes the five-target inventory theorem. Exact-head full CI [52486463029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52486463029) passed, including the executable model inventory. This closes the active-code implementation gap for the five DVA Schedule contributions; it does not close the B2 element-by-element semantic acceptance or independent legal review. The FCA target Act is not formalised generally.
