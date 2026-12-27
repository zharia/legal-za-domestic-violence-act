# Regulations 30–34 — variation, appeal/review register and financial assistance

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, RG 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), Regulations 30–31 at printed p. 19; Regulations 33–35 at printed p. 22; Forms 38–39 at printed pp. 91–94.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.  
**Verified code head:** `5bbda98a6ccbf8960b637ba1062cea9940415a05`; exact-head full CI [51610978458](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51610978458) passed, including pinned Lean build, proof-hole scan and executable model inventory.

## Regulation 30 — Form 38 application

The application must substantially correspond with Form 38 and be submitted to the clerk by hand or electronically. The Form 38 annexure directs that a copy be forwarded to the other party. The typed model records the applicant's role (complainant or respondent), binds the applicant to that party, links the existing protection order and applicant to Form 38, and binds the other-party identity to the forwarded copy. It represents the affidavit/declaration, reasons, signature/date and oath/affirmation certification, including commissioner-of-oaths particulars. Variation terms are conditional on variation being requested; they are not imposed on an application solely seeking to set aside the order.

## Regulation 31 — Form 39 notice and forwarding

The notice must substantially correspond with Form 39. The clerk must forward it separately to the complainant and respondent, either by handing it to them personally or sending it electronically. The model gives each recipient a separate forwarding event. Hand forwarding requires a certified copy under Regulation 32(2)(b)(ii); electronic forwarding is a separate permitted mode. Form 39 records the applicant's role and requested relief separately from the court's outcome; variation terms are required only where the court varies the order.

## End-to-end Regulation 30–31 continuity

`Regulation30To31Workflow` binds the Form 38 application and Form 39 notice to the same case, application, complainant, respondent, applicant, existing protection order and requested relief. The court's actual outcome remains independent of the relief requested. Regressions reject a substituted case, substituted applicant and altered relief in Form 39. Additional Reg 31 regressions reject wrong-party forwarding, uncertified hand forwarding and failure to forward to the respondent; the set-aside branch is accepted without variation terms.

## Regulation 33 — appeals and reviews

The model distinguishes the clerk-maintained register from the ICMS and repository capture duties. It binds one appeal/review matter, notice, outcome, related order and clerk across records. It requires notice and outcome register entries, registration of a related court order when one exists, ICMS capture of the notice and any court order made on the outcome, and repository upload of the notice and outcome. Regressions reject matter substitution, omitted related-order register entry and missing outcome repository upload; an outcome without an outcome court order does not acquire an invented ICMS order-capture duty.

## Regulation 34 — financial assistance

The court's power to direct the State to pay service costs is discretionary, not mandatory merely because a party lacks means. If an order is made, the model requires the complainant, respondent or both to lack means at the time service is required; the court must have considered such proof as it requires, be satisfied of the lack of means, identify the service costs and direct the State to pay. Separate regressions cover complainant-only, respondent-only and both-party cases, and reject an order without a means finding. Witness financial assistance is treated separately: where it is in issue, the Magistrates' Courts Act provisions must govern it.

## Verification history and limitations

An intermediate Regulation 33/34 build passed but its executable inventory exposed a stale Form 39 fixture field; the fixture was corrected. A later end-to-end Reg 30–31 run exposed omitted case/application identity values in the Form 38 fixture; the Form 38 and Form 39 fixtures were aligned to the same case and application. Exact-head full CI [51610978458](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51610978458) passed at `5bbda98a6ccbf8960b637ba1062cea9940415a05`. Failed runs [51609350910](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51609350910), [51610266398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51610266398) and [51610701126](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51610701126) remain in the audit trail and are not represented as successful verification.

Form 38/Form 39 content predicates remain typed completeness summaries rather than a field-by-field data schema for every printed annexure field. Regulation 33 currently formalises one appeal/review record shape; universal completeness over an actual finite register remains a further data-model obligation. Regulation 34 does not formalise the separate Magistrates' Courts Act tariff/administrative machinery. These are explicit remaining tasks, not grounds to overstate whole-instrument closure.

**Execution priority:** this supplementary delegated-instrument increment does not displace the controlling A1 source-authority gate. A1 remains the earliest incomplete gate; continue its outstanding source/version/discrepancy disposition before resuming downstream delegated-instrument expansion.


## 26 December 2026 — Regulations 30–31 positive identity refinement

The Form 38 and Form 39 identity predicates now require positive canonical identity keys as well as the prior equality joins. New regressions reject matching zero case and application identities in Regulation 30 and matching zero Form 39 and clerk identities in Regulation 31. This is an identity-integrity guard; it does not alter the role-dependent applicant/other-party mapping or infer that the court's actual outcome must equal the relief requested in Form 38. Exact-head CI pending.


### Exact-head CI acceptance — 26 December 2026

The Regulation 30–31 positive-identity regressions passed the pinned Lean build and executable model inventory in [run 51998406451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51998406451), code head `f8c45f10ae81a3c8a7843fc4ec0b34dea13df5f0`).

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


### Regulation 34 CI acceptance and regression-fixture correction — 27 December 2026

The Regulation 34 conditional order-identity and source-artifact separation changes passed pinned Lean build, proof-hole scan and executable model inventory at code head `0fa4fd4ca7342bf67d9af604982ab9422d381815` in [CI run 52017189343](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52017189343). The first verification attempt placed the no-order negative examples before their fixture declarations; the examples have been moved immediately after the no-order fixtures. Failed run 52016787166 remains in Actions history and is not counted as acceptance.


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
