# Regulation 35 — legal-aid cross-reference audit

**Audit date:** 27 December 2026  
**Primary DVA instrument:** Government Notice R.3289, Government Gazette 48428, 14 April 2023.  
**Imported instrument chain:** Legal Aid South Africa Regulations, GN R.745, GG 41005, 26 July 2017, as amended by GN R.498, GG 42338, 29 March 2019, and GN R.680, GG 44936, 6 August 2021.

## 1. DVA Regulation 35

Regulation 35 provides that the Legal Aid Regulations promulgated under GN R.745 of July 2017, insofar as they may be applicable to domestic-violence cases under the Act and an application for a protection order, apply to a complainant, respondent, person with a disability, older person or child contemplated in the Act and Regulations.

This is an incorporation-by-reference rule with an applicability qualifier. It does not itself direct that legal aid be granted to every person in a listed class, and it does not displace the decision conditions and discretionary language in the imported Legal Aid Regulations.

Primary source: [DVA Regulations, GN R.3289, GG 48428 (14 April 2023)](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), Regulation 35, printed page 22.

## 2. Relevant imported rule: Legal Aid Regulation 13

GN R.745 contains Regulation 13, titled "Maintenance, domestic violence and harassment cases". It expressly includes a domestic-violence case under the Domestic Violence Act.

The relevant current wording is not the original July 2017 text. The R.680 notice states that it amends the R.745 Regulations as already amended by R.498, and substitutes both subregulations 13(1) and 13(2).

### Regulation 13(1): initial consultation

Legal Aid South Africa may grant legal aid for an initial consultation to advise the applicant on:
- their rights;
- the procedure they can follow; and
- their prospects of success.

The original R.745 text contained a proviso concerning a person over 60 in a domestic-violence matter where protection required it. R.680 substituted subregulation (1) and the proviso does not appear in the substituted text. The formalisation therefore does not carry that superseded proviso forward.

### Regulation 13(2): representation at a court hearing

Legal aid may be granted for legal representation in a court hearing if both conditions hold:
1. In Legal Aid South Africa's opinion, the applicant's claim or defence has good prospects of success; and
2. At least one of the following applies:
   - the opposing party is represented by a legal practitioner or is a legal practitioner; or
   - the applicant is over 60 years of age; or
   - the applicant is disabled.

The age criterion is strictly "over 60". It is not interchangeable with the DVA Regulations' defined "older person" category, which uses sex-specific thresholds. The model represents these as separate facts.

The statutory phrase is "may be granted". The formalisation tests the stated gateway; it does not prove that Legal Aid South Africa has exercised its discretion to make a grant.

