# Current Act s 1 harassment — typed communication evidence consumers

**Date:** 31 December 2026  
**Current statutory scope:** DVA s 1(1), definitions of “communication”, “electronic communication” and “harassment”, paragraphs (c), (d), (h) and (i).  
**Status:** accepted at exact-head full CI.

## Defect addressed

The harassment model previously represented communication and electronic-communication events with untyped propositions. That did not guarantee that each statutory alternative consumed the corresponding DVA-defined communication class or the same item of evidence.

## Current model

`DVAActOnly/Harassment.lean` now uses `DVASection1HarassmentCommunicationEvidence`, with a typed communication class, event kind and item identity. Its `QualifiesFor` relation preserves the statutory distinctions:

- paragraph (c): repeated sending/delivery of a DVA communication and leaving a communication for discovery;
- paragraph (d): unauthorised access to a communication versus an electronic communication;
- paragraph (h): electronic disclosure to the complainant versus a non-electronic communication received by the complainant;
- paragraph (i): electronic disclosure to another person versus a non-electronic communication made available to another person.

The harassment facts link the selected evidence identity to the communication-event identity. Electronic routes additionally require the DVA electronic-communication qualification and same disclosed-communication identity. The communication class retains the statutory information/ideas qualification and does not admit an electronic communication as an ordinary communication.

## Regression coverage

The module contains positive and negative regressions for the relevant event classes, including wrong class/event pairings, missing or mismatched evidence, electronic disclosure identity continuity, and the distinct paragraph (h)/(i) alternatives. The current harassment predicate consumes the typed evidence rather than relying on the former untyped proposition alone.

## Verification

Exact-head full CI [52992231847](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52992231847) passed at code head `ee955c74886ebf6c15461c79c285b21095eb9e9a`, including full Lean build and executable model inventory. U-084 is resolved as a bounded s 1 model-to-operative-use correction. Whole s 1 source/semantic/reverse-traceability review and independent legal review remain separate project gates.
