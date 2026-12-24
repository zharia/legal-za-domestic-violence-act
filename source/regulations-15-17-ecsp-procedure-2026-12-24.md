# Regulations 15–17 — ECSP direction, affidavit and application workflows

**Primary instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Official Gazette:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Relevant printed pages:** 276–278 (PDF pages 11–13), Regulations 15–17; 283–285 (PDF pages 19–21), Regulation 32.  
**Lean model:** `DomesticViolence/RegulationSemantics.lean`  
**Regression suite:** `DomesticViolence/Verification.lean`

## Regulation 15 — two distinct service events

Regulation 15(1)–(3) governs the Form 16 direction to an electronic communications service provider (ECSP): the direction must correspond substantially with Form 16; the clerk serves it on the provider by hand or electronically; and the clerk captures the form and return of service on ICMS.

`Regulation15DirectionTo32ServiceJoin` binds:
- Form 16 direction and direction identity;
- the ECSP/provider identity as intended recipient;
- case reference in the direction, return and ICMS capture;
- the clerk's Regulation 32 service authority;
- service return and electronic proof; and
- one service-event identity.

Regulation 15(4) is modelled as a **separate** event. If the court makes a tariff order, it must correspond substantially with Form 17 and the clerk serves it on the person liable to pay the tariff by hand or electronically. `Regulation15TariffOrderTo32ServiceJoin` binds the tariff order and return to the identity of the person liable to pay. It does not conflate that person with the ECSP/provider who received the Form 16 direction.

Both joins consume Regulation 32 service authority, return, electronic-proof, non-service/alternative-service and amended-document predicates. The direction join additionally requires the form and return capture on ICMS, as Regulation 15(3) expressly requires.

## Regulations 16 and 17 — provider filings

Regulation 16's Form 18 provider affidavit and Regulation 17's Form 19 extension/cancellation application are filings to the clerk, not service events on an adverse party. They are therefore modelled with a dedicated `RegulationECSPSubmissionChannel` having only `byHand` and `electronically`. The online-portal option from Regulation 32(10) is not silently imported into these provisions.

`Regulation16FilingJoin` binds the direction identity and ECSP identity to the Form 18 affidavit, ICMS capture and court submission, including the case reference and affidavit identity.

`Regulation17FilingJoin` does the same for the Form 19 application and distinguishes the requested relief as extension or cancellation. It binds the underlying direction, provider, case, application, ICMS capture and court submission.

## Regression coverage

The exact-head suite includes:
- valid hand and electronic Form 16 direction service;
- a substituted ECSP identity rejected in the direction service return;
- valid Form 17 tariff-order service to a distinct liable-person identity;
- a substituted liable-person identity rejected;
- valid Form 18 electronic filing with direction/provider/case/affidavit continuity;
- rejection of a substituted provider identity in the Form 18 affidavit;
- valid Form 19 extension and cancellation filings; and
- rejection of a substituted direction identity in the Form 19 application.

Exact-head full CI [51576652986](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51576652986) passed against code head `5128ae5ff085f6664908faa8e1ea3a1750c38660`, including Lean build, admitted-proof/proof-hole checks and executable model inventory.

## Remaining semantic depth

The joins preserve the form correspondence standard and document/event identity. The exact individual Form 18/Form 19 field semantics and complete source-to-field reconciliation remain open; this increment does not treat a Form 18/Form 19 correspondence assertion as proof that each underlying statutory particular is present or true. Regulations 18–31 and the full Regulations 1–37 audit remain open.
