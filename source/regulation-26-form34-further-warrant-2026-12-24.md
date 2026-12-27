# Regulation 26 — Form 34 affidavit and second/further warrant workflow

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), printed p. 280.  
**Related Act provision:** DVA s 8(3).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.  
**Verified code head:** `650082af71a2b1f9e6d4b85f8323517e7f056e02`; exact-head full CI [51591491206](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51591491206) passed.

## Form 34 affidavit

The model requires substantial correspondence with Form 34; the complainant-protection ground; an express statement of the existing-warrant disposition; and submission of the affidavit to the clerk by hand or electronically. The existing-warrant disposition is typed as **executed and cancelled**, **lost**, or **destroyed**. The first is a paired disposition, not two independent alternatives.

The further warrant is separately required to be authorised and issued by the court, reflecting the Act s 8(3) gateway.

## Regulation 26(4) clerk duties

On the day of issue, the clerk must:
1. upload and capture the issued further warrant on the integrated repository;
2. upload and capture the warrant with relevant information on that repository;
3. submit a certified copy of the further warrant together with a copy of the protection order to the complainant's chosen police station, by hand or electronically; and
4. electronically notify the complainant that the warrant/order documents have been submitted.

The model keeps Regulation 26's repository requirements distinct from Regulation 25's ICMS-plus-repository requirements. No ICMS capture condition is imported.

## Identity and date continuity

`Regulation26FurtherWarrantJoin` links the same case across affidavit, warrant, repository, police bundle and complainant notification; the protection order across warrant/repository/police bundle; the existing warrant named in Form 34; the further warrant across repository/relevant-information/police/notification records; complainant identity across affidavit/order/notification; and the complainant's chosen station to the submission destination. Issue day must equal both repository capture days, police submission day and complainant notification day.

## Regression coverage

Positive cases cover executed-and-cancelled, lost and destroyed existing-warrant dispositions, plus electronic affidavit/police submission. Negative cases reject a missing affidavit statement of disposition, a warrant not authorised/issued by court, substituted existing-warrant identity, wrong police station and late complainant notification.

Exact-head full CI [51591491206](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51591491206) passed against `650082af71a2b1f9e6d4b85f8323517e7f056e02`, including Lean build, proof-hole checks and executable model inventory.

## Remaining limitations

The model does not establish factual sufficiency of the affidavit, actual warrant grounds, real-world repository operation, successful police delivery or electronic-notice delivery. Paragraph-level Form 34 field reconciliation and whole-Regulation source audit remain open.

**Next:** Regulation 27 cost order, ICMS/repository capture and Regulation 32 service/return integration, preserving payer/provider/case/order identities.


## Cross-regulation correction — Regulation 32 hand-forwarding rule (26 December 2026)

A subsequent cross-regulation audit found that the initial Regulation 26 model required a certified copy of the further warrant but did not separately condition certification of the protection-order copy when the police bundle was delivered by hand. The model now requires `protectionOrderCopyCertifiedIfHandDelivered` when `policeSubmissionMode = .handDelivery`, consuming Regulation 32(2)(b)(ii). Electronic submission remains exempt from this additional certification condition. Positive electronic and negative hand-delivery regressions have been added.

The source packet now also requires a positive case identity and issue-day token, and pairwise distinct record identities for the warrant repository capture, relevant-information capture, police submission and complainant notification. Exact-head code `844a4072f8bac3549d58ea457422755802c39e50`; CI `51926619719` queued, acceptance pending.


## Protection-order and police-bundle artifact provenance — 26 December 2026

The source packet now distinguishes the legal protection-order identity from the actual protection-order document and artifact sent in the Regulation 26(4) police bundle. The source document and artifact each have court-record and police-bundle identity copies, with source-origin, authenticity and artifact-match propositions. The further-warrant artifact likewise has an explicit police-bundle identity in addition to its court-record identity. Negative substitutions reject a different protection-order document, a different protection-order artifact and a different further-warrant bundle artifact even where the logical order/warrant identities remain unchanged.

Code head `f822ad14b48439c50ad2a65c3aacf636cdfadac6`; exact-head CI pending.


### Form 34 deponent identity binding — 27 December 2026

Added a distinct Form 34 deponent identity and require it to match the complainant identity. The prescribed form states that Part A is completed by the complainant; the earlier model represented the deponent's signature but did not prove that the deponent and complainant were the same person. A negative regression rejects a substituted deponent. This closes the model-level role/identity gap without claiming external identity authentication.
