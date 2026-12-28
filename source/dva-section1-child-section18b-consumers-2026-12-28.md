# DVA section 1 “child” → section 18B(2) minimum topics — 28 December 2026

## Statutory source

The source is DVA s 1(1), defining a child as a person under the age of 18 years, and s 18B(2)(a), (b) and (d), inserted by s 24 of Act 14 of 2021 with effect from 14 April 2023.

Section 18B(2) expressly requires directives to provide for:
- services to a complainant who is a child, a person with a disability or an older person — paragraph (a);
- the manner in which a functionary must deal with such a complainant to protect them against further domestic violence — paragraph (b); and
- assistance that an attending SAPS member or peace officer must provide to a complainant and affected children — paragraph (d).

The subsection says “without limiting the scope” of the directives. The eight-topic inventory is therefore a statutory minimum, not a closed list.

## Formalisation

`DVAActOnly/Section18BDirectives.lean` now defines `dvaSection18BChildRelatedTopics` as the three minimum-topic constructors that expressly include children. It defines `DVASection18BChildTopicCoverageForDVAChildClass` by requiring:
1. `DVASection1Child ageInYears` — the DVA's own under-18 definition;
2. provision for the paragraph (a) services topic;
3. provision for the paragraph (b) protective functionary-treatment topic; and
4. provision for the paragraph (d) scene-assistance-to-affected-children topic.

The theorem `dva_s18b_subsection2_child_topics_use_DVA_child_definition` derives that coverage from compliance with all eight minimum topics. Positive and negative examples cover age 17, age 18 and omission of the paragraph (b) topic. `DomesticViolenceActCore.lean` exposes the result through `act_only_core_s18b_child_related_minimum_topics_use_DVA_child_definition`.

No external child-law meaning, care/protection test, regulation, directive content or form is imported. The model represents the DVA's own statutory topic categories only.

## Verification history

The preceding attempted core integration at `8c9114f535df676274958993ea426f23da501d19` failed: the integration theorem referenced the child-topic predicate and inventory before they had been declared. The section 18B module itself built; the core integration did not.

The declarations and core theorem have now been added. Corrected code head: `133523a2d1ff41d0c92c6002e23e1b5888b59d01`. Exact-head full CI [52224698904](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52224698904) is running. This increment is **not accepted** until that run passes the full Act-only checks.

## Remaining A5 work for “child”

This closes only the identified s 18B(2)(a), (b) and (d) class link. Continue the complete source-first inventory of all DVA consumers of “child”, including any further uses discovered in the current Act text. Do not treat the three-topic link as whole-definition closure.
