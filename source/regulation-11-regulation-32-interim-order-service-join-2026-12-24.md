# Regulation 11–32 interim-order service integration

**Primary instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, 14 April 2023, regulation 11(1)–(3) and regulation 32(1)–(8).  
**Official source:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Lean model:** `DomesticViolence/RegulationSemantics.lean`  
**Regression suite:** `DomesticViolence/Verification.lean`

## Source rule and integration problem

Regulation 11 requires an interim protection order to correspond substantially with Form 12. Certified copies of the interim protection order, application and supporting affidavit must be served on the respondent as soon as possible and, if served in person, no later than 24 hours, in the manner prescribed by regulation 32(1). The clerk must immediately notify the complainant of the issue of the interim order.

Regulation 32 supplies the common service framework: service authority and permitted actors, certified-copy/hand-service rules, electronic service and proof, returns of service/non-service, alternative service and amended-document capture. A Reg 11 Boolean stating that service “complies with Regulation 32” does not itself prove that the same intended respondent, service mode, service event and return are being described by both provisions.

## Model refinement

The new `Regulation11To32ServiceJoin` combines:
- the Reg 11 Form 12/interim-order service model;
- Reg 32 service authority;
- Reg 32 service return;
- Reg 32 electronic proof;
- Reg 32 non-service/alternative-service rules; and
- Reg 32 amended-document capture.

The join requires the Reg 11 and Reg 32 service modes to agree. It requires a successful service return for this Reg 11 service event, and the complete Reg 32 authority, return, electronic-proof, non-service and amended-document predicates.

For in-person service, the model requires hand service and excludes an electronic-service classification. For electronic service, it requires electronic transmission and the document-served-electronically proof branch. The Reg 11 24-hour limit remains conditional on in-person service; Regulation 32's return deadline remains a separate requirement applying to service or attempted service.

### Identity continuity

`Regulation11To32ServiceIdentityLink` binds the intended respondent across:
- the interim protection order;
- the application;
- the supporting affidavit; and
- the Regulation 32 return.

It also binds the order, application, affidavit and return to one service-event identity, and binds electronic proof to that event when electronic transmission or filing is used.

The actual person served may differ from the intended respondent only where the return records that the person served was not the intended recipient; Regulation 32's relationship-recording condition remains operative in that branch. The model does not incorrectly assume that every lawful service event must be personal service on the named respondent.

## Regression coverage

The suite includes:
1. a valid in-person service join using an authorised hand-service actor;
2. a valid electronic-service join with delivery and filing proof;
3. rejection where the supporting affidavit identifies a different intended respondent;
4. rejection where the Reg 11 service mode and Reg 32 authority mode disagree; and
5. rejection where the actual person served differs from the intended respondent but the return does not record that distinction.

Exact-head full CI [51565390070](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51565390070) passed against code head `742dd553ff488190c1295684b52b372bf7dbff90`, including Lean build, proof-hole check and executable model inventory.

## Scope and next work

This closes a bounded Reg 11–32 integration tranche only. It does not close Regulations 12–31, and does not establish that the deployed court/SAPS/sherriff/electronic-service systems implement these rules. The next integrations should cover Regulation 12's show-cause notice, Regulation 13's complainant service, then Regulations 14–31 in source order, with actor, recipient, service-mode, return and deadline joins to Regulation 32 wherever the provision invokes it.

The full Regulations 1–37 source-unit and legal-effect audit remains open.
