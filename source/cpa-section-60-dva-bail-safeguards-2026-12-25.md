# CPA section 60 — DVA-specific bail safeguards

**Date:** 25 December 2026  
**Scope:** DVA-related cross-section consequences in CPA s 60, linked to the section 3 arrest execution.  
**Status:** DVA-specific s 60(2A), (2B), (4), (5), (11)(a), (11B)(a)(iii)/(b) and (12)(a)–(b) models passed exact-head full CI [run 51795039215](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51795039215) at verification head `1f9b70fefec192b86bcfa973abe810e668717dea`. The s 60(2)(d) unopposed-bail reasons-on-record duty and s 60(3) missing-information order are also modelled and passed exact-head full CI [run 51795278163](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51795278163) at verification head `4780446cd94bcba423e08542c578c7a81fd7de7e`.

## Statutory basis

The formalisation uses the Department of Justice consolidation of the Criminal Procedure Act 51 of 1977, particularly s 60(2A), (4), (5)(e), (11B)(a)(iii) and (b), and (12)(a)–(b). The 2021 amendments to s 60 commenced on 5 August 2022. Primary consolidated source: [Department of Justice — Criminal Procedure Act 51 of 1977](https://justice.gov.za/legislation/acts/1977-051.pdf).

## Formalised duties and distinctions

- **s 60(2A):** the court must consider an available pre-trial services report and the view of the person against whom the offence was allegedly committed concerning that person's safety. Existing model retained.
- **s 60(3):** where the court lacks reliable/sufficient or important bail information, the presiding officer must order that the information or evidence be placed before the court.
- **s 60(2)(d):** where the prosecutor does not oppose bail in a Schedule 6, Schedule 5 or s 59(1)(a)(ii)/(iii) matter, the reasons for not opposing must be placed on record.
- **s 60(2B):** where release is considered permissible and a monetary bail sum is contemplated, a separate ability-to-pay inquiry is required. If the accused cannot pay, the court must consider appropriate non-monetary conditions or a s 60(13)(b) guarantee; if able to pay, it must consider an appropriate sum and conditions. The new affordability record is linked to the same accused as the section 3 arrest.
- **s 60(4):** the established statutory risk grounds prohibit release. Existing general risk predicate includes likelihood of endangering the public, the complainant or another particular person, as well as the other statutory grounds. This is not triggered merely by an allegation or by a permissive s 60(5) factor.
- **s 60(5)(a)–(h):** the complete factor catalogue is represented, including charge violence, threats, resentment, past disposition to violence, Schedule 1/DVA/PHA/protective-order offence dispositions, offence prevalence, prior offences while on bail or correctional supervision/day parole/parole/medical parole, and other relevant factors. The model validates that a factor elected for consideration is available, but does not require the court to consider every factor; these remain permissive, contextual factors, not automatic bail bars or mandatory findings.
- **s 60(11B)(a)(iii):** bail disclosure now requires the court to be informed whether a DVA s 5 or s 6 protection order was issued to protect the complainant, and, if so, whether it remains in force.
- **s 60(11B)(b):** where the legal adviser submits the information on the accused's behalf, the accused must be required to confirm or deny it.
- **s 60(12)(a):** where bail conditions are imposed, they must be treated as interests-of-justice conditions; where complainant safety is relevant, that safety must be included in the interests-of-justice assessment. The model does not prescribe particular conditions.
- **s 60(12)(b):** if bail is granted for an alleged offence against a person in a domestic relationship and no DVA protection order has been issued against the accused, the court must hold an enquiry and issue a s 6 protection order.

The new disclosure, bail-condition and mandatory-order facts are joined to the same accused identity as the DVA section 3 arrest execution. The linked predicate retains the distinct Schedule 6 merits and general CPA s 60(4) risk assessments.

## Regression coverage

Positive and negative examples cover: disclosure that no order exists; disclosure of whether an existing order remains in force; legal-adviser submission and accused confirmation; victim-safety consideration in bail conditions; mandatory s 6 order issue after qualifying bail; the exception where a DVA order already exists; separate ability-to-pay inquiry; non-monetary/guarantee consideration for an accused unable to pay; appropriate monetary sum plus conditions for an accused able to pay; and permissive factor availability/consideration, including DVA s 17(1)(a) disposition and prior DVA offending while on bail or supervision.

## Boundaries

The model represents statutory predicates and traceability, not proof that an actual protection order exists, that a particular risk threshold is established, or that the court's discretionary assessment is legally correct. It does not yet formalise all s 68 cancellation grounds, or the full substantive DVA protection-order procedure. Those remain separately tracked in U-026. Independent South African legal review remains necessary.
