# Regulation 32 — prescribed service forms and source-unit audit

**Date:** 26 December 2026  
**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, RG 11572, 14 April 2023.  
**Primary source:** [Official Justice Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), printed pp. 19–21 (Regulation 32) and pp. 94–96 (Forms 40–42).  
**Lean module:** `DomesticViolence/RegulationSemantics.lean`  
**Regression module:** `DomesticViolence/Verification.lean`

## Scope correction

The repository already contains a shared Regulation 32 semantic core. It is not accurate to describe Regulation 32 as wholly unmodelled. The current core has separate records and predicates for service authority, returns, electronic proof, non-service/alternative service, amended-document capture, and their conjunction. Regulations 10–31 consume portions of that core through their own service joins.

This increment therefore starts with the actual residual gap: the shared semantic predicates are still substantially coarser than the prescribed Forms 40–42 and do not, by themselves, provide a complete field-level, identity-bound record for every service event. This is a refinement task, not a replacement of the existing core.

## Source-unit disposition

| Unit | Enacted requirement | Existing model disposition | Remaining refinement |
|---|---|---|---|
| 32(1) | Special hand-service actor list for interim order/show-cause bundle and final order where respondent absent | Special actor class and special-document condition represented; authority now joins to Form 40 by service event, document, intended recipient, server and actor | External truth of the actor's authority and actual performance remains evidential; exact-head verification of the new join pending |
| 32(2)(a) | Clerk service by certified copy or electronic service, unless otherwise provided | Certified-copy handover event binds artifact, document, actual recipient and Form 40 service event | External authenticity of the certified copy and real-world handover remain evidential facts, not Lean-proved facts |
| 32(2)(b) | Forwarding: electronic transmission or certified copy handed over | Closed forwarding-method type and event record distinguish electronic transmission from certified-copy hand delivery | Real-world transmission/handover and any downstream receipt remain external facts |
| 32(3) | Non-SAPS authorised server may request police assistance where resistance is encountered or reasonably anticipated | Request identity, server identity, requested SAPS member and actual rendering-member identity are separately represented; police event joins to the complete Form 40 packet | Actual attendance and conduct of the responding SAPS member remain external evidential facts |
| 32(4) | Party requiring service bears service costs | Cost allocation now joins to the same Form 40 service event, document and intended recipient, and identifies the party requiring service as cost bearer | The model does not infer complainant/respondent capacity from this role; factual identity and incurred cost remain evidence inputs |
| 32(5)–(6) | Electronic transmission subject to Act s 13(1)(b); transmitted/printed document has force of original | Electronic medium, statutory condition and original-effect predicates represented | Bind transmission evidence to the exact document and destination |
| 32(7) | Return filed by hand/electronically; date/time, destination and (for hand service) recipient full names/age and relationship if not intended recipient | Form 40 field model has conditional hand/electronic/non-service declarations, server particulars, actual-recipient fields and refusal handling; return filing is joined to Form 40/server | Truth/completeness of source particulars remains evidential; avoid imposing irrelevant branch fields |
| 32(8) | Non-service return states reason and attempts | Concrete attempt evidence requires positive attempt identity, description and outcome/reason and is joined to the same service event, document and intended recipient | Real-world completeness/truth of the attempt narrative remains external; no statutory minimum attempt count is inferred |
| 32(9) | Return filed as soon as possible and within 24 hours after service/attempt | Both timing predicates represented | Preserve event-relative time arithmetic in the joined event model |
| 32(10) | Filing with clerk by hand, email/fax, or online portal | Three distinct filing channels are represented in the return-filing model | Confirm the selected channel against the underlying filing evidence; external receipt remains evidential |
| 32(11) | Sender obtains delivery confirmation, completes return, attaches proof | Confirmation, return and attachment predicates represented | Bind sender, intended recipient, destination and document; delivery proof now independently carries matching document, destination and recipient identities as well as the originating service-event identity |
| 32(12) | Keep electronic filing proof, delivery proof and return as proof of service/filing/submission | Retention predicate represented | Model each retained artifact and its source event separately |
| 32(13) | Special hand-service failure where respondent cannot be located or moved to another service area; clerk requests new details, amends and signs, forwards to correct station/sheriff | Workflow predicates represented | Bind original and amended address, signed amendment, new service area and re-dispatch |
| 32(14) | If no permitted means can serve the person, clerk immediately notifies service requester to enable substituted-service application | Notification predicate represented | Bind notice timing and recipient to the failed service event |
| 32(15) | Form 41 request and reasons why proposed method will likely succeed | Form correspondence and likelihood assessment represented | Field-level Form 41 particulars, applicant capacity, target party, proposed method and reasons |
| 32(16) | If alternative manner authorised, court issues Form 42 order | Form correspondence predicate represented | Model both authorised and refused outcomes, court identity, date, parties and exact authorised method |
| 32(17) | Capture amended document; update ICMS and repository; repository capture if document is listed in Reg 9(1) | Conditional capture/update predicates represented | Bind document version, ICMS update and repository artifact; distinguish Reg 9-listed from other amended documents |
| 32(18) | Electronically served document is original and need not be certified | Predicate represented | Ensure this exception is joined to the same electronic service event and does not silently relax unrelated hand-service rules |

