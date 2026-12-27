# Regulation 35 — Legal Aid contribution-period source binding

Date: 27 December 2026

## Scope

This audit records the Regulation 35 contribution-period provenance increment in `DomesticViolence/RegulationSemantics.lean`. Regulation 35 applies the Legal Aid South Africa Act and its regulations insofar as relevant to the specified complainant/respondent and protected-person classes. The contribution mechanism modelled here is the incorporated Legal Aid Regulations contribution rule following a partial-subsidy grant; it is not a claim that every DVA applicant incurs a contribution.

## Model change

`Regulation35LegalAidContributionEvent` now carries a positive `contributionPeriodIdentity`. `Regulation35LegalAidContributionSourceEvidence` carries both the period identity represented by the source and the period identity recorded in the Legal Aid Manual. `Regulation35LegalAidContributionSourceEvidenceLinked` requires:

- the contribution event's period identity to be positive;
- the source period to equal the event period;
- the period recorded in the Manual to equal that same source period;
- the existing case, applicant, contribution-schedule, manual-instrument and amount joins to remain satisfied; and
- source locator, origin, authenticity assessment and period-effectiveness evidence to be present.

The verification fixture supplies one consistent period key. A negative regression substitutes a different Manual period while leaving the other evidence intact; the linked predicate rejects it.

## Legal and evidential boundaries

The period key is an internal traceability identity. It does not itself encode a calendar interval, establish the Manual's legal currency, calculate a monthly due date, prove that a payment was made, or authenticate the underlying source. Those matters remain dependent on the actual Manual version, its applicable schedule and external evidence. The model preserves the separate rule that contributions are paid monthly in advance and the existing contribution-stopping and amendment conditions.

## Verification record

The semantics-only commit `2ef4b1acfa87d848f6d0ac39fba79770c57ced8a` was not accepted as a completed increment until the verification fixture and negative regression were added. The verification commit is `e395d25157b76212bf455039867e56ba48d2a47e`; the subsequent progress-ledger and README commits are `542623d57ecb861ee843095ced658af50bf3cdd0` and `b3c5b2e9fb1281f861982c3e0570f97d421481c5`.

Exact-head full CI for the semantics and verification commits is being checked separately. Acceptance requires the full pinned Lean build, proof-hole checks and executable model inventory; compilation alone is insufficient.

## Remaining Regulation 35 work

This audit closes only the contribution-period source join. It does not close the incorporated Legal Aid gateway or termination rules as a whole. The next audit target is the exact conditional relationship between the DVA class/scope gateway, the Legal Aid civil/merits/means-test rules, partial aid, and the separate discretionary and mandatory termination/withdrawal grounds. No additional statutory duty is inferred merely from the presence of a model field.


## Subsequent scope correction — Legal Aid Regulations 31–32

A further source review identified an over-broad route in the earlier contribution model. Legal Aid Regulation 31(1) authorises partial legal aid where an applicant does not qualify under the means test **for a criminal matter**. Regulation 32(1) then provides for monthly advance contributions until cost recovery is paid in full, the trial ceases, or the accused is convicted and sentenced to direct imprisonment. It does not prescribe a civil-matter-finalisation stopping event for this partial-aid contribution mechanism.

The model has therefore been narrowed:
- a partial-aid contribution event must be a criminal matter;
- the unsupported civil-matter/finalisation fields and stopping route have been removed;
- the three Regulation 32(1) stopping events remain; and
- regressions reject a civil contribution stream and accept cessation of the criminal trial as a stopping event.

This is a correction to the earlier implementation, not an additional statutory duty. The source rule is Legal Aid South Africa Regulations 31(1) and 32(1), Government Gazette 41005, GN R.745, 26 July 2017, printed p. 20. The official Gazette is published at https://www.gov.za/documents/legal-aid-south-africa-act-regulations-26-jul-2017-0000. Exact-head full CI for the corrected implementation is pending.
