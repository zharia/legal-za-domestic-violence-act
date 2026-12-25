# Section 1 “coercive behaviour” and “controlling behaviour” — B1/B2 reconciliation

**Date:** 24 December 2026  
**Primary authority:** Domestic Violence Amendment Act 14 of 2021, s 2, Government Gazette 45824, printed p. 4 for “coercive behaviour” and printed p. 6 for “controlling behaviour”; official enacted text as recorded in the existing Gazette collation.  
**Existing exact collation:** `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`.  
**Scope:** two adjacent s 1(1) definitions; this note does not claim completion of A1, B1, B2 or A5.

## 1. Source hierarchy and B1

### “Coercive behaviour”

Canonical parent: `DVA:s1-def:L135:coercive-behaviour` (Act 14/2021 s 2, printed p. 4).

The definition is one unnumbered definition parent. Its sentence contains two alternatives joined by “or”; it contains no enacted lettered paragraph children. The first route concerns compelling or forcing the complainant to abstain from conduct they have a lawful right to do. The second concerns compelling or forcing the complainant to do conduct they have a lawful right to abstain from doing. The direction and its corresponding lawful-right condition are inseparable parts of each route.

### “Controlling behaviour”

Canonical parent: `DVA:s1-def:L146:controlling-behaviour`.

The definition parent has four enacted paragraph children:
- `DVA:s-1:L149:a` — isolating the complainant from sources of support;
- `DVA:s-1:L151:b` — exploiting the complainant’s resources or capacities for personal gain;
- `DVA:s-1:L153:c` — depriving the complainant of means needed for independence, resistance or escape;
- `DVA:s-1:L155:d` — regulating the complainant’s everyday behaviour.

The parent’s introductory effect condition is controlling: behaviour towards the complainant must have the effect of making the complainant dependent on, or subservient to, the respondent. The word “includes” makes the four examples inclusive, not an exhaustive closed set. The enacted terminal “or” before paragraph (d) is preserved.

The existing B1 locator rows were reclassified and validated; no new source-unit rows were added. The nested-source ledger count remains 663. The two definitions are separate parents and must not be merged merely because they are adjacent forms in the domestic-violence taxonomy.

## 2. B2 semantic audit and Lean changes

### Coercive behaviour

The former `CoerciveBehaviourFacts` representation used one generic lawful-right proposition. That abstraction could not show whether the right condition belonged to the abstention route or the compelled-action route.

It is now represented by `CoerciveBehaviourRoute`, with two constructors:
- `forcedAbstention`: compulsion/force paired with the complainant’s lawful right to do the conduct from which they are made to abstain;
- `forcedAction`: compulsion/force paired with the complainant’s lawful right to abstain from the conduct they are made to do.

`CoerciveBehaviourQualifies` checks the two conditions within the selected constructor. This prevents cross-matching a lawful-right fact from one direction with compulsion in the other. The model does not add an intent, repetition, relationship-duration or separate harm requirement to this constituent definition. The paragraph (j) residual harm/reasonable-belief condition remains inside `ResidualConductQualifies`; it is not a global conjunct in `DomesticViolenceDefinitionQualifies`.

Regression coverage:
- each statutory route qualifies when both of its own conditions hold;
- each route fails when compulsion/force is absent;
- each route fails when its corresponding lawful-right condition is absent.

### Controlling behaviour

The former model represented “dependent on, or subservient to” as one opaque boolean and required a mechanism constructor from the four listed examples. That mechanism field inadvertently made the inclusive examples exhaustive and compulsory.

The model now records the two effects separately and qualifies on their disjunction:
`makesComplainantDependentOnRespondent ∨ makesComplainantSubservientToRespondent`.

The four statutory examples are retained as a list of optional mechanism evidence. The list can contain multiple examples or be empty where other behaviour produces the statutory effect. A listed example without the required effect does not qualify by itself.

Regression coverage:
- dependence alone qualifies;
- subservience alone qualifies;
- the statutory mechanism examples can be recorded without changing the effect gateway;
- an example with neither statutory effect does not qualify;
- the effect can qualify with no listed mechanism, preserving the open “includes” formulation.

## 3. Boundaries and outstanding work

- The model is a structured semantic representation, not an automated factual finding that a person was coerced, dependent or subservient.
- Whether a particular act is a lawful right or a lawful abstention remains a fact-and-law determination supplied to the model; this increment does not decide contested substantive rights.
- The definition-level predicates remain distinct from the residual paragraph (j) harm/reasonable-belief condition; that threshold is not imposed globally on these forms.
- At the time of this initial B1/B2 note, no operative consumer link was claimed. A subsequent A5 increment now links the typed allegation to s 4(1) and the typed prima facie evidence to s 5(2), including direct-respondent and third-party attribution. See `source/section-1-domestic-violence-consumer-links-sections-4-and-5-2026-12-24.md`. Wider cross-section use reconciliation remains part of A5.
- The four controlling examples are preserved as statutory examples; this note does not claim that every real-world mechanism has been exhaustively catalogued.
- Existing Gazette page-image collation is relied upon; no fresh page-image inspection is claimed in this increment.

## 4. Verification

Lean changes are in `DomesticViolence/Definitions.lean` and the positive/negative regressions are in `DomesticViolence/Verification.lean`. The initial close-relationship exact-head CI failure was separately diagnosed: the executable inventory failed at two regression simplifications because `CriteriaConsidered` was not unfolded. The proof lists were corrected. The final exact-head CI for the combined code changes must pass both the full Lean build and executable model inventory before this tranche is accepted.

This is a bounded B1/B2 increment only. It does not complete the 31-new-definition exact-text audit, the full 52-term cross-section use audit, A1 source currency, A3 s 6A commencement evidence, or independent South African legal review.
