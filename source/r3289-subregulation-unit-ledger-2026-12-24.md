# R.3289 delegated-instrument source-unit ledger — Regulations 12–13 and Regulation 32 dependencies

**Instrument:** GN R.3289, Government Gazette 48428, RG 11572, 14 April 2023.  
**Primary PDF:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Purpose:** Stable subregulation-level locators for the Regulation 12/13 service tranche. This is a delegated-instrument ledger, not a replacement for the Act's B1/B2 source-unit register.

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head 75de44263ed939f1d359ef82ca79a7a6a8a0530b |
|---|---|---|---|
| R3289:12(1) | Regulation 12(1) | Form 13; show-cause notice; specified return date. | Substantively represented in `Regulation12ShowCauseNotice`; date and form conditions consumed by the Reg 12–32 join. |
| R3289:12(2) | Regulation 12(2) | Notice, certified application copies and supporting affidavit copies served on respondent under Reg 32(1). | Substantively represented; certified-copy condition, respondent identity and service event joined. |
| R3289:12(3)(a) | Regulation 12(3)(a) | Clerk notifies complainant no interim order was issued, only where none was issued. | Conditional branch represented. |
| R3289:12(3)(b) | Regulation 12(3)(b) | Clerk notifies complainant that show-cause notice was issued, on same trigger. | Conditional branch represented. |
| R3289:12(3)(c) | Regulation 12(3)(c) | Clerk notifies complainant of hearing date, on same trigger. | Conditional branch represented; notification date is linked to the date in the notice. |
| R3289:13 | Regulation 13 | Certified copies of interim order and original warrant served on complainant under Reg 32(1). | Substantively represented; distinct document types, complainant recipient and service event linked. |
| R3289:32(1) | Regulation 32(1) | Authorised hand-service actors for documents specified there. | Consumed by hand-service branch; Reg 13 cross-reference interpretation remains for legal review. |
| R3289:32(2)(a) | Regulation 32(2)(a) | General clerk service by certified copy or electronic service. | Consumed by electronic-service clerk restriction and service authority model. |
| R3289:32(7)–(9) | Regulation 32(7)–(9) | Return particulars, non-service reason/attempts and 24-hour return deadline. | Consumed by shared return predicate in both joins. |
| R3289:32(11)–(12) | Regulation 32(11)–(12) | Electronic delivery proof, return and retention. | Consumed by shared electronic-proof predicate and event binding. |
| R3289:32(18) | Regulation 32(18) | Electronically served document regarded as original and need not be certified. | Consumed by shared electronic-document predicate; interaction with Reg 13 original-warrant wording flagged for review. |

## Coverage boundary

This ledger assesses only the subregulations required for this bounded integration. It does not close the complete Regulations 1–37 source-unit audit, all of Regulation 32, the B1/B2 Act crosswalk, or the delegated-instrument commencement/version audit. The remaining Regulations 14–31 require their own paragraph-level source disposition and service joins where Regulation 32 is invoked.


## Regulation 14 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head 32266c356de896f2c197ac67a8e86bfa8c1fdba5 |
|---|---|---|---|
| R3289:14(1)(a) | Regulation 14(1)(a) | Witness subpoena substantially corresponds with Form 14. | Included in `Regulation14Compliant` and joined service predicate. |
| R3289:14(1)(b) | Regulation 14(1)(b) | Production subpoena substantially corresponds with Form 15. | Included in `Regulation14Compliant` and production branch. |
| R3289:14(2)(a)–(d) | Regulation 14(2) | Appearance date/time, physical court address/room, conditional AV contact, consequences. | All four content conditions represented; AV contact remains conditional on suitability. |
| R3289:14(3)(a) | Regulation 14(3)(a) | Original subpoena served by hand with copy or electronically. | Service mode joined to Reg 32; hand copy condition preserved; original-plus-copy distinguished from generic certified-copy rule. |
| R3289:14(3)(b) | Regulation 14(3)(b) | Person served informed of purpose, consequences and production objection right. | Purpose/consequence explanation unconditional; objection-right explanation conditional on production subpoena. |
| R3289:14(4) | Regulation 14(4) | Return and duplicate submitted to clerk; ICMS and repository capture. | Bound to same subpoena/case/affected-person identities in `Regulation14To32ServiceJoin`. |
| R3289:14(5) | Regulation 14(5) | Service at least ten days before hearing. | Explicitly required in `Regulation14Compliant`. |
| R3289:14(6) | Regulation 14(6) | Production before noon day before hearing; hand/electronic/portal if practical. | Conditional production deadline and channel type represented. |
| R3289:14(7)(a)–(b) | Regulation 14(7) | Written objection before noon day before hearing, clerk notification and grounds, attendance. | Conditional objection branch represented and exercised in positive regression. |
| R3289:14(8)(a)–(c) | Regulation 14(8) | AV link before hearing, proof after failure to attend, inability reported to clerk. | Conditional AV branch represented and exercised in positive regression. |
| R3289:32(2)(a) | Regulation 32(2)(a) | General clerk service by certified copy or electronic service unless otherwise provided. | Clerk actor required; Regulation 14's specific original-plus-copy hand service retained. |
| R3289:32(7)–(9) | Regulation 32(7)–(9) | Return particulars and 24-hour return deadline. | Consumed by shared return predicate. |
| R3289:32(11)–(12) | Regulation 32(11)–(12) | Electronic delivery/f filing proof and retention. | Consumed by shared electronic-proof predicate and event binding. |

The complete Regulations 1–37 source-to-model audit remains open. The next units are Regulations 15–22, followed by 23–31.


## Regulations 15–17 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head 5128ae5ff085f6664908faa8e1ea3a1750c38660 |
|---|---|---|---|
| R3289:15(1) | Regulation 15(1) | Form 16 direction substantially corresponds. | Required by the Reg 15 direction join. |
| R3289:15(2) | Regulation 15(2) | Clerk serves Form 16 on ECSP by hand/electronic. | Joined to Reg 32 actor, service mode, return and proof; provider identity bound. |
| R3289:15(3) | Regulation 15(3) | Form 16 and return captured on ICMS. | Case/direction identity bound to capture. |
| R3289:15(4)(a) | Regulation 15(4)(a) | Conditional Form 17 tariff order. | Conditional on `tariffOrderMade`; Form 17 correspondence required. |
| R3289:15(4)(b) | Regulation 15(4)(b) | Clerk serves tariff order on person liable to pay by hand/electronic. | Separate Reg 32 join with liable-person identity, distinct from ECSP identity. |
| R3289:16(1)–(2) | Regulation 16 | Provider Form 18 affidavit by hand/electronic; clerk captures ICMS and submits to court. | Filing join binds direction/provider/case/affidavit/capture/court submission. |
| R3289:17(1)–(2) | Regulation 17 | Provider Form 19 extension/cancellation application by hand/electronic; clerk captures and submits. | Filing join binds direction/provider/case/application/capture/court submission; relief is typed extension/cancellation. |
| R3289:32(2)(a) | Regulation 32(2)(a) | Clerk service by certified copy or electronic service. | Consumed by Form 16/Form 17 service joins. |
| R3289:32(7)–(12) | Regulation 32(7)–(12) | Return, deadline and electronic proof. | Consumed by both Regulation 15 service joins. |

The exact individual Form 18/Form 19 field semantics remain open; this ledger records only the source units consumed by the present joins. Regulations 18–31 and full Regulations 1–37 reconciliation remain outstanding.


## Regulations 18–19 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head b51ef47d2969a9a583e34c8e1327515e562eaba9 |
|---|---|---|---|
| R3289:18(1) | Regulation 18(1) | Form 20 request substantially corresponds. | Form 20 semantic fields separately model confidentiality, application/direction/provider/court contacts, evidence sought, deadline and clerk/service particulars. |
| R3289:18(2) | Regulation 18(2) | Court-identified clerk serves ECSP by hand/electronic. | Clerk identity bound to service actor; service joined to Reg 32 authority, mode, return and proof. |
| R3289:18(3) | Regulation 18(3) | Request and return captured on ICMS and repository. | Same request/case identity bound across return and capture. |
| R3289:18(4) | Regulation 18(4) | Provider Form 21 affidavit filed by hand/electronic. | Confidential affidavit, application/direction/clerk/provider deponent, requested-evidence response, oath/affirmation and Form 20 deadline represented. Request identity and provider/case continuity required. |
| R3289:18(5) | Regulation 18(5) | Clerk captures additional evidence on ICMS and submits to court. | Both duties required and affidavit/capture/court-submission identities joined. |
| R3289:19(1) | Regulation 19(1) | Court informs ECSP of Form 19 application outcome on Form 22. | Outcome tied to the same underlying Form 19 application, direction, provider and relief; success/unsuccessful selection and conditional reasons represented. |
| R3289:19(2) | Regulation 19(2) | Court-identified clerk serves completed Form 22 by hand/electronic. | Clerk identity bound to service actor; service joined to Reg 32. |
| R3289:19(3) | Regulation 19(3) | Form 22 and return captured on ICMS and repository. | Same outcome/case identity bound across return and capture. |
| R3289:32(2), (7)–(12) | Regulation 32 service and proof | Clerk authority, return, electronic proof and retention. | Consumed by Reg 18 and Reg 19 service joins. |

The model does not yet calculate court-day deadlines or establish evidential truth. Detailed Form 18/Form 19 field reconciliation remains open. Regulations 20–31 and the complete Regulations 1–37 audit remain outstanding. Source note: `source/regulations-18-19-ecsp-evidence-outcome-2026-12-24.md`.


## Regulation 20 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head 87f192e323b83a4e1454a6058c0d998ea5967c27 |
|---|---|---|---|
| R3289:20(1) | Regulation 20(1) | Form 23 removal/disabling order. | Form 23 correspondence required by the Regulation 20 base model and linked to the service event. |
| R3289:20(2) | Regulation 20(2) | Immediate electronic service by clerk, no later than one hour. | Court-identified clerk, electronic service, Regulation 32 return/proof, and numeric `hoursFromOrderToService ≤ 1`. |
| R3289:20(3)(a)–(c) | Regulation 20(3) | Form 24 affidavit, 14-day challenge and filing with clerk by hand/electronic. | Separate typed filing join; provider/order/case/challenge identities linked; numeric `daysFromRemovalOrderService ≤ 14`. |
| R3289:20(4)(a)–(b) | Regulation 20(4) | Form 25 request for additional evidence served on provider by hand/electronic. | Form 25 semantic fields and Regulation 32 service authority, return, electronic proof and identity continuity. |
| R3289:20(5) | Regulation 20(5) | Form 26 provider affidavit submitted by hand/electronic. | Form 26 deponent/clerk/application/direction/requested-evidence/deadline predicates; same Form 25 request/provider/challenge/case identity. |
| R3289:20(6)(a)–(b) | Regulation 20(6) | Good-cause Form 27 order and service on provider by hand/electronic. | Conditional on provider challenge plus court-determined good cause; Form 27 joined to Regulation 32 authority, return, proof and identity. |
| R3289:32(2), (7)–(12) | Regulation 32 service and proof | Clerk authority, return, electronic proof and retention. | Consumed by Form 23, Form 25 and Form 27 service joins. |

Form 24 remains a filing to the clerk, not a Regulation 32 service event. The numeric deadline predicates do not calculate actual calendar timestamps. Form-level field-by-field reconciliation remains open. Regulations 21–31 and full Regulations 1–37 reconciliation remain outstanding. Source note: `source/regulation-20-removal-challenge-evidence-2026-12-24.md`.


## Regulations 21–22 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head 7af61400a28f643aec2d0caf3d41c69557229291 |
|---|---|---|---|
| R3289:21(1) | Regulation 21(1) | Provider notifies Communications and Digital Technologies DG in writing when particulars change. | Conditional written-notice duty; provider and changed-particulars identities are linked to the notice. |
| R3289:21(2)(a) | Regulation 21(2)(a) | Provider list and subsequent amendments available on the department's internal website. | List/version and amendment identity are linked to the published list; joined to the Act s 5B(8) list-content/maintenance predicate. |
| R3289:21(2)(b) | Regulation 21(2)(b) | Communications DG emails or hand-delivers the list to the Justice DG. | Email/hand delivery mode represented; list/version continuity and intended recipient identity are linked. Communications DG and Justice DG identities remain distinct. |
| R3289:22 | Regulation 22 | State tariff refund order substantially corresponds with Form 28. | Form 28 join models prior State payment order, actual State payment, matter/payment identities, provider, amount and each recipient/no-refund alternative. |

The Regulation 21 join consumes `Section5BProviderListFacts`/`Section5BProviderListCompliant` from `ElectronicCommunications.lean`, so the same list workflow is subject to the Act's s 5B(8) requirements for compilation/maintenance, provider particulars (name, physical/postal addresses, email, telephone/facsimile, responsible persons), change notification without undue delay and availability to all courts without undue delay. The identity join distinguishes the Communications DG's receipt of the provider's change notice from the separate Justice DG destination for the distributed list.

