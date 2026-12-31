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
| provider-list change-notification manner | s 5B(8)(c) |
| provider-list provision manner | s 5B(8)(d) |

The executable inventory is guarded by three proofs: exact list length (19), duplicate-freedom, and completeness for every constructor of the finite use-site type. These checks prevent a length-only test from concealing an omitted or duplicated constructor.

## Active predicate and evidence contract

Each abstract use-site fact carries a use tag, event identity, matter identity and section 1 prescribed evidence. The predicate requires, whenever the supplied event flag is true:

- the evidence tag to match the expected use-site;
- the event identity to match the event recorded by the consumer;
- the matter identity to match the consumer's matter;
- the embedded section 1 evidence to refer to that same matter; and
- the matter to satisfy the DVA s 1 “prescribed” definition.

The event condition is conditional: the model does not require prescribed-use evidence when its supplied event flag is false. The module includes positive coverage and negative regressions for a mismatched event, a matter-identity mismatch and a matter not shown to be provided for by the DVA s 19 regulation-making power.

**Important integration limitation:** the abstract event flags and identity functions are currently supplied by `DVASection5BPrescribedUseFacts`; they are not yet projected from the operational s 5B structures in `Section5BDirectedParticulars`, `Section5BProviderDuties`, `Section5BRemovalOrderLink` and `Section5BProviderRegisterAndCosts`. Several existing operational predicates still carry standalone `Prop` flags such as `prescribedServiceMethodUsed`, `applicationInPrescribedManner` and `providerInformedOfOutcomeInPrescribedFormAndManner`. Importing this abstract bridge into the core does not, by itself, prove those operational facts satisfy the section 1 definition. The s 5B(2) prescribed-service use is now composed with the actual `DVASection5BDirectionServiceFacts` record through `DVASection5BDirectionServicePrescribedLinked`; the evidence event identity is bound to the direction identity, and the alternative-service branch does not require prescribed-service evidence. A negative theorem rejects evidence tied to another direction. All nineteen s 5B use-site constructors now have accepted operational composition, and the other sections' prescribed uses remain unlinked. Existing booleans must not be treated as section 1 evidence until replaced or composed with the typed record.

## Scope and limitations

- This closes the bounded s 5B “prescribed” use-site inventory and consumer bridge only.
- It does not close the Act-wide A5 search for other uses of “prescribed” in ss 2–19.
- The model does not prove that a real-world regulation or form exists, is valid, current, applicable or was complied with.
- The former legacy `DomesticViolence/` implementation is not active current-Act evidence.
- The DVA's own s 19 reference is retained; external delegated material remains outside the project.

## Verification

The initial negative regressions exposed three Lean proof failures because the fixture record updates were not unfolded in the contradiction proofs. The proof scripts were corrected by unfolding the full fixture and evidence constructors. A subsequent inventory hardening added explicit no-duplicates and all-constructors-covered theorems. Exact-head full CI [53006786138](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53006786138) passed at code head `54695fd3f42dc2ad5cd9051715f53682f73d6ab5`, including full Lean build and executable model inventory.

**Disposition:** the current s 5B use-site inventory and abstract section 1 predicate bridge are implemented and CI-verified. The s 5B(2) prescribed-service use is now operationally joined and CI-verified. The other 18 s 5B use-site constructors and Act-wide prescribed-use reconciliation remain open under A5/U-001/U-002.


## 31 December 2026 — provider application/decision integration correction

The former 19-constructor list incorrectly reused one affidavit-form constructor for both the provider application under s 5B(3)(b) and additional evidence requested under s 5B(4). These are now separate use-sites; the finite inventory has 20 constructors and retains its exact-length, duplicate-free and completeness proofs. `DVASection5BProviderApplicationFacts` carries an `applicationIdentity` distinct from the served direction. `DVASection5BProviderApplicationPrescribedLinked` binds the prescribed application manner and application affidavit form to that identity. `DVASection5BProviderApplicationDecisionPrescribedLinked` binds conditional additional-evidence manner/form and outcome-notice form/manner to the same application transaction. Nine of 20 s 5B uses now have operational joins; 11 remain. Exact-head full CI [53014917685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53014917685) passed at `1af8dc76a2ae805ed3b08b7989dd559659f374aa`. Details: `source/dva-section1-prescribed-s5b-application-decision-join-2026-12-31.md`.


## 31 December 2026 — s 5B(6)(a) removal-order form/manner join

`DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` composes the prescribed removal-order form and manner with the same active removal-order identity. Both evidence records are checked for use-site, event, matter and s 1 qualification. Wrong-event and wrong-matter regressions cover both requirements. Exact-head full CI [53015888694](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53015888694) passed at `6092242010894f306a16cb28f3161b41c7f58351`. Nine of 20 s 5B use-sites are now operationally joined; 11 remain. Source: `source/dva-section1-prescribed-s5b-removal-order-join-2026-12-31.md`.


## 31 December 2026 — s 5B(6)(a) prescribed removal-order join — ACCEPTED

Added `DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` and imported it into `DomesticViolenceActCore.lean`. The wrapper composes the existing `DVASection5BRemovalOrderTargetQualifies` operational record with section 1 prescribed evidence for both the removal-order form and manner. Both evidence event and matter identities are bound to the actual `removalOrderIdentity`. Four negative theorems reject a substituted form event, form matter, manner event or manner matter. Regulation and form contents remain opaque.

Exact-head full CI [53015888694](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53015888694) passed at `6092242010894f306a16cb28f3161b41c7f58351`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Updated s 5B position:** nine of twenty use-site constructors have operational joins: s 5B(2) direction-service manner; six s 5B(3)(b)–(4) application/decision uses; and s 5B(6)(a) removal-order form and manner. Eleven remain. The wider Act-wide prescribed-use audit, 93-rule semantic review and 720-unit bidirectional traceability exercise remain open.


## Current disposition — 31 December 2026

The finite inventory contains 19 distinct use-site constructors, all 19 operationally joined. The unsupported s 5B(4)(b) prescribed-form affidavit row has been removed: the provider's additional evidence is by affidavit, but its form is not prescribed. The s 5B(6)(c) prescribed-form affidavit is the court's request instrument; the provider's additional evidence is by affidavit. Full mapping: `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md`. Exact-head CI [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) passed at `1d67fd793cf7b6fc9372309270701ec3ba77e43c`.
