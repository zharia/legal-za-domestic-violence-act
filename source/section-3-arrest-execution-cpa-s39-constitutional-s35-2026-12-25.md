# Section 3 arrest execution — CPA section 39 and Constitution section 35(1)(a)–(c)

**Date:** 25 December 2026  
**Status:** exact-head full CI passed for code head `357879613943f34df8896323d414f764627c9b81` in [run 51789538373](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51789538373).

## Primary sources

- Criminal Procedure Act 51 of 1977, current Justice Department consolidated PDF: https://www.justice.gov.za/legislation/acts/1977-051.pdf — ss 39(1)–(3), 49 and 50.
- Constitution of the Republic of South Africa, 1996, official Justice Department text: https://www.justice.gov.za/legislation/constitution/SAConstitution-web-eng.pdf — s 35(1) and (2).

## Formalised in this increment

The section 3 arrest threshold and actor qualification remain in `ArrestAndEntry.lean`. A new execution link separates that statutory authority from the manner in which an arrest is carried out.

- **CPA s 39(1):** execution is represented by submission to custody, actual touching, or forcible confinement where the circumstances require it.
- **CPA s 39(2):** the cause of arrest must be communicated at the time or immediately after. If the arrest is under warrant and the arrested person demands a copy, the copy must be handed over at that time.
- **Constitution s 35(1)(a)–(c):** the record represents respect for the right to remain silent, prompt explanation of that right and the consequences of not remaining silent, and non-compulsion to make a confession or admission.
- **Identity continuity:** the execution link joins the arresting peace officer, respondent and incident to the existing s 3 arrest record. The constitutional rights record is tied to that same arrested respondent.

The model does not collapse arrest authority, execution, cause-notice and constitutional rights into one predicate. A valid s 3 arrest threshold does not prove that the arrest was executed lawfully.

## Boundaries retained

This increment does not yet formalise CPA s 49 force in effecting arrest, CPA s 50 post-arrest transport, bail information, first appearance and statutory deadline exceptions, or Constitution s 35(1)(d)–(f) and s 35(2) detention rights. Those are the next external-law interfaces. No 48-hour or first-court-day rule is inferred from this limited s 39 / s 35(1)(a)–(c) increment.

The correlation tokens are model-level joins, not proof of actual identity or authentication. The model is not a substitute for independent South African legal review.
