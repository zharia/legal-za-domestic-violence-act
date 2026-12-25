# Reporting-protection identity composition — sections 2A(3) and 2B(3)–(4)

**Date:** 25 December 2026  
**Scope:** B2 AR-004 (s 2A(3)) and AR-006 (s 2B(3)); linked offence context AR-007 (s 2B(4)).

## Section 2A(3): functionary, report and protection identity

The existing structures separately represented:
- the s 2A(2) report and the section 1 functionary qualification of the identified reporter (`Section2AFunctionaryDefinitionLink`);
- the same report and reporter identities in the s 2A(3) protection record (`Section2AReportingProtectionLink`).

Added `Section2AFunctionaryReportingProtectionLink`. It composes the functionary-definition predicate and the protection predicate over the exact same `Section2AReportFacts` value. The protection record must therefore refer to the same report and the same identified functionary whose qualification supports the reporting duty. Projection theorems expose the reporter identity and functionary qualification. The immunity and identity-confidentiality interfaces remain separate from the identity join.

## Section 2B(3)–(4): adult reporter, report, protection and offence

The existing `Section2BReportingProtectionAdultReporterLink` joined the protection record to the same qualified adult reporter; `Section2BFailureOffenceIdentityLink` joined the s 2B(4) failure predicate to an identified adult reporter whose age meets the statutory threshold.

Added `Section2BReportingProtectionFailureOffenceLink`. Its single `reportFacts` record and single adult qualification are reused by both the protection and offence predicates. The resulting composition proves that the protection and offence refer to the same report and adult reporter. Separate predicates preserve good-faith immunity and the interests-of-justice confidentiality exception.

## Regression coverage

- Section 2A composition projects both the functionary-definition and same-report protection predicates; a mismatched protection reporter cannot satisfy the joined route.
- Section 2B composition projects the complete s 2B(4) failure predicate and qualified adult reporter identity; a protection record for a different reporter is rejected.
- Existing lower-level mismatched report and reporter identity regressions remain.

## Limits

This closes a declaration-composition gap in the B2 mappings for AR-004 and AR-006. It does not establish the truth of the underlying reporting facts, the reporter's actual conduct, good faith, evidential admissibility or criminal liability. The complete B1 source-unit join, A1 primary-source programme and independent legal review remain open.

## Verification

Exact-head CI is pending for the new composite links and regressions.


## Reporting-protection composition verification — accepted

Exact-head full CI [51760592626](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760592626) passed for code head `2a9fec9c27912fafb7c5f54d5f00bbf0ff124c61`, including the full Lean build and executable model inventory. This accepts the s 2A functionary/report/protection composition and the s 2B same-report/adult-reporter/protection/offence composition, with regressions rejecting reporter-identity mismatches.
