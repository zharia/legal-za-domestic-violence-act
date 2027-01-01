# Section 2B reporting protection joined to the report-procedure lifecycle

**Date:** 1 January 2027  
**Batch:** 16C / 16F — reporting and cross-section integrity  
**Issue:** U-210  
**Status:** CLOSED for this bounded technical gap; exact-head full CI passed.

## Finding

The active DVA-only model separately represented:

- the section 2B(1) adult reporter, report and recipient/timing duty;
- the section 2B(2) report procedure, including the prescribed form, prescribed manner and reasons; and
- the section 2B(3) reporting protection, including good-faith immunity and identity confidentiality.

The existing section 2B protection link bound the report and reporter identities between the section 2B(1) failure facts and the protection record, and related the section 2B(1) duty to the protection record's section 2B(1) status. The section 2B report-procedure record was not part of that same protection composition. Section 2A already had a stronger reporting/procedure/protection composition. This asymmetry left the section 2B procedure-to-protection hand-off without an explicit same-record proof.

## Correction

Added `DVASection2BReportingProtectionProcedureLink` and `DVASection2BReportingProtectionProcedureLinked` in `DVAActOnly/ReportingProtection.lean`. The composed predicate binds:

1. the same report identity between section 2B(1) failure facts and section 2B(2) procedure facts;
2. the same reporter identity between those records;
3. the same report and reporter identities in the section 2B(3) protection record;
4. the existing conditional section 2B(2) procedure compliance predicate;
5. the existing section 2B(3) protection link, including its relation to the section 2B(1) recipient/timing duty; and
6. equivalence between the procedure record's report-made state and the protection record's section 2B(1) report status.

Added extraction theorems for same-report/same-reporter continuity and procedure compliance, together with generic negative theorems rejecting mismatched report and reporter identities. Exposed the composed result through `DomesticViolenceActCore.lean`.

The change does not redefine the statutory recipient, timing, good-faith, confidentiality or prescribed-form requirements. It does not import the content of prescribed forms or external legal rules.

## Verification

Implementation commits:

- `25739fbd446a894486618431fc3140c94adba4ab` — composition;
- `b039878f0ef555c15ed74583a9c13d0aad9c5f6e` — active-core projection;
- `34ebbe058a29c02fefc28760a597dd64bab4555d` — proof projection correction.

Exact-head full CI passed at `43ae059778b42e70350738dad44c67399d6bea02`, [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory.

## Follow-up regression hardening — 1 January 2027

Added two executable examples to `DVAActOnly/ReportingProtection.lean`:

- A positive completed section 2B report, with the same report/reporter identities across the duty, procedure and protection records.
- A no-report boundary case, demonstrating that the conditional section 2B(2) prescribed-form/manner/reasons conditions are not imposed when no report is made and the section 2B(1) duty is unsatisfied.

Implementation commit: `5238b4a3b04b6870ed6ec18c82f4cbb8b559be45`. Exact-head full CI [53203335480](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203335480) is queued. The original U-210 closure remains evidenced at `43ae059778b42e70350738dad44c67399d6bea02`; acceptance of this additional regression hardening awaits its own exact-head run.

## Remaining work

**U-210 is closed** for the identified section 2B reporting/protection composition gap. It does not close Batch 16A–16F globally, U-157 substantive assurance, other reporting/notification chronology joins, source/version and commencement holds, or independent qualified South African legal review.