The table is a source-to-model disposition, not a claim that every existing predicate is already a fully adequate implementation of the enacted unit.

## Prescribed forms — field-level work now required

### Form 40 — Return of service

The Gazette form has materially more structure than a generic return-completeness flag. It records:

- application number and direction number;
- date and time of hand service or electronic sending;
- physical service address;
- fax number/email address and social-media page, number or handle, as applicable;
- person or organisation addressed;
- server's name, identity number, designation, employer and employer address;
- the hand-served document description, reference number and date, actual recipient name and address;
- what was done where the respondent refused to accept the document;
- the electronically sent document description, reference number and date, destination, and attached transmission-verification report;
- reason the document could not be served or submitted;
- declaration date, signature, designation and force number/Persal number.

The field model must be conditional rather than demand mutually exclusive irrelevant data: hand-service details belong to the hand branch, electronic destination/transmission evidence to the electronic branch, and non-service reason to the non-service branch. A Form 40 may contain the applicable declaration(s); the model must not invent a rule that every return can contain only one of the form's declarations.

### Form 41 — Request for alternative manner of service

The request records court district and place, application number, applicant and respondent names with ID number/date of birth, the requester and their statutory capacity (complainant, person acting for complainant, respondent or clerk), the person to be served, the proposed manner, reasons why that manner is likely to result in successful service, any court-determined manner requested, place/date and signature.

The current generic likelihood assessment is not a substitute for these particulars or for identity continuity with the failed service event.

### Form 42 — Court order authorising alternative manner of service

The order records court district/place and application number; applicant/respondent particulars; the findings that prescribed service cannot be effected and alternative service is necessary or expedient; the distinct outcome (not authorised / authorised); the precise manner authorised if granted; and magistrate/date. A Boolean that the court authorised alternative service is insufficient to represent a refusal or the actual terms of an authorisation.

## Required next implementation increment

1. Add explicit Form 40 field records with conditional hand, electronic and non-service branches.
2. Add an event identity join connecting the underlying document, intended recipient, actual recipient, server, service attempt, Form 40 and retained delivery proof.
3. Add Form 41 fields and link requester capacity, target person, proposed method and reasons to the same failed service event.
4. Add Form 42 outcome and order particulars; require a concrete authorised method only on the granted branch and preserve the refused branch.
5. Add positive and negative regressions for omitted required fields, wrong-party substitution, document/destination mismatch, missing electronic proof, missing refusal handling, incomplete non-service reason, wrong requester capacity, and a Form 42 grant without terms.
6. Run exact-head full CI, including the pinned Lean build, proof-hole scan and executable model inventory. Record failed runs as failed; do not count them as accepted verification.

## Boundaries

This refinement does not prove that a sheriff, police officer, clerk, court, ICMS, repository or electronic delivery provider actually performed or retained the recorded event. It does not decide disputed legal interpretation of section 13(1)(b), substituted service or the interaction of a specific statutory hand-service route with the general electronic-document rule. Those remain explicit review questions.

The full Regulations 1–37 source-to-model reconciliation remains open. A successful Regulation 32 refinement will not close the controlling A1 source-authority gate or the Act's B1/B2 and independent legal-review gates.


## Subsequent implementation and source corrections (26 December 2026)

The actor list in Regulation 32(1) is **clerk of the court, sheriff or peace officer** (official Gazette printed p. 19). An intermediate attempt to replace this with sheriff/peace officer/SAPS member and exclude the clerk was wrong and has been reverted; the corrected rule passed exact-head CI on run 51941513513. Regulation 32(3)'s separate police-assistance condition does expressly refer to a SAPS member and is modelled independently.

Field-level Lean models now exist for Forms 40–42. Form 40 includes hand/electronic/non-service branches, server particulars, recipient age, conditional relationship, refusal handling, non-service reason and attempts, and event/document/recipient identity joins. Forms 41 and 42 model requester capacity, target, proposed method and reasons, court findings, refusal/grant and concrete authorised terms. Filing channels are distinct (hand delivery, email/facsimile, online portal) and have event-relative 24-hour timing and retained-evidence requirements. Electronic service, police assistance, service-cost allocation, non-service routing/notice and amended-document capture have additional event-linked records.

