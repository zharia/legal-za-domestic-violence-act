# Regulation 35: incorporated Legal Aid Regulations — civil merits and child-protection exception

**Date:** 27 December 2026  
**Primary DVA source:** Regulation 35, GG 48428, 14 April 2023.  
**Imported source:** Legal Aid South Africa Regulations, GN R.745, GG 41005, 26 July 2017, as amended, including GN R.680, GG 44936, 6 August 2021.  
**Status:** Regulation 13 application gates, Regulation 2 general policy, Regulation 27/28 means-test treatment and Regulations 29/30 have existing formal models. Regulation 9(1) civil-merits gates and Regulation 9(3)(c) child-protection merit-report exception added in this increment.

## Source reconciliation

Regulation 35 of the Domestic Violence Regulations incorporates the 2017 Legal Aid Regulations insofar as applicable to domestic-violence cases and protection-order applications. The 2021 amendment replaced Legal Aid Regulation 13: initial consultation advice concerns rights, procedure and prospects; representation at a court hearing requires good prospects and either a represented/practitioner opposing party or an applicant over 60 or disabled. Existing Regulation 35 application modelling addresses those special gates.

Legal Aid Regulation 9(1), as amended by GN R.680, permits Legal Aid South Africa to grant legal aid in a civil matter, with or without a waiting period, where the matter has good prospects of success, good prospects of enforcement of a court order, and the necessary resources are available, based on a written merit report where applicable. Regulation 9(3)(c) says a merit report is not required for domestic-violence matters to protect the best interests of a child.

Official sources:

