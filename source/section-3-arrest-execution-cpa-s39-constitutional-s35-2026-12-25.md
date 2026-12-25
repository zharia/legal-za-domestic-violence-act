# Section 3 arrest execution — CPA section 39 and Constitution section 35(1)(a)–(c)

**Date:** 25 December 2026  
**Status:** CPA s 39(1)–(2) and Constitution s 35(1)(a)–(c) passed exact-head full CI [51789538373](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51789538373). The expanded arrest/custody/bail implementation through CPA s 60(2B) passed exact-head full CI [6694 / 51793396603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51793396603) for code head `fdbc79551c72abd67a69f14ae4420ea35d6f5f3f`. The subsequent s 39(3), s 49, s 50, s 35(1)(d)–(f) and s 35(2) extension is committed on `main` at `7819c7f2de4b4af15fb6035b760704ba9fc71be5`; exact-head full CI [51791878504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51791878504) is queued for the latest Schedule 6 forum and postponement extension.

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

The current extension now also represents CPA s 39(3)'s lawful-custody effect, linked to the same respondent. It models CPA s 50(6)(c)'s Schedule 6 bail-forum rule (magistrate's court by default, with the written DPP/authorised-prosecutor regional-court direction exception) and s 50(6)(d)'s postponement rule (seven days at a time, proper and Act-consistent terms, and all operative grounds (i), (ii), (iv)(aa), (iv)(bb) and (v); deleted (iii) excluded). It models CPA s 49 force conditions (including the defined-suspect reasonable-suspicion threshold, authorised arrestor, necessity/proportionality and both deadly-force gateways); CPA s 50 station transfer, bail-right notice, the 48-hour court deadline, first-court-day, illness and transit exceptions, and first-appearance outcomes, including the separate non-offence-arrest entitlement to adjudication upon the cause of arrest under s 50(6)(a)(ii) and the offence-only ordinary-hours restriction in s 50(6)(b); Constitution s 35(1)(d)–(f); and the s 35(2) detained-person rights, including state-funded legal assistance where substantial injustice would otherwise result, challenge/release, humane conditions and communication/visitation rights. Ordinary court hours are derived at minute precision from CPA s 50(2): 540 through 959 minutes after midnight (09:00 inclusive to 16:00 exclusive); the 48-hour limit is represented as 2,880 elapsed minutes.

Remaining boundaries: CPA s 50(1)(c) / s 50(3) early-release bases are now typed as no-charge, bail under ss 59/59A, warning under s 72, written notice under s 56, and other lawful release under any other law; the substantive procedures under those sections remain external dependencies; s 50(6)(c) Schedule 6 forum and all extant s 50(6)(d) postponement grounds (i), (ii), (iv)(aa)–(bb) and (v) are now represented; deleted subparagraph (iii) is deliberately excluded; and the s 50 illness-application timing is abstracted as a compliance fact. The s 49 actor-authorisation and reasonable-suspicion elements are represented as asserted predicates, not yet as independently sourced evidence objects. The correlation tokens are not authentication or proof of actual identity.

The correlation tokens are model-level joins, not proof of actual identity or authentication. The model is not a substitute for independent South African legal review.