Exact-head full-workflow successes recorded in the completion ledger include runs 51940804849 (Forms 40–42 and filing-channel baseline), 51941041002 (police assistance/cost allocation baseline), 51941159728 (expanded Form 40 fields), 51941323999 (non-service routing), 51941513513 (corrected Regulation 32(1) actor list), 51941681995 (amended-document event), and 51941891671 (electronic-service event). The latest authorised-server police-assistance constraint and the completed police/cost regression fixture are undergoing verification; run 51942436322 had passed the pinned Lean build and was executing model inventory when this note was updated.

These are formal model and executable-regression milestones. They do not prove real-world service, transmission or retention; they do not close the complete Regulations 1–37 source-to-model reconciliation or the Act's A1/B1/B2 and independent legal-review gates.


## 26 December 2026 — electronic delivery-proof identity closure

The electronic-service event was refined so the delivery-evidence artifact is not accepted solely because it references the same service-event identity. It must also identify the exact transmitted document, destination and intended recipient. Negative Lean regressions independently reject evidence with a substituted document, destination or recipient. This closes the identity mismatch noted in the source-unit disposition for Regulation 32(5)–(6) and (11)–(12); exact-head full CI passed on commit `f74fa34fe32f9c9addb64796305715143d0368e9` (run [51981772743](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51981772743)), including the executable model inventory. See `docs/COMPLETION_PROGRESS.md`.


## 26 December 2026 — Form 41/Form 42 party identity continuity

The Form 41 and Form 42 field records now retain positive applicant and respondent identifiers as values, not only propositions indicating that an identity field was completed. The Form 42 order join compares both identifiers with the Form 41 request, and separately binds the order respondent to the intended recipient in the failed-service/Form 40 chain. Negative Lean regressions reject missing identifiers and either party being substituted between request and order. Exact-head verification remains pending; see `docs/COMPLETION_PROGRESS.md`.


## 26 December 2026 — Form 40 actual-recipient identifier validation

The hand-service branch of the Form 40 event join now requires a positive actual-recipient identifier, rather than mere optional-value presence. The zero-placeholder negative regression prevents a syntactically present but invalid identity token from satisfying the join. The requirement remains conditional on hand service and does not impose an actual hand-recipient identity on electronic-only or non-service returns. Exact-head full CI passed on commit `9375e116714c7b663e3247fc3520af99db0dd0f1` (run [51982145701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51982145701)), including the executable model inventory; see the completion ledger.


## 26 December 2026 — Form 40 return-filer to filing-sender provenance

The filing-event model now embeds the originating Form 40 event link. The filed return's service-event and return-event identities must match that Form 40 record, and the filing sender identity must match the Form 40 server identity. Negative regressions reject a substituted filer and a substituted sender. This makes the return filing a continuation of the actual return event rather than an independent record that merely repeats compatible-looking identifiers. Exact-head full CI passed on commit `4f0cd2ff985ec50f58c7f43a00289eba052ecdab` (run [51982853729](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51982853729)), including the executable model inventory; see the completion ledger.


The negative suite also mutates the server and service-event identities inside the nested Form 40 return while leaving the filing link's duplicated values intact. The joined predicate rejects both cases, demonstrating that the nested return is authoritative for provenance. Exact-head verification for the filing-to-return join and its expanded negative suite is pending.


## 26 December 2026 — Form 41 requester-capacity identity consistency

Form 41's requester capacity is now checked against the positive applicant/respondent identity values. A complainant requester must match the applicant; a respondent requester must match the respondent; a person acting for the complainant must have a distinct requester identity. Clerk capacity remains separately represented without assuming that the clerk is one of the parties. Negative regressions cover each mismatch. Exact-head full CI passed on commit `316d5855788088fa0da179e174838543f4d7b7b5` (run [51983081727](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51983081727)), including the executable model inventory.


## 26 December 2026 — retained evidence artifact identities and provenance

The return-filing record now identifies each retained artifact rather than relying solely on Boolean retention flags. Electronic filing requires positive identities for filing proof and delivery report; all channels require an identified retained return. The event join binds filing proof to the filing event, delivery report to the service event and the retained return to the return event. Negative regressions independently reject missing artifacts and mismatched source-event identities. Exact-head full CI passed on commit `04ae99c857f224809ca63693b872f04cb0cd47d7` (run [51983315496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51983315496)), including the executable model inventory.


