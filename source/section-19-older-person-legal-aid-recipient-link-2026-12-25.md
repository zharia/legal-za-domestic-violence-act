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

**Accepted:** corrected code head `dad668ae702cd64e23065947212df25ee9a6f354` passed exact-head full CI [run 51818130657](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51818130657), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. An earlier run exposed a legacy positive fixture that assumed an older-person recipient could pass without evidence; it was corrected to a negative case. U-099 is resolved for the DVA s 19(1)(c) recipient link.

