# Section 1 complainant/respondent definitions → section 19(1)(c) legal-aid recipients

**Date:** 25 December 2026  
**Checklist:** A5 — definition-to-operative-use reconciliation  
**DVA anchors:** s 1(1), definitions “complainant” and “respondent”; s 19(1)(c), substituted by Act 14 of 2021 s 25.  
**Primary sources:** Act 14/2021, GG 45824, s 2 printed pp. 4–6 and s 25 printed pp. 60–62; commencement 14 April 2023 under Proclamation R.117/2023, GG 48419. Existing exact collations: `source/section-1-complainant-respondent-third-party-definitions.md`; `source/sections-19-19a-exact-gazette-collation.md`.

## Gap

The substituted s 19(1)(c) names complainant and respondent as two of five alternative legal-aid recipient classes. `Section19LegalAidRecipient` already enumerates both, but the recipient identity was not joined to the corresponding DVA section 1 definition assessment. The enum therefore represented the category label without verifying the same person against the DVA definition.

## Implementation target

For `.complainant`, require a `ComplainantDefinitionAssessment` whose `person` equals `recipientIdentity` and whose `Qualifies` proposition holds. This preserves the principal complainant and child-in-care routes and their underlying relationship/allegation conditions. For `.respondent`, require a `RespondentDefinitionAssessment` whose `person` equals `recipientIdentity` and whose `Qualifies` proposition holds. This preserves direct commission OR use of a third-party actor as the two respondent-definition alternatives.

These links apply only to the selected recipient class. The other recipient routes remain independent. The regulation-making power remains permissive, subject to appropriate case, State expense, Legal Aid South Africa consultation and protection-order-application purpose; it is not an automatic individual entitlement.

## Regressions

Positive complainant and respondent cases; wrong-recipient identity; absent definition evidence; complainant assessment without the principal allegation; respondent assessment with neither personal act nor third-party use; and independence of child, disability and older-person recipient routes.

## Boundaries

Identity tokens correlate the same model person; they do not authenticate real-world identity. The older-person route remains a separate external qualification dependency. This note does not import or formalise external legal aid policy or procedure.


## Accepted implementation

`Section19LegalAidScopeFacts` now carries optional complainant and respondent definition assessments. The selected recipient route requires its assessment person to equal `recipientIdentity` and its `Qualifies` proposition to hold. The complainant principal-allegation and child-in-care alternatives and the respondent direct-act OR third-party-use alternatives remain intact. The other recipient classes do not activate these gates.

Regressions cover positive routes, absent evidence, identity mismatch, missing principal allegation and a respondent with neither personal act nor third-party use. The positive respondent case specifically exercises third-party use. Exact-head full CI passed for code head `3c4473ce3b28fa73443d74a7ee018a98561b7600` in [run 51817055464](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51817055464), including the executable model inventory. U-098 is resolved. The Older Persons Act age/class qualification remains external and is not claimed as formalised here.