Regulation 22 tests include positive complainant, representative, respondent and no-refund branches, plus negative amount, recipient, unpaid-State-costs and prior-payment-order mismatch cases. This remains a bounded model increment; it does not verify a real-world provider list, departmental distribution or payment evidence.

Source note: `source/regulations-21-22-ecsp-list-refund-2026-12-24.md`. Exact-head full CI [51584964736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51584964736) passed against `7af61400a28f643aec2d0caf3d41c69557229291`. Regulations 23–31 and the full Regulations 1–37 source-to-predicate reconciliation remain outstanding.


## Regulation 23 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head 8a79f70154c47bb820dfa40a96b587d7f9feb1c7 |
|---|---|---|---|
| R3289:23(1)(a) | Regulation 23(1)(a) | Form 29 where an interim protection order was issued, except the CPA s 60(12) route. | Mutually exclusive Form 29 branch; wrong Form 30 selection rejected. |
| R3289:23(1)(b) | Regulation 23(1)(b) | Form 30 where no interim order was issued or the order is under CPA s 60(12). | Mutually exclusive Form 30 branch; wrong Form 29 selection rejected. |
| R3289:23(2)(a) | Regulation 23(2)(a) | Clerk deals with CPA s 60(12) order as if issued under the DVA. | Conditional CPA route requires explicit treatment-as-DVA-order fact. |
| R3289:23(2)(b) | Regulation 23(2)(b) | Criminal-court clerk submits criminal proceedings record to protection-order clerk. | Conditional record-transfer requirement; missing transfer rejected. |
| R3289:23(3)(a) | Regulation 23(3)(a) | Original final order served on respondent under Regulation 32(1) or (2)(a)(i). | Successful hand-service join; actor depends on respondent presence; order/case/respondent/return identities linked. Original-versus-certified-copy wording tension with Regulation 32(2)(a)(i) is preserved. |
| R3289:23(3)(b) | Regulation 23(3)(b) | Certified final-order copy and original warrant served on complainant under Regulation 32(1) or (2)(a)(i). | Separate successful hand-service join; clerk, order/warrant/case/complainant/return identities linked; substituted complainant rejected. |
| R3289:32(1), (2)(a)(i), (7)–(12) | Regulation 32 service, returns and proof | Actor/method, return content/deadline and electronic proof. | Consumed by Regulation 23 service joins; electronic service is not substituted for the Reg 23(3) hand-service reference. |

The successful-service path and both respondent and complainant non-service/alternative-service branches are modelled. Each alternative path requires the Form 40 return, immediate clerk notice, Form 41 request, requester-attributed likelihood assessment and Form 42 authorisation, with order/case/recipient/requester/request/order identities linked. The complainant branch additionally carries a positive warrant identity through the alternative request; the respondent branch explicitly carries no warrant identity. No actual alternative service success is asserted. Source note: `source/regulation-23-final-order-reg32-service-join-2026-12-24.md`. Exact-head full CI [51587755270](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51587755270) passed.


The Regulation 23 alternative-service join passed exact-head full CI [51588656367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51588656367) against `37861e4b724ae1d77779ad60ce152a335510b9ee`. The successful-service path is separately verified under run 51587755270. Source note updated.


## Regulation 24 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head fe953532e72f334aadc8212a2ce9800223d5db40 |
|---|---|---|---|
| R3289:24(1) | Regulation 24(1) | Form 31 for interim-order extension or discharge. | Conditional Form 31 trigger; no Form 31 without extension/discharge. |
| R3289:24(2) | Regulation 24(2) | Form 32 for notification of extended return date. | Conditional Form 32 trigger only when interim order/return date is extended. |
| R3289:24(3) | Regulation 24(3) | Clerk serves completed forms on complainant and respondent by hand/electronically. | Separate party-specific Regulation 32 joins; both positive routes tested. |
| R3289:24(4)(a)–(b) | Regulation 24(4) | If clerk cannot serve one/both parties, complete Form 40 and Form 41 and approach court for alternative service. | Alternative-service join consumes Form 40/41, requester likelihood, court approach and Form 42 authorisation; party/requester/form identities linked. |
| R3289:24(5)(a)–(b) | Regulation 24(5) | If the clerk cannot serve one or both parties but service under subreg (3) has been effected, capture Forms 40/41 on ICMS and repository. | Conditional capture trigger is modelled as inability to serve one/both AND service under (3); total non-service does not activate this timing limb. Both forms remain required under (4) whenever inability to serve is established. |
| R3289:32(1)–(18) | Regulation 32 | Service actor/method, returns, proof, non-service and alternative service. | Consumed by Regulation 24 successful and unsuccessful party-specific joins. |

The Form 31/Form 32 issuance predicates are conditional: no event means no form/service duty; discharge requires Form 31; extension requires both Form 31 and Form 32. Regulation 24(5)'s capture timing is now represented explicitly: where the clerk cannot serve one/both parties and service under (3) has nevertheless been effected for the other party, Forms 40/41 and the relevant repository information must be captured; total non-service does not trigger this post-service capture limb. The positive and negative timing fixtures are in `DomesticViolence/Verification.lean`. Source note: `source/regulation-24-forms31-32-party-service-2026-12-24.md`. Exact-head full CI [51589815063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51589815063) passed.


## Regulation 25 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head acee62273c4b68c252a0ca6baa6f663d9826240c |
|---|---|---|---|
| R3289:25(1) | Regulation 25(1) | Court authorises/issues Form 33 warrant. | Court-authority/issue condition and substantial Form 33 correspondence. |
| R3289:25(2)(a) | Regulation 25(2)(a) | Clerk captures warrant on ICMS on day of issue. | Same-day ICMS capture; issue/capture day identity equality. |
| R3289:25(2)(b) | Regulation 25(2)(b) | Clerk uploads/captures warrant and relevant information in integrated repository. | Same-day repository upload/capture; warrant/case identity continuity. |
| R3289:25(2)(c) | Regulation 25(2)(c) | Certified warrant copy plus protection-order copy submitted by hand/electronically to complainant's chosen police station. | Separate document requirements, hand/electronic mode, same-day submission, chosen-station identity and warrant/order/case continuity; hand-delivered order copy must be certified under Reg 32(2)(b)(ii). |

The model distinguishes the certified copy of the warrant from the copy of the protection order; it does not require an advanced/electronic signature or certification for electronic delivery. Source note: `source/regulation-25-form33-warrant-issue-police-delivery-2026-12-24.md`. Exact-head full CI [51590502291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51590502291) passed.


## Regulation 26 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head 650082af71a2b1f9e6d4b85f8323517e7f056e02 |
|---|---|---|---|
| R3289:26(1) | Regulation 26(1) | Form 34 affidavit for second/further warrant. | Form 34 correspondence required. |
| R3289:26(2)(a) | Regulation 26(2)(a) | Affidavit states further warrant is required for complainant's protection. | Explicit affidavit ground required. |
| R3289:26(2)(b) | Regulation 26(2)(b) | Existing warrant executed and cancelled, lost or destroyed. | Typed alternatives: executed-and-cancelled, lost, destroyed; affidavit must record disposition. |
| R3289:26(3) | Regulation 26(3) | Affidavit may be submitted by hand or electronically. | Typed submission mode plus submission-to-clerk fact. |
| R3289:26(4)(a) | Regulation 26(4)(a) | Further warrant uploaded/captured on integrated repository on issue day. | Same-day repository capture. |
| R3289:26(4)(b) | Regulation 26(4)(b) | Warrant and relevant information uploaded/captured on repository on issue day. | Separate same-day relevant-information capture. |
| R3289:26(4)(c) | Regulation 26(4)(c) | Certified further-warrant copy plus protection-order copy submitted to complainant's chosen station by hand/electronic means. | Distinct documents, typed delivery mode and chosen-station identity link. |
| R3289:26(4)(d) | Regulation 26(4)(d) | Complainant electronically notified of submission. | Electronic notice required on issue day and linked to complainant/warrant/station. |

Unlike Regulation 25, Regulation 26 does not expressly require ICMS capture; the model does not import that condition. Source note: `source/regulation-26-form34-further-warrant-2026-12-24.md`. Exact-head full CI [51591491206](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51591491206) passed.


## Regulation 28 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head ffd4426e17ed37749a7a7c79c0076f46c14168d3 |
|---|---|---|---|
| R3289:28(1)(a) | Regulation 28(1)(a) | Written notice substantially corresponds with Form 36. | Typed Form 36 content includes court/case, respondent, personal appearance, hearing place/date/time, s 17(1)(a) charge and alleged-offence particulars; substantial correspondence also required. |
| R3289:28(1)(b) | Regulation 28(1)(b) | Clerk captures notice on ICMS. | Separate ICMS-capture duty. |
| R3289:28(2)(a) | Regulation 28(2)(a) | SAPS member files copy in docket for prosecutor by hearing date. | Docket/prosecutor filing represented with hearing-date deadline. |
| R3289:28(2)(b) | Regulation 28(2)(b) | SAPS member submits copy by hand/electronically to protection-order clerk. | Distinct clerk-copy duty; delivery mode typed. |
| R3289:28(3) | Regulation 28(3) | Failure to appear at specified place/date/time or remain is offence; on conviction fine or imprisonment up to one year. | Two alternative failure limbs; conviction separated from offence; sentence is fine or imprisonment with one-year ceiling; no fine ceiling invented. |
| R3289:28(4)(a)–(b) | Regulation 28(4)(a)–(b) | Court may issue arrest warrant if satisfied from duplicate notice of handing and failure to appear or remain. | Discretionary election; duplicate identity, handing proof, either failure limb and court satisfaction form gateway; no mandatory-issuance inference. |

Form 36's certificate content is represented: the SAPS member certifies handing the original notice to the respondent and explaining its contents. The source note records the Form 36 anchor separately from the regulation text. Exact-head full CI [51603643867](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51603643867) passed against `035f053b4a4848fa124a8dec9a9eb982fd176dec`, including Lean build, proof-hole scan and executable model inventory. Earlier proof failures are recorded in the Active Execution Handoff and were corrected.


## Regulation 29 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head b4a0d2a5a6dd9372f36282ea8f5e0268f6f67d51 |
|---|---|---|---|
| R3289:29(1) | Regulation 29(1) | Clerk informs area-relevant station commander and National Commissioner, as soon as reasonably possible and within 24 hours of final-order issue, using Form 37. | Four alternative respondent-area bases typed; selected station-area relationship required; National Commissioner recipient separately required; qualitative promptness and hard 24-hour bound separately represented. |
| R3289:29(2) | Regulation 29(2) | Clerk serves completed Form 37 on both recipients under Regulation 32. | Separate station and Commissioner services; clerk actor; hand-certified-copy/electronic alternatives; each service must have a Regulation 32-compliant return. |
| R3289:29(3) | Regulation 29(3) | After service, clerk captures Form 37 and return of service on ICMS. | Both services must precede capture; Form 37 and both returns must be captured. |

Form 37 fields and the case/party/order/recipient/station/area/clerk/form identity chain are represented. Exact-head full CI [51605267944](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51605267944) passed against `b4a0d2a5a6dd9372f36282ea8f5e0268f6f67d51`. The forward-reference failure in run [51604410476](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51604410476) was corrected by placing the Regulation 29 model after the Regulation 32 definitions it consumes.


## Regulations 30–34 source-unit disposition — 24 December 2026

| Source-unit ID | Enacted unit | Semantic content | Lean disposition at code head 5bbda98a6ccbf8960b637ba1062cea9940415a05 |
|---|---|---|---|
| R3289:30(1) | Regulation 30(1) | Form 38 application for variation or setting aside. | Typed Form 38 affidavit/content predicate; applicant role and party identity linked; existing order and Form 38 identities joined. |
| R3289:30(2) | Regulation 30(2) | Submit application by hand or electronically to clerk. | Typed submission channel; filing required; Form 38 annexure copy-to-other-party instruction represented with recipient identity continuity. |
| R3289:31(1) | Regulation 31(1) | Form 39 notice of variation or setting aside. | Typed Form 39 content, applicant role and requested relief; variation particulars conditional on court outcome. |
| R3289:31(2)(a)–(b) | Regulation 31(2) | Clerk forwards notice to complainant and respondent personally or electronically. | Separate party forwarding records; hand route requires certified copy under Reg 32(2)(b)(ii); electronic route remains distinct. |
| R3289:33(1) | Regulation 33(1) | Clerk maintains appeal/review register. | Clerk-maintainer identity and register maintenance represented. |
| R3289:33(2)(a)–(c) | Regulation 33(2) | Register all appeal/review notices, outcomes and related court orders. | Notice/outcome and conditional related-order register entries represented. |
| R3289:33(3)(a) | Regulation 33(3)(a) | Capture notices and court orders on outcome on ICMS. | Notice ICMS capture required; outcome court-order capture required when such order exists. |
| R3289:33(3)(b) | Regulation 33(3)(b) | Upload and capture notices and outcomes on integrated electronic repository. | Notice and outcome repository uploads required; identities joined to matter/register. |
| R3289:34(1) | Regulation 34(1) | Court may direct State to pay service costs after considering proof if complainant/respondent/both lack means at time service is required. | Discretion preserved; order implies one or both party means conditions, proof considered, court satisfaction, costs identified and State-payment direction. |
| R3289:34(2) | Regulation 34(2) | Magistrates' Courts Act provisions apply to financial assistance for witnesses. | Separate conditional witness-assistance reference represented; no external tariff machinery imported. |

