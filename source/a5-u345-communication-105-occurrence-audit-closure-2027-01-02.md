# U-345 — communication 105-occurrence audit and A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition of “communication”, expressly referred to in the definition of harassment.

## 1. Occurrence accounting

The A5 secondary index records **40 singular exact-string “communication” hits** across the current-text transcription:

| Context | Singular exact-string hits | Disposition |
|---|---:|---|
| s 1 definitions | 20 | Includes the s 1 non-electronic communication definition and the harassment paragraph (c), (d), (h) and (i) branches; other hits are electronic-communication definitions or cross-definition references and are not treated as uses of the non-electronic class. |
| s 5B | 16 | Electronic communication/provider/hosting/removal language; not uses of the non-electronic harassment-only definition. |
| s 7(1)(gA) | 2 | Electronic communication alternative and a separate generic “communication” alternative. The generic alternative remains opaque and does not inherit the harassment-only definition. |
| s 15 | 1 | Electronic communication removal/disable-access reference; not the non-electronic definition. |
| s 18B | 1 | Generic public education/communication initiative; not the s 1 harassment-only definition. |
| **Total** | **40** | All exact-string hits classified. |

The broader exact search `\bcommunications?\b` in the current consolidated transcription records **105 singular/plural hits**. The source audit `source/dva-section1-communication-definition-consumer-audit-2026-12-28.md` provides a line-level table for all 105: front matter/TOC 2; s 1 37; s 5B 55; s 7 2; s 15 1; s 17 4; and s 18B 4. Every hit is assigned to its statutory or non-operative context. The 105 total is broader than the A5 index's 40 singular exact-string count; it is not a second denominator.

## 2. Definition and scope

The s 1 definition says “communication”, referred to in the definition of harassment, means anything used to impart information or ideas, including a letter, text, photo, video recording and audio recording, but excluding an electronic communication. The limiting phrase is substantive: this is not a general definition for every occurrence of the word “communication” elsewhere in the Act.

Canonical parent source unit: `DVA:s1-def:L138:communication`. B1 source reconciliation: `source/b1-primary-source-reconciliation-section-1-communication-2026-12-24.md`. The current wording is reconciled to the Act 14/2021 s 2 exact Gazette collation.

## 3. Typed consumer and non-consumer dispositions

- **Harassment s 1 paragraph (c):** repeated sending/delivery of non-electronic communications and leaving a non-electronic communication for discovery are distinct typed events. Package/other-object routes remain separate.
- **Harassment paragraph (d):** unauthorised access to a non-electronic communication OR an electronic communication is represented as distinct content classes.
- **Harassment paragraph (h):** disclosure of an electronic communication to the complainant OR causing the complainant to receive a non-electronic communication remains disjunctive.
- **Harassment paragraph (i):** disclosure of an electronic communication to another person OR making a non-electronic communication available to another person concerning the complainant remains disjunctive.
- **s 7(1)(gA):** the separate generic communication alternative remains opaque under `DVAActOnly/Section7ElectronicCommunicationOrderTerm.lean`; the harassment-only definition is not imported into it.
- **s 5B, s 15 and s 17:** the relevant occurrences concern electronic communications or electronic communications service providers, not the defined non-electronic communication class.
- **s 18B:** the communication-initiative references are generic administrative wording, not individual harassment communications.

The active harassment model is `DVAActOnly/Harassment.lean`. It distinguishes `DVASection1HarassmentCommunicationClass.communication` from `.electronicCommunication`, uses the separate DVA electronic-communication predicate for the electronic class, and binds the same item identity across the harassment evidence/event. Cross-class substitution is rejected. The s 1 electronic communication model is in `DVAActOnly/ElectronicCommunication.lean`; downstream s 5B, s 7, s 15, s 17 and s 18B consumers retain their distinct statutory scopes.

## 4. Proof, source and verification evidence

- U-253 maps the canonical s 1 parent source unit to the typed harassment communication model.
- U-317 provides the semantic revalidation of the communication parent and its harassment consumer.
- `source/dva-section1-communication-definition-consumer-audit-2026-12-28.md` classifies all 105 singular/plural line-level hits and records the non-electronic/electronic and generic-context boundaries.
- B1 source records reconcile the s 1 communication and electronic-communication definitions, s 5B/5C, s 7, s 15, s 17 and s 18B source contexts.
- Positive/negative regressions cover the paragraph (c) delivery alternatives, paragraph (d) both content classes, paragraph (h) both alternatives, paragraph (i) both alternatives, missing evidence, wrong event identity and wrong content/event-class pairing.
- Documentation-synchronised exact-head full CI [53306270670](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306270670) passed, including executable model inventory.

## 5. A5 acceptance

- [x] All 40 singular exact-string A5 hits classified by section/context.
- [x] Broader 105/105 singular/plural line-level audit classified, with exact locators and excerpts.
- [x] The s 1 defined non-electronic communication class restricted to the harassment definition.
- [x] Harassment paragraphs (c), (d), (h) and (i) mapped to typed events and separate electronic/non-electronic alternatives.
- [x] Generic s 7 communication and s 18B administrative communication distinguished from the defined class.
- [x] s 5B/s 15/s 17 electronic-communication contexts distinguished from the non-electronic term.
- [x] Positive/negative tests, identity continuity and exact-head full CI recorded.

**Accounting:** U-345 closes the bounded A5 “communication” term. The accepted-term count advances from **28/52 to 29/52**, and the remaining queue decreases from **24/52 to 23/52**. U-078's separate harassment paragraph (a) interpretation hold is unaffected; no paragraph (a) legal construction is inferred. External communications legislation and non-DVA definitions remain opaque.
