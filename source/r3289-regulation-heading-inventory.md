# R.3289 — complete 37-regulation heading inventory

**Primary source:** Government Notice R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Official PDF:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf

The Gazette's Arrangement of Regulations appears on printed pages 266–267 (PDF pages 1–2). The following titles reproduce the official headings, including the full descriptions of the ECSP regulations. The same titles are recorded in DomesticViolence/RegulationRegister.lean; the Lean module proves the count and contiguous numbering.

| Regulation | Official heading |
|---:|---|
| 1 | Definitions and interpretation |
| 2 | Notice containing information |
| 3 | Explanation of notice |
| 4 | Submission of report and risk assessment by functionary |
| 5 | Reporting of knowledge, belief or suspicion of acts of domestic violence |
| 6 | List of particulars and notice |
| 7 | Manner of applying for protection order |
| 8 | Manner in which clerk of court must inform complainant or person not represented by legal practitioner |
| 9 | Documents and information to be captured in integrated electronic repository |
| 10 | Domestic violence safety monitoring notice |
| 11 | Issuing of interim protection order and manner of service |
| 12 | Notice to show cause and manner of service of notice, application and supporting affidavits |
| 13 | Manner of service of interim protection order and warrant of arrest on complainant |
| 14 | Subpoena of person as witness or to provide book, document or object |
| 15 | Form of direction directing electronic communications service provider to furnish information to court and manner of service |
| 16 | Manner in which electronic communications service provider must furnish information to court and form of affidavit to furnish particulars to court |
| 17 | Application by electronic communications service provider for extension of period within which information must be provided to court or cancellation of direction and form of affidavit |
| 18 | Manner of requesting additional evidence from electronic communications service provider and form of affidavit by electronic communications service provider |
| 19 | Form and manner of informing electronic communications service provider of outcome of application |
| 20 | Order to remove or disable access to electronic communication, affidavit and court order for variation |
| 21 | Manner in which electronic communications service providers must bring change of particulars to the attention of Director-General: Communication and Digital Technologies and list of electronic communications service providers |
| 22 | Refund of tariff paid to electronic communications service provider by State |
| 23 | Issuing of final protection order |
| 24 | Form and manner of notifying parties of extended date of hearing |
| 25 | Issuing of warrant of arrest |
| 26 | Affidavit for second or further warrant of arrest |
| 27 | Affidavit regarding contravention of protection order |
| 28 | Written notice to respondent to appear before court |
| 29 | Form and manner of informing station commander and National Commissioner of South African Police Service of final protection order |
| 30 | Application for variation or setting aside of protection order |
| 31 | Notice of variation or setting aside of protection order |
| 32 | Service and filing of documents |
| 33 | Appeals and reviews |
| 34 | Financial assistance |
| 35 | Granting of legal aid |
| 36 | Repeal and transitional provisions |
| 37 | Short title and commencement |

## Special authority/consultation conditions in the Gazette preamble

The instrument states that:
- regulations 22 and 32 were made in consultation with the Minister of Finance under s 19(1) read with s 19(2)(b); and
- regulation 35 was made in consultation with Legal Aid South Africa under s 19(1)(c).

These are distinct authority/consultation facts and must not be flattened into the Minister's general regulation-making power.

## Scope boundary

The heading register does **not** complete the operative formalisation of each regulation. C1 remains open for paragraph/subregulation-level source mapping, conditional branches, prescribed forms, actors, deadlines, procedural effects, amendment overlays and positive/negative/boundary tests. In particular, R.5966 changes regulation 7 and Forms 6/6A; R.7372 changes the definition of “sign” in regulation 1. Those amendments must be applied to the correct current-version text without treating the 2023 baseline as current in every respect.


## Parliamentary submission and section 19A status

Section 19(2)(a) requires regulations to be submitted to Parliament before Gazette publication. Section 19A(2)(a) separately required necessary/required implementation regulations to be submitted within 12 months from assent of Act 14 of 2021 (25 January 2022), with a failure-and-reasons report due before the end of February 2023 if the deadline was missed.

The official Gazette publication date for R.3289 is 14 April 2023. That publication date does not establish the earlier parliamentary submission date. A targeted search of the official Parliament ATC index did not locate the R.3289 submission paper or a Ministerial failure report. The R.7372 corrected ATC record from 2026 concerns the later 2026 amendment, not the original R.3289 regulations, and cannot be used as evidence of the R.3289 submission date.

Accordingly, the R.3289 text and Gazette date are verified, but its prior parliamentary submission date, compliance with the 25 January 2023 s 19A(2)(a) deadline, and any s 19A(2)(b) failure report remain open. Late-submission validity under s 19A(2)(c) is a separate question from reporting compliance.


## Model inventory and source-audit status — 24 December 2026

The current Lean model inventory includes typed models for regulations 1–37. Do not describe regulations 9–37 or regulation 32 as unmodelled. The presence of a model does not establish source-unit coverage or legal-semantic closure. Paragraph-level source reconciliation, effective-version/commencement overlays, cross-regulation identity/case-reference joins and exception/boundary coverage remain the audit target.

Regulation 10 received a substantive source-to-model refinement on 24 December 2026: initial inability to serve is distinct from inability persisting despite complainant assistance; assigned-member, complainant and notice identities are linked; Form 11's 48-hour filing period, one-form-per-contact rule, outcome reporting, conditional information record and ICMS capture are represented. Source note: `source/regulation-10-safety-monitoring-identity-and-report-2026-12-24.md`; exact-head full CI [51562142803](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51562142803) passed against `e8dddca73914344f82846f0e09e5df6852ab0c70`.


