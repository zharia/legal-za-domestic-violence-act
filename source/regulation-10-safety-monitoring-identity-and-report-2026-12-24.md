# Regulation 10 — safety-monitoring service, actor continuity and Form 11 report

**Primary instrument:** Regulations under the Domestic Violence Act, 1998, GN R.3289, Government Gazette 48428, 14 April 2023, regulation 10(1)–(7), printed pages 273–274.  
**Official source:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Model:** `DomesticViolence/RegulationSemantics.lean`  
**Tests:** `DomesticViolence/Verification.lean`  
**Scope:** regulation 10 safety-monitoring workflow. This is not a general model of SAPS operations or the entire regulations.

## Source-to-model audit findings

The earlier model represented the broad clerk/station-commander/member sequence and the 24-hour and 12-hour periods, but several statutory distinctions were not explicit. The revised model addresses them.

### 1. Initial inability and final non-service are different states

Regulation 10(5)(b)(iii) requires the assigned member, if the application or safety-monitoring notice could not be served, to contact the complainant in person or telephonically for assistance with the respondent's whereabouts.

That contact is triggered by **initial inability to serve**. It remains required even if service subsequently succeeds.

Regulation 10(5)(b)(v) is a later and distinct condition: if, notwithstanding the complainant's assistance, the respondent still cannot be served, the member must file a non-service return within 12 hours of that inability and state the reason.

The model now has separate facts for:
- `applicationOrNoticeCouldNotBeServed`;
- `memberContactsComplainantForRespondentWhereaboutsIfUnserved`;
- `respondentStillCouldNotBeServedDespiteAssistance`; and
- the conditional non-service return and reason.

A final successful service and a final inability-to-serve outcome are represented as mutually exclusive. A scenario where initial service fails but succeeds after the complainant assists is explicitly tested: both the whereabouts contact and the post-service contact/return are required.

### 2. Assigned-member identity is continuous

Regulation 10(5)(b) assigns the service, contact and return duties to “the member” who was assigned by the station commander. Regulation 10(7) requires a report by that member.

The new `Regulation10IdentityLink` and `Regulation10IdentityLinked` bind the same assigned member across:
- the service attempt;
- contact with the complainant upon receipt of the notice;
- post-service contact, where service succeeds;
- whereabouts contact, where initial service fails;
- the applicable service/non-service return; and
- the Form 11 report.

The same complainant is bound across the contact events and report. The same safety-monitoring notice is bound across service on the station commander, assignment to the member, respondent-service attempt, applicable return and Form 11.

### 3. Form 11 content and timing are more precise

Regulation 10(7) requires more than a report that merely resembles Form 11. The revised `Regulation10ReportCompliant` separately represents:

- the member's report of when and how the complainant was contacted upon receipt of the notice;
- whether the complainant or a related person appeared hurt or threatened, property-damage/threat and animal-harm/threat information;
- where the complainant appeared hurt or threatened, recording what information was given, including medical-assistance, shelter and criminal-complaint information where those items were given. The related-person harm/threat status is recorded under regulation 10(7)(b)(ii)(aa), but that fact alone does not trigger the separate referral-information condition in subparagraph (iii);
- filing within **48 hours after expiry of the period stated in the notice**;
- one Form 11 for every contact made with the complainant and the outcome of the safety monitoring; and
- the clerk's capture of the report on ICMS.

The model no longer treats medical and shelter referrals as universally required actions. The regulation requires the report to state what information was given in the relevant hurt/threatened circumstance; the model therefore records the information actually given and requires the report to preserve those details.

### 4. Existing deadlines remain distinct

The model keeps separate:
- clerk's notification of the complainant within two hours after the court decision;
- immediate service of the notice on the station commander;
- immediate assignment by the station commander;
- member's service attempt within 24 hours of assignment;
- return of service as soon as reasonably possible and within 12 hours after service;
- non-service return within 12 hours after inability persists despite assistance; and
- Form 11 filing within 48 hours after expiry of the notice period.

These are not collapsed into one generic deadline.

## Lean declarations

The current model separates:
- `Regulation10OperationalCompliant`;
- `Regulation10ReportCompliant`;
- `Regulation10IdentityLink`;
- `Regulation10IdentityLinked`; and
- `Regulation10Compliant`, which requires all three dimensions.

The workflow now includes the explicit `relatedPersonAppearedHurtOrThreatened` fact. A positive boundary case verifies that a related person's apparent harm is reported while the conditional referral-information rule remains tied to the complainant's condition.

The regression set includes:
1. ordinary successful service;
2. initial inability followed by successful service;
3. inability persisting despite complainant assistance;
4. the initial-failure whereabouts-contact obligation;
5. assigned-member substitution rejection;
6. complainant substitution rejection;
7. notice substitution rejection;
8. Form 11 filing deadline;
9. single-Form-11 coverage of all contacts and outcome;
10. clerk's ICMS capture; and
11. conditional reporting when the complainant appeared hurt or threatened.

## Verification

The related-person reporting refinement then passed exact-head full CI [51558006071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51558006071) against code head `bc426b8c000bcf404526401191bb7e6412fdf453`, including the Lean build, proof-hole check and executable model inventory. The workflow passed the Lean build, proof-hole check and executable model-inventory check.

## Limits and remaining work

This is a formalisation of regulation 10's source-bounded workflow, not a complete formalisation of the DVA regulations. It does not model SAPS internal assignment systems, the actual ICMS implementation, delivery-provider reliability, or factual truth of the complainant/member evidence. The Reg 9–10 repository case-reference join remains an outstanding cross-regulation integration check.

The source-to-model audit for regulations 1–37 remains open. The older statements in `source/r3289-regulations-full-formalisation.md` that regulations 9–37 are unmodelled, or that regulation 32 is unmodelled, are stale and have been corrected in that source note.