Exact-head full CI [51610978458](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51610978458) passed against `5bbda98a6ccbf8960b637ba1062cea9940415a05`. This supplementary delegated-instrument work does not close A1 or change the principal-Act-first execution priority. See `source/regulations-30-34-variation-appeal-assistance-2026-12-24.md`.


### Regulation 24(5) timing status correction — 26 December 2026

The earlier ledger statement that the textual timing relationship remained unresolved is superseded. The current predicate separates (i) the Regulation 24(4) obligation to complete Forms 40 and 41 when the clerk cannot serve one or both parties, from (ii) the Regulation 24(5) obligation to capture those forms on ICMS and record the relevant repository information after service under (3) has been effected. The latter is triggered only by the conjunction of inability to serve one/both and service under (3); a total non-service case does not satisfy that post-service trigger. The integrated predicate also requires the documentary source packet when the capture trigger is active. This is a text-level operational model, not an inference that the clerk may omit the Form 40/41 completion duty in total non-service cases.


### Regulation 23 alternative-service source provenance — 26 December 2026

Added `Regulation23AlternativeServiceSourceEvidence` and its linked predicate. It requires distinct positive Form 40/41/42 and requester-notification document/artifact identities, court/case-record equality, source-origin and authenticity assessments, and identity continuity for the final order, case, intended recipient, requester, service event, Form 41 request and Form 42 order. The warrant is optional but conditional on bundle type: absent for respondent-original-order service, present and positive for complainant-certified-order-plus-original-warrant service. Positive source fixtures cover both branches; negative regressions reject a substituted complainant warrant and missing Form 42 authenticity assessment. Exact-head CI pending.


### Conditional warrant source-artifact provenance — 26 December 2026

The complainant alternative-service source packet now requires more than a matching warrant number: it carries the warrant's separate source-document identity and source-artifact identity, each matched to the court record, together with source-origin, authenticity-assessment and artifact-match assertions. These warrant source fields must all be present and positive for the complainant certified-order-plus-original-warrant bundle; all must be absent for the respondent original-order-only bundle. Regressions reject a missing warrant artifact and a substituted court-record artifact identity. Exact-head CI pending.


### Regulation 23 order-form compliance separated from service outcome — 26 December 2026

A substantive modelling conflation has been corrected. The earlier `Regulation23Compliant` predicate combined Form 29/Form 30 and CPA s 60(12) route requirements with completed service to the respondent, complainant and warrant delivery. That complete-case predicate was being reused inside the alternative-service authorisation path, thereby requiring the very successful service outcome that the Form 40 non-service branch says has not yet occurred.

The model now separates `Regulation23OrderAndRouteCompliant` (form selection and conditional criminal-court transfer) from `Regulation23Compliant` (the complete order/route plus all three successful-service outcomes). Successful respondent and complainant service joins require only their own respective service outcomes; the two-party bundle composes both. The alternative-service join and final-order source provenance require order/route compliance but do not assert that service has succeeded. The positive respondent alternative-service fixture now has respondent service false; the complainant alternative-service fixture has complainant order-copy and warrant service false. Both remain valid request/authorisation paths. Exact-head CI pending.


### Verification correction for the Regulation 23 compliance split — 26 December 2026

The first refactor made `Regulation23Compliant` reducible through the new `Regulation23OrderAndRouteCompliant` definition. Existing `decide` regressions explicitly unfolded only the former, so Lean could not synthesize decidability for the opaque intermediate predicate. The model now keeps the complete-case predicate directly reducible, while branch-specific service joins, alternative-service authorisation and final-order source evidence consume the extracted order/route predicate. This preserves the semantic separation without weakening the full-compliance predicate. Failed runs 52002884551, 52002935278, 52003035333 and 52003051629 remain in Actions history. Latest code head `e22990b4be0a9f038ac46e11746e70a7541650dd` has passed the pinned Lean build; executable model inventory is still running in run 52003370481.


### Regulation 23 initial non-service event joined to Form 40 — 26 December 2026

The alternative-service path previously linked a service-event number to a return-event number but did not require the event to carry a coherent Form 40 record for the actual initial hand-service attempt. This gap is now closed with `Regulation23InitialForm40EventEvidence`. It requires positive and matching service/return event identities, final-order document identity, intended-recipient identity, server identity, server/return-filer/authorised-actor continuity, in-person service mode, the applicable hand-service-authority flag, explicit hand-service and non-service declarations, a recorded reason and attempts, and a positive concrete-attempt count. Separate positive fixtures cover the respondent (sheriff/special hand-service route) and complainant (clerk route) bundles. Negative regressions reject a substituted document and a zero concrete-attempt count. The alternative-service source packet also now has distinct Form 40 return-document and artifact identities, joined to the court record and the branch identity link.

The first implementation attempt referenced the later Regulation 32 authority-event predicate before its declaration; CI caught the forward reference. That dependency was removed by introducing a Regulation 23-local evidence structure with the required explicit joins. Failed/intermediate CI runs remain in Actions history. Exact-head verification for the corrected implementation is pending.


### Concrete Form 40 attempt records — 26 December 2026

Refined the Regulation 23-local initial Form 40 evidence from a positive attempt count to a list of concrete attempt records. Each attempt carries its own positive identity, event identity, served-document identity, intended-recipient identity, attempt time, description assertion and outcome/reason assertion. The predicate requires a non-empty list and verifies that every attempt belongs to the same failed service event, final-order document and intended recipient. Respondent and complainant fixtures carry separate attempt records. Regressions reject an empty attempt list and an attempt referring to a different document. This preserves the distinction between a Form 40 declaration and evidence of the attempts it reports. Exact-head CI pending.


### Exact-head verification — 26 December 2026

The Regulation 23 initial Form 40 event model, including concrete per-attempt records and the new negative regressions, passed the pinned Lean build, proof-hole checks and executable model inventory at code head `49fa97f860ee23fe66b4c4181505312e69dff3fe` in [CI run 52007050385](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52007050385). Earlier failed runs during the refinement are retained in Actions history; the forward-reference and incomplete-attempt-record issues were corrected before this accepted head. Subsequent documentation-only updates do not alter the verified Lean code.


### Regulation 23–25 warrant continuity proof maintenance — 26 December 2026

The executable model inventory exposed a proof regression after extracting `Regulation23OrderAndRouteCompliant`: the pre-existing Regulation 23-to-25 warrant continuity fixture unfolded the complete-case predicate but did not unfold the newly named order/route predicate. The underlying Lean modules compiled; the executable inventory failed at the continuity fixture. The proof now explicitly unfolds the extracted predicate. Failed inventory run 52008403210 is retained in Actions history; the corrected exact-head run is 52012222574 (`ce2fb287b3c1ef3367a6646734384dcf165141e1`) and is pending. No green status is claimed until its model-inventory step completes.


### Exact-head CI restored for Regulation 23–25 warrant continuity — 26 December 2026

After the initial proof adjustment left the executable inventory unsatisfied, the continuity fixture was simplified further by using Lean's kernel decision procedure on the fully concrete positive fixture. The exact code head `860660a9610fac79bbff64c519ff0be06818384f` passed the pinned Lean build, proof-hole checks and executable model inventory in [CI run 52012549858](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52012549858). A subsequent proof-only simplification to `by decide` is under exact-head verification in run 52012769687; this later head is not yet claimed green.


### Regulation 29 deadline precision — 26 December 2026

Regulation 29(1) requires the clerk to notify the area-relevant station commander and National Commissioner as soon as reasonably possible, but no later than 24 hours after issue of the final protection order. The deadline model has been upgraded from whole-hour timestamps to minute-resolution timestamps. The 24-hour bound is now 1,440 minutes; the independent "as soon as reasonably possible" requirement remains a separate compliance predicate. The positive fixture tests the exact 1,440-minute boundary, while negative regressions reject a notification one minute late and a timestamp before order issue. Documentary provenance now carries minute-resolution issue, notification, service and ICMS-capture times, retaining the requirement that service precedes capture. Statutory source: Government Gazette 48428, 14 April 2023, Regulation 29(1)–(3), pp. 15–16. Exact-head CI pending.


### Regulation 29 temporal provenance chain — 26 December 2026

Extended the source-evidence predicate to require a coherent event sequence: final-order issue ≤ Form 37 notification ≤ station-commander service and National Commissioner service ≤ ICMS capture. The source timestamps are joined to the notification event's issue/notification timestamps, and both service events must precede the shared capture. Negative regressions reject service before notification and capture before completed service. This temporal ordering complements (and does not replace) the 1,440-minute outer deadline and the independent "as soon as reasonably possible" requirement. Exact-head CI pending.


### Distinct recipient-notification artifacts — 26 December 2026

Added an explicit distinctness invariant for the Form 37 notification artifact served on the area-relevant station commander and the separate notification artifact served on the National Commissioner. Each artifact remains independently joined to its respective service packet; a single artifact cannot be relabelled as both notifications. Added a negative regression that substitutes the station notification artifact as the Commissioner's notification. Exact-head CI pending.


### Isolated recipient-artifact distinctness regression — 26 December 2026

Refined the negative test so it changes both the Commissioner's notification artifact identity and its service-packet identity to the station notification's artifact. The only violated condition is now the explicit distinct-artifact invariant, rather than a mismatch between an artifact and its own packet reference. Exact-head CI pending.


### Minute-resolution Regulation 29 verification accepted — 26 December 2026

The minute-resolution Regulation 29 deadline, exact 1,440-minute boundary, one-minute-late rejection, pre-issue rejection, and issue → notification → both recipient services → ICMS capture ordering passed the pinned Lean build, proof-hole checks and executable model inventory at code head `8e1acc0aaa7af40ada84fadcbb307be5924a2124` in [CI run 52014752963](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52014752963). The subsequent isolated distinct-recipient-artifact regression is a later change and remains under exact-head verification.


## 27 December 2026 — Regulation 31 recipient-copy artifact separation

Strengthened `Regulation31NoticeSourceEvidenceLinked`: the court-record Form 39 artifact, complainant forwarding artifact and respondent forwarding artifact must be three distinct positive artifact identities. The underlying notice/document identity may remain common where the same Form 39 content is copied; the model distinguishes the separate rendered/delivered artifacts rather than inventing different legal notices. Added negative regressions that make the two party copies the same artifact and that reuse the court-record artifact as a forwarded copy. Existing recipient-specific forwarding-record identities and party/document joins remain in force. This models documentary artifact distinction; actual delivery still depends on the separately represented forwarding/service evidence. Exact-head CI pending.


## 27 December 2026 — Regulation 33 register artifact integrity

Strengthened the Regulation 33 documentary source predicate. The notice and appeal/review outcome must have distinct source artifacts and distinct repository-upload record identities. Where a related court order exists, its source artifact and register entry must be distinct from both notice and outcome artifacts/entries. Where no related order exists, all related-order source-document, source-artifact, register-entry and authenticity fields must be absent/false rather than allowing orphan evidence to remain attached to a no-order record. Added positive coverage for both order-present and no-order cases, plus negative regressions for notice/outcome artifact reuse, repository upload-record reuse, related-order artifact/register-entry reuse, and phantom related-order evidence in a no-order case. The model still represents one appeal/review record at a time; universal completeness over an actual finite register remains open. Exact-head CI pending.


## 27 December 2026 — Regulation 33 finite register completeness

Extended the model beyond a single illustrative appeal/review row. Added `Regulation33RegisterCollection` and a collection-level compliance predicate requiring a non-empty finite register, compliance of every entry, one consistent clerk-maintainer identity across all entries, and uniqueness of notice identities. Regressions accept a valid singleton collection and reject duplicate notice entries, an empty register, and an entry belonging to a different clerk. This closes the previously identified gap between a compliant sample record and collection-wide completeness for an explicitly represented finite register. The source-evidence predicate remains record-level and is applied per entry; the model does not claim to ingest or validate an external production register automatically. Exact-head CI pending.


### Regulation 33 finite-register proof correction — 27 December 2026

The first collection predicate used a nonexistent `List.Forall` constant in the pinned Lean 4.19 environment. The predicate has been corrected to an explicit membership-guarded universal quantification, retaining non-emptiness, per-entry compliance, common clerk ownership and notice-identity uniqueness. The initial failures are preserved in Actions runs 52016121478 and 52016185453; they were caused by that API-name error, not by a weakened predicate. Corrected code head `8dab147ef8feee3386d16bf2ad906e77a07f547f` has passed the pinned Lean build and is undergoing executable model inventory in run 52016394832.


