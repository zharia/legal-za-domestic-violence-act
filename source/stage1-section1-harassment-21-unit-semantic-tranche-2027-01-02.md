# Stage 1 section 1 semantic tranche — harassment (21 source units) — U-306

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53304206928](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304206928) passed  
**Parent:** `DVA:s1-def:L361:harassment`  
**Source hierarchy:** `source/stage1-section1-harassment-source-units-2027-01-02.md`  
**Semantic source record:** `source/dva-section1-harassment-2026-12-27.md`  
**Operative consumer record:** `source/dva-section1-harassment-operative-consumer-2026-12-29.md`  
**Typed communication correction:** `source/dva-section1-harassment-typed-communication-evidence-2026-12-31.md`

## Denominator

The semantic tranche covers 21 source units: one unnumbered definition parent, nine top-level paragraphs (a)–(i), and eleven nested Roman units. The source-unit IDs and exact hierarchy are defined in U-265; this tranche does not flatten the nested children into siblings.

## Unit-by-unit semantic disposition

| Source unit | Enacted distinction preserved | Active predicate/model evidence |
|---|---|---|
| Definition parent | Harassment is the nine-paragraph definition, represented as ten operative mechanisms because paragraph (a) has two routes. | `DVASection1HarassmentQualifies`; exact nine-paragraph and ten-mechanism inventories. |
| (a) | Unreasonable following/watching/stalking/pursuing/accosting OR unreasonable loitering near a listed relevant place; related-person targeting is confined to this paragraph. | Two distinct mechanisms, five relevant-place classes, related-person/complainant/target identity links, unreasonable-conduct theorem. |
| (a)(i) | Following/watching/stalking/pursuing/accosting route. | `followingWatchingStalkingPursuingAccosting`; unreasonable conduct and target identity. |
| (a)(ii) | Loitering outside/near a listed place. | `loiteringNearRelevantPlace`; place-class inventory and belief-scope parameter. |
| (b) | Repeated contact by a DVA electronic communications service. | `repeatedElectronicServiceContact`; repetition and DVA service qualification. |
| (b)(i) | Conversation need not ensue. | Explicit non-requirement clarifier; positive regression without a conversation. |
| (b)(ii) | Information need not be conveyed. | Explicit non-requirement clarifier; positive regression without conveyed information. |
| (c) | Repeated sending/delivery OR leaving packages/communications/objects for discovery/attention. | `repeatedSendingOrDeliveryOrPlacement`; DVA communication and typed item/event identity. |
| (d) | Unauthorised access to communication OR electronic communication. | `unauthorisedAccessToCommunication`; actual event/category matching and same-item identity; cross-class negative regressions. |
| (e) | Monitoring/tracking movements, activities or associations without consent. | `nonConsensualMonitoringOrTracking`; absence-of-consent theorem and positive/negative regressions. |
| (f) | Unauthorised entry into exclusive part of joint residence OR other complainant property. | `unauthorisedEntryIntoExclusiveArea`; two alternatives and no-permission theorem. |
| (g) | Unreasonable interference with property exclusively used by or in the complainant's possession. | `unreasonableInterferenceWithProperty`; exact property nexus and reasonableness theorem; no imported vested-interest alternative. |
| (h) | Disclosure to or communication received by complainant, with one of three statutory effects. | `abusiveCommunicationToComplainant`; typed communication class, event and effect alternatives. |
| (h)(i) | Abusive/degrading/offensive/humiliating effect. | Distinct disclosure-effect constructor. |
| (h)(ii) | Sexual integrity/dignity effect. | Distinct disclosure-effect constructor. |
| (h)(iii) | Belief of harm/property damage. | Distinct disclosure-effect constructor. |
| (i) | Disclosure/making available to another person concerning complainant, with one of four statutory effects. | `abusiveCommunicationMadeAvailableToAnother`; typed communication class, event and effect alternatives. |
| (i)(i) | Private-nature information. | Distinct disclosure-effect constructor. |
| (i)(ii) | Sexual integrity/dignity effect. | Distinct disclosure-effect constructor. |
| (i)(iii) | Abusive/degrading/offensive/humiliating effect. | Distinct disclosure-effect constructor. |
| (i)(iv) | Belief of harm/property damage. | Distinct disclosure-effect constructor. |

## Source/model and regression evidence

`DVAActOnly/Harassment.lean` contains the ten mechanism constructors, nine paragraph constructors, typed communication evidence and item/event identity, separate non-electronic and electronic communication classes, five relevant-place classes, and positive/negative regressions for repetition, consent, permission, reasonableness, communication type, event matching, identity and disclosure effects. `DVAActOnly/HarassmentSourceUnits.lean` supplies exact paragraph and mechanism image proofs, nested paragraph-(a), (b), (h) and (i) inventories, and preserves the paragraph (a) belief-scope ambiguity. The module is imported into `DomesticViolenceActCore`; Main's executable inventory reports the source-unit mappings.

The harassment definition is consumed through the DVA domestic-violence umbrella and typed complainant/respondent qualification; a positive s 5(2) paragraph-(e) regression carries the same harassment evidence into the interim-order prima-facie gateway. The source-specific audit records the section 4 and ss 5–6 generic consumer chain.

## Interpretation and commencement boundary

U-078 remains open: the trailing “which inspires the belief” clause in paragraph (a) has two recorded syntactic readings (common scope over both paragraph-(a) alternatives, or nearest-antecedent scope over loitering only). The model exposes both; this tranche does not choose between them. The Act 14/2021 s 2 commencement interval remains unresolved under the permitted Act-only corpus; no proclamation-derived effective date is asserted. External service qualification and other delegated/external content remain opaque under the DVA-only boundary.

## Verification

U-265 source hierarchy and mapping passed documentation-synchronised full CI [53273554055](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273554055). The current whole-repository code head `c534b48efbb14d326c8d583cdf1bbb9c27b4ea41` passed exact-head full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including the DVA-only import boundary, whitespace, proof-hole scan, pinned Lean toolchain, complete Lean build and executable model inventory. The documentation-synchronised head `9cb8c5e9809139064a93af70d8e998840fcf4e3a` passed exact-head full CI [53304206928](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304206928), including executable model inventory. U-306 is accepted.

## Quantification

U-306 adds 21 accepted detailed semantic source units. The prior detailed semantic-tranche ledger was 62/184; with this tranche it becomes **83/184 (45.11%)**, leaving **101/184** detailed section 1 units outside accepted semantic tranches. This is not the global A5 per-occurrence acceptance numerator, and it does not resolve U-078 or independent legal review.


## U-370 — active-core exposure of U-078 alternatives — 2 January 2027

The active core now exposes exact inventory equality, duplicate-freedom and the common-scope provisional default for the two paragraph-(a) belief readings. Main identifies the two alternatives and the unresolved U-078 hold. Exact-head full CI [53339522281](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53339522281) passed. The Act 14/2021 s 2 commencement interval remains unresolved under the permitted Act-only corpus; no proclamation date is asserted.
