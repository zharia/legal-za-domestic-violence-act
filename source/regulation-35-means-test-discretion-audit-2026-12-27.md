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

## Assessment and calculation-evidence identity link

A further audit found that the discretion record previously carried case/applicant keys and excess amounts but did not identify the means-test assessment or the calculation artefacts from which those amounts were drawn. The record could therefore be internally compliant while detached from the applicant's actual assessment.

The model now adds `meansTestAssessmentIdentity` to `Regulation35MeansTestDiscretion` and introduces `Regulation35MeansTestDiscretionSourceEvidence`. The linked predicate requires:
- the decision's case and applicant to match the means-test assessment;
- the decision's assessment identity to match that assessment;
- the source evidence to identify the same assessment, case and applicant;
- the gross-income and net-assets calculation artefact identities to match the artefacts used by the assessment;
- the source-recorded excess amounts to equal the amounts used by the decision; and
- positive evidence identity, a source locator, recorded origin and an authenticity assessment.

The evidence join is a provenance/identity control. It does not independently prove that the underlying calculations are correct or that an external document is authentic. Five negative regressions reject a substituted assessment identity, applicant identity, income calculation artefact, net-assets excess amount, and a missing income calculation artefact. The linked predicate also requires both underlying calculation artefact identities to be positive.

Implementation commits: `6800bc86ac7444e4bd2d9099084dc0caccd55d6f` (semantics), `c334c686c933d85a55ae1395a46bd31e95ac0bb3` (positive fixture), `1178d2c5c1adc7b1cc5794f7e430319727c07132` (initial negative regressions), `18b56f5031e3d28dc13300eeef0a1197ec2f2fcc` (positive artefact identity requirements), and `f2ab3bb6937643bcfe8568e983160789ebef34ca` (missing-artefact regression). The combined increment passed exact-head full CI, including patch checks, proof-hole scan, pinned Lean build and executable model inventory, at code head `54018cc4e599c43ea15d7d9df36d46ba86d28003`, Actions run [52144610657](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144610657). The subsequent audit/documentation head also passed in [run 52144856477](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144856477). The earlier semantics-only correction had independently passed in [run 52144390026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144390026).


## Verification history

The discretionary-outcome correction and its refusal regression passed the complete workflow at exact code head `10dd82fcf34b4817a4535f2111600193b6ecdf54`, Actions run [52144390026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144390026). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed.

The preceding iterations are retained rather than hidden. Runs `52144077022`, `52144101649`, `52144122212` and `52144148726` failed during Lean parsing while the predicate correction was being repaired; the first failure exposed the dangling conjunction, and the subsequent parser issue was corrected by moving the explanatory comment before the declaration. Run `52144215144` also passed the complete pipeline for the corrected semantics before the assessment-evidence link was added.

The later assessment/evidence identity refinement is being verified separately. Exact-head runs `52144571561` (verification head) and `52144610657` (subsequent documentation head) have reached executable model inventory; acceptance of the full combined increment remains pending their successful completion.