### Regulation 33 finite register collection accepted — 27 December 2026

The collection-level Regulation 33 model, including non-empty finite register, per-entry compliance, common clerk ownership and unique notice identity, passed pinned Lean build, proof-hole scan and executable model inventory at code head `8dab147ef8feee3386d16bf2ad906e77a07f547f` in [CI run 52016394832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52016394832).


## 27 December 2026 — Regulation 34 conditional State-payment order provenance

Tightened the discretionary State-payment branch. A canonical court-order identity is now required if, and only if, a Regulation 34(1) financial-assistance order is made; a no-order decision cannot carry a phantom order identity. Source evidence for an actual order requires three distinct artifacts for the court order, service-cost evidence and means proof. Where no order is made, all order-specific document/artifact/court-record identities and order authenticity/match assertions must be absent/false. Added negative regressions for reusing the cost-evidence artifact as the court-order artifact, orphan court-order artifact on the no-order branch, and a court-order identity on a no-order decision. Existing positive order and no-order fixtures remain the control cases. This does not turn the discretionary power into a duty, nor does it require cost/means evidence to be absent merely because the court declines an order. Exact-head CI pending.


## 27 December 2026 — Regulation 35 case-level legal-aid applicability

Added a person-level Regulation 35 scope model in addition to the instrument-level class coverage predicate. Each case now has a finite, non-empty set of person records; each person must have a positive identity, belong to at least one of the statutory classes (complainant, respondent, person with a disability, older person or child), and have the 2017 legal-aid regulations marked as applicable. Person identity is unique across the case scope, while one person may occupy multiple statutory classes. Positive and negative regressions cover a complainant, a child who is also a person with a disability, omitted applicability, an unclassified subject and duplicate person identity. The model expresses applicability only: it does not decide legal-aid eligibility, entitlement or grant. A dedicated source note records the enacted scope and model boundary: `source/regulation-35-legal-aid-scope-2026-12-27.md`. Exact-head CI pending.


### Regulation 34 CI acceptance and regression-fixture correction — 27 December 2026

The Regulation 34 conditional order-identity and source-artifact separation changes passed pinned Lean build, proof-hole scan and executable model inventory at code head `0fa4fd4ca7342bf67d9af604982ab9422d381815` in [CI run 52017189343](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52017189343). The first verification attempt placed the no-order negative examples before their fixture declarations; the examples have been moved immediately after the no-order fixtures. Failed run 52016787166 remains in Actions history and is not counted as acceptance.


### Regulation 35 exact-head CI acceptance — 27 December 2026

The person-level case-scope model and its positive/negative regressions passed the pinned Lean build, proof-hole scan and executable model inventory at code head `f13b88972f8bf2c4bf6e8b1010f2c82e3a07a751` in [CI run 52017607189](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52017607189). This verifies the model implementation, not legal-aid eligibility or the grant of assistance.


## 27 December 2026 — Regulation 36 transitional correspondence guard

Tightened the event-level Regulation 36 transition model. A prior act may be deemed done under the new Regulations only when it could have been done under an identified corresponding new provision. The negative branch now rejects a claimed corresponding provision, a new-provision identity, or deemed continuation when the correspondence condition is false. Added two negative regressions alongside the existing positive continuation and missing-provision regressions. The model enforces the consequence of a supplied legal correspondence classification; it does not itself decide whether a real prior act legally qualifies. Dedicated source note: `source/regulation-36-transitional-correspondence-2026-12-27.md`. Exact-head CI pending.


### Regulation 36 proof-structure correction — 27 December 2026

The first negative-branch edit had a mismatched grouping boundary in the nested implication. The branch conditions have been factored into the named `Regulation36CorrespondenceCompliant` predicate, preserving the positive and negative semantics while making the proof obligation explicit. The syntax-failure run 52018235485 remains in Actions history. Corrected semantics head `527d3b96ace43aba00fcb45b2877d720ed5621de` passed the pinned Lean build; executable model inventory is still running in run 52018518010. The subsequent verification-file unfolding update is being checked separately.


### Regulation 36 documentary correspondence assessment — 27 December 2026

Added `Regulation36CorrespondenceSourceEvidence` and `Regulation36CorrespondenceSourceEvidenceLinked`. A prior act can now be connected to its evidence document/artifact, the repealed 1999 instrument and cited provision, the 2022 replacement instrument and cited provision, and a distinct correspondence-assessment document/artifact. The model requires source locators, source-origin and authenticity-assessment assertions for each instrument and evidence record, a recorded comparison rationale, and an explicit assertion that the assessment conclusion matches the classification used by the transitional rule. The source packet is valid only for an act actually performed under the repealed regulations. Positive and negative regressions cover a complete assessment, mismatched assessment conclusion, missing new-instrument authenticity assessment, wrong repealed provision, missing repeal-source locator and a source packet attached to an act outside the repealed regime.

The legal correspondence conclusion remains an externally reviewable classification; the formalisation checks that its documentary basis and identity links are present and internally consistent. It does not mechanically decide whether the prior act could legally have been done under the new provision. Exact-head CI pending.


### Regression tactic correction — 27 December 2026

The first source-evidence fixtures used `by decide` over predicates containing proposition-valued evidence assertions. Lean correctly rejected synthesis of `Decidable` for those opaque proposition fields; this was a verification tactic issue, not a model-build failure. The fixtures now explicitly unfold the source-link and transitional predicates with `simp`. Failed inventory runs 52022814656, 52022858926, 52022952352, 52023000021, 52023149160 and 52023188812 remain visible in Actions history. Corrected code head `6127936b289085fe16ea17dddb7118f58f286e9e` is under pinned Lean and executable-inventory verification in run 52023346250.


## 27 December 2026 — Regulation 37 commencement source provenance

Added `Regulation37CommencementSourceEvidence` and its linked predicate. The commencement event is now tied to distinct Gazette instrument document/artifact identities, Gazette 48428, notice R.3289, publication date 14 April 2023, an official source locator, source-origin/authenticity assertions and a recorded commencement entry. Positive and negative regressions cover a complete source packet, substituted Gazette number, missing source locator and absent authenticity assessment. This makes source provenance explicit; it does not independently authenticate the Gazette or determine commencement beyond the enacted publication rule. Exact-head CI pending.


### Exact-head CI acceptance — Regulation 36 and 37 source evidence — 27 December 2026

The combined Regulation 36 correspondence-source model and Regulation 37 commencement-source model passed the pinned Lean build, proof-hole scan and executable model inventory at code head `6127936b289085fe16ea17dddb7118f58f286e9e` in [CI run 52023346250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52023346250). The failed intermediate inventory runs are retained and documented above. This acceptance verifies the Lean implementation and regression inventory, not the external authenticity of source artifacts or the legal correctness of a supplied Regulation 36 correspondence classification.


## Section 4A(8)-(9) notice-service identity and artifact continuity — 27 December 2026

The earlier Section 4A lifecycle model checked that an issued notice was served on the respondent and station commander in the prescribed manner, that the confidential annexure was not disclosed to the respondent, and that the clerk notified the complainant and forwarded a certified copy. It did not yet join those outcomes to the same identified notice and the three separate delivery artifacts.

Added `Section4ANoticeServiceIdentityEvidence` and `Section4ANoticeServiceIdentityEvidenceLinked` in `Application.lean`. The link requires the notice identity and its document/artifact identity; separate respondent and station-commander service-event/artifact identities; recipient identity continuity for each service record; a separately identified complainant forwarding event and certified-copy artifact; clerk identity continuity; and a positive annexure identity/artifact with an explicit non-disclosure condition. The notice's complainant/respondent identities must match the service packet, and the respondent/station-commander served-document identities and complainant-forwarded certified-copy document must all identify the same notice document. The existing issuance, service and clerk-administration compliance predicates remain independently required.

Positive and negative regressions cover a coherent packet, substituted notice identity, substituted station-commander recipient, substituted complainant copy recipient and disclosure of the confidential annexure. This increment adds identity/artifact continuity; it does not prove that service or forwarding occurred in the external world. Exact-head CI pending.


### Section 4A(11) expiry-report identity and delegation evidence — 27 December 2026

The expiry-report limb previously required the report to be filed after expiry, contain prescribed information and be filed with the clerk in the prescribed manner, but did not identify the report, the notice it concerned, the expiry event, the submitting actor or the receiving clerk. Added `Section4AExpiryReportIdentityEvidence` and `Section4AExpiryReportIdentityEvidenceLinked`. The record now binds the report to the same issued notice, a positive expiry-event identity, distinct report/document/artifact identities, the submitting actor, station commander and clerk identities, and the clerk's filing record. The closed submitter role is enforced: a station commander must match the station-commander identity and cannot carry phantom delegation evidence; a delegate must be distinct and carry positive delegation and delegation-artifact identities attributed to that station commander.

The lifecycle identity wrapper now requires an expiry-report identity packet if and only if the notice period has expired; no packet is accepted before expiry. Positive fixtures cover station-commander and delegate filing. Negative regressions reject a substituted notice, substituted clerk, and missing delegation artifact. The first proof attempt used an outdated conjunction projection after extending the lifecycle predicate; CI exposed it, and the projection theorem was corrected. Failed intermediate run 52025300944 remains in Actions history. Corrected source code head `a5e47112407c368ea684d332616b1c599b446360` passed pinned Lean build; executable inventory is running in run 52025357184. Verification head `af52abccfcef8d8170916a3a065e70263aaa5ca2` has passed the pinned Lean build and is awaiting executable model inventory in run 52025412583.


### Regulation 26 Form 34 complainant-deponent identity — 27 December 2026

The Form 34 Part A instruction (“To be completed by complainant”) is now reflected as an explicit identity equality: `deponentIdentity = complainantIdentity`, with positive identities required. A negative regression rejects a different deponent. This prevents the model from accepting a fully populated complainant profile signed by an unrelated, unidentified deponent. The claim remains limited to the model's recorded identities; external identity authentication is not proven.


### Regulation 27 Form 35 complainant-deponent identity — 27 December 2026

The Form 35 content record now includes a positive deponent identity and requires it to equal the complainant identity. The Regulation 27 identity join additionally binds that field to its existing affidavit-deponent identity, which is already joined to the complainant and police receipt. A negative regression rejects a Form 35 content record naming a different deponent. The field-level audit records the prescribed Part A role and the external-authentication boundary.


### Regulation 28 — Form 36 clerk-copy dispatch artifact — 27 December 2026

Added explicit source evidence for the copy sent to the protection-order clerk. The document identity must equal the source Form 36 notice document and the dispatch record's document identity; a distinct positive copy-artifact identity must match the dispatch record and have a recorded artifact-match assertion. This closes the gap where the model identified a dispatch event but did not identify which concrete document/artifact was dispatched. Negative regressions reject a substituted document and artifact.


### Exact-head CI acceptance — Form 36 clerk-copy dispatch artifact

The Form 36 clerk-copy document/artifact continuity change passed the pinned Lean build, proof-hole scan and executable model inventory at code head `37a74823cba12db621287593a6fd6a4a29ab1cbd` in [run 52034193892](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52034193892). The earlier semantics-only run `52034155197` failed because it preceded the corresponding verification-fixture update; the subsequent exact code head passed.


### Regulation 29 notification/return authenticity assessments — 27 December 2026

The provenance predicate previously required source-origin assertions for the two recipient-specific notification artifacts and their two distinct service returns, but did not require separate authenticity assessments for those four records. Added four explicit authenticity-assessment propositions: station-commander notification, National Commissioner notification, station return and National Commissioner return. Each is independently required by `Regulation29NotificationSourceEvidenceLinked`. Four negative regressions reject omission of each assessment. This is a documentary-review requirement; it does not itself authenticate external records or prove that either recipient was actually served.


### Form 38 typed identity continuity — 27 December 2026

The Form 38 content record now carries positive identities for the case, applicant, respondent and existing protection order. The application predicate binds those four values to the application identity link; the latter continues to enforce whether the applicant is the complainant or respondent and who the other party is. This removes the previous gap where Form 38 had only generic “identifies applicant/respondent/order” propositions while the actual identifiers lived solely in a parallel identity record. Negative regressions reject a substituted applicant and a substituted underlying protection order. The model verifies identity consistency, not the merits or legal sufficiency of the variation/set-aside application.


### Form 39 typed identity continuity — 27 December 2026

The Form 39 content model now carries positive identities for the case, complainant, respondent, applicant and existing protection order. A new identity predicate binds those values, plus the typed applicant role, to the Regulation 31 identity link. This ensures that the actual notice content cannot silently diverge from the Form 38 application and forwarding records while a parallel identity structure remains internally consistent. Negative regressions reject a substituted applicant and respondent. The court outcome remains distinct from the requested relief; this increment does not decide the merits of the court's decision. Exact-head CI pending.


