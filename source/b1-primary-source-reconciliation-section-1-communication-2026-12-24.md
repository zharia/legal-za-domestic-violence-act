# Section 1 “communication” — B1 source reconciliation and A5 use gap

**Date:** 24 December 2026  
**Primary authority:** Domestic Violence Amendment Act 14 of 2021, s 2, Government Gazette 45824, printed folio 4; existing exact Gazette collation.  
**Exact-text record:** `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`.

## 1. B1 hierarchy

Canonical parent: `DVA:s1-def:L138:communication`.

The s 1(1) “communication” definition is one unnumbered definition parent. It has no enacted lettered paragraph children. Its “includes” examples—letter, text, photo, video recording and audio recordings—are internal examples, not separately labelled source units. The definition expressly excludes an “electronic communication”. The parent’s express qualification that it is “referred to in the definition of ‘harassment’” is part of its statutory scope.

The exact wording in the existing Act 14/2021 s 2 collation matches the current transcription. The parent locator is validated; no B1 rows were added.

## 2. B2 definition-level assessment

Existing Lean representation:
- `NonElectronicCommunicationContent` distinguishes the named examples and a residual “other information or ideas” category;
- `CommunicationQualification` records that the content is used to impart information or ideas and whether it is an electronic communication;
- `IsDvaCommunication` requires use to impart information or ideas and excludes an electronic communication.

This captures the core definition: the class is not limited to the named examples, and electronic communication remains a separate statutory class. Existing positive/negative regressions include a qualifying audio recording and rejection of an item marked as electronic communication.

No change to this predicate is made in this tranche. It does not independently establish that a communication was sent, received, disclosed or made available; those are event facts in the operative harassment provisions.

## 3. A5 consumer-link gap — U-084

The defined term expressly points to harassment, but the current `HarassmentFacts` model represents several communication events with untyped propositions, including:
- repeated sending/delivery of “communications” in the s 1 harassment paragraph (c) route;
- unauthorised access to a complainant’s communication or electronic communication in paragraph (d);
- causing the complainant to receive a communication in paragraph (h), as distinct from disclosing an electronic communication to the complainant;
- making a communication available to another person concerning the complainant in paragraph (i), as distinct from disclosing an electronic communication.

The paragraph (h) and (i) alternatives expressly distinguish the defined non-electronic “communication” from “electronic communication”. The current booleans do not force the appropriate typed qualification or preserve each statutory alternative's class. This is a concrete A5/B2 gap, not a source-text discrepancy.

U-084 requires a bounded typed evidence link from the section 1 communication and electronic-communication definitions into the relevant harassment event routes. It must preserve:
1. the non-electronic versus electronic distinction;
2. the paragraph (h) “disclose electronic communication OR cause receipt of communication” alternatives;
3. the paragraph (i) “disclose electronic communication OR make communication available” alternatives;
4. the paragraph (d) unauthorised-access alternatives;
5. the paragraph (c) repeated-delivery “communications” category;
6. same-item identity between the typed content and the event/disclosure record.

Do not collapse the statutory alternatives into one generic communication flag. Do not add an electronic-service requirement to the non-electronic route, or treat electronic communications as within the defined non-electronic term.

## 4. Boundary

The existing s 7(1)(gA) typed communication link is a separate consumer and does not discharge the harassment consumer audit. The present note validates the B1 parent and records the existing B2 predicate, while leaving U-084 open for the operative-use correction. A5 remains partial. The existing Gazette page-image collation is relied upon; no fresh page-image inspection is claimed.


## U-084 implementation — typed harassment communication evidence (24 December 2026)

`DomesticViolence/Definitions.lean` now defines `HarassmentCommunicationContent`, `HarassmentCommunicationEvent` and `HarassmentCommunicationEvidence`. Each evidence record carries an item identity, a typed non-electronic or electronic content qualification, and the statutory event alternative. `HarassmentCommunicationEvidenceLinked` requires the event identity in `HarassmentFacts` to match the evidence identity and requires the content class to qualify under the relevant section 1 definition.

The harassment routes now preserve:
- paragraph (c): repeated sending/delivery of a non-electronic communication versus leaving a non-electronic communication for discovery; package/other-object routes remain separate and are explicitly named as such;
- paragraph (d): unauthorised access to either a defined non-electronic communication or an electronic communication;
- paragraph (h): disclosure of an electronic communication to the complainant OR causing the complainant to receive a non-electronic communication;
- paragraph (i): disclosure of an electronic communication to another person OR making a non-electronic communication available to another person concerning the complainant.

Regressions now exercise the paragraph (c) alternatives, both paragraph (d) content classes, both paragraph (h) alternatives, both paragraph (i) alternatives, missing evidence, wrong event identity and a wrong content/event-class pairing. The broad delivery booleans have been renamed to make clear that they represent package/other-object events, not an untyped communication bypass.

**Verification:** code head `589b32077c2cf98d12295769a150f732fbb356b7` has passed whitespace, proof-hole, Lake and full formalisation build stages in exact-head CI [51647360579](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647360579); the executable model inventory was still running at this note update. Do not close U-084 until the complete job passes.


## Final U-084 code state — 24 December 2026

The final implementation distinguishes the statutory harassment paragraph (c) delivery alternatives as separate events: repeated sending/delivery of a non-electronic communication, and leaving a non-electronic communication for discovery. Package/other-object events remain independent booleans explicitly named for those item classes. Paragraph (d) accepts typed non-electronic or electronic communication access. Paragraph (h) accepts electronic disclosure to the complainant OR non-electronic receipt by the complainant. Paragraph (i) accepts electronic disclosure to another person OR non-electronic availability to another person. Every typed event is linked to a matching communication item identity.

The first CI attempts exposed incomplete simplification sets: the regressions had not unfolded the typed communication qualification predicates. Those proof lists were corrected in code head `f0024a42b079b4cb1e3005c1ac5131c08371632c`. Exact-head CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) was queued at this update; U-084 remains open until its full model inventory passes.


**Disposition — RESOLVED (bounded communication-to-harassment tranche), 24 December 2026.** Exact-head CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) passed at code head `f0024a42b079b4cb1e3005c1ac5131c08371632c`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The typed event/content classes and identity join are now accepted for the identified paragraph (c), (d), (h) and (i) routes. This closes U-084 only; it does not close all harassment semantics or the wider A5 52-term consumer audit.
