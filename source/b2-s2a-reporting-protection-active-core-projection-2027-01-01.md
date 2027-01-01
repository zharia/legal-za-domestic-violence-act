# Section 2A reporting/protection/procedure active-core projection

**Date:** 1 January 2027  
**Batch:** 16C / 16F — reporting integrity  
**Issue:** U-211  
**Status:** CLOSED for this bounded active-core projection; exact-head full CI passed.

## Finding and correction

The DVA-only reporting-protection module already defined the stronger section 2A(2)–(3) composition across reporting facts, procedure facts and protection facts. The active core imported the module but did not expose a corresponding projection theorem, unlike the newly added section 2B projection.

Added `act_only_core_s2a_reporting_protection_uses_same_report_and_procedure` to `DomesticViolenceActCore.lean`. It projects the exact linked facts already required by `DVASection2AReportingProtectionProcedureLinked`: report identity continuity, reporter identity continuity, the section 2A reporting trigger, the procedure/protection status equivalence, and the reporting-delay/procedure-delay equivalence. The projection does not strengthen or weaken the underlying statutory predicate.

## Implementation

- `040b7ab2e92e043916d710f393a48ca9531ac520` — initial core projection.
- `43ae059778b42e70350738dad44c67399d6bea02` — corrected projection to expose the exact linked conditions rather than an unsupported direct procedure-compliance claim.

## Verification

Exact-head full CI at `43ae059778b42e70350738dad44c67399d6bea02` is [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139). U-211 remains unaccepted until the DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory all pass.

## Scope

This is a bounded active-core visibility/traceability correction. It does not alter the section 2A statutory model and does not close Batch 16 global acceptance, U-157 substantive assurance or the external legal/commencement/reviewer gates.