### Exact-head CI acceptance — Form 38 identity continuity

The Form 38 typed identity fields and application-level identity join passed the pinned Lean build, proof-hole scan and executable model inventory at code head `d2fba3c634943d069a09677ea99b0e51e7512780` in [run 52035725756](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52035725756). Intermediate runs `52035232985`, `52035314460`, `52035447409`, `52035466972` and `52035488450` exposed missing fixture fields and an opaque identity predicate in simp-based regressions. The fixture was completed and the identity predicate made simp-visible; the corrected exact code head passed.


### Regulation 25 destination-artifact provenance — 27 December 2026

Extended `Regulation25WarrantSourceEvidence` so the three downstream operations identify their own concrete artifacts, not merely their record IDs and the warrant identity: the ICMS capture artifact, repository-upload artifact and police-submission artifact each have a positive artifact identity and a separately recorded identity in the corresponding operation record. The linked predicate requires each pair to agree. This is distinct from the already-modelled warrant and protection-order source artifacts and from the three distinct operation-record identities.

Added negative regressions for a mismatched ICMS artifact/record, a zero repository artifact identity and a mismatched police-submission artifact/record. The positive source fixture supplies all three artifact identities. These checks establish model-level provenance joins; they do not prove that a real external system actually captured, uploaded or transmitted the stated artifact. Exact-head CI pending.


### Verification status — 27 December 2026

The complete Regulation 25 artifact-provenance change is verified: commit `33e11cbc40011ab3b3b0be31496cb3eccd305353` passed the pinned Lean build and executable model inventory in Actions run `52037961324`. The corresponding source-audit, subregulation-ledger and completion-ledger commits passed the same checks in runs `52038015761`, `52038032294` and `52038055210`, respectively. The intermediate semantics-only commit `d45ae86adcc84b52f9ff3c428d4ae7ebcd335c00` failed model inventory because its source structure had been extended before the positive fixture was updated; the immediately following fixture commit corrected the missing fields and passed. The failed intermediate run remains visible in Actions history. No admitted proof or proof-hole shortcut was introduced.


### Regulation 28 operation-artifact provenance — 27 December 2026

The Form 36 notice source packet now carries artifact identities for the ICMS capture and prosecutor-docket filing, each paired with the artifact identity recorded by its own operation record. The linked predicate requires positive identities and exact pairwise agreement. This supplements (rather than replaces) the already distinct operation-record identities, Form 36/duplicate-notice source artifacts, clerk-copy dispatch artifact, respondent handing/explanation certificates, and duplicate-notice warrant gateway.

Positive fixture updated; negative regressions reject a mismatched ICMS artifact/record and a zero prosecutor-docket artifact identity. The model still does not establish that the real-world filing or capture actually occurred. Exact-head CI pending.


### Regulation 29 ICMS capture artifact provenance — 27 December 2026

Added a positive ICMS capture artifact identity and a separately recorded artifact identity in the capture record to `Regulation29NotificationSourceEvidence`. The source-evidence predicate now requires both identities to be positive and equal, alongside the existing capture record identity, Form 37/final-order provenance, separate station-commander and National Commissioner notifications and returns, service-before-capture chronology, and the 24-hour notification bound. Added a negative regression for a capture-record/artifact mismatch. Exact-head CI pending.


### Regulation 30 forwarded-copy origin — 27 December 2026

The Form 38 source packet now explicitly records the document identity from which the copy forwarded to the other party was produced. The linked predicate requires that origin identity to equal the Form 38 document identity filed with the clerk, while retaining a separate forwarded-copy artifact identity and its forwarding-record match. This closes a provenance ambiguity: the copy must be the same application, not merely a packet carrying the same case, application and other-party identifiers.

Added a positive fixture and a negative regression rejecting a forwarded copy attributed to a different Form 38 document. Exact-head CI pending.


### Regulation 31 party-copy origin — 27 December 2026

The Form 39 source packet now records the originating Form 39 document identity for each forwarded party copy. Both complainant and respondent copy-origin identities must equal the Form 39 document identity in the court record. Each forwarded copy retains its own separate artifact identity and forwarding-record match; the two copies remain distinct from one another and from the court-record artifact. Positive fixture updated; negative regressions reject either party copy being attributed to a different Form 39 document. Exact-head CI pending.

### Regulation 33 system-capture artifact provenance — 27 December 2026

Extended the appeal/review register source packet with artifact identities for the notice's ICMS capture, the notice's repository upload and the outcome's repository upload, each matched to the artifact identity in its operation record. Where an outcome includes a related court order, its ICMS capture artifact identity is conditionally required and must match its capture record; when no order exists, all related-order capture identities must be absent. Positive fixtures cover order-present and no-order branches; negative regressions reject mismatched capture artifacts and a missing/mismatched conditional order-capture artifact. This supplements existing distinct notice/outcome/order artifacts and register/repository record identities. Exact-head CI pending.


### Consolidated CI verification — 27 December 2026

The following final code increments passed both the pinned Lean build and executable model inventory:
- Regulation 25 destination-artifact provenance: `33e11cbc40011ab3b3b0be31496cb3eccd305353`, run `52037961324`.
- Regulation 28 ICMS/docket artifact provenance: `94736f1457534c656b6f8b42385a376996887eab`, run `52038530277`.
- Regulation 29 ICMS capture artifact provenance: `69197084cc5e1c0e81569a353efdd24ed1d77562`, run `52038900250`.
- Regulation 30 Form 38 forwarded-copy origin: `30016ee931a73f970045469aea1371f72499978d`, run `52039163969`.
- Regulation 31 Form 39 party-copy origin: `52151788c1b7d337cc8937756a367291e385d006`, run `52039581080`.
- Regulation 33 register/system-capture artifact provenance: `d253d4dff8c65ae82218dc5f2f6c7df66c15f028`, run `52039717717`.

The corresponding source-note, ledger and completion-document commits also passed their recorded CI runs: Regulation 25 runs `52038015761`, `52038032294`, `52038055210`; Regulation 28 runs `52038584896`, `52038605347`, `52038628823`, `52038649714`; Regulation 29 runs `52038950617`, `52038971813`, `52038998800`; Regulations 30–33 runs `52039220662`, `52039238715`, `52039263951`, `52039769315`, `52039787860`, `52039814954`.

Intermediate semantics-only commits `d45ae86`, `da3b731`, `f1d181b`, `d06ecf3`, `b0c6c12` and `ac31b8f` were tested before their corresponding verification fixtures were added; their executable model-inventory failures were caused by the intentionally incomplete intermediate structures. The following fixture commits passed. In every case the Lean build passed, and the CI proof-shortcut scan passed; the intermediate inventory failures remain in Actions history. No `sorry`, admitted proof or proof-hole shortcut was added.


### Regulation 34 party-specific means-finding provenance — 27 December 2026

The Regulation 34 financial-assistance join now identifies the party or parties whose lack of means at the time service is required grounds the court's decision. The means-finding subject list is constrained to the complainant and/or respondent, contains no duplicate identities, and must agree with the two corresponding statutory lack-of-means facts. Documentary source evidence repeats the same subject list and its record copy, preventing the means proof from being silently attributed to the wrong party.

Positive coverage includes complainant-only and both-parties means findings. Negative regressions reject a complainant-only finding attributed to the respondent, omission of the respondent where both parties lack means, and divergence between the court's subject list and the source record. The no-order path remains possible despite asserted eligibility; no discretionary State-payment order is fabricated. Exact-head CI pending.


### Regulation 35 — imported Legal Aid Regulation 13 decision gates — 27 December 2026

Extended the existing person-scope model to represent the actual domestic-violence-specific rules in Legal Aid South Africa Regulation 13, as amended. Initial consultation and court-hearing representation are distinct purposes. An initial consultation must cover advice on rights, procedure and prospects. Court-hearing representation requires good prospects of success and, separately, at least one of: the opposing party is represented by a legal practitioner or is a legal practitioner; the applicant is over 60; or the applicant is disabled. The applicant and case identities must join to a person already in the Regulation 35 case scope.

The model deliberately separates the Legal Aid Regulation 13 "over 60" test from the Domestic Violence Regulations' defined "older person" category. It also does not infer an automatic grant: the source says legal aid "may" be granted, so these predicates encode the relevant gateway, not a mandatory award or an exhaustive means-test/administrative determination.

The imported-source evidence now identifies the full amendment chain recited by R.680: GN R.745 (GG 41005, 26 July 2017), GN R.498 (GG 42338, 29 March 2019), and GN R.680 (GG 44936, 6 August 2021). It records distinct source documents/artifacts, locators, provenance/authenticity assessments, and the replacement of both Regulation 13(1) and 13(2). Positive fixtures cover initial consultation, represented-opponent hearing, over-60 applicant and disabled applicant routes. Negative regressions reject missing good prospects, omitted consultation advice, and applicant identity mismatch. Source-version regressions reject omission of the 2021 substitution and incomplete R.498 source evidence. Exact-head CI pending.

Outstanding: complete the applicability review of other provisions of the Legal Aid Regulations imported by Regulation 35 "insofar as they may be applicable" to DVA cases. The present implementation formalises the directly tailored Regulation 13 gateway; it does not claim that every general Legal Aid Regulations qualification, limitation, means-test, contribution, or termination rule has been exhausted.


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


### Regulation 34(2) — civil-witness allowance branch under Magistrates' Courts Act s 51bis — 27 December 2026

Added a bounded cross-statute model for the civil-witness allowance branch incorporated by Regulation 34(2). A witness who attends the identified DVA proceeding is distinguished from a person necessarily required to accompany that witness because of youth or infirmity (including infirmity due to old age). The prescribed allowance is linked to a separately identified and source-verified section 51bis tariff instrument and provision, including an effective-at-attendance-date condition; tariff amounts are parameters, not hard-coded statutory constants. The court's section 51bis power to order no allowance or only a portion is represented explicitly: a zero order yields zero, a partial order must be below the prescribed tariff, and absent such a reduction the prescribed amount is used.

Positive fixtures cover the witness and necessary-companion paths. Negative regressions reject a companion without the statutory necessity/ground, a non-civil proceeding incorrectly routed through the section 51bis civil-witness tariff, a positive amount despite a no-allowance order, a purported partial award equal to the full tariff, stale tariff effectiveness, mismatched tariff-record identity and a non-section-51bis source instrument.

Scope limitation: this formalises the section 51bis civil-witness tariff branch, not every possible provision of the Magistrates' Courts Act that may apply to witnesses in other categories of DVA proceedings. The Gazette tariff remains external and versioned; no historic amount is treated as permanently current. Exact-head CI pending.


### Regulation 34(2) witness financial assistance — exact-head acceptance — 27 December 2026

The section 51bis civil-witness allowance branch passed the pinned Lean build, proof-hole scan and executable model inventory at code head `5f18b4756d611c7a5fd654b6d87d2dd6c0d21fe7`, CI run 52048474339. The model distinguishes the attending witness from a necessary companion on the statutory youth/infirmity ground, joins the current applicable tariff source to the attendance date, and preserves the court's power to disallow or reduce the prescribed allowance. The formalisation is explicitly bounded to civil-witness tariffs under section 51bis; broader possible Magistrates' Courts Act witness provisions remain a separate applicability review. The detailed source audit is `source/regulation-34-witness-allowance-cross-statute-audit-2026-12-27.md`.


### Regulation 35 — Legal Aid Regulation 9 civil merits and child-protection exception — 27 December 2026

Added the general civil-matter gate incorporated through Regulation 35: good prospects of success, good prospects of enforcement, and necessary resources, with a written merit report where applicable. The Legal Aid Regulation 9(3)(c) exception is represented narrowly: a domestic-violence matter to protect a child's best interests does not require a merit report, but the substantive merits, enforcement and resource conditions remain. The exception is bound to a positive protected-child identity and to a child classified in the same Regulation 35 case scope; it is not a free-standing boolean. Positive fixtures cover ordinary civil DVA and child-protection cases. Negative regressions reject missing enforcement prospects/resources, omitted required report, missing report preparation, imposing the report requirement on the child exception, and substituting a non-child identity. Source reconciliation is documented in `source/regulation-35-legal-aid-crosswalk-2026-12-27.md`. Pinned Lean build and proof-hole scan passed at the current code increment; executable model inventory is pending.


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


### Regulation 26 operational-artifact provenance — 27 December 2026

Extended `Regulation26FurtherWarrantSourceEvidence` beyond distinct operation-record identities. The repository warrant capture, relevant-information capture, police-station submission and electronic complainant notification now each carry a separate positive artifact identity and the corresponding identity recorded by that operation. The linked predicate requires each artifact/record pair to match and requires all four operational artifacts to be mutually distinct. Existing distinct record identities, same-day equality, warrant/order/case/party/station continuity and source-origin assertions remain in force.

