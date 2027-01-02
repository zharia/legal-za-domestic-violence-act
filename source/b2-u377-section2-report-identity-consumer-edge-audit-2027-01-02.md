# U-377 — section 2A/2B report-identity consumer-edge audit

**Date:** 2 January 2027  
**Workstream:** Batch 16E — semantic-vacuity / U-157 reverse-consumer assurance  
**Status:** ACCEPTED — 2/2 report-identity families reviewed  
**Verified code baseline:** `2d0aeb994347165fb62ca0e6d59ee6252c514b21`; exact-head full CI [53352266587](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53352266587) passed.

## 1. Section 2A — functionary report identity

The report identity is not an isolated field. The active chain is:

1. `DVASection2AFunctionaryReportingFacts.reportIdentity` — the report event attached to the functionary/reporting facts; the zero sentinel is allowed only before the statutory trigger.
2. `DVASection2AReportProcedureFacts.reportIdentity` — the procedure-side report record.
3. `DVASection2AReportingComplianceLinked` — requires the same report identity and reporter identity across the reporting and procedure facts.
4. `DVASection2AFullCompliance` — when `DVASection2AReportingTrigger` holds, requires a positive report identity, reporting completion without delay, risk assessment and the prescribed report procedure.
5. `DVASection2AReportPrescribedLinked` — anchors prescribed form and manner evidence to the same procedure report identity, only when the trigger holds.
6. `DVASection2AReportRecipientDefinitionLinked` — binds the permitted social-worker/SAPS-member recipient to the same report identity and reporter.

Positive extraction, zero-identity rejection and no-trigger/no-prescribed-evidence theorems are present. The zero sentinel is therefore not accepted for a triggered, fully compliant report, while a no-trigger record does not acquire an artificial report obligation.

## 2. Section 2B — adult report identity

The active chain is:

1. `DVASection2BFailureFacts.reportIdentity` — report identity on the failure/offence-side facts.
2. `DVASection2BReportProcedureFacts.reportIdentity` and `reportMade` — procedure-side identity and actual report event.
3. `DVASection2BReportProcedureCompliant` — requires positive report identity only when `reportMade` is true; positive extraction and zero-identity rejection theorems are present.
4. `DVASection2BReportProcedureLink` / `DVASection2BReportProtectionLink` — bind report identity across the procedure, reporting and protection facts.
5. `DVASection2BReportPrescribedLinked` — anchors prescribed form/manner evidence to the same report identity only when a report is made.
6. `DVASection2BRecipientDefinitionLinked` — initial recipient is bound when the report is made to a permitted initial recipient; submission recipient is bound when the prescribed report is actually made. Each uses the same report identity.

The no-report branch does not require a positive report identity or prescribed-use evidence. The report-made branch requires both, with the identity shared across the linked records.

## 3. Acceptance and limits

- **2/2** report-identity families reviewed.
- Forward links and reverse consumers are identified across functionary facts, procedure facts, recipient facts, protection facts, prescribed form/manner evidence and active-core projections.
- Conditionality is preserved: no report/no trigger does not manufacture a report identity or a prescribed-use event.
- Zero identity is rejected only when the relevant report event is actually triggered/made.
- The internal positive number is a correlation key, not a statutory numeric identifier, authentication rule or uniqueness requirement.
- No external statute, regulation or delegated instrument has been imported.

**Disposition:** U-377 closes this bounded s 2A/s 2B report-identity consumer-edge audit. It does not close U-157's whole-definition/use-site denominator or the global 201-module semantic-vacuity review.

