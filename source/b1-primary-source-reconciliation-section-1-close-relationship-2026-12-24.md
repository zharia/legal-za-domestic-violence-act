# B1 primary-source reconciliation — section 1 “close relationship”

**Date:** 24 December 2026  
**Provision:** Domestic Violence Act 116 of 1998, s 1(1), definition of “close relationship”  
**Amending authority:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed folio 4  
**Commencement:** unresolved from the permitted Act/amending-Act text. Act 14 of 2021 s 28(1) subjects commencement to proclamation; the proclamation is outside the permitted corpus and is not used to establish an effective date.  
**Status:** B1 parent/child hierarchy validated against the official Gazette. The exact collation matches. B2 interpretation remains reserved under U-083.

## 1. Primary-source wording and exact collation

Act 14 of 2021, s 2 substitutes s 1 and inserts the following definition:

> “close relationship” means a relationship between the complainant and any other person, which the court, with regard to the following criteria:
>
> (a) The degree of trust between the persons;
>
> (b) the level of each person’s dependence on, and commitment to, the other person;
>
> (c) length of time the relationship has existed;
>
> (d) frequency of contact between the persons; or
>
> (e) the degree of intimacy between the persons,
>
> may consider as a close relationship of a person with the complainant;

Permitted source: Act 14 of 2021, s 2, GG 45824 (printed folio 4). The existing exact-text collation records identical wording, punctuation, capitalisation and paragraph structure. This tranche reuses that collation and its Gazette-page coverage; it does not claim a fresh page-image inspection. No external proclamation is used to establish commencement.

## 2. Canonical B1 hierarchy

Parent source unit: `DVA:s1-def:L120:close-relationship`.

The five labelled paragraphs are children of that definition parent, not independent definitions or five sibling parent-level rules:

| Child | Existing locator ID | Enacted subject |
|---|---|---|
| (a) | `DVA:s-1:L123:a` | Degree of trust |
| (b) | `DVA:s-1:L125:b` | Each person's dependence on, and commitment to, the other |
| (c) | `DVA:s-1:L127:c` | Length of time the relationship has existed |
| (d) | `DVA:s-1:L129:d` | Frequency of contact |
| (e) | `DVA:s-1:L131:e` | Degree of intimacy |

All five existing locator rows are retained and promoted from provisional parent candidates to validated children of `DVA:s1-def:L120:close-relationship`. No new locator rows are added; the B1 ledger remains 663 rows.

The enacted “or” between paragraphs (d) and (e) is preserved. The unusual syntax “which the court, with regard to the following criteria: … may consider” is also preserved exactly. The criteria are internal components of the definition, not a statutory list of five separately provable factual elements.

## 3. Legal-effect and route boundaries

The definition supplies a judicially evaluative way of characterising a relationship between the complainant and another person. It does not, standing alone, establish every other statutory status or consequence.

Two uses must remain distinct:

1. **Domestic relationship, s 1(1)(f):** the close-relationship category additionally requires that the persons share or shared the same residence. The residence condition belongs to this domestic-relationship limb; it is not imported into the definition of “close relationship” itself.
2. **Related person:** the “related person” definition separately includes a person in a close relationship with the complainant. Its close-relationship alternative does not acquire the s 1(1)(f) shared-residence condition. Family and household membership remain independent alternatives.

The court's evaluation is an input to the model, not automated fact-finding. The model does not purport to decide whether the evidence justifies a judicial conclusion in a real case.

## 4. Lean correction and regression coverage

The existing model already separated evidence relating to the five criteria from whether criteria were considered and from the court's evaluative conclusion. It also correctly kept shared/former shared residence in the s 1(1)(f) domestic-relationship route.

The audit identified one over-constraint: `CloseRelationshipJudicialAssessment.Valid` required all five `*CriterionConsidered` propositions to hold. The enacted wording does not expressly say that each of the five criteria must invariably be considered in every case. Treating all five as mandatory cumulative gates risks adding a condition not stated in the definition.

The model has therefore been revised provisionally:
- `CriteriaConsidered` records a non-empty selection from the five listed criteria;
- `Valid` requires at least one criterion to inform the assessment and a positive court evaluation;
- positive evidence for every criterion is not required;
- the domestic-relationship route continues to require shared/former-shared residence;
- the related-person route continues not to import that residence requirement.

