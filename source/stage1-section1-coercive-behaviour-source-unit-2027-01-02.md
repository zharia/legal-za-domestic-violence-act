# Section 1 “coercive behaviour” — source-unit and consumer reconciliation

**Issue:** U-252  
**Date:** 2 January 2027  
**Canonical source unit:** `DVA:s1-def:L135:coercive-behaviour`  
**Implementation:** `DVAActOnly/CoerciveBehaviour.lean`, `DVAActOnly/DomesticViolenceUmbrella.lean`, `DVAActOnly/RespondentDomesticViolenceEvidenceLink.lean`, `DomesticViolenceActCore.lean`, `Main.lean`  
**Status:** ACCEPTED — implementation and documentation-synchronised exact-head full CI passed.

## Source and legal boundary

The definition is inserted by Act 14 of 2021, s 2; exact Gazette wording and collation are recorded in `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`, GG 45824, printed pp. 4 and 6. The operative DVA definition contains two alternatives:
1. compelling or forcing the complainant to abstain from something they have a lawful right to do; or
2. compelling or forcing the complainant to do something they have a lawful right to abstain from doing.

Act 14/2021 s 28(1) makes commencement proclamation-dependent. Under the binding source mandate, proclamations are historical provenance only; the effective interval remains unresolved. No external legal-right test is imported.

## Active model and proof/test evidence

`DVAActOnly/CoerciveBehaviour.lean` now identifies the canonical source unit in its module comment. Its two mechanism constructors remain distinct. `DVASection1CoerciveBehaviourQualifies` requires compulsion/force plus the lawful-right condition corresponding to the selected mechanism. Existing proof/test anchors include:
- `dva_s1_coercive_behaviour_has_two_alternatives`;
- `dva_s1_coercive_behaviour_requires_compulsion_or_force`;
- `dva_s1_coercive_behaviour_abstention_route_requires_lawful_right_to_do`;
- `dva_s1_coercive_behaviour_action_route_requires_lawful_right_to_abstain`.

Positive and negative fixtures cover both alternatives, their matching lawful-right conditions and missing compulsion/force. The two-route inventory is exposed through `act_only_core_s1_coercive_behaviour_inventory`; the active core also exposes that this form does not invent a separate actor identity. `Main.lean` now prints the canonical source-unit ID and alternative count.

## Consumer and actor boundary

The definition is consumed as a constituent domestic-violence form through the DVA-only umbrella and typed complainant-evidence bridges in the s 4 allegation and s 5 interim-order routes; s 6 capture evidence also uses the form. The section 1 definition itself does not identify the actor. The model therefore does not add an actor identity to `DVASection1CoerciveBehaviourFacts`; respondent/third-party attribution remains at the separate DVA respondent-evidence-link layer. The zero-literal-hit disposition outside s 1 is recorded in `source/section-1-zero-hit-definition-use-disposition.md`; a textual search miss is not treated as absence of an operative typed consumer.

## Acceptance boundary

This tranche reconciles one definition-parent source unit and its existing active model/proof/consumer bridges. It does not close the complete per-occurrence audit for the “coercive behaviour” term or A5/U-157 globally. The opaque lawful-right condition, commencement, remaining section 1 nodes, Batch 16A–16F, source/commencement holds and independent legal review remain open.

Implementation commits: `a4411a7a` (canonical source-unit annotation), `5b78068b` (executable inventory output). Exact-head full CI [53251707125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251707125) passed at implementation/source head `f4197725643684ea169bcf3c6432729e39e6bc81`, including executable model inventory. Documentation-synchronised head `792a77af8a21df2226070f5fdadd8069d2bd841f` passed exact-head full CI [53251998295](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251998295), including executable model inventory. U-252 is accepted.


## U-316/U-317 current integrated verification — 2 January 2027

The current combined documentation-synchronised exact-head full CI [53306050636](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306050636) passed, including the complete Lean build and executable model inventory. The source-parent nodes remain accepted with their existing semantic and consumer boundaries. No additional statutory interpretation is introduced.