## 26 December 2026 — minute-precise Regulation 32(9) deadline

The 24-hour filing limit is now represented at minute resolution, with an inclusive 1,440-minute bound from the service/attempt time. Regressions establish acceptance at the exact boundary, rejection one minute late, and rejection of a filing time preceding service/attempt. This removes the rounding ambiguity inherent in the earlier hour-serial model. Exact-head CI pending.


### Regulation 32(9) — filing-clock provenance refinement (26 December 2026)

The minute-resolution 24-hour bound is now tied to the source timestamp carried by the same identity-linked Form 40 service/attempt event. The filing event cannot supply a different start time while retaining the same service-event identity. A negative regression substitutes the filing-side timestamp and requires rejection. The inclusive 1,440-minute bound remains unchanged. “As soon as possible” remains an explicit evaluative proposition: no unsupported numerical grace period or mechanical proxy is introduced. Exact-head verification pending.


### Regulation 32(8) — concrete attempt provenance (26 December 2026)

The Form 40 event model now represents each non-service attempt as a distinct evidence record with its own positive identity, attempted-at minute serial, attempt description and outcome/reason presence. Each attempt is joined to the enclosing Form 40 service-event identity, document identity and intended-recipient identity. The non-service branch requires at least one such record. Regressions reject an empty attempt list and mismatches in event, document, recipient or attempt identity. This implements the existing audit disposition without treating a Boolean “attempts recorded” as proof of which attempts were made. No statutory minimum count, prescribed attempt sequence or success condition is inferred. Exact-head verification pending.


The final regression tranche additionally rejects an empty concrete-attempt list (even when the legacy Form 40 Boolean is true), an attempt without a description and an attempt without an outcome/reason. These are distinct from the identity-substitution cases above. The latest test commit is `b04dced77c3b9b80b2f2af957cfc8f62d8db345d`; exact-head CI pending.


### Regulation 32(3) — police-assistance request and performance provenance

The event record now distinguishes the request itself (positive request identity and requested SAPS-member identity) from assistance actually rendered (separate rendering-member identity). If assistance is rendered, the responding member must match the requested member; if no assistance is rendered, the record cannot claim a rendering member. New negative regressions reject a substituted responding member and zero request identity. Existing constraints continue to require resistance encountered or reasonably anticipated, an authorised non-SAPS service actor and the distinct SAPS recipient. Exact-head CI pending.


### Regulation 32(2)(a) — certified-copy handover event

A new event-level record ties the certified-copy artifact to the same service event, document and actual recipient in the Form 40 record. The model requires a hand-service branch, positive artifact/document/recipient identities, document identity equality, actual-recipient equality and handover-recipient equality. Regressions reject a different document, different recipient and detached service event. This resolves the identified identity-binding gap; it does not independently prove real-world certification or handover. Exact-head CI pending.


### Regulation 32(2)(b) — forwarding routes

The Gazette distinguishes forwarding from service and prescribes two forwarding methods: electronic transmission, or handing a certified copy to the person who must receive it. The model now uses a closed method type and an event record bound to the exact document and intended recipient. The electronic route requires transmission-artifact identity; the certified-copy route requires certified-copy artifact identity; cross-route artifact substitution is disallowed. Regressions cover both valid routes and document/recipient/evidence omissions. This is an internal evidence model, not proof that the external transmission or physical handover actually occurred. Exact-head CI pending.


The police-assistance event now also embeds the Form 40 event link. Its service-event identity and server identity must match the originating Form 40 event and Form 40 server. Negative regressions reject event and server substitution. This completes the internal event join; the actual presence and conduct of the responding SAPS member remain external evidential facts. Exact-head CI pending.


## 26 December 2026 — Regulation 32(1) and 32(4) event joins

The source-unit table above has been reconciled with the latest model. Regulation 32(1) authority is now linked to the same Form 40 service packet, with actor, server, event, document and intended-recipient continuity. Regulation 32(4) cost allocation is now linked to that same event/document/recipient tuple and identifies the person requiring service as the cost bearer. Regressions cover actor substitution, document substitution, cost-bearer substitution and event substitution. These latest additions are awaiting exact-head CI; earlier completed work remains independently verified as recorded in the completion ledger.

The next source-to-model pass should focus on Regulation 32(13)–(18) residual event joins and then audit Regulations 1–31 and 33–37 for equivalent identity/provenance gaps. The complete Regulations 1–37 reconciliation remains open.


### 26 December 2026 — Regulation 32(13)–(14) Form 40 join

