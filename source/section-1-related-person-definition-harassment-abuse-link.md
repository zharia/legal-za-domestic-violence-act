# Section 1 "related person" definition → harassment and related-person abuse forms

**Checklist:** A5 — definition-to-operative-use reconciliation  
**DVA anchor:** s 1(1), definitions of "harassment" and "related person abuse", substituted by Act 14 of 2021 s 2, GG 45824, printed folios 6–8 (harassment) and 8 (related person abuse, read with "related person" at p. 14).  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023.

## Statutory connection

The harassment definition permits a related person as the target only in the following/watching/stalking/pursuing/accosting and loitering limbs. The other harassment routes concern the complainant. The related-person-abuse definition contains four distinct routes, each of which identifies a related person and requires that the action can in the circumstances be regarded as causing harm to the complainant.

## Lean consumer link

Updated `HarassmentFacts` with complainant identity and optional related-person evidence. `HarassmentTargetDefinitionLinked` requires a related-person target to satisfy `IsRelatedPersonByStatutoryDefinition` relative to the complainant; complainant-targeted routes require no related-person evidence. The non-following/loitering harassment mechanisms remain complainant-only.

Replaced the generic route event proposition in `RelatedPersonAbuseFacts` with four data-bearing route constructors. Each constructor retains its own threat/act and threatened-harm facts; the statutory 'or' alternatives remain disjunctive. The fourth completed-act route also preserves violence OR property damage. The separate statutory complainant-harm capability condition and same-complainant related-person qualification remain mandatory.

## Regressions

Harassment positives cover related-person following and loitering and the complainant-only route. Negatives reject missing related-person evidence, evidence relative to another complainant, and use of a related-person target in a complainant-only property-interference route.

Related-person-abuse positives exercise all four statutory routes with qualifying family/household evidence. Negatives reject a record tied to another complainant and a person satisfying none of the statutory definition routes. The complainant-harm capability condition remains independently required.

## Boundaries

The model does not determine the underlying facts of family/household membership, the court's close-relationship evaluation, the reasonableness/belief thresholds, or whether the conduct is capable of harming the complainant. It formalises their typed dependencies. No shared-residence requirement is added to the related-person definition. The 52-term reconciliation and A1/A2/A3 dependencies remain open.

**Status:** verified. Exact-head CI passed in [run 51386327020](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51386327020) for code head `f7d7e6af14a99ac5efe661036111ffb515c9550a`, including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full build and executable model inventory.


## Route-element increment — 25 December 2026

The four route constructors now carry route-specific event evidence rather than relying on a single undifferentiated `specifiedThreatOrActForRoute` proposition. Paragraphs (a)–(c) preserve the two alternative threatened-harm modes as a disjunction; paragraph (d) preserves completed physical violence OR property damage. The overall capability-of-harming-the-complainant condition remains cumulative and is not confused with the alternative event elements.

Regressions now prove each alternative independently and reject paragraph (a) without either threatened-harm mode and paragraph (d) without either completed-act mode. The exact-head full CI passed in [run 51771861073](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771861073) at code head `67a95ffc0d7e9756c59c4a2662b14e9f371fbbaf`.


## Combined verification — 25 December 2026

The related-person consumer links and route model are included in the full passing Lean build and executable inventory: [run 51771861073](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771861073), code head `67a95ffc0d7e9756c59c4a2662b14e9f371fbbaf`.