- [Domestic Violence Regulations, 2022, GG 48428 (14 April 2023)](https://justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf)
- [Legal Aid South Africa Regulations, GN R.745, GG 41005 (26 July 2017)](https://www.justice.gov.za/legislation/notices/2017/20170726-gg41005-r745-LegalAidActRegs.pdf)
- [Legal Aid South Africa Regulations Amendment, GN R.680, GG 44936 (6 August 2021)](https://www.justice.gov.za/legislation/notices/2021/20210806-gg44936rg11320gon680-LASA.pdf)

## Formal model added

Implemented in `DomesticViolence/RegulationSemantics.lean`: `Regulation35CivilLegalAidAssessment` and `Regulation35CivilLegalAidAssessmentCompliant` model the Regulation 9(1) merits, enforcement and resource conditions. The written merit report is required when applicable, except that the child-best-interests domestic-violence branch must not be represented as requiring a merit report. The substantive prospects, enforcement and resource gates remain in force notwithstanding the exception.

`Regulation35CivilLegalAidAssessmentLinked` joins the assessment to the exact Regulation 13 applicant and case in `Regulation35CaseScope`. The child exception now carries a positive protected-child identity and is joined to a person classified as a child in that same case scope; a free-standing boolean assertion is insufficient.

Positive regressions cover an ordinary civil DVA application with a prepared written merit report and a child-protection application without a required merit report. Negative regressions reject absent enforcement prospects, unavailable resources, an omitted required report, a missing prepared report, a mandatory report on the child-protection branch, and substitution of a non-child identity for the protected child.

## Remaining scope

This increment does not claim that every Legal Aid Regulation incorporated by Regulation 35 has been exhausted. The applicability of civil exclusions, multiple-matter restrictions, legal-aid refusal/termination, contributions and other cross-referenced rules still requires an explicit DVA relevance assessment. The special Regulation 13 route must not be conflated with a blanket assumption that every generic civil rule either applies or is displaced. Legal Aid South Africa retains its statutory discretion; a satisfied model gate is not itself a grant decision.

At the time of this note, the pinned Lean build and proof-hole scan had passed for the Regulation 9 model; executable model inventory was still running in the latest code run. Exact-head acceptance is pending.

### Regulation 35 — child identity and civil-waiting-period priority — 27 December 2026

The child-best-interests merit-report exception is now linked to a positive protected-child identity that must resolve to a person classified as a child in the same case scope. A second cross-reference from Legal Aid Regulation 9(6), inserted by the 2021 amendment, is modelled: where a waiting period is applied to a civil matter involving a child, the matter must receive priority treatment. The child-involved classification is itself joined to a child identity in the same case scope. Negative regressions reject missing priority where the waiting-period trigger applies and a child-involved claim unsupported by a child in the case scope.

The core Regulation 9 civil-merits model, including the child-identity link, passed the pinned Lean build, proof-hole scan and executable model inventory at code head `ef495a85cfa4b901c8cc5e0dd289d0afcea0b5e9`, run 52048966707. The subsequent Regulation 9(6) priority extension is now in CI at latest code head `5410d105d31328bfc1fdc64fcc384477bc026954`, run 52049212874; exact-head acceptance for that extension is pending.


### Legal Aid Regulation 11(12) — concurrent civil legal-aid matters — 27 December 2026

Added `Regulation35ConcurrentCivilMatterDecision` and its linked predicate. The applicant's active civil-matter identities must be positive, unique and include the primary DVA matter. Where more than one civil matter is active, the model requires a positive approval identity matched to its record, an approval assertion, good prospects across the matters, and aggregate costs justified by the benefit to the applicant. A single active matter does not require an approval. The model deliberately does not invent a prohibition on recording an approval where only one matter is active.

Positive regressions cover a single matter without approval and multiple matters with approval. Negative regressions reject missing approval, substituted approval-record identity, absent good prospects, unjustified aggregate costs and omission of the primary DVA matter from the active list. The crosswalk now identifies Regulation 11(12) as part of the Regulation 35 incorporation review. Exact-head CI pending.


### Legal Aid Regulations 11(1), 11(9) and 11(12) — civil exclusions and concurrent matters — 27 December 2026

Added an applicant- and case-bound Regulation 11 grant gate. A grant requires substantial and identifiable material benefit, unless the matter is impact legal services or equality-court litigation; a grant is barred where the applicant is entitled to representation at State Attorney or government-department expense. A denied grant is not forced to satisfy grant criteria. The separate Regulation 11(12) concurrency model limits the applicant to one active civil legal-aid matter unless a positive approval is recorded and matched to its record, all matters have good prospects, and aggregate costs are justified by the benefit. Single-matter applicants need no approval. Positive and negative regressions cover both express material-benefit exceptions, duplicate State-funded representation, applicant identity mismatch, multiple-matter approval, approval provenance, prospects, cost-benefit and primary DVA matter membership.

The 2021 amendment to Legal Aid Regulation 11(3) changes the small-claims exception; its exact amended wording remains in the crosswalk's outstanding source reconciliation rather than being inferred from the original 2017 text. Exact-head CI pending.


### Legal Aid Regulation 31 — partial-subsidy decision — 27 December 2026

Added `Regulation35PartialLegalAidAssessment` and its linked predicate. Under the 2021 amendment, partial subsidy is available for an applicant who fails the means test. The model records the three mandatory decision factors—substantial injustice if aid is not provided, ability to afford own representation, and ability to adjust standard of living—and requires all to be considered when a partial-aid decision is made. For civil matters, it also requires consideration of whether Legal Aid Regulation 9(1) is met. The factors are deliberately treated as matters to consider, not as automatic conjunctive eligibility conditions. A granted partial subsidy must carry a contribution-schedule identity for the Regulation 32 mechanism.

Positive coverage includes a civil DVA applicant who fails the means test, with each factor considered and a contribution schedule identified. Negative regressions reject a grant without means-test failure, omission of each mandatory factor, omission of Regulation 9 consideration for a civil matter, and absence of contribution-schedule identity. Exact-head CI pending.


### Legal Aid Regulations 31–32 — partial subsidy and contribution lifecycle — 27 December 2026

Added `Regulation35LegalAidContributionEvent`, its join to the exact Regulation 31 partial-aid assessment, and `Regulation35LegalAidContributionSourceEvidence`. A partial-aid grant requires a positive contribution-schedule identity, a positive Manual contribution amount and monthly-in-advance payment status. The lifecycle models the four statutory stopping events: full cost recovery, cessation of a criminal trial, conviction plus direct imprisonment, and finalisation of a civil matter. A contribution stream must stop when a stopping event occurs and cannot be marked stopped without one. The model also records discretionary amendment of the contribution amount following changed circumstances and requires a court order granting aid to an applicant who exceeds the means test to provide for a contribution.

The source evidence joins the schedule identity and amount to the Manual and its record, with locator, origin, authenticity and effective-period assertions. Positive regressions cover ongoing civil contributions, civil finalisation and full cost recovery. Negative regressions reject failure to pay monthly in advance, continued contributions after civil finalisation, premature stopping, missing contribution terms in an above-means court order, substituted Manual schedule identity and substituted Manual amount. Exact-head CI pending.


### Legal Aid Regulation 32 contribution lifecycle — exact-head acceptance — 27 December 2026

The Regulation 31/32 partial-aid contribution model, its join to the exact partial-aid assessment and its Manual schedule source-evidence link passed the pinned Lean build, proof-hole scan and executable model inventory at code head `3788b71dc8f2adf3f15f96e1800cd73d54f799aa`, CI run 52050467584. The accepted model covers monthly-in-advance contributions, four statutory stopping events, Manual schedule/amount provenance and the court-order contribution condition.

### Legal Aid Regulation 33 termination and mandatory civil withdrawal — 27 December 2026

Added `Regulation35LegalAidTerminationAssessment`. The model distinguishes discretionary termination grounds (means-test failure, unexplained non-attendance with warrant, unreasonable refusal of settlement) from the mandatory civil withdrawal grounds in Regulation 33(7): trivial/groundless proceedings instituted to annoy, no real or substantial benefit, disproportionate costs relative to relief, or other financial/other reasons that mean legal aid should not have been granted. It also requires a recorded reason for termination, preserves the no-prejudice safeguard for policy/resource termination, and requires continued recipient compliance before a replacement practitioner is appointed after practitioner mandate withdrawal/termination. A positive regression confirms discretionary conduct grounds do not compel termination. Negative tests reject failure to withdraw on mandatory civil grounds, policy/resource termination that prejudices the recipient, and replacement appointment despite recipient non-compliance. Pinned Lean build and proof-hole scan passed at code head `ed918add9ba0b06cb6dcc2aabde996d6b41e3db2`; executable model inventory is pending at run 52050755074.
