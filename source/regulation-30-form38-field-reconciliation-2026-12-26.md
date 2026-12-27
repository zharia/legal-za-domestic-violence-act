# Regulation 30 — Form 38 prescribed-field reconciliation

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 30 at printed p. 283 and Form 38 at printed pp. 355–357.  
**Related Act provision:** DVA s 10(1)(a), read with s 10(1)(b) and s 10(2).  
**Lean:** DomesticViolence/RegulationSemantics.lean; regressions in DomesticViolence/Verification.lean.

## Source reconciliation

Regulation 30(1) requires an application on a form corresponding substantially with Form 38. Regulation 30(2) permits submission to the clerk by hand or electronically. The model already represented the Form 38 application, applicant role, other-party identity, underlying protection-order identity, requested relief, conditional variation terms, reasons, applicant execution, oath certification, submission mode and copy forwarding.

The field audit of Form 38 Part A and Part B has made the following matters explicit:

- Applicant surname/full names and ID number or date of birth.
- Applicant home or temporary address and home/contact telephone, work address and work telephone.
- Respondent surname/full names and ID number or date of birth.
- Respondent home address and home/contact telephone, work address and work telephone.
- The respondent named in the existing protection order, in addition to the order's court/date reference.
- The relief selected: setting aside or variation; where variation is selected, the requested variation terms must be stated.
- Reasons for the requested relief and applicant signature/date.
- Part B answers to the three prescribed questions: understanding of the declaration, objection to taking the oath, and whether the oath is considered binding on the deponent's conscience.
- Certification that the deponent acknowledged understanding; signature/thumbprint/mark in the commissioner's presence; place/date of oath or affirmation; and commissioner identity/appointment particulars (full names, designation, area of appointment and work address).

## Optional contact particulars

The printed form provides contact and work-detail fields but does not warrant inventing information that does not exist. The model therefore uses availability-conditioned recording for address/contact/work particulars: where the relevant detail is available, it must be recorded; where it is not available, the model does not manufacture it. The applicant/respondent name and ID-number-or-date-of-birth particulars remain explicit form fields. The applicant address is expressly modelled as home or temporary address.

## Verification and boundaries

Added negative regressions for omitted applicant/respondent ID-or-date-of-birth particulars, available applicant address/work telephone, respondent home address, protection-order respondent name, prescribed oath-question answers and commissioner appointment area. A positive regression confirms that unavailable contact/work particulars need not be invented, while available particulars must be recorded.

The existing Regulation30Compliant rule still makes variation terms mandatory only when .vary is the requested relief; setting-aside applications do not acquire fictional variation terms. This form-completion model does not decide the merits of the application under s 10(2). The statutory court gateway—material change, good cause, proper service, and (where the complainant applies) free and voluntary application—remains a separate merits assessment.

**Code head:** 8e529953fb9abbbc034950a8a0b7adc07a55e77b.  
**Exact-head CI:** to be recorded after the run completes.


### Form 38 typed identity continuity — 27 December 2026

The Form 38 content record now carries positive identities for the case, applicant, respondent and existing protection order. The application predicate binds those four values to the application identity link; the latter continues to enforce whether the applicant is the complainant or respondent and who the other party is. This removes the previous gap where Form 38 had only generic “identifies applicant/respondent/order” propositions while the actual identifiers lived solely in a parallel identity record. Negative regressions reject a substituted applicant and a substituted underlying protection order. The model verifies identity consistency, not the merits or legal sufficiency of the variation/set-aside application.


### Exact-head CI acceptance — Form 38 identity continuity

The Form 38 typed identity fields and application-level identity join passed the pinned Lean build, proof-hole scan and executable model inventory at code head `d2fba3c634943d069a09677ea99b0e51e7512780` in [run 52035725756](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52035725756). Intermediate runs `52035232985`, `52035314460`, `52035447409`, `52035466972` and `52035488450` exposed missing fixture fields and an opaque identity predicate in simp-based regressions. The fixture was completed and the identity predicate made simp-visible; the corrected exact code head passed.


### Regulation 30 Form 38 requested-relief identity — 27 December 2026

`Regulation30Form38Content` now contains a typed `requestedRelief` value (`setAside` or `vary`) rather than relying solely on the application wrapper and an untyped statement that relief is identified. Form 38 completeness conditionally requires variation terms when the form itself says `.vary`. `Regulation30Compliant` now requires the typed relief on Form 38 to equal the application-level relief. Added regressions rejecting a variation without terms, a wrapper/form disagreement (Form 38 says vary while the wrapper says set aside), and confirming that a set-aside request need not fabricate variation terms. This closes a semantic split where the form and application could each appear complete while seeking different legal relief. Exact-head CI pending.

### Regulation 28 sentencing interpretation — correction retained in audit trail

The first conviction/penalty biconditional was too strong because it made a sanction mandatory whenever a conviction occurred. It is superseded by the narrower rule: any fine or imprisonment must follow conviction, but conviction alone does not force a particular sentence. The one-year imprisonment ceiling remains. Regressions cover conviction without a sanction and penalty without conviction. This correction is recorded explicitly rather than rewriting the earlier milestone entry.


### Exact-head verification — typed Form 38 relief — 27 December 2026

The Form 38 requested-relief model, its conditional variation-terms requirement, and the wrapper/form equality regressions passed the full Lean pipeline at code head `2d36da77be04eddac5fccf75ed3d39a157a118b8`, Actions run [52129637089](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52129637089). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The preceding failed runs remain in Actions history: `52128896432` first exposed the unpopulated new field in the positive Form 38 fixture and downstream proof fallout; `52128970944` exposed the legacy set-aside fixture still carrying `.vary` in Form 38 after the wrapper was changed to `.setAside`. The corrected fixture now changes both typed values and the exact-head run passes.

### Regulation 28 sentencing correction — exact-head verification

The corrected one-way conviction gateway and no-mandatory-sentence regression passed at `40155e6def5e8cdb86a755f90d718b7e2e932633`, run [52128353494](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52128353494); the added conviction-without-sanction positive case passed at `9d6100f5d5065ee40ab60d9c47ada4c075e52102`, run [52128433075](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52128433075). The over-strong biconditional is superseded; current semantics do not require a sentence merely because a conviction occurred.
