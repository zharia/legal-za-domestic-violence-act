# Regulation 24 — Forms 31/32, party service and alternative service

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), printed p. 280, regulation 24.  
**Related rules:** Regulation 32(1)–(18), especially service returns and alternative service.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.  
**Verified code head:** `fe953532e72f334aadc8212a2ce9800223d5db40`; exact-head full CI [51589815063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51589815063) passed.

## 1. Conditional Form 31/Form 32 issuance

The previous predicate required service even when no extension or discharge had occurred. This was overbroad. The model now treats the forms as conditional:

- Form 31 is required when the interim protection order is extended or discharged.
- Form 32 is required only when the interim order is extended and the return date is extended.
- An extension necessarily falls within the extended-or-discharged event.
- Neither form is required when neither event occurs.
- A Form 31 or Form 32 record is not accepted without its corresponding statutory trigger.

If the relevant forms exist and the clerk can serve both parties, the completed forms must be served on the complainant and respondent. If the clerk cannot serve one or both, the specific Form 40/Form 41/court-approach branch applies.

Regressions cover no change/no forms, discharge-only/Form 31, extension/Form 31 plus Form 32, missing Form 31/Form 32, and inability to serve when no form-triggering event exists.

## 2. Party-specific successful service

`Regulation24PartyServiceJoin` models service separately for complainant and respondent. Each service event requires:
- the clerk as service actor;
- hand or electronic service under Regulation 32;
- the applicable Form 31/Form 32 identities, with absent forms represented as `none`;
- a Regulation 32 return and proof record; and
- continuity of case, interim-order, party, service-event and return identities.

The party's identity in the notice, service record and return must match. Where the return records a different actual recipient, that difference and relationship must be explicit. Positive regressions cover both complainant and respondent service; negative regressions reject a substituted Form 32 and a substituted party identity.

## 3. Non-service and alternative service

`Regulation24AlternativeServiceJoin` covers the clerk's inability to serve one or both parties. It composes:
- Regulation 24's Form 40 return, Form 41 request, approach to court and ICMS/repository capture;
- Regulation 32's non-service return, immediate notice to the person requiring service, Form 41 request, requester-attributed positive likelihood assessment and Form 42 court authorisation; and
- identity continuity for the case, interim order, Form 31/Form 32, intended party, service requester, Form 41 request and Form 42 order.

Positive regressions cover respondent and complainant alternative-service routes. Negative regressions reject a substituted service requester, a Form 41 request for the wrong party and missing Form 40/Form 41 capture. The model represents the alternative-service request and authorisation; it does not claim that substituted service was subsequently carried out successfully.

## 4. Textual issue retained

Regulation 24(5) says that, after service has been effected in terms of subregulation (3), the clerk must capture Forms 40 and 41 on ICMS and record the relevant information in the integrated repository. Subregulation (4), however, requires those forms where the clerk is unable to serve one or both parties and approaches the court for alternative service. The model preserves the capture requirement as a separate fact and does not invent a new chronology to reconcile the wording. The relationship between the Form 40/41 capture timing and the unsuccessful-service/alternative-service sequence remains for source/legal review.

## 5. Verification

Exact-head full CI [51589815063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51589815063) passed against `fe953532e72f334aadc8212a2ce9800223d5db40`, including the Lean build, proof-hole checks and executable model inventory.

## 6. Remaining work

- The source-unit and form-field audit for Regulation 24 is not closed.
- The Form 40/Form 41 capture timing issue remains open.
- Regulations 25–31 still require equivalent source-unit and identity-linked service/capture work.
- Full Regulations 1–37 reconciliation and whole-Act completion remain open.

**Next:** Regulation 25 Form 33 warrant issue, same-day ICMS/repository capture and transmission to the complainant's chosen police station, with warrant/order/station/case identity continuity.


## Source provenance extension — 26 December 2026

The formalisation now includes `Regulation24PartyServiceSourceEvidenceLinked` for successful party-specific service. It binds the notice document/artifact, interim order, conditional Form 31/Form 32 identities, service return document/artifact, service event, case, party and actual person served. The complainant and respondent fixtures use distinct service-event and return identities; `Regulation24BothPartiesServiceBundleCompliant` rejects a collapsed shared event/return or identical party identity.

The alternative-service branch now has `Regulation24AlternativeServiceSourceEvidenceLinked`. It separates Form 40, Form 41, Form 42 and the immediate requester notification; ties Forms 40/41 to ICMS and repository captures; ties Form 42 to the court record; and joins the non-service event, case, interim order, party, requester, alternative request and alternative order. The Form 41 document identity is bound to the request identity, and the Form 42 document identity to the court-order identity. Positive and negative fixtures cover the requester, Form 40 artifact, Form 42 artifact and notification record.

Code head `d26f678a542111d2f8fba7a5a90381a8c7e0007a`; exact-head full CI [51858885169](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51858885169) is running. The Regulation 24(5) textual timing issue above remains open and is not resolved by this source model.


## Regulation 24(4)–(5) capture trigger refinement — 26 December 2026

The official Gazette wording (GN R.3289, GG 48428, printed p. 280) has two distinct conditions. Under subregulation (4), inability to serve one or both parties triggers completion of Form 40 (non-service return) and Form 41 (alternative-service request), followed by an approach to court. Subregulation (5) says that **after service has been effected in terms of subregulation (3)**, the clerk must capture Forms 40 and 41 on ICMS and record the relevant information in the repository.

The model now represents the triggers separately in `Regulation24Subreg45CaptureTiming`. It accepts a partial-service scenario where one party is served under (3), another cannot be served under (4), and the capture/recording duty follows. It also accepts a total-non-service scenario where Forms 40/41 are completed but the express post-service trigger in (5) has not occurred. This does not declare capture forbidden in the latter case; it declines to invent a capture deadline or statutory trigger. A negative regression rejects missing capture once service under (3) has occurred.