Primary sources:
- [GN R.745, GG 41005 (26 July 2017)](https://www.justice.gov.za/legislation/notices/2017/20170726-gg41005-r745-LegalAidActRegs.pdf), Regulation 13.
- [GN R.498, GG 42338 (29 March 2019)](https://www.saflii.org/za/gaz/ZAGovGaz/2019/234.pdf).
- [GN R.680, GG 44936 (6 August 2021)](https://www.justice.gov.za/legislation/notices/2021/20210806-gg44936rg11320gon680-LASA.pdf), clause 4.

## 3. Formal model

Added to `DomesticViolence/RegulationSemantics.lean`:

- `Regulation35LegalAidPurpose`: distinguishes initial consultation from court-hearing representation.
- `Regulation35LegalAidApplication`: records the DVA matter, applicant and case identities, consultation subjects, prospects, opposing-party representation, applicant age-over-60 and disability.
- `Regulation35LegalAidApplicationLinked`: joins the application to an identified person in a compliant Regulation 35 case scope and applies the distinct conditions for each purpose.
- `Regulation35ImportedRuleSourceEvidence`: records the R.745/R.498/R.680 source chain and the two substituted Regulation 13 subregulations.

Verification fixtures cover:
- initial consultation with all three advisory subjects;
- hearing representation where the opposing party is represented;
- hearing representation where the applicant is over 60;
- hearing representation where the applicant is disabled;
- rejection for absent good prospects;
- rejection for an incomplete initial-consultation advisory scope;
- rejection for an applicant identity not present in the case scope; and
- source-chain checks for the R.498 and R.680 amendments.

## 4. Boundary and outstanding work

The case/person model records that the legal-aid regime applies insofar as relevant; it does not purport to decide every general qualification or administrative rule under R.745. A separate applicability audit remains necessary for the general provisions that may apply to DVA cases, including qualification/means testing, civil-matter limitations, contributions, and termination. Any such rules must be imported only where their scope is actually applicable; Regulation 35 must not be read as making every provision of R.745 applicable without qualification.

The model also does not decide the merits of an application, the legal-aid authority's opinion, the availability of resources, or the ultimate discretionary grant. Those remain external determinations supported by evidence and reviewable legal judgement.


## Verification maintenance — 27 December 2026

The first executable-inventory attempt for the new imported-source predicate used `decide` over proposition-valued provenance assertions, for which Lean had no synthesized `Decidable` instance. The positive and negative source regressions now unfold the concrete fixture and predicate with `simp`. Failed runs 52043932686, 52044025053 and 52044057906 remain in Actions history; the pinned Lean build and proof-hole scan pass at corrected code head `2306bb775d1332c7c7c7f223a3e6a7962e35ef3c`, run 52044321123, with executable model inventory still running. No exact-head acceptance is claimed until that final step succeeds.


### Regulation 35 — Legal Aid Regulation 2 general-policy boundary — 27 December 2026

Added `Regulation35LegalAidGeneralPolicy` and `Regulation35LegalAidGeneralPolicyLinked` to represent the relevant general policy where the DVA proceeding is a civil matter. It distinguishes: (i) a child physically resident in the Republic; (ii) a non-child civil applicant who qualifies under the applicable legal-aid rules, is physically resident, and is a citizen or permanent resident; and (iii) the exceptional non-resident route, requiring exceptional circumstances and issues justiciable in a Republic court. The applicant must be a natural person. The model also requires the physical-presence enquiry to be factual and undertaken at application, and explicitly excludes legal entitlement to reside as a criterion in that factual enquiry.

The child route does not incorrectly import the adult civil applicant's citizenship/means conditions. The general policy is conditional on the matter being civil; this avoids applying Regulation 2(3)'s civil-matter requirements indiscriminately to other proceedings. Positive regressions cover an ordinary resident complainant, a resident child, and an exceptional non-resident. Negative regressions reject resident non-child applicants without citizenship/permanent-residence status, a non-resident without justiciable issues, non-natural persons, and missing factual presence assessment. This remains an eligibility framework, not an automatic grant. Exact-head CI pending.


### Regulation 35 — CPI-adjusted civil means test and child-family assessment — 27 December 2026

Added a date-effective Regulation 27 means-test schedule rather than embedding the 2017/2019 monetary limits as timeless constants. The 1 April 2026 schedule records individual net monthly income below R9,400; household net monthly income below R10,200; movable assets up to R173,300 where the applicant has no immovable property; and combined net immovable/movable assets up to R812,800 where immovable property is owned. A property-owning applicant must reside in at least one owned property unless Legal Aid South Africa has decided otherwise. Schedule source evidence is separately identified and must match the values used by the assessment.

The assessment joins case and applicant identities to the Regulation 13 application and Regulation 2 general-policy chain. It requires household-status, income and asset assessments; uses the applicable individual or household income threshold; applies the correct asset route; and requires the child's family means-test record for a child applicant in a civil proceeding. This deliberately does not import the criminal-case automatic-child-qualification rule into civil protection-order proceedings. Positive fixtures cover an individual complainant and a child/family household. Negative regressions reject income equal to the strict published threshold, household income equal to its threshold, an owner-occupier exception omitted, and a threshold schedule that differs from the sourced values.

The monetary schedule is effective from 1 April 2026 and must be replaced or extended when Legal Aid South Africa publishes a later CPI revision. The statutory annual CPI adjustment under Legal Aid Regulation 27(7) remains the underlying mechanism; the 2026 figures are not hard-coded as permanent statutory amounts. Exact-head CI pending.


### Regulation 35 — Regulation 28 income/asset treatment and evidence — 27 December 2026

Added `Regulation35MeansTestTreatment` and `Regulation35MeansTestTreatmentCompliant`, joined to the exact Regulation 27 assessment and its income/asset calculation artefacts. The model enforces the Regulation 28 adjustments: SASSA grants received are excluded from income; spousal maintenance or child support received is included; assets controlled through a trust/company/other legal personality for the applicant's or specified related person's benefit are included in net assets; and litigation or possible litigation against a spouse is assessed as if the applicant did not have a spouse. If documentary proof or written asset disclosure is requested, it must be supplied. Proof of natural-person status and indigence is required. Forensic investigation is represented as an optional event, not an obligatory step.

Positive coverage exercises all relevant adjustments and disclosure duties together. Negative regressions reject failure to exclude a SASSA grant, failure to include maintenance/child support, omission of controlled assets, failure to neutralise spouse status in spouse litigation, missing requested documentary proof/disclosure, missing indigence proof, and calculation-artifact substitution. The exact applicant and assessment identities are preserved across the calculation evidence.

The first verification attempts exposed a fixture-construction issue: the added assessment identity fields were not present in the earlier means-test fixture, and alias definitions obscured the concrete application record during simplification. The fixture now has explicit positive assessment and calculation-artifact identities, and the proofs refer directly to the concrete complainant/child application fixtures. Failed runs 52045560064, 52045602033, 52045687916 and 52045860153 remain in Actions history. Pinned Lean build and proof-hole checks pass at code head `a034c5ad1d715c10cffa60ddc746a38ad7d7b2df`, run 52046129523; executable model inventory is still running. No exact-head acceptance is claimed until that step completes.




### Regulation 35 — Legal Aid Regulation 30(2) exceptional gateway — 27 December 2026

Added a separate model for Legal Aid Regulation 30(2), which was absent from the prior Regulation 30(1) numerical-excess model. The new route records non-qualification under the referenced Regulation 27(1) and (2) provisions, subjective indigence, deserving sympathetic consideration, exceptional OR other circumstances, the interpretation and assessment of the Regulation 3(1)/10(1) cross-reference, consideration of the application, and any grant. The model is joined to the same Regulation 35 case scope, DVA application and applicant. The imported source evidence now records a distinct Regulation 30(2) reconciliation and locator. The statutory cross-reference is deliberately left as an assessed legal-interpretation issue; the model does not decide whether it is conjunctive or operates by applicable matter type. A considered application may be refused; a grant cannot bypass the represented gateway. Source audit: `source/regulation-35-legal-aid-regulation-30-2-audit-2026-12-27.md`. Semantics commit `31ec193952a6bc89f3269c61982ad3cac9f97e9b`; source fixture `ba3675edef8b7cb63c4fa5b61054e71fc84a238f`; regressions `14aa84e7c0f22720ba9c3414ba88793720cea3d2`. Exact-head full CI pending.



### Regulation 35 — Regulation 30(1) discretion and evidence-link acceptance — 27 December 2026

The Regulation 30(1) discretionary-outcome correction and its linked means-test evidence provenance passed exact-head full CI, including patch checks, proof-hole scan, pinned Lean build and executable model inventory. The complete evidence-link implementation passed at code head `54018cc4e599c43ea15d7d9df36d46ba86d28003`, Actions run [52144610657](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144610657); the subsequent audit/documentation head passed in [52144856477](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144856477). The earlier standalone discretion correction passed at exact code head `10dd82fcf34b4817a4535f2111600193b6ecdf54`, run [52144390026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144390026).


### Regulation 35 — Regulation 30(2) verification history — 27 December 2026

The first semantics-only run [52145035270](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145035270) failed because the imported-source fixture lacked the newly required Regulation 30(2) reconciliation fields. The corrected source fixture passed exact-head full CI, including executable inventory, in [52145061062](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145061062). The initial exceptional-route regressions passed in [52145101998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145101998), and the subsequent source-audit/crosswalk documentation head passed in [52145122512](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145122512). Additional negative regressions for a missing source locator, missing recorded interpretation and absent sympathetic-consideration finding are undergoing exact-head full CI in [52145397018](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145397018). Final acceptance remains pending.



### Regulation 35 — Legal Aid matter-type continuity — 27 December 2026

Added `proceedingIsCivilMatter` to the Regulation 35 legal-aid application and bound it across the downstream gateway records. The Regulation 2 general-policy classification must match the application; Regulation 9 civil merits assessment and civil-only exclusions/concurrent-matter decisions require a civil application; Regulation 31 partial-aid classification must match the application; and the Regulation 32 contribution event's civil/criminal classification must match the partial-aid assessment. A genuinely non-civil application remains able to use the non-civil general-policy branch. Regressions reject a civil/non-civil general-policy mismatch, a non-civil application paired with a civil merits assessment, a mismatched partial-aid classification, and a civil partial-aid assessment paired with a criminal contribution lifecycle; a positive non-civil branch is retained. This is an internal cross-record consistency control, not a determination of the legal classification of a real proceeding. Audit: `source/regulation-35-legal-aid-matter-type-continuity-audit-2026-12-27.md`. Semantics commit `acca4774e1b249b4618b95ce58982b466fa7010e`; fixture `b73d5e873d96f1d21cea9096a01ae067a7158328`; regressions `3e98c5f0befd797f3388ca928565c3d4a4405890`. Exact-head full CI pending.



### Regulation 35 — Regulation 30(2) exact-head acceptance — 27 December 2026

The exceptional/other-circumstances route, source reconciliation, and final source-locator/interpretation/sympathetic-consideration regressions passed exact-head full CI at code head `5178d162fd4045552ced7c9fd02cb995e324f928`, Actions run [52145397018](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145397018). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The formalisation increment is accepted; the interpretation of the Regulations 3(1)/10(1) cross-reference remains an explicit independent legal-review question.



### Regulation 35 — Legal Aid matter-type continuity acceptance — 27 December 2026

The matter-type continuity refinement passed exact-head full CI at code head `3e98c5f0befd797f3388ca928565c3d4a4405890`, Actions run [52145716017](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145716017). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The initial semantics-only run [52145644371](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145644371) failed because the positive application fixture had not yet been populated with the new classification field; the corrected fixture passed in [52145670862](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145670862). A later documentation-only run [52145818173](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145818173) failed before toolchain installation due to an HTTP 503 from the elan bootstrap endpoint; it is retained as an infrastructure failure and does not supersede the successful exact-head code run.



### Regulation 35 — Legal Aid age/disability applicant identity — 27 December 2026

Bound the Regulation 13(2) age-over-60 and disability alternatives to the same applicant identity in the Regulation 35 case scope. Added a distinct `personOver60` attribute to the person record and required it to agree with `applicantOver60`; the applicant's disability assertion must likewise agree with the same person's disability classification. The positive age case deliberately has `personOver60 = True` while `isOlderPerson = False`, preserving the distinction between Legal Aid's over-60 threshold and the DVA older-person class. Negative regressions reject unsupported age and disability claims. The source rule is Regulation 13(2) as substituted by GN R.680/2021. Audit: `source/regulation-35-legal-aid-applicant-qualification-identity-audit-2026-12-27.md`. Semantics commit `aec9ace75da2615fb5e4a5814f0b2866d3c6237d`; fixture `20f1d4628a5fb1cd9f4657b2640245eb57ed694d`; regressions `0cdcf6118f6c96ff9e79b2add1af322d39e4227d`. Exact-head full CI pending.



The age/disability identity check is scoped to court-hearing representation, where Regulation 13(2)'s alternative gateways apply. It does not impose hearing-specific age/disability conditions on an initial consultation. The refinement is in semantics commit `5aa1646559c66fe6fbc4d9a192109ea329e479de` and positive initial-consultation regression `53ee07a075e34d4cf1c15d116bf5815f8313deee`. Final exact-head CI for this applicant-identity refinement remains pending.



The applicant age/disability assertions are one-way checks, not mandatory equivalence: if an application relies on the over-60 or disability gateway, the same person record must support that assertion. The model does not force those declarations when the represented-opposing-party route suffices, or for an initial consultation. This avoids turning an evidential identity check into an additional eligibility condition. Corrective semantics commit `78a359c86e9d7dea7529e54612d14f6873c24bbe`; final CI pending.



### Regulation 35 — Legal Aid age/disability applicant identity acceptance — 27 December 2026

The final applicant-identity model passed exact-head full CI at documentation head `7f8647e2c8b2d6e7e7e96f61c3b41e50c805c8d4`, Actions run [52146842771](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52146842771). Patch checks, proof-hole scan, pinned Lean build and executable model inventory passed. The corrected one-way assertion semantics passed at [run 52146762991](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52146762991). Earlier equivalence-based iterations were rejected as over-restrictive and remain visible in runs 52146284300, 52146310528, 52146352146 and 52146416272; the final model does not force age/disability declarations when those gateways are not relied upon.



### Regulation 35 — Regulation 27(6) property-residence exception provenance — 27 December 2026

Closed a provenance gap in the property-owning means-test route. A non-resident property owner could previously assert `legalAidSAResidenceException` without identifying a contrary decision by Legal Aid South Africa. The assessment now requires a positive decision identity, recorded decision, Legal Aid SA authority, source locator, origin record and authenticity assessment whenever the exception is used. The ordinary residence route and non-property-owner route are unchanged. Positive coverage accepts a property owner with a recorded contrary decision; negative regressions reject missing decision identity, wrong decision-maker and missing source locator. Source: Legal Aid Regulation 27(6), as substituted by GN R.498/2019. Audit: `source/regulation-35-legal-aid-property-residence-exception-audit-2026-12-27.md`. Semantics commit `fc95c4cad73c91ae66f1cc18ff65af61bbb266ec`; fixture `4d47f45e5279c59ea808ef922af58ea41652c0d2`; regressions `1342ba2516d7e6a9f5f0c5184aaedf485046692d`. Exact-head full CI pending.



The ordinary property-owner residence route also retains a positive regression, and a non-resident property owner without a recorded exception is explicitly rejected. Additional fixture commit `06e072735900c0ffcb2cd8a94eef3d3cd102794c`; regression commit `9273ae4c5d869382b27da43da8e23f161363f7be`. Exact-head full CI remains pending.



### Regulation 35 — Regulation 27(6) residence exception verification history — 27 December 2026

The first semantics-only run [52147451962](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147451962) failed because the existing means-test fixture lacked the new residence-exception decision fields. The corrected fixture passed full CI in [52147497452](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147497452), and the initial positive/negative exception regressions passed in [52147544423](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147544423). The added ordinary-residence and non-resident/no-exception regressions are undergoing exact-head full CI in [52147875043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147875043); final acceptance awaits its executable model inventory.



### Regulation 35 — Regulation 27(6) residence exception acceptance — 27 December 2026

The complete property-residence exception increment passed exact-head full CI at crosswalk head `2967269211357a81d3ce6a1a55c1313178e42a36`, Actions run [52147875043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147875043). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The ordinary residence route, sourced contrary-decision exception, and negative no-decision/no-authority/no-locator cases are accepted.



### Regulation 35 — 2026 means-test application-receipt chronology — 27 December 2026

Corrected the effective-date trigger for the 2026 Legal Aid means-test schedule. The official 1 April 2026 announcement applies the revised limits to new applications received from that date, not simply to assessments performed after it. The application now carries a source-identified, ISO-verified receipt date; the means-test assessment carries a separately verified assessment date. The link requires the schedule effective date ≤ application receipt date ≤ assessment date. Removed the former free-standing `assessmentOnOrAfterScheduleEffectiveDate` Boolean. Regressions accept the exact 1 April boundary and reject a pre-effective-date application assessed later, an assessment predating its application, and an unverified receipt date. Audit: `source/regulation-35-legal-aid-means-test-application-chronology-audit-2026-12-27.md`. Semantics commit `82dca20a9ab19e3b8927b251c91f7d0b3459f410`; fixture `11b449f39cb7b2d6c87245d000ecc6edb0764220`; regressions `ac242a0bd344e585cb5f61f13d625314718f4932`. Exact-head full CI pending.



The chronology predicate was corrected to remove one stale reference to the former `assessmentOnOrAfterScheduleEffectiveDate` field. Failed intermediate runs 52148347224, 52148423058, 52148462365, 52148481995 and 52148523628 exposed that stale reference; it was removed in commit `a32415de066bfdfc53419304e6260cec707c564c`. The corrected run [52148682784](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52148682784) has passed patch checks, proof-hole scan and pinned Lean build; executable model inventory remains in progress. Exact-head acceptance is pending.



The application-receipt evidence regression set now also rejects a missing evidence identity and an empty source locator. Added in commit `f065b5c7920ee7c342674800d63aff58782d1928`; exact-head full CI pending.



The corrected application-receipt chronology implementation passed exact-head full CI at `a32415de066bfdfc53419304e6260cec707c564c`, run [52148682784](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52148682784), including executable model inventory. The additional missing-evidence-identity and empty-source-locator regressions in `f065b5c7920ee7c342674800d63aff58782d1928` are undergoing exact-head full CI in [52149084350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52149084350); final acceptance of the extended test set remains pending.



### Regulation 35 — 2026 means-test application chronology acceptance — 27 December 2026

The complete application-receipt chronology implementation and evidence regressions passed exact-head full CI at code head `f065b5c7920ee7c342674800d63aff58782d1928`, Actions run [52149084350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52149084350). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The subsequent audit/crosswalk documentation head passed in [52149178038](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52149178038). The 2026 means-test effective-date chronology increment is accepted.



### Regulation 35 — incorporated Legal Aid child routes — 27 December 2026

Formalised Legal Aid Regulations 22(1)–(4) and 23(5), which were not captured by the prior generic child-family means-test Boolean and DVA child-protection merits exception. Regulation 22 now distinguishes a child bringing civil proceedings (all four statutory factors considered; merits and prospects considered) from a child respondent/defendant (merits irrelevant). Regulation 22(4) now has three separate means routes: child's own means when not assisted; identified parent/guardian's means when assisted; and the parent/guardian who exceeds the means test, can afford representation, but fails/refuses/neglects to provide it. The last route permits aid to the child and optional recovery proceedings against the adult. Regulation 23(5) is a separate DVA-child grant ground requiring both protection of the child's best interests and substantial injustice. The child, case, application, means-subject, assessment, calculation artefacts, schedule and source records are identity-linked. The child-specific assessment evidence predicate deliberately does not require a threshold pass, because Regulation 22(4)(c) expressly addresses an assisting adult who exceeds the means test; the recorded pass/fail outcome is instead tied to the actual assessment values. Source audit: `source/regulation-35-legal-aid-child-routes-audit-2026-12-27.md`. Exact-head full CI remains pending.



### Regulation 35 — child Legal Aid proof and identity corrections — 27 December 2026

Further tightened the child means-test evidence chain. The means assessment now requires the income and asset calculation artefacts to identify the same means-subject person, and assisted-child routes require a positive, source-located parent/guardian relationship record with origin/authenticity assessment. Regressions reject substituted income or asset subjects, a mismatched guardian identity, a missing relationship-evidence identity and an empty relationship locator. The child-specific assessment evidence link also preserves the Regulation 27(6) Legal Aid SA residence-exception decision provenance. The means-test pass/fail result is constrained by the actual schedule thresholds; the Regulation 22(4)(c) route cannot be marked as a pass while the linked values exceed the schedule. Semantics: `a6b3231d0471d5e4c74d93553515cf3521632730`; first identity/provenance regressions: `7093d5c9945b2cc59ec2da1bf9348881a9d7cd9e`; additional regressions: `d53fb226fc3f91f5ad394d7559b1f4ebfc8740ce`. The proof simplification was corrected to unfold both the child consultation application and its base general-policy fixture in commit `d30af00427b0687764e674a68b8d94a520716b56`. Exact-head full CI is pending.

The intermediate failed Actions runs are retained, not erased or counted as acceptance: 52149977682, 52149997798, 52150041984, 52150114431, 52150139047, 52150326094, 52150370121, 52150403412, 52150681514, 52150710694, 52150751621, 52150854356, 52150890410, 52150911716, 52151001263, 52151035545, 52151074353, 52151209319, 52151269799 and 52151301578. Their root causes and corrections are recorded in the child-routes source audit. The initial placeholder/source-fixture errors, incomplete fixture fields, threshold-predicate overreach and proof-unfolding omissions were corrected incrementally; no failed run is represented as a passing verification.



### Regulation 35 — Regulation 22(4)(c) discretionary grant and recovery sequencing — 27 December 2026

The child/guardian exception now distinguishes eligibility to be considered from an actual grant. A record may satisfy the Regulation 22(4)(c) conditions while Legal Aid South Africa declines to grant aid; this preserves the statutory "may be provided" discretion. A grant can occur only through the parent/guardian-exceeds-means, can-afford, but-fails/refuses/neglects route. Recovery proceedings against that adult can follow only an actual grant and remain optional; if instituted they require a positive proceeding identity. Added positive refusal and negative recovery-without-grant regressions. Semantics commit `41d1c5945122876e9b182ff0ec040fcfb0697933`; regression commit `f14abccbca3d4bb7a55312e02404f9e6772a8428`; source audit update `a19ee81dca2f3109c25ce05b39d28ed648ecba30`. Exact-head full CI is pending.



### Regulation 35 — Regulation 23(5) assessment provenance — 27 December 2026

The child-specific domestic-violence aid ground now requires separate, source-identified best-interests and substantial-injustice assessment records. Each record has a positive evidence identity, identifies the exact child applicant, carries a source locator, and records origin and authenticity assessment. A grant still requires both statutory findings; a considered refusal remains valid. Regressions reject a substituted child identity, missing injustice-assessment identity and empty source locator. Semantics commit `3b66cd10c4973da085cd6239b64307e6234a9b85`; fixture/regressions commit `3e36ecd63a9944e76a0b0c3fde3f2c2abf4416a4`; source-audit update `a76532859d51b0e2edc3888a9ab18c39658777ad`. Exact-head full CI pending.



### Regulation 35 — child legal-aid grant fixture and Regulation 23(5) verification — 27 December 2026

The Regulation 22(4)(c) model now records the actual grant separately from the statutory permission to provide aid. The positive parent/guardian means fixture initially omitted the new grant field; failed runs [52151935606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52151935606) and [52151970787](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52151970787) exposed it. The fixture was corrected in `8660e0c8a79d9a5d8bad2d40b9650d92bc39241c`. A considered refusal is now positively tested; recovery can follow only an actual grant. Regulation 23(5) best-interests and substantial-injustice assessments also have distinct source-identified evidence records and child identity joins. The earlier run [52152261060](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52152261060) was against a pre-correction fixture head and is not counted as acceptance. The complete current code head is undergoing exact-head full CI in [run 52152530565](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52152530565); executable model inventory remains the acceptance gate.



### Regulation 35 — Legal Aid Regulation 34(1) civil refusal appeals — 27 December 2026

Added a two-tier civil refusal-appeal model under Legal Aid Regulation 34(1) and Legal Aid Manual Version 7 §§3.5.1–3.5.4. It records Head of Office refusal → Provincial Executive appeal, then (after PE refusal) Provincial Executive refusal → Chief Legal Executive appeal. Each stage links notice of appeal rights, refusal reasons, written grounds, the application-document bundle, refusal-authority comments, appeal decision identity and outcome. An unsuccessful CLE appeal exhausts internal remedies; no further internal appeal is permitted, while external judicial relief remains available. The model does not compel an applicant to appeal and does not invent an appeal deadline. It is scoped to civil DVA matters, so the criminal-only Regulation 34(2) section 22 notice is not imposed. Manual Version 7 is source-identified by version, effective date, section locator and official source URL. Audit: `source/regulation-35-legal-aid-refusal-appeal-audit-2026-12-27.md`. Semantics commit `07b9ae82ca13c26bd4925d8f607920c68070bead`; fixtures/regressions commit `67f3d3352141645d306fa473c2c0a378d5354ddc`. Exact-head full CI pending.



### Regulation 35 — Legal Aid Manual Version 7 provenance — 27 December 2026

The civil refusal-appeal process now binds Manual Version 7 to its publication instrument as well as its implementation date: Gazette identity, GG 48429, publication date 14 April 2023, effective date 14 June 2023, section locator §§3.5.1–3.5.4 and official source URL. A negative regression rejects a substituted Gazette number. Source audit update: `85531cf8137ac79043211c161096e5a2fc47d486`; semantics: `04c3bdfa69d1ae6a4c5d20ebafea10d6438e5fee`; fixture: `dadc917c922b62a40cc04e83b99553c8269676bd`; regression: `d6201baa0caa24ab167fabfcf9ca9db1bbf40688`. Exact-head full CI is pending.
