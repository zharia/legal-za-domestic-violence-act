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



### 5. Form 10 court-order terms under regulation 10(2)

The prescribed Form 10 order is now modelled as `Regulation10Form10OrderCompliant` and is included in `Regulation10Compliant`. The model records the court-side conditions: an existing protection order, a shared residence, the complainant's application, reasonable grounds to suspect a threat to the complainant's personal safety, and issuance of the safety-monitoring notice.

It separately records the member's Form 10 directions: immediate contact after receipt of the court order using a means in the Annexure; attendance at the shared residence; an attempt to serve the respondent by hand; private communication with the complainant and ascertainment of wellbeing; conditional entry into the joint residence and no more than reasonably required force if the member is prevented from seeing the complainant; contact with the complainant or a person acting on the complainant's behalf if the notice cannot be served; and submission of a return within six hours of receiving the court order, by hand or electronically. The order also records its service date and stated expiry date; the model requires the expiry date not to precede service. It records the expiry-report actor category (station commander or delegate) and the requirement for that actor to report to court within 48 hours after expiry.

The identity model binds the same assigned member to the Form 10 receipt contact, shared-residence service attempt, private communication and Form 10 return, and binds the Form 10 order/return to the same notice identity. The expiry-report submitter is now also identity-bound: the station-commander route requires the submitter identity to equal the station commander identity and carries no delegate identity; the delegate route requires authorisation and an explicit delegate identity equal to the submitter identity. Positive and negative regressions reject a delegate/submitter mismatch and a contradictory delegate identity on the station-commander route.

**Unresolved source/legal question:** Form 10 requires a return within six hours of receipt of the court order, while regulation 10(5)(b)(iv)–(v) separately states a 12-hour limit after service or after inability to serve persists despite assistance. Both requirements are represented independently. The model does not decide whether the Form 10 term is an additional order-specific deadline, an earlier preliminary return, or a drafting/version inconsistency; nor does it assert that every real-world timeline can satisfy both. Separately, Form 10's station-commander/delegate expiry report within 48 hours of the order's expiry is distinct from Form 11's assigned-member report to the clerk within 48 hours after expiry of the safety-monitoring notice period. Independent South African legal review is required.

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

The expanded Form 10 expiry/report and distinct service-semantics tranche passed exact-head full CI [51562142803](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51562142803) against code head `e8dddca73914344f82846f0e09e5df6852ab0c70`, including the Lean build, proof-hole check and executable model inventory. The workflow passed the Lean build, proof-hole check and executable model-inventory check.

## Limits and remaining work

This is a formalisation of regulation 10's source-bounded workflow, not a complete formalisation of the DVA regulations. It does not model SAPS internal assignment systems, the actual ICMS implementation, delivery-provider reliability, or factual truth of the complainant/member evidence. The Reg 9–10 join now binds the application capture, notice capture and workflow to one case/unique reference. It remains partial: the respondent return, station-commander return and Form 11/ICMS capture are not yet all joined to the same repository case record.

The source-to-model audit for regulations 1–37 remains open. The older statements in `source/r3289-regulations-full-formalisation.md` that regulations 9–37 are unmodelled, or that regulation 32 is unmodelled, are stale and have been corrected in that source note.


## Exact-head verification — 26 December 2026

The combined identity refinement passed the complete pinned CI workflow, including Lean build and executable model inventory, on code head `f8cea664772117df623fa41ec54c8ca9626a371c`: [run 51972526029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51972526029). Later changes to the completion ledger are documentation-only; the verified code is unchanged.