Positive fixture updated. Negative regressions reject a mismatched repository-capture artifact, reuse of the warrant-capture artifact for relevant information, and a zero-valued complainant-notification artifact. This closes a model-level evidence gap: a distinct operation record could previously exist without identifying the concrete artifact it captured or transmitted. It does not prove that external repository, police or notification systems actually performed the operation. Code commit `898e833d4b4094b8233354b2afc6d10d8974a41f`; verification commit `ad0f17556ce6deb499a81c756486130c41f9bbb3`. Exact-head CI pending.


### Regulation 27 police-bundle artifact separation — 27 December 2026 (superseded constraint)

The Form 35 source packet already identified four separate artifact roles: the complainant's affidavit, the protection-order copy, the original warrant and the police receipt. The initial revision required four pairwise-distinct binary artifact identities. **That constraint was superseded as over-restrictive:** distinct legal documents may share one digital container. The accepted model requires distinct legal-document identities but permits shared digital packaging; see the later precision correction below.

Added a negative regression that substitutes the protection-order artifact identity for the affidavit artifact in both the affidavit and police-receipt references; the source predicate rejects the collapsed packet. Existing paper/electronic bundle requirements, document identity joins, police-receipt provenance and party/breach identity continuity remain unchanged. The model checks documentary identity separation, not the truth of the underlying alleged breach. Code commit `33d9ab3467653242009620b9efa193bae3155c36`; verification commit `d18a917a297b97276d7cceb41fb9a32e35f843a2`. Exact-head CI pending.


### Exact-head acceptance — Regulation 26 and Regulation 27 provenance increments

Regulation 26's four distinct operation artifacts and Regulation 27's four-way affidavit/order/warrant/receipt artifact separation have each passed the pinned Lean build, proof-hole scan and executable model inventory. Regulation 26 verification commit: `ad0f17556ce6deb499a81c756486130c41f9bbb3`, run 52052643839. Regulation 27 semantics and verification commits: `33d9ab3467653242009620b9efa193bae3155c36` and `d18a917a297b97276d7cceb41fb9a32e35f843a2`, runs 52053130936 and 52053171234. Earlier semantics-only inventory failure is retained in Actions history; its corrected fixture commit passed. No proof shortcuts were introduced.


### Regulation 26 relevant-information capture source origin — 27 December 2026

The Regulation 26 source packet now records source-origin evidence separately for the repository capture of the further warrant and for the capture of the relevant information associated with that warrant. These are distinct operations with distinct operation records and artifact identities; a single repository-capture origin assertion cannot stand in for both. Added a negative regression that removes only the relevant-information capture's source-origin assertion. The identity, artifact/record matching, same-day sequence, and warrant/case/party/station joins remain unchanged. This records provenance of the evidence source; it does not prove that the repository operation occurred. Exact-head CI pending.


### Provenance precision correction — Regulation 26 and Regulation 27

The artifact-level refinements were reviewed for accidental assumptions about digital packaging. Regulation 26 now distinguishes operation records and their artifact references without requiring a unique binary artifact for every destination; the same warrant artifact may be reused across destination operations. Regulation 27 requires distinct legal document identities for affidavit, protection order, warrant and police receipt, but permits multiple documents to share a digital container. This replaces the earlier over-broad pairwise artifact-identity conditions.


### Exact-head verification — Regulation 26/27 provenance precision

Regulation 26's distinct operation records, artifact/record matching, separate relevant-information source-origin assertion and permitted reuse of a common warrant artifact passed at `ce9c511a677c613d73bd666f99cfe72d460ea34d` (run 52053878021); the relevant-information source-origin predicate/fixture also passed at `0253163914a659a41405ea9e9dc6e0e29126766a` (run 52053596277). Regulation 27's distinct legal-document identities with shared digital packaging permitted passed at `cbb6b3b7a40de4d8041c01e95a013a55b3fc8a85` (run 52054009777). All runs include the executable model inventory.


### Regulation 26 affidavit submission-mode enforcement — 27 December 2026

A review against Regulation 26(3) found that `affidavitSubmissionMode` was declared but never consumed by `Regulation26Compliant`; the model could therefore label an affidavit as hand-delivered while providing no hand-submission evidence, or claim both routes simultaneously. Added explicit `affidavitSubmittedByHand` and `affidavitSubmittedElectronically` evidence. The selected mode now requires its corresponding submission fact and rejects the opposite route. The positive electronic fixture now proves the electronic path; the base positive fixture proves hand delivery. Negative regressions reject electronic-only evidence under the hand mode and dual-route evidence under the single selected mode. This models the two permitted methods without preferring one. Statutory basis: Regulation 26(3), Gazette 48428, 14 April 2023, printed p. 281. Exact-head CI pending.


### Regulation 26 affidavit submission route and clerk-record agreement — 27 December 2026

Regulation 26(3)'s affidavit submission mode is now operational rather than descriptive. The model requires evidence that the affidavit was submitted by the selected route (hand delivery or electronic submission), rejects evidence for the mutually exclusive route, and binds the route recorded in the clerk-side source evidence to the mode selected in the further-warrant event. Positive fixtures cover both hand and electronic submission; negative fixtures reject hand-mode/electronic-only evidence, a contradictory clerk record, and dual-route evidence under one selected mode. This is a consistency model for the permitted alternatives; it does not independently attest to a clerk's external actions. The electronic-source positive fixture was moved after its mode declaration after CI exposed a Lean declaration-order error. That error is retained in Actions history; corrected exact-head CI is running at commit `57d448d04d6a839c1b5d1fbec174da62b0eca533`, run 52060702615.


### Regulation 29 shared-document / separate-service precision — 27 December 2026

The earlier predicate required the station-commander and National Commissioner notification artifacts to have different artifact identities. That was too strong: Regulation 29 requires notification to two distinct recipients and service under Regulation 32, but does not require two different underlying digital files. The model now permits the same Form 37 artifact to be included in both recipient-specific service packets. Recipient identity continuity, separate service objects, separate service-return artifact identities and record identities, chronology, the 24-hour outer limit, and ICMS capture remain independently enforced. The former negative regression has been replaced by a positive shared-artifact regression. This preserves distinct legal service events without inventing a separate-file requirement. Exact-head CI pending.


### Regulation 28 Form 36 certificate-to-notice provenance — 27 December 2026

The official Form 36 contains a single member certificate recording both that the original notice was handed to the respondent and that its contents were explained. The source model already represented the handing and explanation assertions separately, but their document identities were not joined to the Form 36 notice document itself. Added explicit document-identity references from each certificate assertion to the notice document and require both to resolve to the same Form 36 document filed in the docket. The positive fixture now models both certifications as parts of Form 36; negative regressions reject either certificate being attributed to a detached document. This does not require separate binary artifacts for the two certification assertions. Statutory/form source: Government Gazette 48428, 14 April 2023, Regulation 28(1)–(2), Form 36 certificate, printed pp. 18 and 354. Exact-head CI pending.


### Regulation 29 return-record identity in ICMS capture — 27 December 2026

The Regulation 29 source predicate already required separate positive station-commander and National Commissioner return-record identities, separate return artifacts matched to their ICMS references, and a recorded assertion that each return matched its service and ICMS capture. It did not explicitly bind each return-record identity itself to the ICMS capture record. Added `stationReturnRecordIdentityInICMSCapture` and `commissionerReturnRecordIdentityInICMSCapture`; each must equal its recipient-specific return-record identity, and the two return records remain distinct. Positive fixture updated. Negative regressions independently reject a mismatched station-return ICMS reference and substitution of the station return's record identity for the Commissioner's. This tightens record-level traceability without requiring separate ICMS capture events or distinct binary copies. Statutory basis: Regulation 29(3), which requires capture of Form 37 and both returns on ICMS. Exact-head CI pending.


### Regulation 29 recipient-specific service-event binding — 27 December 2026

Strengthened `Regulation29RecipientService` so each of the two services has explicit positive identities for its service event, intended recipient, Form 37 document, notification artifact and service-return record. `Regulation29NotificationSourceEvidenceLinked` now joins those fields to the actual station-commander and National Commissioner identities, the common Form 37 document, the corresponding recipient-specific notification artifact and the corresponding return-record identity. The two service-event identities must be distinct; the underlying Form 37 document may remain shared, preserving the earlier correction that the Regulation does not prescribe separate digital files. Positive hand and electronic service fixtures now carry the full identity tuple. Negative regressions reject assigning the Commissioner's recipient identity to the station service and reusing the station return record for the Commissioner's service. This closes a structural gap where two service objects existed but their own recipient and return identities were not part of those objects. The model does not prove real-world delivery or recipient receipt. Exact-head CI pending.


### Regulation 29 service-event regression coverage expanded — 27 December 2026

Expanded the negative regression set around the new service-event identity tuple. In addition to recipient substitution and return-record substitution, the suite now rejects reuse of one service-event identity for both recipients, a service event citing a Form 37 document other than the court-record document, and a service event citing a notification artifact other than the one in its recipient-specific packet. The shared-Form-37 positive case remains: a common document/artifact can be served to both recipients through two distinct events with two separate return records. Exact-head CI pending.


### Regulation 29 return timestamp consistency — 27 December 2026

Each recipient-specific `Regulation29RecipientService` now carries the service timestamp recorded in its return. Compliance requires this return timestamp to equal the service-event timestamp; the source-evidence chronology already binds that event timestamp to the notification and subsequent ICMS capture. Added a negative regression for a station-commander return whose recorded time differs from the service event. The positive fixtures cover the distinct hand and electronic service timestamps. This prevents a return from passing merely because it states that date/time was recorded while its actual recorded time is inconsistent with the event chronology. Exact-head CI pending.


### Exact-head CI acceptance — Regulation 29 service and return identity chain

The final Regulation 29 service/return refinements passed the pinned Lean build, proof-hole scan and executable model inventory. The recipient-specific service-event tuple (distinct event IDs; correct station-commander/National Commissioner recipient; common Form 37 document; recipient-specific notification artifact; and corresponding return record) plus the shared-Form-37 positive case and expanded negative regressions passed at code head `be18a6de40799fc18b43e1ee59528ad8c683bcba`, Actions run [52065433468](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52065433468). The subsequent return-time equality refinement passed at code head `ae65456f6900d3b403c48a3fe191628505a7f4ce`, run [52065695134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52065695134). The return-record-to-ICMS capture join and its two regressions passed at `84c57f8b23d87060c8ac961bed3dc8db4adb6cde`, run 52064376262. Intermediate failures caused by incomplete fixture updates and an initially inconsistent shared-artifact positive case remain visible in Actions history; the corrected final code heads passed. The source audit now marks earlier distinct-binary-artifact assumptions as superseded rather than silently erasing that history.


### Regulation 25 Form 33 field-level content formalisation — 27 December 2026

Added a typed `Regulation25Form33Content` model and made it a mandatory part of `Regulation25Compliant`; the prior `warrantCorrespondsSubstantiallyWithForm33` assertion remains as the separate substantial-correspondence judgement. The typed fields cover the court district and sitting place, application number, applicant/respondent identification (identity number or date of birth), the protection-order grant court/date, section 8(1)(a) authorisation, the suspension-until-breach-and-service wording, the complainant's breach affidavit and its nature/circumstances, police arrest authority upon receipt, immediate arrest under section 8(4)(b), the alleged section 17(1)(a) offence, issue place/date and magistrate signature. Positive fixtures updated. Regressions reject omission of the suspension condition, omission of both applicant identifiers, and omission of the prior-service condition; a positive regression confirms date of birth alone is accepted where the form permits ID number/date of birth. This formalises prescribed-form content, not the substantive evidential grounds for issuing or executing a warrant. Source: official Gazette 48428, Form 33, printed p. 348 (PDF page 83), and Regulation 25(1), printed p. 280. Exact-head CI pending.


### Form 33 party-identity binding — 27 December 2026

Refined the new typed Form 33 model to carry positive applicant and respondent identities, not merely booleans asserting that identifying particulars are present. The Regulation 25 source-evidence predicate now binds the Form 33 applicant identity to the complainant identity carried through the order and station-choice record, and binds the Form 33 respondent identity to the respondent identity carried through the protection order and warrant. Added negative regressions rejecting zero/unbound applicant and respondent identities. This is an identity-continuity invariant, separate from the form's alternative identifier particulars (identity number or date of birth). Exact-head CI pending.


### Form 33 source-packet party identity regressions — 27 December 2026

Added source-link negative cases that preserve the surrounding warrant and court-record packet but substitute the applicant identity recorded in Form 33, or the respondent identity recorded in Form 33. Both are rejected by `Regulation25WarrantSourceEvidenceLinked`. These regressions specifically exercise the new direct equality between Form 33's typed applicant/respondent identity fields and the complainant/respondent identities in the source packet; they are not merely tests of the independent positive-ID guards. Exact-head CI pending.


### Form 33 operative arrest-instruction regression coverage — 27 December 2026

