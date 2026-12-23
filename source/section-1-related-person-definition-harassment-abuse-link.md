# Section 1 "related person" definition → harassment and related-person abuse forms

**Checklist:** A5 — definition-to-operative-use reconciliation  
**DVA anchor:** s 1(1), definitions of "harassment" and "related person abuse", substituted by Act 14 of 2021 s 2, GG 45824, printed folios 6–8 (harassment) and 8 (related person abuse, read with "related person" at p. 14).  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023.

## Statutory connection

The harassment definition permits a related person as the target only in the following/watching/stalking/pursuing/accosting and loitering limbs. The other harassment routes concern the complainant. The related-person-abuse definition contains four distinct routes, each of which identifies a related person and requires that the action can in the circumstances be regarded as causing harm to the complainant.

## Lean consumer link

Updated `HarassmentFacts` with complainant identity and optional related-person evidence. `HarassmentTargetDefinitionLinked` requires a related-person target to satisfy `IsRelatedPersonByStatutoryDefinition` relative to the complainant; complainant-targeted routes require no related-person evidence. The non-following/loitering harassment mechanisms remain complainant-only.

Replaced the unqualified combined target proposition in `RelatedPersonAbuseFacts` with four explicit route constructors, a typed related-person record and the statutory complainant-harm capability condition. Every route now requires the target's s 1 related-person qualification relative to the same complainant.

## Regressions

Harassment positives cover related-person following and loitering and the complainant-only route. Negatives reject missing related-person evidence, evidence relative to another complainant, and use of a related-person target in a complainant-only property-interference route.

Related-person-abuse positives exercise all four statutory routes with qualifying family/household evidence. Negatives reject a record tied to another complainant and a person satisfying none of the statutory definition routes. The complainant-harm capability condition remains independently required.

## Boundaries

The model does not determine the underlying facts of family/household membership, the court's close-relationship evaluation, the reasonableness/belief thresholds, or whether the conduct is capable of harming the complainant. It formalises their typed dependencies. No shared-residence requirement is added to the related-person definition. The 52-term reconciliation and A1/A2/A3 dependencies remain open.

**Status:** verified. Exact-head CI passed in [run 51386327020](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51386327020) for code head `f7d7e6af14a99ac5efe661036111ffb515c9550a`, including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full build and executable model inventory.
