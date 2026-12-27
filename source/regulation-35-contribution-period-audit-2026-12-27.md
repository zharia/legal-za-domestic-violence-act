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


## Source chronology correction — 2021 amendments to Legal Aid Regulations 31–32

The preceding scope-correction note in this file was itself incorrect because it relied on the superseded 2017 wording without applying Government Notice R.680, Government Gazette 44936, 6 August 2021. The 2021 amendment substituted Regulation 31(1), removing the criminal-matter limitation and permitting partially subsidised legal aid where the means test is not met. It also inserted Regulation 31(2)(d), requiring consideration of Regulation 9(1) in civil matters. Crucially, it amended Regulation 32(1) by adding paragraph (d): finalisation of a civil matter as a contribution stopping event.

The current model therefore correctly permits civil and criminal partial-aid contribution streams and includes civil-matter finalisation as a stopping event. The temporary narrowing in commits `e38f5387` and `1abe9c91` has been reversed in semantics commit `a26ce2fc` and verification commit `7e5684a6`. Regressions now explicitly protect the amended civil route, accept civil finalisation as a stopping event, and reject attaching that civil-finalisation event to a criminal matter.

This correction supersedes the immediately preceding scope-correction note; it does not supersede the original contribution-period identity join. The authoritative amendment is the official Gazette R.680, GG 44936, 6 August 2021, sections 9 and 10. See the South African Government's official [Legal Aid Regulations amendment notice](https://www.justice.gov.za/legislation/notices/notice2021.html) and the Gazette copy linked from the [Legal Aid South Africa documents page](https://legal-aid.co.za/legal-aid-manual-and-regulations/). Exact-head full CI for the restored amended model is pending.


## Matter-classification integrity

The contribution event now also requires exactly one matter classification: civil or criminal. This prevents a record from simultaneously invoking the civil-finalisation and criminal-trial/conviction routes, and rejects an unclassified contribution stream. Positive and negative regressions cover the valid civil fixture, dual classification and missing classification. This is an internal consistency requirement on the model's case classification, not a new statutory eligibility test.
