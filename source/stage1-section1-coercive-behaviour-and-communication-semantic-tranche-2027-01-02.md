# Section 1 semantic tranche U-316/U-317 — coercive behaviour and communication

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53306050636](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306050636) passed  
**Scope:** Two detailed definition-parent source units.

## U-316 — coercive behaviour

Canonical source unit: `DVA:s1-def:L135:coercive-behaviour`. Active module: `DVAActOnly/CoerciveBehaviour.lean`. Full source and consumer record: `source/stage1-section1-coercive-behaviour-source-unit-2027-01-02.md`.

The definition retains two alternatives: compelling/forcing the complainant to abstain from something they have a lawful right to do; OR compelling/forcing them to do something they have a lawful right to abstain from doing. Each branch requires compulsion/force and its own matching lawful-right condition. Positive and negative fixtures cover both branches and missing compulsion/force. Proof anchors are `dva_s1_coercive_behaviour_has_two_alternatives`, `dva_s1_coercive_behaviour_requires_compulsion_or_force`, `dva_s1_coercive_behaviour_abstention_route_requires_lawful_right_to_do`, and `dva_s1_coercive_behaviour_action_route_requires_lawful_right_to_abstain`.

The definition itself does not identify the actor; attribution remains at the separate respondent/third-party evidence link. The lawful-right condition remains an opaque input; no external test is imported.

## U-317 — communication

Canonical source unit: `DVA:s1-def:L138:communication`. Active typed model: `DVAActOnly/Harassment.lean` and `DVAActOnly/ElectronicCommunication.lean`. Full source and consumer record: `source/stage1-section1-communication-source-unit-2027-01-02.md`.

The definition is expressly scoped to the definition of harassment. It separates the non-electronic communication class from the separately defined electronic-communication class. The harassment event branches preserve repeated sending/placement, unauthorised access, disclosure to the complainant, communication received by the complainant, disclosure to another person, and communication made available to another person. Class-specific predicates and cross-class negative regressions prevent electronic evidence from satisfying the non-electronic route or vice versa; event identity is retained between the harassment evidence and communication record.

The definition is not applied to every use of the word “communication” elsewhere in the Act. In particular, s 7(1)(gA)'s “making available any communication” remains a distinct opaque order term and does not import the harassment-specific definition. External communications legislation is not imported.

## Acceptance and accounting

- [x] Two canonical definition-parent nodes identified.
- [x] Existing active DVA-only predicates and typed consumers identified.
- [x] Positive/negative branch evidence and identity boundaries recorded in the underlying source records.
- [x] Historical exact-head CI evidence exists for each implementation/source record.
- [x] Current combined documentation-synchronised exact-head full CI [53306050636](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306050636), including executable model inventory.

**Accounting correction:** U-316/U-317 provide supplemental semantic revalidation of the two definition-parent nodes already counted in the accepted U-252/U-253 baseline. Their stronger proof/test evidence is accepted, but they do not add two new nodes to the 184-node numerator or 720-unit numerator. This does not close global A5, source/effective-interval questions, Batch 16A–16F, legal holds or independent review.