The existing `Regulation24AlternativeServiceSourceEvidenceLinked` still treats Form 40/41 capture evidence as unconditional. That integration remains open: source provenance must be retained when capture exists, while the statutory capture duty must be conditional on the actual subregulation (5) trigger. Code head `f77217e008d8b90141e068311f37fe7afb11190e`; exact-head CI `51916537832` queued.


### Conditional timing/provenance composition

The follow-on predicate `Regulation24AlternativeServiceTimingAndSourceLinked` composes the subregulation (4)–(5) timing rule with optional documentary source evidence. When service under (3) has occurred, the source packet must be present and satisfy the Form 40/41/42/requester-notification source link. When service under (3) has not occurred, the source packet may be absent or present; no prohibition on capture is inferred. Tests cover partial service, total non-service and the missing-source case after service. Exact-head CI for `74b74a1b9dd97ce35c3e5afd8279c49aa6d1cb85` is pending (`51916912243`). The remaining integration point is to bind the timing proposition to the actual successful party-service join.


### Base predicate correction and party-service composition

Removed the stale requirement in `Regulation24Compliant` that Form 40/41 capture must occur whenever the clerk cannot serve one or both parties. Subregulation (4) requires the forms to be completed and the court approached; subregulation (5) separately requires capture/recording after service under (3) has been effected. The capture field was therefore removed from `Regulation24ExtendedDateNotice`, and the earlier blanket missing-capture negative test was superseded by the conditional timing regression.

`Regulation24PartialServiceAndAlternativeSourceLinked` further composes the alternative-service join with the successful service join for the other party. It requires shared case and interim-order identity, distinct party identity, and the source evidence for both branches when partial service is asserted. A same-party service substitution is rejected. Exact-head CI for `3a9caa80f3a1da64774aec922fcc580f4e1e395a` is pending (`51918316317`).


## Regulation 25–26 warrant identity follow-through — 26 December 2026

The next warrant tranche is now implemented in `DomesticViolence/RegulationSemantics.lean` and `DomesticViolence/Verification.lean`. Regulation 25's Form 33 warrant, same-day ICMS/repository capture and submission of the certified warrant and protection-order copy to the complainant's chosen police station remain separately modelled and source-linked. Regulation 26's Form 34 affidavit, existing-warrant disposition, further warrant, repository capture, chosen-station submission and electronic complainant notification remain separately modelled; no Regulation 25 ICMS duty is imported into Regulation 26.

The identity joins now additionally reject zero-valued case, protection-order, warrant, complainant, chosen-station and issue-day keys. Positive and negative regressions are included. Exact-head CI for this latest identity refinement is pending; see [completion progress](../docs/COMPLETION_PROGRESS.md). The Regulation 24(5) capture-trigger integration has since been completed: partial service activates the post-service ICMS/repository capture duty; total non-service does not. Forms 40/41 completion remains required whenever the clerk cannot serve one or both parties.


## Regulation 24 source identity integrity — 26 December 2026

The two Regulation 24 source-packet predicates now reject zero-valued canonical identity keys even where all duplicated values agree. Successful party-service source evidence requires positive interim-order, party, actual-recipient and service-event identities; nonempty case reference; and positive Form 31/Form 32 identifiers when those optional forms are present. Alternative-service source evidence requires positive non-service event, interim-order, party, service requester, alternative-request and alternative-order identities, plus a nonempty case reference. Existing positive fixtures remain accepted; negative regressions cover a matching zero party identity, empty matching case references and a matching zero requester identity. This is an integrity guard against sentinel values, not proof of the truth of source documents or underlying service events. Lean build passed for the semantic predicate update; full exact-head inventory is pending on the current commits.


### Regression syntax correction — 26 December 2026

The first zero-identity regression commit failed Lean parsing because Lean record-update fields require comma separators. The predicates themselves compiled successfully in the preceding semantic commit; the verification fixtures have now been corrected with explicit separators. The failed run is retained in Actions history (52000302983); corrected exact-head CI pending.


### Regulation 24 partial-service recipient-role continuity — 26 December 2026

The integrated partial-service predicate now requires the successful-service branch and the alternative-service branch to name different `Regulation24ServiceRecipient` roles, in addition to their already distinct party identities. The positive fixture serves the complainant and routes the respondent through the alternative-service branch. A new negative regression preserves distinct numeric party IDs but changes the successful-service role to respondent; the combined predicate rejects that inconsistent packet. This closes a role/identity split in the composition rather than inferring roles from arbitrary numeric IDs. Exact-head CI pending.


### Regulation 24(5) timing predicate closed — 26 December 2026

The timing predicate now distinguishes the Form 40/Form 41 completion duty under (4) from the post-service capture duty under (5). When the clerk cannot serve one or both parties, both forms must be completed. If service under (3) is nevertheless effected for the other party, both forms and the relevant information must then be captured on ICMS and in the repository. Where neither party is served under (3), the post-service capture trigger is not met. The integrated source-packet predicate requires source evidence when that trigger is active. Positive partial-service and negative total-non-service/missing-source regressions cover the distinction.


### Exact-head verification — 26 December 2026

The Regulation 24 source-provenance guards, zero-identity/empty-reference regressions, and partial-service recipient-role continuity passed the pinned Lean build and executable model inventory in [run 52001046100](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52001046100), code head `6b205c56578db01da7a47686f8dde6e725a88e30`. Later commits in this documentation tranche only update the source-unit ledger and progress records; no Lean source changed after the verified code head.