Form 10's prescribed court-order terms are now included in Regulation 10 compliance. The six-hour Form 10 return and the regulation's separate 12-hour post-service/post-inability returns remain distinct source constraints pending legal reconciliation. The Form 9–10 repository join currently links the application capture and notice capture to the same workflow case reference; the return captures and Form 11/ICMS capture remain outstanding.


Form 10's stated validity period and the station commander/delegate's report to court within 48 hours after expiry are now modelled. This expiry report is distinct from Form 11's member-to-clerk report within 48 hours after expiry of the notice period. The expiry-report actor is category-constrained but not yet case-person-identity-linked.


## Regulation 9–10 return-record integration — 24 December 2026

The repository join now covers four distinct Regulation 9 records: the safety-monitoring application, issued notice, respondent service/non-service return and station-commander service return. All four must carry the same non-empty case/unique reference and the same safety-monitoring notice identity as the Regulation 10 workflow. A service outcome must pair with a service return; a persistent inability-to-serve outcome must pair with a non-service return. Exact-head full CI [51563386198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51563386198) passed against `7620ca804fa5246aa9c776ea24a84f70838cd9a9`, including executable model inventory.

The next integration item is to join Form 11 and the clerk's ICMS capture to the same case and notice identity. The Regulations 1–37 paragraph-level source-to-predicate audit and Regulations 11–31 to Regulation 32 service/return integration remain open.


## Form 11 / ICMS case and notice identity integration — 24 December 2026

The `Regulation10Form11RepositoryCapture` model now binds Form 11's case/unique reference, notice identity, complainant identity and reporting-member identity to the Regulation 10 workflow. It also represents Form 11 correspondence, the 48-hour filing requirement, one Form 11 for every complainant contact, recording the monitoring outcome and clerk capture on ICMS. The extended Reg 9–10 repository join requires this capture to use the same case/notice identities as the application, notice and both service-return records.

Positive service and non-service joins now include Form 11 capture. Negative regressions reject a substituted Form 11 case reference, substituted notice identity and missing ICMS capture. Exact-head full CI [51564262344](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51564262344) passed against `df7b8c2d1a1aeb11132e5fd0dad391f9e3373c52`, including executable model inventory. This remains a model-level linkage, not proof of deployed ICMS enforcement.

Next: integrate Regulations 11–31 with Regulation 32 service authority, service returns and electronic-proof semantics, beginning with Regulation 11 interim-order service.


## Regulation 11–32 interim-order service integration — 24 December 2026

Regulation 11 is now joined to the shared Regulation 32 service framework. The model combines the Form 12 interim-order service, Reg 32 service authority, return, electronic proof, non-service/alternative-service and amended-document predicates. It enforces agreement between Reg 11 and Reg 32 service modes; binds the intended respondent across the interim order, application, supporting affidavit and return; and binds those records to one service-event identity. The actual recipient may differ only where the return records that the person served was not the intended recipient, with the Reg 32 relationship-recording condition retained.

Positive in-person and electronic service joins and negative respondent-identity, mode-mismatch and actual-recipient regressions pass exact-head full CI [51565390070](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51565390070) against `742dd553ff488190c1295684b52b372bf7dbff90`, including executable model inventory.

This is one provision-level integration only. Regulations 12–31 still need their service, actor, recipient, deadline and return semantics joined to Regulation 32; the full Regulations 1–37 source-to-predicate audit remains open.


## Regulation 12–13 semantic disposition — 24 December 2026

The heading inventory is now supplemented by a subregulation-level source-unit ledger for Reg 12(1), 12(2), 12(3)(a)–(c), Reg 13 and the Regulation 32 clauses consumed by these service joins. The corresponding Lean models bind the prescribed forms, recipient identities, case references, service event, returns and electronic proof. This is a bounded semantic increment, not closure of the full Regulations 1–37 audit.

See `source/regulation-12-13-regulation-32-service-join-2026-12-24.md` and `source/r3289-subregulation-unit-ledger-2026-12-24.md`. Exact-head CI [51574376115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51574376115) passed against `75de44263ed939f1d359ef82ca79a7a6a8a0530b`.


## Regulation 14 semantic disposition — 24 December 2026

The delegated subregulation ledger now records Regulation 14(1)–(8) and the Regulation 32 service/return/proof clauses consumed by the subpoena join. The model binds the prescribed form, service actor, affected person, subpoena/duplicate, return, case and capture identities while retaining production, objection, audio-visual and deadline branches. This is a bounded semantic increment, not completion of the full Regulations 1–37 audit.

See `source/regulation-14-regulation-32-subpoena-service-join-2026-12-24.md` and `source/r3289-subregulation-unit-ledger-2026-12-24.md`. Exact-head CI [51575534104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51575534104) passed against `32266c356de896f2c197ac67a8e86bfa8c1fdba5`.


## Regulations 15–17 semantic disposition — 24 December 2026

The subregulation ledger is extended to Regulations 15–17. The model separates the Form 16 direction recipient (ECSP) from the Form 17 tariff-order recipient (person liable to pay), and joins both service events to Regulation 32. Form 18 and Form 19 provider filings are linked to their originating direction, provider, case, ICMS capture and court submission. The complete delegated-instrument audit remains open.

See `source/regulations-15-17-ecsp-procedure-2026-12-24.md` and `source/r3289-subregulation-unit-ledger-2026-12-24.md`. Exact-head CI [51576652986](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51576652986) passed against `5128ae5ff085f6664908faa8e1ea3a1750c38660`.
