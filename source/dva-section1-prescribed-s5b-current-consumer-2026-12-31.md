# Current DVA s 1 “prescribed” definition — s 5B consumer coverage

**Date:** 31 December 2026  
**Scope:** Current operative DVA s 1 definition of “prescribed” and its 19 enumerated s 5B form/manner uses.  
**Active implementation:** `DVAActOnly/Definitions.lean`, `DVAActOnly/Section5BPrescribedDefinitionLink.lean`, integrated through `DomesticViolenceActCore.lean`.

## Current statutory rule

The DVA definition makes a matter “prescribed” only where it is provided for by a regulation made under DVA s 19. The model captures only that DVA-internal source condition. It does not model, import, authenticate or assess the contents, validity, commencement or operation of any regulation or prescribed form.

## Current s 5B use-site inventory

The active finite type `DVASection5BPrescribedUse` enumerates 19 use-sites:

| Use-site | Current DVA provision |
|---|---|
| direction form | s 5B(1)(b) |
| information-furnishing manner | s 5B(1)(b) |
| information affidavit form | s 5B(1)(b) |
| direction-service manner | s 5B(2) |
| provider-application manner | s 5B(3)(b) |
| provider-application affidavit form | s 5B(3)(b) |
| provider-application additional-evidence manner | s 5B(4)(b) |
| provider-application outcome-notice form | s 5B(4)(d) |
| provider-application outcome-notice manner | s 5B(4)(d) |
| removal-order form | s 5B(6)(a) |
| removal-order manner | s 5B(6)(a) |
| provider-challenge manner | s 5B(6)(b) |
| provider-challenge affidavit form | s 5B(6)(b) |
| challenge additional-evidence manner | s 5B(6)(c) |
| challenge additional-evidence affidavit form | s 5B(6)(c) |
| challenge outcome-notice form | s 5B(6)(d) |
| challenge outcome-notice manner | s 5B(6)(d) |
| provider-list compilation/change-notification manner | s 5B(8)(c) |
| provider-list provision manner | s 5B(8)(d) |

The executable inventory is guarded by three proofs: exact list length (19), duplicate-freedom, and completeness for every constructor of the finite use-site type. These checks prevent a length-only test from concealing an omitted or duplicated constructor.

## Active predicate and evidence contract

Each use-site carries a use tag, event identity, matter identity and section 1 prescribed evidence. The consumer predicate requires, whenever the corresponding statutory event occurs:

- the evidence tag to match the expected use-site;
- the event identity to match the event recorded by the consumer;
- the matter identity to match the consumer's matter;
- the embedded section 1 evidence to refer to that same matter; and
- the matter to satisfy the DVA s 1 “prescribed” definition.

The event condition is conditional: the model does not require prescribed-use evidence for a form/manner event that did not occur. The module includes positive coverage and negative regressions for a mismatched event, a matter-identity mismatch and a matter not shown to be provided for by the DVA s 19 regulation-making power.

## Scope and limitations

- This closes the bounded s 5B “prescribed” use-site inventory and consumer bridge only.
- It does not close the Act-wide A5 search for other uses of “prescribed” in ss 2–19.
- The model does not prove that a real-world regulation or form exists, is valid, current, applicable or was complied with.
- The former legacy `DomesticViolence/` implementation is not active current-Act evidence.
- The DVA's own s 19 reference is retained; external delegated material remains outside the project.

## Verification

The initial negative regressions exposed three Lean proof failures because the fixture record updates were not unfolded in the contradiction proofs. The proof scripts were corrected by unfolding the full fixture and evidence constructors. A subsequent inventory hardening added explicit no-duplicates and all-constructors-covered theorems. The exact-head full CI run is recorded in the current checklist and README once the latest run completes.

**Disposition:** bounded s 5B implementation accepted only after exact-head full CI passes. Act-wide prescribed-use consumer reconciliation remains open under A5/U-001/U-002.
