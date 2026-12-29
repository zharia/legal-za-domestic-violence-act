# DVA section 1 domestic-relationship route consumer audit — 29 December 2026

**Source:** Domestic Violence Act 116 of 1998, s 1(1), definition of “domestic relationship”, including paragraphs (a)–(f). Exact source/version basis is retained in `source/section-1-exact-gazette-collation.md` and `source/section-1-statutory-text-collation.md`.

## Six statutory routes

The Act-only route inventory in `DVAActOnly/Relationships.lean` preserves all six distinct alternatives:

1. married under law, custom or religion;
2. cohabiting in the nature of marriage;
3. parenthood or parental responsibility;
4. family relationship by consanguinity, affinity or adoption;
5. engagement, dating, customary, or actual/perceived intimate relationship;
6. close relationship together with shared/formerly shared residence.

The routes are alternatives, not cumulative conditions. The close-relationship route is distinct: it requires a court assessment and shared/formerly shared residence.

## Route-specific evidence and consumers

- **Parent/parental responsibility:** `DVASection1ParentChildDomesticRelationshipQualifies` binds the same child identity for both parties, the DVA under-18 status at the relevant time, and each party's parent/parental-responsibility evidence. Positive and negative child-identity, age and party-link regressions are present.
- **Close relationship/shared residence:** the assessment binds the same complainant/respondent identities, records the criteria considered and court conclusion, and requires shared/formerly shared residence. Positive and negative same-party and missing-assessment regressions are present.
- **Marriage, cohabitation, family relationship, engagement/dating/customary/intimate relationship:** added positive and negative route-specific regressions so each alternative is independently executable and a route label alone cannot satisfy an absent fact.

The common `DVASection1DomesticRelationshipEstablished` predicate is consumed by direct complainant qualification, the respondent/complainant definition link, elder-abuse qualification, third-party attribution, and the downstream s 4 application and ss 5–6 protection-order evidence links. These consumers bind the same complainant/respondent identities through the evidence records.

## Reserved legal issue — U-083

The close-relationship criterion language remains provisional. The current model records the five statutory criteria, requires a non-empty set to have been considered and requires the court's evaluative conclusion. Whether “with regard to” requires broader collective consideration of all five criteria remains reserved for legal review under U-083. This note does not close that issue or convert the five criteria into cumulative positive-evidence gates.

## Verification

Implementation commit for the added route-specific positive/negative regressions: `2417655e87c5106047cd85e883b10a42e9ae3ca9`. Exact-head full CI is pending; no acceptance claim is made for the new tests. Existing parent-child and close-relationship links remain as previously verified.


## Exact-head verification

Full CI [52435092410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52435092410) passed at code head `2417655e87c5106047cd85e883b10a42e9ae3ca9`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The added positive/negative route regressions are accepted. U-083 remains open and is not waived by this test pass.
