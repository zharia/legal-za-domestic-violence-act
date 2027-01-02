# Section 1 definition audit — close relationship and domestic relationship

**Text reference:** repository DVA transcription for navigation only, read against Act 116 of 1998 and Act 14 of 2021 s 2. The consolidated PDF is not treated as an independent permitted source. Commencement of the relevant amendment remains unresolved because Act 14 s 28(1) refers to proclamation and proclamations are outside scope.  
**Audit date:** 19 December 2026.

## Close relationship — s 1(1)

The definition states that the court, with regard to five criteria, may consider a relationship between the complainant and another person to be a close relationship:

| Criterion | Source locator |
|---|---|
| Degree of trust | s 1(1), definition “close relationship”, para (a) |
| Each person's dependence on and commitment to the other | para (b) |
| Length of time the relationship has existed | para (c) |
| Frequency of contact | para (d) |
| Degree of intimacy | para (e) |

These are evaluative criteria for a court, not five cumulative factual elements. A model which required evidence proving every criterion as a positive fact would impermissibly convert a multi-factor judicial evaluation into an all-elements threshold. The formalisation therefore separates (1) evidence relating to each factor, (2) whether each factor was considered, and (3) the court's evaluative determination.

## Domestic relationship — s 1(1)(f)

The close-relationship route to a “domestic relationship” separately requires that the persons share or shared the same residence. The model therefore does not treat a judicial close-relationship determination, without shared or former shared residence, as sufficient under this particular limb.

The other domestic-relationship categories in s 1(1)(a)–(e) remain separate and are not made subject to the shared-residence requirement that applies to the close-relationship category in para (f).

## Lean implementation

DomesticViolence/Model.lean adds:
- CloseRelationshipEvidence for evidence relating to each criterion;
- CloseRelationshipJudicialAssessment for consideration of all five factors and the court's conclusion;
- CloseRelationshipDomesticRoute for the additional shared/former-shared-residence condition;
- projections proving the judicial conclusion and shared-residence condition are necessary.

DomesticViolence/Verification.lean includes a negative-boundary regression: no positive factor evidence is supplied, but all five criteria are considered and the court determines the relationship is close. The model accepts that judicial determination; it does not require every factor to be affirmatively proved. A second regression confirms the shared-residence condition.

## Source

Permitted enacted source: Act 14 of 2021, s 2, GG 45824, printed folio 4. The model records a judicial determination as an input and does not decide whether the evidence justifies that conclusion in an actual case. No external consolidated Act, proclamation or other instrument is relied upon.


The route object is also bound to the complainant and respondent identities in the underlying DomesticRelationship value. The Verification suite accepts a matching-party route and rejects a route whose respondent identity differs from the relationship record. This prevents a close-relationship finding for one pair from being reused to establish the statutory relationship for another pair.


## Updated B1/B2 disposition — 24 December 2026

The primary Gazette collation and canonical parent/child hierarchy are now recorded in `source/b1-primary-source-reconciliation-section-1-close-relationship-2026-12-24.md`. The five paragraph labels (a)–(e) are children of the one definition parent. The earlier implementation's `Valid` predicate required every `*CriterionConsidered` field to be true. That was stronger than the enacted text expressly states and has been replaced by a provisional non-empty selection from the listed criteria plus the court's evaluative conclusion. No positive evidence for every factor is required. The exact legal scope of “with regard to the following criteria” and the terminal “or” remains reserved under U-083; independent South African legal review is required. The shared/former-shared-residence condition remains confined to s 1(1)(f), not imported into the related-person close-relationship alternative.

## Consumer-boundary refinement — 24 December 2026

The domestic-relationship evidence record now carries an optional
`CloseRelationshipJudicialAssessment`. For the s 1(1)(f) route, the
`DomesticRelationshipEstablished` predicate requires a present assessment satisfying `CloseRelationshipJudicialAssessment.Valid`
and shared/formerly-shared residence. The former untyped Boolean field was
removed so the route has one canonical judicial-assessment input. The section 4 complainant and respondent
relationship links consume `DomesticRelationshipResidenceDefinitionLinked`,
which also requires a qualifying residence and a same-party
`ResidenceRelation` for that route. A missing typed assessment fails even where the residence evidence is
otherwise complete; a regression covers that boundary.

The related-person close-relationship alternative continues to consume the
same typed judicial assessment but does **not** inherit the s 1(1)(f)
shared-residence condition. Its family and household alternatives remain
independent. The definition's five criteria remain a provisional non-empty
consideration model; U-083 remains open for legal review of the exact scope
of “with regard to the following criteria” and the terminal “or”.

