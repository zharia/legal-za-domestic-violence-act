# Section 1 disability definition

**Primary source:** Domestic Violence Act 116 of 1998, s 1(1), official Justice consolidation updated to GG 48419 of 14 April 2023.  
**Audit date:** 19 December 2026.

## Statutory elements

“Disability” means a moderate to severe limitation of a person's ability to function or perform daily activities as a result of an impairment in one of six categories:
1. physical;
2. sensory;
3. communication;
4. intellectual;
5. mental; or
6. psychological.

The definition therefore requires (i) an impairment within the enumerated categories, (ii) a moderate or severe limitation of functioning or daily activities, and (iii) a causal connection between the impairment and that limitation. A mild limitation is outside the stated severity threshold.

## Lean implementation

Model.lean adds the DVA-specific impairment and limitation-severity enumerations, a six-category list with a cardinality theorem, and DisabilityDefinitionAssessment. The assessment keeps the limitation and causal link explicit rather than inferring them merely from the impairment category.

Verification.lean includes a positive sensory/moderate limitation case and a negative case where no functioning/daily-activity limitation exists.

## Source locator

Official Justice consolidated Act, s 1(1), definition “disability”, lines 165–167:
https://justice.gov.za/legislation/acts/1998-116.pdf

The model does not determine clinical or functional facts. The severity of a limitation, its effect on functioning/daily activities, and its causal relationship to the impairment remain evidence inputs.
