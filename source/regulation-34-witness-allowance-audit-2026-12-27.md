# Regulation 34 witness-allowance tariff-date audit — 27 December 2026

## Statutory boundary

Regulation 34(2) applies the Magistrates’ Courts Act, 1944 provisions to financial assistance for a witness attending proceedings under the Domestic Violence Act. The regulation itself does not restate a tariff amount. The model therefore treats the applicable section 51bis tariff instrument and provision as external source evidence rather than hard-coding a historical amount as universally current. The official Gazette states the incorporation rule; the applicable civil-witness tariff schedule is maintained under section 51bis.

## Identified provenance gap

The previous source-evidence predicate required effectiveAtAttendanceDate, but the attendance date was not represented in either the event or source record. A Boolean assertion could therefore claim effectiveness without identifying the date against which it had been assessed.

## Refinement

Both Regulation34WitnessAllowanceEvent and Regulation34WitnessAllowanceSourceEvidence now carry a positive attendanceDateIdentity. Regulation34WitnessAllowanceSourceEvidenceLinked requires the source date key to equal the attendance event's date key. The tariff source remains identified by instrument and provision identities, and its amount must still equal the amount used in the allowance decision.

## Regressions and limits

The positive fixture joins the same attendance-date key across event and source. A negative example rejects a substituted date key even when the source's effectiveAtAttendanceDate proposition remains true. This is a key-based temporal join, not a calendar implementation: it does not validate Gregorian date arithmetic, calculate tariff changes, or prove the external source's authenticity. Those remain source-verification obligations.

## Verification

Committed directly to main. Exact-head CI is pending; compilation and executable inventory must both pass before this refinement is marked verified.

## Sources

- Government Gazette 48428, 14 April 2023, Regulation 34(2).
- Magistrates’ Courts Act, 1944, section 51bis and the applicable civil-witness tariff schedule.
