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
