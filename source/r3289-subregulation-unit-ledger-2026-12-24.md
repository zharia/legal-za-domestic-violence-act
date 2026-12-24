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
