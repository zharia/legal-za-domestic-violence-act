# DVA section 1(2)(a)–(b) — third-party harassment remedy and concurrent application — 27 December 2026

## Enacted text

Act 14 of 2021, section 2, substituted DVA section 1 in full and inserted subsection (2)(a)–(b).

Paragraph (a) provides that the DVA does not prevent a complainant from applying for relief in terms of the Protection from Harassment Act 2011 where:
- a third-party actor committed an act;
- if that act were committed by a respondent, it would amount to domestic violence against the complainant; and
- the act constitutes harassment in terms of the referenced Act.

Paragraph (b) provides that a complainant may, simultaneously with an application for a protection order under DVA section 4, also apply for the paragraph (a) relief against a third-party actor.

## DVA-only formalisation

Added `DVAActOnly/ThirdPartyHarassmentRelief.lean`, integrated into `DomesticViolenceActCore`.

### Paragraph (a)

The model requires a DVA-qualified third-party actor, same complainant/actor identities, actual commission by the actor (kept distinct from the section 1(1) "committed or allegedly committed" definition route), the DVA counterfactual that the act would amount to domestic violence if committed by a respondent, and an opaque qualification that the act constitutes harassment under the external Act expressly named by the DVA.

The output is a typed **non-preclusion** consequence. It does not grant, determine or formalise the external relief.

### Paragraph (b)

The model requires the paragraph (a) qualification, the same complainant and third-party actor, a DVA section 4 protection-order application, the paragraph (a) relief application, and simultaneity. The output is a typed permission for the concurrent application; it does not determine the merits of external relief.

## Regressions

Positive/negative fixtures cover actual commission, the DVA counterfactual, the opaque external harassment qualification, the section 4 application, paragraph (a) relief application and simultaneity.

## Scope boundary

No Protection from Harassment Act content is imported, defined or formalised. Its reference remains one opaque proposition, exactly as permitted by the DVA-only mandate. No external remedy, procedure or legal test is modelled.

## Verification

The module is integrated into the core and executable inventory. Exact-head full CI is pending.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable exposes the s 1(2)(a) non-preclusion and s 1(2)(b) concurrent-application rules. Exact-head full CI [52176677591](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52176677591) passed at code head `de29b5f51624009bbdbca2ca75ce94cdbbf18f05`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