Regression examples now cover (i) a single considered criterion with the remaining four unconsidered, (ii) no criterion considered, (iii) no positive evidence for the criteria despite a recorded judicial evaluation, and (iv) the separate shared-residence and related-person boundaries.

**Interpretive reservation:** “with regard to the following criteria” may be argued to require a broader collective consideration than the minimum one-or-more model. The final legal effect of the list and its terminal “or” must be resolved by reasoned South African legal review. U-083 records this. The revised predicate is a transparent provisional formalisation, not a claim that this interpretive question is settled.

## 5. Acceptance and remaining work

- [x] Confirm the definition in Act 14/2021 s 2, GG 45824, printed folio 4.
- [x] Confirm the exact existing transcription/collation.
- [x] Correct the commencement record: effective date unresolved from permitted Act/amending-Act text; no proclamation imported.
- [x] Validate the definition parent and five labelled child units.
- [x] Preserve the enacted “or” before paragraph (e) and the exact grammatical construction.
- [x] Keep the court's evaluation distinct from positive evidence for each factor.
- [x] Keep the s 1(1)(f) shared-residence condition separate from the close-relationship definition and the related-person route.
- [x] Remove the unsupported all-five-considered model gateway and add positive/negative regressions.
- [ ] Obtain legal disposition of U-083 on the required scope of judicial consideration.
- [ ] Complete all remaining s 1 definition source parents, child hierarchies, temporal/version checks and operative consumer joins.
- [ ] Complete A1 source-currency/discrepancy disposition, B2 semantic acceptance, A5 operative-use coverage and independent legal review.

**This closes the bounded B1 source hierarchy tranche and corrects a provisional B2 model over-constraint. It does not close U-083, A1, B1, B2, A5 or the Act as a whole.**


## Typed domestic-relationship consumer refinement — 24 December 2026

`DomesticRelationshipEvidence` now carries an optional typed
`CloseRelationshipJudicialAssessment`. The s 1(1)(f) branch of
`DomesticRelationshipEstablished` requires a present, valid assessment as
well as the separate shared/formerly-shared-residence condition. The
`DomesticRelationshipResidenceDefinitionLinked` consumer additionally binds
the qualifying residence and same-party `ResidenceRelation`. Verification
rejects a bare Boolean flag even when residence evidence is otherwise valid.
The related-person alternative continues to require a valid assessment
without importing the domestic-relationship residence condition.

This is a B2/A5 consumer refinement; it does not alter the exact B1 hierarchy
or settle U-083. Exact-head CI remains pending.


**Model refinement:** the former `courtConsidersCloseRelationship : Prop` field
has now been removed from `DomesticRelationshipEvidence`. The close route
uses the typed `closeRelationshipAssessment : Option
CloseRelationshipJudicialAssessment` as its sole judicial-evaluation input.
A present `Valid` assessment and shared/formerly-shared residence are both
required. Verification now rejects absence of that typed assessment despite
otherwise valid residence evidence. This removes the possibility of
contradictory Boolean and typed-assessment inputs. Exact-head full CI passed in [run 51655691226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51655691226) for code head `20c983461e9a83604d9fe38384dc367f8bdc2268`, including the executable model inventory.


## DVA-only Lean alignment — 28 December 2026

`DVAActOnly/Relationships.lean` now uses a five-constructor criterion type, combining paragraph (b)'s dependence and commitment language into one criterion. The assessment records criterion evidence separately, records a non-empty selection of criteria considered, and retains the court's evaluative conclusion. This is the provisional U-083 approach described above; it does not require all five criteria to be considered or positive evidence for each. The s 1(1)(f) shared/former-shared residence requirement remains outside the close-relationship definition itself and is imposed only by the domestic-relationship consumer. The related-person consumer does not acquire that residence condition.

Core projection and executable inventory were added. Exact-head full CI [52227809782](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227809782) passed at code head `80da50a78da224a1a2af8b9eab8ee598f556ef81`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. U-083 remains open; this is not a legal determination of the exact scope of judicial consideration.
