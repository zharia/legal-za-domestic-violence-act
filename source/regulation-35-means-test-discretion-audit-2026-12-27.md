# Regulation 35 — Legal Aid Regulation 30 discretionary means-test relief

**Date:** 27 December 2026  
**Model:** `DomesticViolence/RegulationSemantics.lean`  
**Regressions:** `DomesticViolence/Verification.lean`

## Statutory/model boundary

The Regulation 30(1) route permits Legal Aid South Africa to authorise fully subsidised legal aid where the applicant exceeds the applicable means test by no more than R3,000 in gross monthly income and R100,000 in net assets. The operative language is discretionary. The two numerical limits constrain an authorisation under this route; they do not compel authorisation.

## Defect identified

The prior `Regulation35MeansTestDiscretionCompliant` predicate correctly required an actual exercise of discretion and both limits when a fully subsidised grant was authorised. It then added a converse implication: whenever discretion was exercised, a fully subsidised grant had to be authorised.

That converse was not justified. It excluded a lawful adverse discretionary outcome in which Legal Aid South Africa considers the application and declines to authorise fully subsidised aid, even though the applicant's excesses fall within both margins. It thereby converted a discretionary permission into a mandatory positive outcome.

## Correction

The predicate now constrains the numerical margins and recorded exercise of discretion only when `fullySubsidizedLegalAidAuthorized` is true. It no longer requires every exercise of discretion to produce an authorisation.

The existing regressions remain:
- authorisation within both margins is accepted;
- authorisation beyond either margin is rejected;
- authorisation without an exercise of discretion is rejected; and
- no grant without an exercise of discretion remains valid.

A new positive regression confirms that an exercised discretion with no fully subsidised authorisation is valid even where the excesses are within both margins.

## Limits

This model records the gateway and outcome relationship. It does not determine whether a real refusal is rational, procedurally fair, properly motivated or otherwise lawful. Those remain evidence and legal-review questions. The correction does not alter the Regulation 27 means-test schedule, Regulation 28 income/asset treatment, or Regulation 31 partial-subsidy route.

## Verification

The semantics correction was committed as `b0a1bd763891ec4cf9fd50c990ea78a58869dd30`; the positive/negative regression extension as `28bbb4920dd01729f31be24fcaf5aa52a548818c`. Exact-head full CI is required before acceptance.