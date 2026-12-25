# Section 19(1)(c) older-person legal-aid recipient qualification

**Date:** 25 December 2026  
**Checklist:** A5 — definition-to-operative-use reconciliation  
**Anchors:** DVA s 19(1)(c), as substituted by Act 14 of 2021 s 25; incorporated Older Persons Act qualification.  
**External-law boundary:** `source/older-person-definition-external-statute-audit-2026-12-19.md` and the existing `OlderPersonStatus` interface.

## Gap

The substituted s 19(1)(c) includes an older person as one of five alternative legal-aid recipient classes. The recipient enum represented the class, but `Section19LegalAidWithinPower` did not require an older-person qualification record tied to the selected recipient.

## Implementation

`Section19LegalAidScopeFacts` now carries optional `olderPersonEvidence : Option (Nat × OlderPersonStatus)`. `Section19LegalAidOlderPersonRecipientQualified` requires, only for the `.olderPerson` route, evidence identity equal to `recipientIdentity` and `status.qualifiesUnderOlderPersonsAct`. The predicate is composed into `Section19LegalAidWithinPower` and therefore into the substituted regulation-subject wrapper.

No age threshold is introduced here. The DVA model consumes the established Older Persons Act qualification interface and does not purport to formalise or independently authenticate the external statutory determination.

## Regressions

Positive older-person recipient with same-identity qualifying status; missing evidence; identity mismatch; explicit failed external qualification. Existing child, disability, complainant and respondent routes remain independently qualified by their own conditional predicates.

## CI status

Code head `4dc1c77076b937d68eb86a9abb39178966812f2e`; exact-head full CI [run 51817603771](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51817603771) was running when this note was prepared. Do not mark accepted until executable model inventory passes.
