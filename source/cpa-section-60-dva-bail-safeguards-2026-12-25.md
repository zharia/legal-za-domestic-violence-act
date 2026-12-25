# CPA section 60 — DVA-specific bail safeguards

**Date:** 25 December 2026  
**Scope:** DVA-related cross-section consequences in CPA s 60, linked to the section 3 arrest execution.  
**Status:** The earlier DVA-only s 60(11B) record was incomplete. On 25 December 2026, `DomesticViolence/BailDisclosure.lean` was added and imported by the aggregate module to represent all four paragraph (a) disclosure categories, paragraphs (b)–(d), and same-accused continuity. The new code has not yet been verified by an exact-head workflow; do not treat this refinement as CI-accepted.

## Statutory basis

The formalisation uses the Department of Justice consolidation of the Criminal Procedure Act 51 of 1977, particularly s 60(2A), (4), (5)(e), (11B)(a)(iii) and (b), and (12)(a)–(b). The 2021 amendments to s 60 commenced on 5 August 2022. Primary consolidated source: [Department of Justice — Criminal Procedure Act 51 of 1977](https://justice.gov.za/legislation/acts/1977-051.pdf).

## Formalised duties and distinctions

- **s 60(2A):** the court must consider an available pre-trial services report and the view of the person against whom the offence was allegedly committed concerning that person's safety. Existing model retained.
- **s 60(3):** where the court lacks reliable/sufficient or important bail information, the presiding officer must order that the information or evidence be placed before the court.
- **s 60(2)(d):** where the prosecutor does not oppose bail in a Schedule 6, Schedule 5 or s 59(1)(a)(ii)/(iii) matter, the reasons for not opposing must be placed on record.
- **s 60(2B):** where release is considered permissible and a monetary bail sum is contemplated, a separate ability-to-pay inquiry is required. If the accused cannot pay, the court must consider appropriate non-monetary conditions or a s 60(13)(b) guarantee; if able to pay, it must consider an appropriate sum and conditions. The new affordability record is linked to the same accused as the section 3 arrest.
- **s 60(4):** the established statutory risk grounds prohibit release. Existing general risk predicate includes likelihood of endangering the public, the complainant or another particular person, as well as the other statutory grounds. This is not triggered merely by an allegation or by a permissive s 60(5) factor.
- **s 60(5)(a)–(h):** the complete factor catalogue is represented, including charge violence, threats, resentment, past disposition to violence, Schedule 1/DVA/PHA/protective-order offence dispositions, offence prevalence, prior offences while on bail or correctional supervision/day parole/parole/medical parole, and other relevant factors. The model validates that a factor elected for consideration is available, but does not require the court to consider every factor; these remain permissive, contextual factors, not automatic bail bars or mandatory findings.
- **s 60(11B)(a)(i)–(iv):** `CPASection60_11B_DisclosureFacts` separately models previous-conviction status; pending charges and bail status for those charges; DVA s 5/s 6, PHA s 3/s 9 and similar protective orders under other laws (including whether each order remains in force); and correctional supervision, day parole, parole and medical-parole status. The order-family limbs are not collapsed into a DVA-only Boolean. Each family also rejects an impossible state in which an order is marked as still in force but is not recorded as having been issued.
- **s 60(11B)(b):** written or oral information submitted by the legal adviser on the accused's behalf triggers the court's duty to require the accused to declare whether the information is confirmed.
- **s 60(11B)(c):** the model distinguishes the bail record, the paragraph (a) information excluded from the trial record, and the remaining bail record that forms part of the subsequent trial record. If the accused elects to testify during bail proceedings, the court-warning and subsequent-admissibility consequences are separately required.
- **s 60(11B)(d):** wilful failure/refusal to disclose or wilful furnishing of false paragraph (a) information triggers the offence consequence, with the statutory maximum imprisonment represented as 24 months; no fine ceiling is invented.
- **s 60(12)(a):** where bail conditions are imposed, they must be treated as interests-of-justice conditions; where complainant safety is relevant, that safety must be included in the interests-of-justice assessment. The model does not prescribe particular conditions.
- **s 60(12)(b):** if bail is granted for an alleged offence against a person in a domestic relationship and no DVA protection order has been issued against the accused, the court must hold an enquiry and issue a s 6 protection order.

The expanded paragraph (a)–(d) record is joined to the same accused identity as the DVA section 3 arrest execution through `Section3CPASection60_11B_Link`. The existing DVA-only first-pass record remains in `BailSafeguards.lean` for compatibility. `CPASection60_11B_LegacyRecordConsistent` now requires all overlapping old/new propositions to agree, including the expansion of the legacy correctional/parole disclosure flag into four distinct statuses. The expanded record is not yet substituted for every older consumer.

## Regression coverage

Formal projection theorems expose the four disclosure groups, order-force status when an order exists, the legal-adviser confirmation requirement, the testimony warning/admissibility consequence and the paragraph (d) offence/maximum-imprisonment consequence. Six direct positive/negative/boundary examples cover full disclosure, missing PHA order-force disclosure, the no-order exception, missing day-parole disclosure, the paragraph (d) offence consequence and an impossible order-still-in-force/no-order-issued state. The expanded model's Lean build passed at code head `beb1cf89a676d856243e1354c488fd71ec5c955d`; the executable inventory was still running. The subsequent legacy-consistency refinement is awaiting exact-head CI [run 51806210154](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806210154). Existing regressions for the surrounding s 60 bail safeguards do not substitute for tests of this new expanded interface.

## Boundaries

The model represents statutory predicates and traceability, not proof that an actual protection order exists, that a particular risk threshold is established, or that the court's discretionary assessment is legally correct. It does not yet formalise all s 68 cancellation grounds, or the full substantive DVA protection-order procedure. Those remain separately tracked in U-026. Independent South African legal review remains necessary.
