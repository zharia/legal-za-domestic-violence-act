# Regulation 14 subpoena service joined to Regulation 32

**Primary instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Official Gazette:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Relevant printed pages:** 275–276 (PDF pages 10–11), Regulation 14; 283–285 (PDF pages 19–21), Regulation 32.  
**Lean model:** `DomesticViolence/RegulationSemantics.lean`  
**Regression suite:** `DomesticViolence/Verification.lean`

## Substantive Regulation 14 requirements represented

The existing `Regulation14Subpoena` predicate captures the distinct witness and production subpoena routes:

1. Form 14 for a witness subpoena; Form 15 for a book/document/object production subpoena.
2. Appearance date and time, physical court address and courtroom.
3. Audio-visual testimony contact details where audio-visual testimony is suitable.
4. Consequences of non-compliance.
5. For hand service, a copy given to the person served; the purpose and consequences explained; and, for a production subpoena, the right to object explained.
6. Return of service and duplicate subpoena submitted to the clerk and captured on ICMS and the integrated electronic repository.
7. Service at least ten days before the hearing.
8. For production subpoenas, delivery before noon on the day before the hearing, by hand or, if practical, electronically or through the online portal.
9. If an objection is raised, written notice before noon on the day before the hearing, notification to the clerk in person or electronically, grounds stated, and attendance at the hearing to raise the objection.
10. For audio-visual testimony, the link is sent before the hearing; if the witness fails to attend, proof of the link and any response is submitted; if unable to connect, the witness reports that inability to the clerk for assistance.

## Regulation 32 service join

`Regulation14To32ServiceJoin` now binds the Regulation 14 subpoena to:
- the Regulation 32 service authority;
- the service return;
- electronic transmission/filing proof;
- non-service/alternative-service state;
- amended-document capture; and
- a common service-event and identity link.

The identity link binds the case reference and subpoena identity across the subpoena, duplicate return and ICMS/repository capture; binds the intended affected person across subpoena and return; binds the actual recipient subject to the Regulation 32 not-intended-recipient return branch; and binds the return/electronic proof to the same service event.

The join requires the clerk as the service actor under Regulation 32(2)(a), consistent with Regulation 14(3)'s service procedure following issue by the clerk. It preserves Regulation 14(3)(a)(i)'s specific requirement that the original subpoena be served and a copy given for hand service. The model deliberately does not replace that specific original-plus-copy rule with Regulation 32's generic certified-copy handover field. Electronic service requires the clerk's electronic-service authority and transmission proof.

The common Regulation 32 return predicate supplies the as-soon-as-possible and 24-hour-after-service/attempt return deadline. Regulation 14's separate ten-day-before-hearing rule remains independently required by `Regulation14Compliant`.

## Regression coverage

The exact-head suite includes:
- a valid in-person witness subpoena join;
- a valid electronic witness subpoena join;
- a production subpoena with the pre-hearing production deadline, objection notice/grounds/attendance and audio-visual link/failure safeguards activated;
- rejection of a substituted affected-person identity;
- rejection of a non-clerk service actor; and
- rejection of a mismatched case reference in the ICMS/repository capture.

Exact-head full CI [51575534104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51575534104) passed against code head `32266c356de896f2c197ac67a8e86bfa8c1fdba5`, including Lean build, admitted-proof/proof-hole checks and executable model inventory.

## Scope and limitations

This is a formal model of the statutory workflow and identity/capture relationships, not proof that the deployed court system, clerk, sheriff, witness or electronic channels actually perform or persist those actions. The Regulation 14 subpoena's specific original-plus-copy rule is kept distinct from generic certified-copy service. Regulations 15–31 and the complete Regulations 1–37 source-to-model reconciliation remain open.