This is a consumer-strengthening refinement, not a new source collation and
not a claim that a real court's assessment or underlying evidence has been
authenticated. Exact-head full CI passed in [run 51655691226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51655691226) for code head `20c983461e9a83604d9fe38384dc367f8bdc2268`, including the executable model inventory.


## Court-assessment party identity correction — 27 December 2026

The earlier close-relationship model recorded a valid court evaluation but did not bind the assessment itself to the two people whose relationship was being evaluated. The surrounding domestic-relationship and related-person records carried party identities, but the nested judicial assessment did not. A valid assessment about different people could therefore be reused in a consumer record.

`CloseRelationshipJudicialAssessment` now carries optional correlation identities for the assessed complainant and other person. Its generic `Valid` predicate remains an assessment-quality predicate; statutory consumers additionally require `ConcernsParties` to match the relevant pair. The domestic-relationship s 1(1)(f) route binds the assessment to the same complainant/respondent and retains shared/formerly-shared residence. The related-person route binds the assessment to the same complainant/person but deliberately does not acquire a shared-residence condition.

The correction adds same-party projection theorems and updates positive close-route fixtures for s 1 domestic relationship, the respondent relationship bridge, related-person status, and s 7/s 9 consumers. Existing tests of the evaluative five-factor structure remain unchanged; this does not decide whether the statutory factors are exhaustive/cumulative or resolve U-083.

**Code commits:** Model.lean `e548ce92c2206dbc980ade9b39cb89062cbc8afa`; Definitions.lean `b8463e6741d55af1c71d6b7ea3bc7d4aeb734b0e`; Verification.lean / exact code head `1aaf9401f9552405f61864eeb10ac6abccd18017`.

**Verification:** exact-head full CI [52156748150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52156748150) is in progress. The prior global run for s 1(2)(a)–(b) passed the full Lean build but failed executable inventory in two separate Regulation 35 Legal Aid fixtures; that unrelated issue remains recorded and is not silently treated as accepted verification.


## Court-assessment party identity — exact-head verification (27 December 2026)

CloseRelationshipJudicialAssessment now records the assessed complainant and other person. The domestic-relationship route requires the exact complainant/respondent pair and shared/formerly-shared residence; related-person status requires the exact complainant/related-person pair without importing a residence requirement. Wrong-party regression cases were added. The close-relationship code and tests are included in the full legacy verification run [52157767061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157767061), which passed all stages. The current Act-only core workflow [52158046272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52158046272) also passed.


## DVA-only Lean alignment — 28 December 2026

The current `DVAActOnly/Relationships.lean` implementation now has five criteria, with dependence and commitment combined as paragraph (b). It separates evidence, criteria considered and the court's conclusion; uses a non-empty selection provisionally; does not require all criteria or positive evidence for each; binds the assessment to the same parties; and keeps shared residence confined to s 1(1)(f). Exact-head full CI [52227809782](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227809782) passed at `80da50a78da224a1a2af8b9eab8ee598f556ef81`. U-083 remains unresolved.

## Active DVA-only model and U-083 boundary — 2 January 2027

The active current-law model is `DVAActOnly/Relationships.lean`: `DVASection1CloseRelationshipCriterion`, `DVASection1CloseRelationshipAssessment`, `DVASection1CloseRelationshipAssessmentConcernsParties` and `DVASection1CloseRelationshipAssessmentValid`. Parent source unit: `DVA:s1-def:L120:close-relationship`; children: L123(a), L125(b), L127(c), L129(d), L131(e). The legacy `DomesticViolence/Model.lean` is not current-law acceptance evidence. U-083 remains open; the non-empty-factor/court-conclusion treatment is provisional, not a final legal interpretation.


## U-369 — explicit U-083 alternatives — 2 January 2027

The active model now represents two candidate readings of “with regard to the following criteria” and the terminal “or”: all five criteria considered, or one or more criteria considered. The existing non-empty-subset reading remains the provisional compatibility default. Both readings require the court's evaluative conclusion; neither requires positive evidence on every factor. The same-party binding and the separate shared-residence rule for domestic-relationship para (f) are unchanged.

The active core exposes the two-entry interpretation inventory and the provisional default; Main prints the count and labels. Corrected exact-head full CI [53338575465](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53338575465) passed all gates. U-083 remains a qualified legal interpretation hold; no external case law or secondary statute is imported.
