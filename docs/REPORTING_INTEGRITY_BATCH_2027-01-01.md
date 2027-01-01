# Reporting integrity batch — 1 January 2027

**Status:** U-210 and U-211 are CLOSED for their bounded technical scope at code head `43ae059778b42e70350738dad44c67399d6bea02`; exact-head full CI passed [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139). The wider reporting-integrity audit remains active.  
**Scope:** Current operative DVA 116 of 1998 only. No external procedural instruments or prescribed-form contents are reconstructed.

## Objective

Continue the Batch 16C/16F reporting and notification integrity review. Bind reporting facts, procedure records, protection records and their consumers to the same report, reporter and applicable statutory status. Do not mistake local component predicates for proof that the complete reporting lifecycle composes.

## U-210 — section 2B reporting/protection/procedure continuity

### Finding

Section 2B(1) reporting duty facts and section 2B(3) protection facts were already linked by report and reporter identity, and the protection link related its section 2B(1) status to the recipient/timing duty. Section 2B(2)'s report-procedure facts were not included in that same protection composition. Section 2A already had a stronger reporting/procedure/protection composition.

### Implementation

Added `DVASection2BReportingProtectionProcedureLink` in `DVAActOnly/ReportingProtection.lean`. It binds:

- section 2B(1) report identity to section 2B(2) procedure report identity;
- section 2B(1) reporter identity to section 2B(2) procedure reporter identity;
- the same report and reporter to the section 2B(3) protection record;
- the existing conditional section 2B(2) procedure compliance;
- the existing section 2B(3) protection link to the section 2B(1) recipient/timing duty; and
- procedure report-made status to the protection record's section 2B(1) report status.

Extraction theorems expose same-report/same-reporter continuity and procedure compliance. Generic negative theorems reject mismatched report and reporter identities. `DomesticViolenceActCore.lean` exposes the composition in the active DVA-only core.

### Implementation commits

- `25739fbd446a894486618431fc3140c94adba4ab`
- `b039878f0ef555c15ed74583a9c13d0aad9c5f6e`
- `34ebbe058a29c02fefc28760a597dd64bab4555d`
- `e748e72d52e114633fe79bd3aeeb8b2d49194ccf` (source-record issue-number correction)

### Verification

Exact-head full CI passed at code head `43ae059778b42e70350738dad44c67399d6bea02`, [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory. **U-210 is closed** for this bounded reporting/protection/procedure continuity gap.

## U-210 follow-up regression hardening — ACCEPTED; EXACT-HEAD FULL CI PASSED

Added a positive completed-report example and a no-report boundary example. The latter confirms that section 2B(2)'s conditional prescribed-form, prescribed-manner and reasons conditions are not imposed when no report is made. Implementation commit: `5238b4a3b04b6870ed6ec18c82f4cbb8b559be45`; exact-head full CI [53203335480](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203335480) passed. The positive completed-report and no-report conditional-boundary regression expansion is accepted.

## Remaining reporting-integrity work

U-210 is a bounded correction, not a global reporting closure. Continue the source-first review of:

1. Section 2A/2B report, reporter, protected-person, recipient and procedural-record continuity across every applicable consumer.
2. Section 2A/2B protection, immunity and confidentiality links, including conditional branches and the interests-of-justice exception.
3. Reporting chronology and correlation identities across sections 2, 2A, 2B, 3, 4, 4A, 5–6, 8–10, 13 and 17 where an actual statutory hand-off exists.
4. Negative cases for detached reports, substituted reporters/recipients, stale or mismatched notifications, and conditional duties that must not fire when their triggers are absent.
5. Reverse traceability from each accepted predicate and regression to the operative current-Act source unit.

Do not create artificial identity requirements where the Act does not require them. Do not treat an internal correlation token as proof of real-world identity, authenticity, completeness or successful external delivery.

## Global completion blockers

Batch 16A–16F and U-157 substantive assurance remain open. Statutory interpretation and commencement holds, including U-056, U-076, U-078, U-083, U-096, U-177 and s 6A commencement, remain unresolved within their documented source boundaries. Independent qualified South African legal review remains an external release gate. The project remains **IN PROGRESS — NOT COMPLETE**.

## U-211 — section 2A reporting/protection/procedure active-core projection — CLOSED; EXACT-HEAD FULL CI PASSED

The section 2A(2)–(3) reporting/procedure/protection composition already existed in `ReportingProtection.lean`, but the active core lacked a corresponding projection. Added `act_only_core_s2a_reporting_protection_uses_same_report_and_procedure`, projecting the existing report/reporter identity equalities, reporting trigger and both existing status/chronology equivalences without strengthening the predicate. Source: `source/b2-s2a-reporting-protection-active-core-projection-2027-01-01.md`. The initial projection was corrected to expose the exact linked conditions. Exact-head full CI at `43ae059778b42e70350738dad44c67399d6bea02` is [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139); U-211 remains unaccepted until all gates pass.

## U-212 — section 4A(11) expiry-report prescribed information/manner active-core projection — CLOSED; EXACT-HEAD FULL CI PASSED

The expiry-report prescribed-information and prescribed-manner composition already existed in `Section4APrescribedLink.lean`, with each evidence record bound to the same report identity and negative mismatch theorems. The active core exposed the base expiry-report notice/clerk lifecycle but not this composed prescribed-use link. Added `act_only_core_s4a_11_expiry_report_uses_prescribed_information_and_manner` to expose the existing predicate unchanged. Source: `source/b2-s4a11-expiry-report-prescribed-active-core-2027-01-01.md`. Code commit: `976908f0088c905f23b43082224beac252dcfccf`; exact-head full CI [53203421097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203421097) passed all gates, including executable model inventory. U-212 is closed for this bounded active-core projection.