The non-service routing event now embeds the Form 40 event and checks the underlying non-service declaration, service-event identity, return-event identity and failed-service actor against the originating return. Positive identities are enforced for the newly obtained service area and amended document. Regression coverage rejects a detached return and substituted actor, alongside the existing missing-details, unsigned-amendment, wrong-notice-recipient and missing-contact cases. The record still treats the truth of the respondent's whereabouts, new address and clerk's real-world actions as evidential inputs.


### 26 December 2026 — Regulation 32(5)–(6), (11) and (18): electronic service joined to Form 40

The electronic service record now joins directly to the Form 40 event. It checks that the Form 40 declares electronic sending and does not simultaneously declare hand service in this event representation; service-event, sender/Form 40 server, document, intended-recipient and return identities agree; and transmission verification is attached in the Form 40. The electronic event's delivery-evidence record continues to bind its own document, destination and recipient, while its proof attachment must identify the same return.

Regression cases reject a different Form 40 service event, a different document, a different sender and a different return. The model does not claim to prove real-world receipt or the truth of destination details. Statutory grounding: Regulation 32(5)–(6), (11) and (18), Gazette 48428, pp. 19–20.


### 26 December 2026 — Regulation 32(14)–(15): Form 41 trigger and provenance

The Form 41 request is now explicitly conditional on the Regulation 32(14) branch: the person intended to be served cannot be served by any of the means provided in Regulation 32, and the clerk has recorded the linked non-service return/notice workflow. The request event must embed that exact Form 40 return, match its service-event identity and retain the same intended recipient. Regression coverage rejects a mere failed hand-service attempt without the inability-to-serve condition and rejects a parallel Form 40 return with a reused event identifier. The Form 41 likely-success reasons remain required where an alternative manner is proposed. The court's discretion under Regulation 32(15) and the substantive merits of the reasons are not mechanically decided by this predicate.


### 26 December 2026 — Regulation 32(15)–(16): Form 41 to Form 42 continuity

The alternative-service workflow now joins the Form 41 request to the corresponding Form 42 court decision. It requires the decision to use the same request event, originating failed-service event and intended recipient as the request trigger. The trigger itself is joined to the precise Form 40 non-service return and Regulation 32(14) inability-to-serve condition. Both grant and refusal outcomes remain modelled; the court's decision is not inferred from the request or its stated reasons. Regressions reject a detached request event and substituted service event.


### Verification note — Form 41 trigger fixture correction

CI identified that the non-service routing fixture's embedded Form 40 service and return event identifiers diverged, violating the existing Form 40 event-link invariant. The fixture now uses the same identity for both. No compliance predicate was weakened. Corrected exact-head run: [51990067829](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51990067829), queued at time of this update.


### Verification note — Regulation 32 event predicate ordering

CI exposed proof-order friction in negative regressions after the Form 40 event was embedded into the non-service routing and return-filing links. The predicates now expose decisive identity equalities/inequalities before evaluating the complete embedded Form 40 compliance predicate. This is a proof-structure change only: the same requirements remain conjunctive. No statutory condition has been relaxed. Corrected exact-head verification pending.


### Verification note — exact-head inventory correction

The model inventory identified unresolved fixture/simplification dependencies rather than a missing statutory branch. The Form 40 non-service fixture now explicitly supplies the embedded filer/server/document/recipient identities; early filing tests no longer refer forward to the later routing fixture; and optional Regulation 34 source identities reduce under the simp set. The peace-officer return-filer regression now proves the contradiction from the actor membership condition without requesting a Decidable instance for arbitrary Prop fields. Corrected run: [51991843193](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51991843193), queued.


### Source-boundary correction — no assumed exclusivity between hand and electronic service

The electronic-service/Form 40 join does not require the hand-service declaration to be false. Regulation 32 does not state that the methods are mutually exclusive, and a Form 40 record may need to preserve both recorded methods. Compliance requires the electronic-sending declaration and the event/document/sender/recipient/return proof joins, while any hand-service fields remain subject to their own conditional requirements.


### Verification note — SAPS re-routing actor and amended-document capture join

The positive SAPS re-routing fixture now identifies the same SAPS member as both failed hand-service actor and Form 40 return filer. The amended-document capture join's proof dependencies now unfold the linked Form 40 and concrete attempt record, preserving the exact event/document identity requirements. Exact-head CI pending.


### Exact-head verification — 26 December 2026

The integrated service/electronic-return/alternative-service and Regulation 33/34/36/37 refinement tranche passed exact-head full CI on `75f7a09b9afb7975fdabc2cb42d36f502dc356f3`, run [51992532375](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51992532375). Lean build, proof-hole scan and executable model inventory all passed. Subsequent documentation-only commits preserve that code state; their own workflow runs are pending.
