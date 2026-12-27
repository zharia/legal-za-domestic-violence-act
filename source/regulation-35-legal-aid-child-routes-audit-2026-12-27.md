# Regulation 35 — incorporated Legal Aid child routes audit

**Date:** 27 December 2026  
**DVA instrument:** GN R.3289, GG 48428 (14 April 2023), Regulation 35.  
**Imported instrument:** GN R.745, GG 41005 (26 July 2017), Regulations 22(1)–(4) and 23(5).  
**Amendment chronology checked:** GN R.498, GG 42338 (29 March 2019); GN R.680, GG 44936 (6 August 2021).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## 1. Source and chronology

Regulation 35 of the Domestic Violence Regulations incorporates the Legal Aid Regulations insofar as relevant to DVA matters and the persons it identifies. The child-specific rules are not exhausted by the DVA Regulation 9 merits-report exception or by the generic Regulation 27 means-test record.

The original Legal Aid Regulations, GN R.745/2017, contain:
- Regulation 22(1)–(3): civil matters involving children, including the factors to be considered, the respondent/defendant merits exception, and the merits/prospects consideration where a child brings civil proceedings;
- Regulation 22(4): the child means-test routes; and
- Regulation 23(5): the distinct domestic-violence child ground.

The amendment chronology was checked before modelling. GN R.498/2019 amended Regulation 27 means-test monetary amounts; it did not amend Regulations 22 or 23(5). GN R.680/2021 amended Regulations 9, 11, 13, 23(8), 27, 31 and 32; it did not amend Regulation 22 or Regulation 23(5). The relevant text therefore remains the R.745/2017 text. The later amendments remain part of the source chain and are not silently omitted.

