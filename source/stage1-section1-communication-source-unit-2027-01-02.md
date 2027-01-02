# Section 1 “communication” — canonical source-unit and typed harassment-consumer mapping

**Issue:** U-253  
**Date:** 2 January 2027  
**Canonical source unit:** `DVA:s1-def:L138:communication`  
**Implementation:** `DVAActOnly/Harassment.lean`, `DVAActOnly/ElectronicCommunication.lean`, `DomesticViolenceActCore.lean`, `Main.lean`  
**Status:** ACCEPTED — implementation and documentation-synchronised exact-head full CI passed.

## Source and scope

The DVA definition is expressly “referred to in the definition of harassment”. It covers anything used to impart information or ideas, including letter, text, photo, video recording, audio recording and other means, but excludes an electronic communication. Exact source/Gazette collation and the current transcription comparison are recorded in `source/section-1-electronic-disclosure-emergency-relief-audit.md` and `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`.

The term's statutory scope is not expanded to every occurrence of the word “communication” elsewhere in the Act. In particular, s 7(1)(gA)'s “making available any communication” order term remains a separate opaque identity and does not import the harassment-only section 1 definition.

## Typed model and operative uses

`DVAActOnly/Harassment.lean` now identifies the canonical source unit in its module comment. The model separates:
- `DVASection1HarassmentCommunicationClass.communication` for the non-electronic section 1 class;
- `DVASection1HarassmentCommunicationClass.electronicCommunication` for the separately defined electronic-communication class, with typed DVA electronic-communication evidence;
- the distinct harassment event branches for repeated sending/placement, unauthorised access, disclosure to the complainant, communication received by the complainant, disclosure to another person and communication made available to another person.

The qualification predicate prevents either class from satisfying the other class's event. Event identity is preserved between the harassment evidence and the communication record. Existing cross-class negative regressions and event-continuity tests are retained.

## Source-unit and reverse-traceability disposition

The parent definition maps to the two typed communication classes and the harassment event constructors in `DVAActOnly/Harassment.lean`; the module is imported into the active core. `Main.lean` now prints `DVA:s1-def:L138:communication` in the executable source-unit inventory.

The literal “communication” use sites within the harassment definition are the non-electronic branches in paragraphs (c), (d), (h) and (i); the corresponding electronic alternatives remain distinct. The zero-literal-hit use disposition and source-first consumer audit remain linked in `source/section-1-zero-hit-definition-use-disposition.md` and `source/dva-section1-communication-definition-consumer-audit-2026-12-28.md`. The section 7(1)(gA) term remains outside this definition's expressly limited scope.

## Interpretation and acceptance boundary

No external communications legislation, regulations, prescribed form or general non-DVA definition is imported. The electronic class uses the DVA's own electronic-communication definition and typed DVA disclosure predicate.

This tranche maps one definition parent and its harassment-specific consumer classes; it does not close the complete per-occurrence A5 audit or all section 1 source units. External source/version and commencement reconciliation and independent legal review remain open.

Existing model/consumer exact-head full CI [52283035544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52283035544) passed the non-electronic/electronic cross-class regressions, harassment model and section 7 consumer. U-253's source-unit annotation and executable inventory commits are `7d779a3c` and `3eb55d64`; exact-head full CI [53252134519](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53252134519) passed at source head `4da37cacc0866cb1ab883dfe6623c930cd36dc98`, including executable model inventory. Documentation-synchronised head `a41ccec231ca58bedad6b33814c2c9116bb826a7` passed exact-head full CI [53252641597](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53252641597), including executable model inventory. U-253 is accepted.


## U-316/U-317 current integrated verification — 2 January 2027

The current combined documentation-synchronised exact-head full CI [53306050636](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306050636) passed, including the complete Lean build and executable model inventory. The source-parent nodes remain accepted with their existing semantic and consumer boundaries. No additional statutory interpretation is introduced.
