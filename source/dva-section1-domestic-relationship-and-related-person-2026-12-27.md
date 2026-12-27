# DVA section 1 domestic relationship and related person — 27 December 2026

## Scope

This module models only the DVA's section 1 definitions. It does not import external relationship, family, marriage, adoption or procedural rules.

## Domestic relationship

DVAActOnly/Relationships.lean enumerates the six statutory routes:

1. married under any law, custom or religion;
2. lives or lived together in a relationship in the nature of marriage, although not married;
3. are parents of a child or have parental responsibility for a child;
4. family members related by consanguinity, affinity or adoption;
5. engaged, dating or in a customary, actual or perceived romantic, intimate or sexual relationship of any duration; or
6. a court-assessed close relationship together with shared or formerly shared residence.

Each route requires evidence for that route; a route label alone does not establish a domestic relationship. The close-relationship assessment is bound to the same complainant/respondent identities and requires the court to consider trust, dependence, commitment, duration, frequency of contact and intimacy before determining that the relationship is close. The assessment factors are considerations, not cumulative substantive characteristics of the relationship. The shared-residence condition is separately required for the domestic-relationship route.

## Related person

DVASection1RelatedPersonEstablished represents the DVA's family-member, household-member or court-assessed close-relationship routes. The close-relationship assessment is bound to the same complainant/related-person identities. Unlike the domestic-relationship route, this related-person definition does not add a shared-residence requirement.

## Regressions

Fixtures cover a valid marriage route, rejection of a close-relationship route without a court assessment, a valid close-relationship route with all statutory factors considered and shared residence, rejection of an assessment concerning a different person, and a household-member related-person route.

## Verification

DVAActOnly.Relationships built successfully in exact-head workflow 52162964542. The same run subsequently failed in Section2AFunctionaryReporting because the designated-functionary example needed to unfold DVASection2A1DesignationValid. That proof correction is in commit efdfd761702f28da648e64bd347732dd557036d7; exact-head run 52163060055 is queued.
