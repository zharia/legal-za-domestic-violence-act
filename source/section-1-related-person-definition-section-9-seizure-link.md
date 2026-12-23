# Section 1 "related person" definition → section 9(1) weapon-seizure grounds

**Checklist:** A5 — definition-to-operative-use reconciliation  
**DVA anchors:** s 1(1), "related person"; s 9(1)(a)–(b), substituted by Act 14 of 2021 s 15, GG 45824, printed pp. 50–52.  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023.  
**Primary source:** `source/section-9-exact-gazette-collation.md`, "Seizure of weapons".

## Statutory connection

Section 9(1)(a) includes a related person among the persons whom the respondent threatens or expresses an intention to kill or injure. Section 9(1)(b) includes a related person among those whose best interests may be affected by the respondent's possession of the weapon, subject to the listed respondent-related causes. Both alternatives require the court to be satisfied on the evidence before it.

The related-person status is relative to the complainant under the section 1 definition. The other statutory target alternatives remain distinct: the respondent themself, a person in the domestic relationship, or another person. This link does not force those alternatives through the related-person definition.

## Lean consumer link

Added `Section9RelatedPersonSeizureDefinitionLink` and `Section9RelatedPersonSeizureDefinitionLinkedCompliant` in `ProtectionOrders.lean`. The link:
- distinguishes the related-person target branch for s 9(1)(a) from the related-person best-interests branch for s 9(1)(b);
- requires each asserted branch to carry its own typed `RelatedPersonDefinitionEvidence`;
- requires that evidence to satisfy `IsRelatedPersonByStatutoryDefinition` relative to the same proceeding complainant;
- requires an asserted related-person ground to be included in the corresponding aggregate s 9 seizure ground; and
- preserves the generic ground for the other statutory target categories without inventing related-person evidence for them.

The two related-person branches may concern different persons; the Act does not require a single target across both grounds. The model does not decide the underlying threat, mental state, inclination to violence or intoxicant facts.

## Regressions

Positive cases cover family membership under paragraph (a), household membership under paragraph (b), and the court-assessed close-relationship route. The close-relationship case contains no shared-residence condition. Negative cases reject missing related-person evidence, evidence tied to a different complainant, and a related-person assertion not represented in the aggregate statutory ground. A boundary case accepts a generic threat ground without related-person evidence, preserving the distinct "any other person" alternative.

## Boundaries

This is the section 9(1) related-person definition-use link only. It does not alter the section 9 SAPS-member actor qualification, weapon classification/custody, clerk referral, Firearms Control Act interface, or court's evidentiary satisfaction. Other "related person" uses, including s 8(5), remain separately open. A5 and A1/A2/A3 remain partial.

**Status:** verified. Exact-head CI passed in [run 51382450022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51382450022) for code head `1a46510fc3649ffbe533904eeb97f596ba039a4f`, including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full build and executable model inventory.