Expanded the Form 33 field-level negative suite beyond the suspension and service preconditions. It now independently rejects omission of the complainant's obligation to submit a breach affidavit, omission of the affidavit's required nature/circumstances description, omission of the police authority to arrest immediately upon receipt, omission of the section 8(4)(b) arrest reference, omission of the alleged section 17(1)(a) offence reference, and omission of the magistrate's issue signature. This makes the typed predicate exercise the operative instructions in the prescribed warrant, rather than treating the statutory text as one indivisible checkbox. Exact-head CI pending.


### Exact-head verification — Form 33 typed content and party identity — 27 December 2026

The Form 33 typed-content model, its applicant/respondent identity continuity, and the expanded negative regressions passed exact-head CI at code commit `72ffda7859d145dbce0ee3dee9de0b4617fb49f1`, Actions run [52074246222](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52074246222). All required stages passed: patch checks, admitted-proof/proof-hole scan, pinned Lean build and executable model inventory. The suite now rejects omissions of the suspension condition, prior service, affidavit requirement and contents, immediate-arrest instruction, sections 8(4)(b) and 17(1)(a) references, magistrate signature, applicant/respondent identifiers, and mismatches between Form 33 party identities and the source packet. Positive cases include date-of-birth substitution for applicant ID number. Earlier fixture and simp-normalisation failures remain in Actions history; the final exact code head passes. The next source-unit target is a proportionate review of Regulation 26/Form 34 for any remaining field-to-identity or conditional-content gaps, not a repetition of the completed broad affidavit model.


### Regulation 27(2)(a) — express contravention statement in Form 35 — 27 December 2026

The typed `Regulation27Form35Content` model now requires `statesRespondentContravenedProtectionOrder`, separately from the fields that identify breach dates, places, the breached term and the full manner or extent of the contravention. This is deliberate: the prescribed Form 35 asks the complainant to state that the respondent contravened the protection order, then supplies particulars of that contravention. The positive fixture records the express statement; a negative regression rejects its omission even where all particulars remain present. The first exact-head run after the predicate change failed because the existing fixture had not yet been extended; the fixture and regression are now updated in commit `8f9fc2dee1d7bc4ed2b611d5963b436b47c35314`, and its CI run is being checked. The earlier successful run `52074638617` predates this new predicate and is not treated as verification of it.


### Regulation 25 Form 33 party-identity join — 27 December 2026

Strengthened `Regulation25WarrantIdentityLinked` so the complainant identity already joined across the protection order and chosen-station instruction must equal the applicant identity carried inside `Form33Content`; likewise, the respondent identity joined across the protection order and warrant must equal the respondent identity inside Form 33. Previously, the source-evidence predicate linked these identities, but the ordinary warrant-join predicate could be evaluated without source evidence and did not itself enforce the Form 33 party match. Added two negative regressions that independently substitute the applicant or respondent identity in the identity link. This makes the invariant hold at the warrant-join level, not only when source provenance is supplied. Exact-head CI pending.


### Regulation 25 Form 33 — enumerated suspended-warrant breach trigger — 27 December 2026

The official Form 33 wording does not merely say that execution is suspended until an unspecified breach. It says execution is suspended until the respondent has breached a **prohibition, condition, obligation or any other order** in the protection order, and that the respondent was served with the protection order. Added `statesSuspensionNamesProhibitionConditionObligationOrOtherOrder` to `Regulation25Form33Content` and made it mandatory alongside the existing suspension and prior-service fields. Updated the positive Form 33 fixtures and added a negative regression rejecting a generic breach statement that omits the enumerated categories. Source: Government Gazette 48428, Form 33, printed p. 348 / PDF page 83, lines 3823–3825 in the extracted official PDF. This is a prescribed-wording check, not a finding that the underlying breach has occurred or that the substantive section 8 execution conditions are factually satisfied. Exact-head CI pending.


### Regulation 26 Form 34 court-heading fields — 27 December 2026

The official Form 34 heading separately provides fields for the magistrate's court district, the place at which the court is held, and the application number. The existing Form 34 model had positive court and case identities, but those identities alone did not establish that all three prescribed heading fields were recorded. Added `identifiesCourtDistrict`, `identifiesCourtSittingPlace` and `recordsApplicationNumber` to `Regulation26Form34Content` and made all three mandatory. The positive fixture now records each field; three independent negative regressions reject omission of each field, including omission of the application number despite the model's internal case identity being present. Source: Government Gazette 48428, Form 34, printed pp. 349–350 / PDF pages 84–85, lines 3841–3849. Exact-head CI pending.


### Exact-head verification — Regulations 25 and 26 form-field refinements — 27 December 2026

- **Regulation 25 / Form 33:** typed content now includes the enumerated protection-order breach trigger, and the ordinary warrant-join predicate directly binds Form 33 applicant/respondent identities to the complainant/respondent identities already linked through the protection order and station choice. The positive join and negative identity-substitution/wording regressions passed at code head `15aaeb3578d456f0c7f71c7829adf79e1cddc81f`, Actions run [52077434481](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52077434481). The earlier run `52077019999` built Lean but failed inventory because the Form 33 completeness predicate was not unfolded in the join proofs; this was corrected and the subsequent run passed.
- **Regulation 26 / Form 34:** the typed form now requires the court district, court sitting place and application number as distinct prescribed heading fields, independently of internal case/court identities. Three omission regressions passed at code head `b8f24ccb7df352db28dabebf37152d3f7239baee`, Actions run [52077883392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52077883392). The earlier semantics-only run `52077731229` failed inventory because the existing positive fixture had not yet been updated; the immediately following fixture commit passed.

Both successful code runs passed the pinned Lean build, proof-hole checks and executable model inventory. Intermediate failures remain in the Actions history and are not represented as accepted states. The later documentation commits are being verified separately.


### Form 34 applicant/respondent heading particulars — 27 December 2026

A fresh comparison against the Department of Justice's current official Form 34 (J591) identified a gap not covered by the existing Part A particulars: the form has a separate case-heading block with APPLICANT name and ID number/date of birth, and RESPONDENT name and ID number/date of birth. Those heading fields must not be inferred merely from the later Part A complainant/respondent tables. Added explicit applicant and respondent-heading identities plus four independent required-field propositions to `Regulation26Form34Content`. The applicant identity must equal the complainant identity (Part A is expressly “to be completed by complainant”); the respondent-heading identity must equal the Part A respondent identity. Added negative regressions for applicant identity substitution, omitted applicant name, omitted applicant ID/date of birth, substituted respondent heading identity, and omitted respondent heading ID/date of birth. Official source: Department of Justice, Form 34 (J591), page 1, lines 16–26 and 27–48; page 2, lines 61–76. This is a form-field and identity-consistency requirement; it does not establish the truth of the supplied particulars. Exact-head CI pending.


### Form 34 heading regression completion — 27 December 2026

Completed the heading-field regression matrix with an additional independent negative case for omission of the respondent's name from the case-heading block. The complete set now rejects applicant identity mismatch, omitted applicant name, omitted applicant ID/date-of-birth, respondent-heading identity mismatch, omitted respondent heading name, and omitted respondent heading ID/date-of-birth. These are separate from the Part A complainant/respondent particulars. The source comparison uses the Department of Justice's official Form 34 (J591) PDF, page 1, lines 16–26, and page 2, lines 55–60. Exact-head CI pending.


### Form 34 commissioner signature — 27 December 2026

A second pass over the official Form 34 (J591), page 2, identified the signature line immediately above the Justice of the Peace/Commissioner of Oaths designation. The model already required the commissioner's acknowledgement, full names, designation, appointment area and work address, but did not separately require the commissioner's signature. Added `commissionerSignatureRecorded` to `Regulation26Form34Content` and made it mandatory; both positive Form 34 fixtures now include it, and a negative regression rejects an otherwise complete certification with the commissioner's signature omitted. Official source: Department of Justice, Form 34 (J591), page 2, lines 83–93. This checks presence of the prescribed signature field, not the authenticity or legal qualification of the signatory. Exact-head CI pending.


### Regulation 26(4)(d) electronic-notification content — 27 December 2026

Regulation 26(4)(d) requires the clerk to notify the complainant electronically that **both** the certified copy of the second/further warrant and the protection-order copy have been submitted to the police station chosen by the complainant. The prior model required an electronic notification, a same-day timestamp, a notification artifact and identity joins to the chosen station, but did not require the notification's content to identify both submitted documents and that station. Added three mandatory content propositions to `Regulation26FurtherWarrant`: `notificationStatesCertifiedFurtherWarrantSubmitted`, `notificationStatesProtectionOrderCopySubmitted` and `notificationIdentifiesChosenPoliceStation`. Positive fixtures updated; three independent negative regressions reject omission of each element. This is a content-completeness requirement joined to the existing notification artifact/record and recipient/station identity chain; it does not establish that an external notification service actually delivered the message. Source: Regulation 26(4)(d), Government Gazette 48428, printed p. 281; official Department of Justice Form 34 does not itself define the notification message, so this requirement is grounded in the operative subregulation rather than inferred from the form. Exact-head CI pending.


### Form 34 commissioner signature — exact-head verification — 27 December 2026

The commissioner-signature requirement is now part of the typed Form 34 completeness predicate, and the positive fixture and omission regression pass the pinned Lean build, proof-hole scan and executable model inventory at code head `894db1985bbad988c81ca6a23c350948cb3f971b`, Actions run 52109421040. An intermediate semantics-only run failed because the positive fixture had not yet been extended; the immediately following fixture commit passed. A subsequent documentation commit is being verified separately.


### Form 35 commissioner signature — 27 December 2026

The official Form 35 certification block includes the Justice of the Peace/Commissioner of Oaths signature line, followed by full names, designation, appointment area and work address. The typed `Regulation27Form35Content` model now requires `commissionerSignatureRecorded` as well as the existing acknowledgement and commissioner particulars. The positive fixture already records the signature; added a negative regression rejecting an otherwise complete Form 35 certificate with that signature omitted. Source: Government Gazette 48428, Form 35 certification block (printed p. 352 / PDF page 87); the corresponding Form 34 certification block on the same official page independently supports the parallel Regulation 26 requirement. This verifies field presence, not signatory authenticity or qualification. Exact-head CI pending.


### Regulation 28(2)(b) clerk-copy dispatch evidence — 27 December 2026

The source-evidence model now records the delivery mode used in the dispatch record for the copy sent to the protection-order clerk, and requires it to match the mode selected in the Regulation 28 notice (`hand` or `electronic`). It also requires an explicit dispatch-completed proposition, in addition to the pre-existing dispatch record, notice-document/artifact joins and dispatch source-origin/artifact-match checks. Added independent negative regressions for a dispatch record that contradicts the selected mode and a record that exists but does not attest completed dispatch. The positive fixture uses electronic dispatch. This sharpens the evidentiary distinction between a prepared dispatch record and completed submission; it does not independently prove external receipt by the clerk. Statutory basis: Regulation 28(2)(b), which requires the SAPS member to submit a copy of the written notice to the protection-order clerk by hand or electronically. Exact-head CI pending.


### Regulation 28(2)(a) prosecutor-docket filing completion — 27 December 2026

Extended the same source-evidence distinction to the prosecutor's docket copy. A positive docket-filing record and a matching artifact were already required, alongside the filing day being no later than the hearing day; the model now also requires the record to attest that filing was completed. Added a negative regression showing that an extant record/artifact pair with `prosecutorDocketFilingCompleted = False` is insufficient. This is distinct from the clerk-copy dispatch in Regulation 28(2)(b): each obligation has its own record, completion proposition and artifact chain. The model still permits the filing day to be earlier than the hearing day, as the regulation requires filing on or before the hearing date. Exact-head CI pending.


### Regulation 28(2)(b) protection-order clerk recipient identity — 27 December 2026

The clerk-copy dispatch source record now carries both a positive identity for the protection-order clerk and the recipient identity recorded in the dispatch. Compliance requires those identities to agree. Added a negative regression rejecting a completed, correctly routed dispatch whose recorded recipient is a different person/office. Together with the preceding mode-consistency and dispatch-completion requirements, this makes the evidence identify what was sent, how it was sent, to whom it was sent, and whether dispatch was completed. It does not purport to prove external receipt or reading. Exact-head CI pending.


### Regulation 31 shared Form 39 artifact / separate party deliveries — 27 December 2026

Corrected an over-restrictive source-evidence assumption: the prior predicate required the court-record Form 39 artifact, complainant copy artifact and respondent copy artifact to have pairwise-distinct binary artifact identities. Regulation 31(2) requires the same Form 39 notice to be forwarded to both parties; it does not require three distinct PDF/file artefacts. Removed those binary-artifact inequality constraints. The source predicate still requires each artifact reference to match its corresponding court/forwarding record, and it still requires distinct complainant and respondent forwarding-record identities. Replaced the old negative tests that rejected shared artifacts with a positive regression allowing one Form 39 artifact to serve both deliveries and a negative regression rejecting collapse of the two forwarding events into one record. The model distinguishes legal notice identity and recipient-specific delivery events from binary packaging. Exact-head CI pending.


