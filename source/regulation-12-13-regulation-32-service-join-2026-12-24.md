# Regulations 12–13 joined to Regulation 32 service semantics

**Primary instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Official Gazette:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Relevant printed pages:** 274–275 (PDF page 10), for Regulations 11–14; 283–285 (PDF pages 19–21), for Regulation 32.  
**Lean model:** `DomesticViolence/RegulationSemantics.lean`  
**Regressions:** `DomesticViolence/Verification.lean`

## Regulation 12 — show-cause notice and respondent service

The model captures the three distinct limbs of Regulation 12:

1. **Reg 12(1):** the notice calling on the respondent to show cause on the specified return date must correspond substantially with Form 13. The model requires the return date to be present in the notice.
2. **Reg 12(2):** the notice, certified copies of the application and any supporting affidavit must be served on the respondent under Regulation 32. The model separately records that the application/supporting-affidavit documents are certified copies and that the bundle was served.
3. **Reg 12(3):** only if the court does not issue an interim protection order, the clerk must notify the complainant (a) that no interim order was issued, (b) that a notice to show cause was issued, and (c) of the hearing date. The permitted notification channels are represented by the closed `RegulationComplainantNoticeChannel` type: telephonic, written, by hand or electronic.

`Regulation12To32ServiceJoin` joins the Form 13 notice, application, supporting affidavit, Regulation 32 authority, service return, electronic proof, non-service/alternative-service state and amended-document capture. It binds the case reference, intended respondent identity, complainant identity and hearing/return date across the relevant records. The notice, application, supporting affidavit and return share one service-event identity; electronic proof is bound to that event when electronic transmission or filing is used.

The model requires a successful service event for a compliant completed Regulation 12 service join. A non-service event remains represented in the common Regulation 32 predicate, but does not masquerade as completed service of the show-cause bundle.

## Regulation 13 — service on the complainant

Regulation 13 requires the certified copies of the interim protection order and the original warrant of arrest to be served on the complainant in the manner set out in Regulation 32(1).

`Regulation13To32ServiceJoin` is a separate service event and binds:
- the same case reference across the interim order, warrant and return;
- the warrant to the same underlying interim protection order;
- the complainant identity across the order, warrant and intended return recipient;
- the actual recipient to the intended complainant, subject to Regulation 32's expressly recorded not-intended-recipient branch;
- the order, warrant and return to one service-event identity; and
- electronic proof to that event when electronic transmission or filing is used.

The service bundle distinguishes the certified copy of the interim order from the original warrant. It does not substitute a respondent identity for the complainant's recipient identity.

## Regulation 32 integration

Both joins consume the shared Regulation 32 authority, return, electronic-proof, non-service/alternative-service and amended-document predicates. The completed-service branches preserve the distinct statutory requirements:
- permitted hand-service actor and hand-service evidence;
- clerk service for electronic service;
- service date/time, destination and recipient details in the return;
- filing of the return as soon as possible and within 24 hours after service or attempted service; and
- delivery/f filing proof and attachment to the return where electronic transmission or filing is used.

The Regulation 12 and 13 models do not invent a separate deadline absent from those provisions; the 24-hour return deadline comes from Regulation 32(9).

## Regression coverage

The exact-head suite includes:
- valid in-person Regulation 12 service;
- valid electronic Regulation 12 service through the clerk;
- valid Regulation 12 case where an interim order was issued and the three conditional complainant notifications are not triggered;
- rejection of a substituted respondent identity in the supporting affidavit;
- rejection of a mismatched complainant-notified hearing/return date;
- valid in-person Regulation 13 service;
- valid electronic Regulation 13 service through the clerk;
- rejection of a substituted complainant identity in the warrant record; and
- rejection of a service-mode mismatch.

Exact-head full CI [51574376115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51574376115) passed against code head `75de44263ed939f1d359ef82ca79a7a6a8a0530b`, including Lean build, admitted-proof/proof-hole checks and executable model inventory.

## Interpretation and implementation limits

The Regulation 13 cross-reference to Regulation 32(1), coupled with Regulation 32(1)'s express hand-service actor list and Regulation 32(2)(a)'s general clerk-service rule, is modelled as a hand-service actor restriction when hand service is used and clerk service for electronic service. The relationship between Regulation 13's specific original-warrant requirement and the general electronic-document/original rules should be confirmed in independent South African legal review.

These are formal models of statutory requirements and event identity; they do not prove that court, SAPS, sheriff or electronic-service systems enforce or persist the modelled facts in practice.