Primary source: [Official Government Gazette 41005, GN R.745 (26 July 2017), printed pp. 15–16](https://www.gov.za/sites/default/files/gcis_document/201707/41005rg10743gon745.pdf).  
Amendment sources: [GN R.498/2019, GG 42338](https://www.saflii.org/za/gaz/ZAGovGaz/2019/234.pdf); [GN R.680/2021, GG 44936](https://www.gov.za/sites/default/files/gcis_document/202108/44936rg11320gon680.pdf).

## 2. Regulation 22(1)–(3): child civil merits routes

The model now distinguishes the child who brings civil proceedings from the child who is a respondent or defendant.

For a child bringing civil proceedings:
- the application record identifies consideration of seriousness and risk to constitutional/personal rights;
- complexity of law and procedure is considered;
- the financial situation of the child or parent/guardian is considered;
- the child's prospects are considered under Regulation 22(1); and
- merits and prospects are separately recorded as considered under Regulation 22(3).

A grant on this route requires the child may suffer substantial injustice and that merits/prospects were considered. The factors are recorded as matters considered, not converted into a numerical score or a requirement that every factor be adverse.

For a child who is a respondent or defendant, Regulation 22(2) makes the merits irrelevant. The model therefore rejects using merits as a grant condition on that route and does not import the initiating-child merits/prospects test into it.

## 3. Regulation 22(4): means test for a child applicant

The prior Regulation 27 model recorded only a Boolean `childFamilyMeansTestRecorded`. That did not establish which person's means were used, whether the child was assisted by a parent/guardian, or whether the special parent/guardian non-provision route was engaged.

Added three explicit alternatives:
1. **Child not assisted:** the child's own means are the means considered.
2. **Child assisted:** the identified assisting parent/guardian's means are considered.
3. **Parent/guardian exceeds the means test but can afford representation and fails, refuses or neglects to provide it:** the parent's means remain the assessed means; Legal Aid South Africa may provide aid to the child.

The child, applicant, case, means-test assessment, calculation artefacts, schedule, application-receipt chronology and source identities are joined. The means-subject identity must be the child on the first route and the identified parent/guardian on the latter two routes.

A critical modelling correction separates **assessment evidence** from **qualification outcome**. The ordinary Regulation 27 qualifying predicate requires the thresholds to be met; that predicate cannot be reused for Regulation 22(4)(c), which expressly contemplates an assisting adult who exceeds the means test. The child-specific evidence link therefore verifies the same assessment, dates, calculation artefacts and schedule without presuming a pass. A separate `meansTestPassed` assertion is constrained by the actual income and asset values. The Regulation 22(4)(c) route requires the recorded failure outcome.

The model separates the statutory permission to provide aid from the actual grant decision. Legal Aid South Africa may consider and refuse the route; a grant is permitted only after the parent/guardian conditions are met. Recovery proceedings against the parent/guardian are optional and can follow only an actual grant. If instituted, they must have a positive proceeding identity; the model does not turn the statutory permission to recover costs into a duty.

## 4. Regulation 23(5): domestic-violence child ground

Regulation 23(5) is modelled separately from Regulation 22. If Legal Aid South Africa grants aid under this provision:
- the applicant must be the identified child;
- the matter must be a domestic-violence matter;
- the application must have been considered;
- aid must be required to protect that child's best interests; and
- substantial injustice must otherwise result.

Both assessments must be recorded when the application is considered. A considered application may be refused; the provision says aid may be granted, not that every qualifying assessment compels a grant. The DVA child's presence in a case does not by itself make that child the legal-aid applicant.

## 5. Imported-source evidence

The shared R.745/R.498/R.680 source record now explicitly reconciles Regulation 22(4) and Regulation 23(5), with separate printed-page locators. Negative regressions reject a source packet that omits either provision or its locator. This prevents the child-specific rules from being treated as implied by the generic means-test or DVA child-protection records.

## 6. Regression coverage

Positive cases cover:
- a child assessed on the child's own means;
- an assisted child assessed on the identified guardian's means;
- an assisting guardian who exceeds the means test, can afford representation, but fails to provide it;
- optional recovery proceedings with a separately identified proceeding;
- a child bringing civil proceedings with the Regulation 22(1) factors and Regulation 22(3) merits/prospects consideration;
- a child respondent/defendant receiving aid without a merits test; and
- a Regulation 23(5) domestic-violence grant satisfying both best-interests and substantial-injustice conditions.

Negative cases reject:
- parent/guardian means without an identified adult;
- using the child's identity as the means subject on the guardian route;
- the Regulation 22(4)(c) route without ability to afford representation;
- the exceptional route while the assessment passes the means test;
- recovery proceedings without an identified proceeding;
- child/assessment/application identity substitution;
- a child bringing proceedings receiving aid without merits/prospects consideration or the substantial-injustice gateway;
- treating merits as a grant condition for a child respondent/defendant;
- a Regulation 23(5) grant without either statutory condition or on a non-DVA matter; and
- omitted Regulation 22(4)/23(5) source reconciliation or locators.

## 7. Interpretive limits

The model records the statutory route and evidence relationships. It does not decide whether a particular person is in fact assisted by a parent/guardian, whether an adult can afford representation, whether a refusal amounts to failure/neglect in a contested case, or whether the child will suffer substantial injustice. Those are findings based on the facts and legal judgement. It does not infer that every DVA proceeding involving a child is an application by the child.

## 8. Verification status

The semantics, source-fixture and regression changes are committed directly to `main`. The initial semantics-only iteration contained an incomplete forward reference and failed; that was corrected by passing the actual general-policy, schedule and schedule-source records into the linked predicate. A subsequent fixture build exposed newly required source-evidence fields; the fixture was completed. The first child-route model also reused the ordinary threshold-passing predicate, which would have excluded Regulation 22(4)(c); this was corrected by separating evidence identity from the threshold outcome and adding an explicit result tied to the assessment values.

Exact-head full CI, including patch checks, proof-hole scan, pinned Lean build and executable model inventory, remains the acceptance gate. No completion is claimed until the latest combined head passes.


## Further evidence-link refinement — 27 December 2026

The child-specific assessment link also preserves the Regulation 27(6) property-residence exception provenance. If the child means assessment relies on a non-resident property-owner exception, it must identify the Legal Aid South Africa decision, source locator, origin and authenticity assessment.

The parent/guardian routes now identify a source-backed parent/guardian relationship record. The income and asset calculation artefacts each identify the same means-subject identity. This prevents the record from naming a guardian as the person whose means are considered while attaching income or asset calculations belonging to the child or another person. A regression rejects that substitution and another rejects a missing relationship-evidence identity.

The means-test outcome remains tied to the actual assessment values. The Regulation 22(4)(c) route cannot be marked as a means-test pass while the linked assessment exceeds the applicable threshold. These are evidence/identity controls; they do not decide whether a contested factual assertion of assistance, affordability or refusal is true.

## Verification corrections retained

The first semantics draft used temporary placeholder names in the child-assessment link; the build exposed them and they were replaced with explicit policy, schedule and schedule-source parameters. The next verification attempt exposed the new Regulation 22(4)/23(5) source fields missing from the existing imported-source fixture; those fields and their page locators were added. Reusing the ordinary threshold-passing predicate for the parent-exceeds-means route was then identified as logically over-restrictive and replaced with a distinct assessment-evidence link plus a threshold outcome tied to the numeric record.

The first integrated proofs also failed because the simplifier did not unfold the child consultation application to its underlying initial-consultation record. The fixture proofs now unfold both records. This correction is committed in `6db023dbcd01429cd09b271add9f46d69680b3cb`. The final identity/provenance extension is in `a6b3231d0471d5e4c74d93553515cf3521632730` and its negative regressions in `7093d5c9945b2cc59ec2da1bf9348881a9d7cd9e`.

Exact-head full CI for the combined current head remains pending; the inventory is not treated as accepted merely because the Lean build succeeds.


### Regulation 23(5) assessment provenance — 27 December 2026

The best-interests and substantial-injustice assessments now each carry their own positive evidence identity, child identity, source locator, origin record and authenticity assessment. Both assessment records must identify the same child as the legal-aid applicant. Regressions reject a substituted child identity, a missing injustice-assessment identity and an empty source locator. This keeps the statutory findings distinct and prevents two generic Boolean flags from standing in for the actual assessment records.

Implementation commits: semantics `3b66cd10c4973da085cd6239b64307e6234a9b85`; fixture/regressions `3e36ecd63a9944e76a0b0c3fde3f2c2abf4416a4`. Exact-head full CI pending.


## Grant-outcome fixture correction and verification history — 27 December 2026

The Regulation 22(4)(c) model now records the actual grant separately from the permission to grant. The first full-build attempts for this refinement exposed an omitted `legalAidGrantedUnderRegulation22_4c` field in the positive parent/guardian-means fixture. This was corrected in fixture commit `8660e0c8a79d9a5d8bad2d40b9650d92bc39241c`. Failed exact-head runs `52151935606` and `52151970787` retain the missing-field failure; run `52152261060` was also against a pre-correction fixture head and is not acceptance. The new positive refusal regression demonstrates that a considered Regulation 22(4)(c) route may be declined; recovery is permitted only after an actual grant.

The separate Regulation 23(5) assessment provenance model and regressions were added in commits `3b66cd10c4973da085cd6239b64307e6234a9b85` and `3e36ecd63a9944e76a0b0c3fde3f2c2abf4416a4`. The current fixture correction and complete combined verification are running at exact head `8660e0c8a79d9a5d8bad2d40b9650d92bc39241c`, Actions run [52152530565](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52152530565). Full acceptance remains pending the executable model inventory.