### Regulation 28 protection-order clerk identity in the integrated notice join — 27 December 2026

The integrated `Regulation28IdentityLink` now carries a positive protection-order clerk identity and a separate copy of that identity in the clerk-copy dispatch. `Regulation28IdentityLinked` requires equality between those two values. The source-evidence predicate now also requires the clerk identity recorded in the dispatch evidence to equal the identity already present in the integrated notice join, in addition to matching the dispatch recipient. This closes the previous gap in which a positive clerk identity could be asserted only inside the detached source record without being part of the notice's core identity chain. Added negative regressions for a zero clerk identity, a substituted identity in the dispatch-side join, and a dispatch recipient substituted together with the detached source identity. Existing positive fixture updated. This is an identity-continuity check; it does not establish that an external clerk actually received or read the copy. Exact-head CI pending.


### Regulation 28 hearing-day provenance and deadline binding — 27 December 2026

The typed `Regulation28Form36Content` now carries the calendar day of the hearing stated in Form 36, and completeness requires a positive hearing day. The source-evidence predicate requires its `hearingDay` to equal the day carried by the actual integrated Form 36 notice before applying the Regulation 28(2)(a) condition that the prosecutor-docket filing day is on or before that hearing day. Added a negative regression in which docket filing is still before the source record's claimed hearing day, but that claimed day differs from the Form 36 hearing date; the evidence is rejected. This closes a chronology loophole in which the deadline comparison could be internally true while being measured against a date detached from the notice served on the respondent. The model retains day-level granularity for the filing deadline; Form 36's time and place remain checked by its prescribed-content proposition. Exact-head CI pending.

### Regulation 28 clerk identity refinement — exact-head verification

The integrated clerk-identity join and its regressions passed the full verification pipeline at code head `d502536f0942de780b7f59fa06f694e983ce6cf6`, Actions run [52124058843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52124058843). The Lean build, proof-hole scan and executable model inventory all passed. Earlier failed runs `52123284511` and `52123366609` exposed, respectively, incomplete fixture population and a regression aimed at the identity-link record rather than the integrated notice object; the corrected tests now exercise the intended predicate. Those failures remain in Actions history.


### Regulation 28 prosecutor-docket destination identity — 27 December 2026

The Regulation 28 integrated identity link now carries a positive identity for the prosecutor's docket and a separate docket identity in the filing record. The core identity predicate requires these values to agree. The source-evidence predicate independently joins the docket identity in the filing evidence to both the integrated identity and the filing-record reference. Added negative regressions for a missing docket identity, a mismatched docket identity in the integrated filing-record join, and a source/record pair that consistently names a different docket from the one already established by the integrated notice. The existing positive source fixture identifies one prosecutor docket throughout. This formalises the destination of the Regulation 28(2)(a) filing obligation; it does not establish that the prosecutor personally read or acted on the filed copy. Exact-head CI pending.


### Exact-head verification — Regulation 28 clerk and prosecutor-docket identity chain — 27 December 2026

The Regulation 28 clerk identity join and prosecutor-docket destination identity refinement passed the complete verification pipeline. The integrated clerk identity, dispatch recipient and source record passed at `d502536f0942de780b7f59fa06f694e983ce6cf6`, Actions run [52124058843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52124058843). The prosecutor docket identity, its filing-record reference and the three negative regressions passed at code head `8f856491ae1fb955ef750cf98c8cb813df2a2043`, run [52124950898](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52124950898). The associated audit, ledger, completion-progress and README commits also passed CI (runs 52125033067, 52125069061 and 52125142843). All required stages passed: patch checks, proof-hole scan, pinned Lean build and executable model inventory. The semantics-only intermediate run `52124855178` failed inventory because the new fields had not yet been populated in the positive verification fixtures; the subsequent fixture commit passed. Earlier failed identity-test and fixture iterations remain visible in Actions history.


### Regulation 28 Form 36 case/respondent identity continuity — 27 December 2026

The typed `Regulation28Form36Content` now carries positive `caseIdentity` and `respondentIdentity` values. Form 36 completeness requires both, and the integrated identity predicate requires the Form 36 case identity to equal the case joined across the notice, prosecutor docket and clerk copy, and the Form 36 respondent identity to equal the respondent joined across the notice, handing certificate and duplicate notice. Added independent negative regressions that substitute the Form 36 respondent or case while leaving the rest of the integrated packet unchanged. This closes a gap where Form 36 could be individually complete and the surrounding records internally consistent, yet the form itself could name a different case or respondent. The positive fixture now carries the same case/respondent identities across the form and packet. Exact-head CI pending.


### Regulation 28 conviction-to-penalty sequencing — 27 December 2026

`Regulation28SentenceLawful` now requires a conviction if either a fine or imprisonment is imposed, and requires a conviction to be accompanied by a fine, imprisonment or both. The one-year maximum imprisonment condition remains independent. Added a positive no-conviction/no-penalty case and a negative regression rejecting a penalty imposed without conviction. This makes the model reflect the Regulation 28(3) wording that liability to the prescribed penalty follows conviction, rather than merely limiting imprisonment duration after conviction. No fine ceiling is inferred because the subregulation specifies none. Exact-head CI pending.


### Regulation 28 sentencing model correction — 27 December 2026

The initial conviction/penalty biconditional has been superseded. On review, it imposed an unsupported requirement that every conviction must result in a fine or imprisonment. The corrected `Regulation28SentenceLawful` instead requires any fine or imprisonment to follow a conviction, while retaining the maximum one-year imprisonment ceiling. It does not invent a mandatory minimum sentence or require a particular sanction merely because a conviction occurred. Added a positive regression for conviction without an imposed fine or imprisonment, alongside the existing negative penalty-without-conviction case and the no-conviction/no-penalty case. The earlier biconditional implementation and its over-strong interpretation remain visible in commit history; the current model is the corrected, narrower invariant. Exact-head CI pending.


### Regulation 30 Form 38 requested-relief identity — 27 December 2026

`Regulation30Form38Content` now contains a typed `requestedRelief` value (`setAside` or `vary`) rather than relying solely on the application wrapper and an untyped statement that relief is identified. Form 38 completeness conditionally requires variation terms when the form itself says `.vary`. `Regulation30Compliant` now requires the typed relief on Form 38 to equal the application-level relief. Added regressions rejecting a variation without terms, a wrapper/form disagreement (Form 38 says vary while the wrapper says set aside), and confirming that a set-aside request need not fabricate variation terms. This closes a semantic split where the form and application could each appear complete while seeking different legal relief. Exact-head CI pending.

### Regulation 28 sentencing interpretation — correction retained in audit trail

The first conviction/penalty biconditional was too strong because it made a sanction mandatory whenever a conviction occurred. It is superseded by the narrower rule: any fine or imprisonment must follow conviction, but conviction alone does not force a particular sentence. The one-year imprisonment ceiling remains. Regressions cover conviction without a sanction and penalty without conviction. This correction is recorded explicitly rather than rewriting the earlier milestone entry.


### Exact-head verification — typed Form 38 relief — 27 December 2026

The Form 38 requested-relief model, its conditional variation-terms requirement, and the wrapper/form equality regressions passed the full Lean pipeline at code head `2d36da77be04eddac5fccf75ed3d39a157a118b8`, Actions run [52129637089](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52129637089). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The preceding failed runs remain in Actions history: `52128896432` first exposed the unpopulated new field in the positive Form 38 fixture and downstream proof fallout; `52128970944` exposed the legacy set-aside fixture still carrying `.vary` in Form 38 after the wrapper was changed to `.setAside`. The corrected fixture now changes both typed values and the exact-head run passes.

### Regulation 28 sentencing correction — exact-head verification

The corrected one-way conviction gateway and no-mandatory-sentence regression passed at `40155e6def5e8cdb86a755f90d718b7e2e932633`, run [52128353494](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52128353494); the added conviction-without-sanction positive case passed at `9d6100f5d5065ee40ab60d9c47ada4c075e52102`, run [52128433075](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52128433075). The over-strong biconditional is superseded; current semantics do not require a sentence merely because a conviction occurred.


### Regulation 31 party-specific delivery-mode provenance — 27 December 2026

`Regulation31NoticeSourceEvidence` now records separate typed delivery modes for the complainant's and respondent's Form 39 forwarding events. The source-evidence predicate requires each recorded mode to equal the corresponding party-specific `Regulation31PartyForwarding.deliveryMode` in the integrated Regulation 30–31 workflow. Added negative regressions rejecting a source record that substitutes electronic delivery for the complainant's in-person event, or in-person delivery for the respondent's electronic event. The positive fixture uses mixed modes and continues to require distinct forwarding record identities, while correctly permitting reuse of the same underlying Form 39 digital artifact for both deliveries. This strengthens traceability without imposing an unsupported requirement that each recipient receive a separately generated document artifact. Exact-head CI pending.


### Exact-head verification — Regulation 31 party-specific delivery modes — 27 December 2026

The Regulation 31 delivery-mode provenance fields and both negative regressions passed the complete CI pipeline at code head `e4886969bd06b4a79cc1226a9c84e455c30081f2`, Actions run [52130810800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52130810800). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The preceding semantics-only commit `ad9c17d0c94f03a426d3553d623de1c0980e7882` failed model inventory because the new source fields had not yet been populated in the positive fixture; the fixture and regression commit then passed. This failure remains in Actions history.


### Regulation 33 stable register identity — 27 December 2026

The Regulation 33 register model now gives the register itself a positive identity, separate from the clerk identity and the matter/notice/outcome identities. Each `Regulation33RecordIdentityLink` carries that register identity; `Regulation33RegisterCollectionCompliant` requires every entry in a collection to belong to the same register as well as the same clerk. `Regulation33RegisterSourceEvidence` now carries the register identity and a separate identity recorded in the source record, both joined to the entry's register identity. Added regressions rejecting a row assigned to another register despite sharing the same clerk, a zero register identity, and source evidence naming a different register. This closes the prior gap where a collection was grouped only by clerk, allowing records from two separate registers maintained by the same clerk to be combined and treated as one. Exact-head CI pending.


### Regulation 33 source-artifact provenance links — 27 December 2026

Regulation33RegisterSourceEvidence now explicitly identifies the source artefact for each relevant capture/upload operation: notice ICMS capture -> notice artefact; notice repository upload -> notice artefact; outcome repository upload -> outcome artefact; and (conditionally) outcome-order ICMS capture -> related-order artefact. The generated capture/upload artefact remains distinct; the new source reference identifies what the operation is about without assuming byte identity between original and derived copies. When no related order exists, its source-artifact reference must also be absent. Four negative regressions reject substituted source references. A focused source audit has been added at source/regulation-33-register-provenance-audit-2026-12-27.md. Exact-head CI pending.


### Regulation 33 per-row register identity binding — 27 December 2026

The source-evidence model now carries a separate parent-register identity for the notice register row and outcome register row, and conditionally for the related-order register row. Each must equal the stable register identity already established by the integrated entry. The related-order row's parent-register identity must be absent when no related order exists. Added negative regressions for a notice row, outcome row or related-order row imported from a different register despite otherwise matching notice/matter/clerk identities. This closes a provenance gap where the top-level register identity was correct but an individual source row could have originated from another register. Exact-head CI pending.


### Regulation 33 register outcome uniqueness — 27 December 2026

`Regulation33RegisterCollectionCompliant` now requires both notice identities and outcome identities to be unique across the finite register collection. Added a negative regression with two distinct notice identities but the same outcome identity; the collection is rejected. This prevents one disposition from being silently represented as the outcome of multiple separately registered appeal/review notices. The rule is applied at collection level and does not prohibit multiple notices relating to the same matter. Exact-head CI pending.


### Regulation 34 witness allowance claimant distinction — 27 December 2026

Corrected `Regulation34WitnessAllowanceCompliant`: a claimant recorded as the witness must be the witness and cannot be treated as a necessary-companion claim, but the witness's own youth or infirmity is not a disqualifier. The prior model incorrectly required `witnessYouthOrInfirmityGround` to be false for a witness claimant, conflating the witness's personal status with the separate statutory ground for a necessary companion's allowance. Removed that restriction and added a positive regression where the witness claimant is young or infirm while no companion claim is made. The companion branch continues to require a distinct claimant, necessity and the youth/infirmity ground. Exact-head CI pending.


### Regulation 34 partial witness allowance amount — 27 December 2026

The Regulation 34(2) witness allowance model now requires a court-ordered partial allowance to be strictly positive and strictly less than the prescribed tariff. A zero amount belongs to the separately represented court decision to disallow the allowance; it is no longer accepted as a 'portion' merely because it is less than the tariff. Added a negative regression for a partial-allowance decision with a zero payment. Full-tariff and explicit no-allowance cases remain distinct. Exact-head CI pending.
