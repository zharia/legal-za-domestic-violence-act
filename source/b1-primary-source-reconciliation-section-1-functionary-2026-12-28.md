# B1 primary-source reconciliation — DVA section 1(1) "functionary"

**DVA anchor:** s 1(1), definition of "functionary"  
**Amendment:** Act 14 of 2021 s 2  
**Primary source:** GG 45824, printed p. 10  
**Exact-text source:** `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`, §2  
**Status:** exact Gazette/current-transcription match; detailed Act-only model and s 2A/s 2B consumer linkage accepted in exact-head full CI 52185898417.

## Enacted hierarchy

One unnumbered definition parent, with two sibling paragraphs:
- (a) six named classes: medical practitioner; health care personnel; social worker; public health establishment official; educator; care giver.
- (b) any other person designated in terms of DVA s 2A(1).

No subparagraphs are created beneath either paragraph. Seven routes are represented in total.

## Semantic decomposition

The model preserves each textual qualification instead of treating the six paragraph (a) labels as interchangeable:
- medical practitioner: registration under the named external Act;
- health care personnel: a nested typed record requires the named external definition AND membership of a category/class designated as a functionary under a DVA s 18B directive, with identity binding;
- public health establishment official: a nested typed record requires employment by an establishment qualifying under the DVA's referenced definition AND membership of a category/class designated by the Director-General: Health under a DVA s 18B directive; both conditions are cumulative and identity-bound.
- educator: the DVA's own educator definition;
- social worker and care giver: opaque classification inputs because the DVA definition supplies no further internal test;
- paragraph (b): DVA s 2A(1) designation, reusing the internal designation model.

## Integration boundary

The detailed evidence type is integrated into the Act-only core and its s 2A/s 2B/reporting-protection consumers. The public-health-official branch consumes the dedicated nested facts type and requires both cumulative DVA definition conditions. No external enactment or directive content is formalised.


Exact-head full CI [52185898417](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52185898417) passed at `dc277f6c888d32621527b1fddf24ba3bb68bc57f`.


The nested health-care-personnel definition and functionary integration passed exact-head full CI [52186339431](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52186339431).


The nested health-care-personnel model is accepted in exact-head full CI [52186339431](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52186339431).


## Public-health official nested qualification acceptance

The dedicated `DVASection1PublicHealthEstablishmentOfficialFacts` record is consumed by the functionary route. Employment under the referenced public-health-establishment definition AND DG: Health designation under a DVA s 18B directive are cumulative. The nested person identity must equal the functionary identity. Positive and negative regressions cover both gates. Exact-head full CI [52191541882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52191541882) passed at `a7f3b314d22ecf5b2bed4786f23bc8bdb4dd3e48`.


## Care-giver branch refinement

The care-giver paragraph (a) route now consumes the nested DVA care-giver definition, including strict age, recipient class and identity, and the daily-needs/substantial-contact alternative. Section 2A reporting uses the typed functionary evidence. Exact-head full CI [52193812557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52193812557) passed.
