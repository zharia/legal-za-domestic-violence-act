# DVA section 1 “complainant”, “child” and parent/parental-responsibility relationship — 28 December 2026

## Statutory anchors

- **s 1(1), “complainant”:** a person who is or has been in a domestic relationship with a respondent and who is or has been subjected or allegedly subjected to an act of domestic violence by the respondent, including any child in the care of the complainant.
- **s 1(1), “child”:** a person under 18 years.
- **s 1(1), “domestic relationship”:** includes the route where the parties are the parents of a child or are persons who have or had parental responsibility for that child, whether or not at the same time.
- **s 1(1), “respondent”:** consumes the complainant and domestic-relationship definitions.

## Implementation

### Complainant definition

Added `DVAActOnly/Complainant.lean`.

`DVASection1DirectComplainantQualifies` requires:
1. the person is or has been subjected or allegedly subjected to the act;
2. the DVA domestic-relationship evidence names the same person and respondent;
3. the domestic relationship qualifies under the DVA definition;
4. the typed domestic-violence evidence names the same person; and
5. the typed domestic-violence evidence qualifies under its selected DVA form.

`DVASection1ComplainantEvidence` has a separate `childInCare` route. It requires a child under 18, the child to be in the care of a primary complainant, and that primary complainant to qualify under the direct route. It deliberately does not require separate domestic-relationship or domestic-violence evidence for the child. `DVASection1ComplainantPersonIdentity` returns the child identity for the child-in-care extension; the qualifying primary complainant remains separately represented by the nested primary facts and the respondent-link projections.

### Parent/parental-responsibility domestic-relationship route

Extended `DVAActOnly/Relationships.lean` with `DVASection1ParentChildRelationshipEvidence`. The typed route requires:
- the DVA parent/parental-responsibility relationship route;
- a qualifying DVA child;
- the same child identity named by both parties;
- each party to have been a parent or to have/have had parental responsibility for that same child.

The parties' parent/parental-responsibility status remains evidence propositions. No external parental-responsibility law is imported. The age field is neutral; no time-of-age rule beyond the DVA child definition is added.

### Respondent ↔ complainant definition link

Added `DVAActOnly/RespondentComplainantLink.lean`. It composes the DVA respondent and complainant predicates and binds:
- the same primary complainant person;
- the same respondent;
- the same domestic-relationship evidence.

For the child-in-care route, the respondent's domestic-relationship evidence remains tied to the primary complainant who satisfies the first limb; the child remains the additional child included by the complainant definition. The model does not invent a separate respondent-child domestic relationship or assert that the child personally experienced the underlying act. No event-level act identity is invented where the DVA evidence structures do not provide one.

The separate `DVASection1RespondentParentChildRelationshipLinkQualifies` binds the respondent definition's parent/parental-responsibility route to the same child identity, same domestic-relationship evidence and both parties' parental links. `DVASection1ParentChildComplainantRelationshipLinked` additionally binds that exact same relationship record to the direct complainant evidence, and exposes the common under-18 child and both party links. It is implemented in `DVAActOnly/ParentChildRelationshipComplainantLink.lean` and integrated into the active core.

## Regressions

- Direct complainant: positive same-person relationship and typed domestic-violence evidence; negative subjected/allegedly-subjected flag and complainant/DV identity mismatch.
- Child in care: positive under-18 child in the care of a qualifying primary complainant; negative age 18 and child not in care.
- Parent/parental responsibility: positive same child for both parties; negative different child identities, age 18 and missing parental link for one party.
- Respondent/complainant: positive direct route and positive child-in-care route; negative respondent identity mismatch, primary complainant mismatch and relationship-evidence mismatch.
- Respondent/parent-child: positive same-child link; negative respondent relationship child identity mismatch.

## Verification

Core complainant/parent-child code head `82ea757b207b37ac451f670b7c543cb2fff0d039` passed exact-head full CI [52219112793](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52219112793).

Respondent/complainant composition and mismatch regressions code head `389c5f9eeb421f7fa2ba8f3551fc5b661f358e9b` passed exact-head full CI [52219483645](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52219483645), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## A5 result

The child definition's complainant-in-care, parental domestic-relationship, s 18B child-topic, and identified s 2A/2B/4/5/7/12/19 consumers have explicit DVA-only models. The child-in-care identity projection distinguishes the child from the qualifying primary complainant. The parent/parental-responsibility route is now bound to the same direct-complainant relationship record and the same under-18 child across both parties. Exact-head full CI [52651897426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52651897426) passed the new parent-child complainant link. The child A5 audit remains partial pending complete source/version/effective-interval reconciliation, residual consumer discovery and Stage 1 reverse traceability.
