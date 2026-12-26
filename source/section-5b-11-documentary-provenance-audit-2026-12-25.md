# Section 5B(11)(a)–(d) — documentary provenance audit

**Date:** 25 December 2026  
**Primary source:** `source/domestic-violence-act-116-of-1998.md`, s 5B(11), read with ss 5B(1)–(7), and the Domestic Violence Regulations, 2022.  
**Purpose:** distinguish statutory offence elements, typed identity continuity, and documentary evidence provenance. A successful identity equality proof does not establish authenticity or factual truth.

## (a) Failure to furnish information within the response period

**Accepted structure:** `Section5BCalendarVerifiedFailureAssessment` binds the direction identity to the service-direction identity and the service-event identity to the calendar evidence. `Section5BFailureToFurnishIdentityLink` binds direction provider, served provider, assessed provider and provider/employee actor.

**Provenance gap:** the offence projection does not yet consume a single typed documentary service packet for the direction, return of service, electronic transmission proof and the provider response/affidavit. The service facts and service-event identity exist, but the source artifact identities and their capture/record relationships are not yet joined into the offence projection. The authoritative court-day calendar's source identity and version also remain an external evidence issue.

## (b) Materially false statement in a specified affidavit

**Accepted structure:** `Section5BFalseAffidavitRoute` enumerates exactly the four routes named in s 5B(11)(b): the s 5B(1)(b) information affidavit, s 5B(3)(b) extension/cancellation affidavit, s 5B(6)(b) provider challenge affidavit, and s 5B(6)(c) additional-evidence affidavit. The latter two remain distinct. The offence requires material falsity; no wilfulness element is added.

**Provenance gap:** `Section5BFalseAffidavitAssessment` currently contains only actor, route and a material-falsity proposition. It does not identify the affidavit, deponent, provider, prescribed-form instance, source context, court-record item or (for s 5B(6)(c)) the record entry. The four route labels are therefore complete, but the document itself is not yet tied to the event or record that makes it one of the specified affidavits.

**Next implementation:** introduce a typed route-context sum with the minimum identifiers for each affidavit:
- s 5B(1)(b): application, direction and provider;
- s 5B(3)(b): direction, service event, extension/cancellation application and provider;
- s 5B(6)(b): original removal order, Form 23 service event, challenge application and provider;
- s 5B(6)(c): original removal order, challenge, additional-evidence request and provider.

Bind the affidavit identity to its court-record/context identity, the deponent to the offence actor, and the actor to the provider (or employee relationship). Require prescribed-form and oath/declaration evidence as provenance of an affidavit. Only the s 5B(6)(c) route should require the additional affidavit to form part of the proceedings record, because that is the express statutory condition for that route. The model must not infer that a statement is false; the factual falsity assessment remains an external evidentiary/legal input.

## (c) Failure to comply with the removal/disable-access order

**Accepted structure:** the Act-side s 5B(6)(a) issuance event and s 5B(6)(d) variation event are joined to Regulation 20/Form 23 service, Form 24 challenge and Form 27 variation service. Order, communication, original and operative removal-term, provider, service-event, challenge and variation identities are linked. Exact-head CI passed in [51841783359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841783359) for code head `38aa984a68e7cffc2530a03fe4bc15b63fada6fe`.

**Provenance gap:** the join proves that the records identify the same order/communication/provider and terms; it does not authenticate the magistrate's order, the service return, the electronic transmission proof, Form 24 affidavit or Form 26 additional-evidence affidavit, nor prove the provider's actual post-order system state. The latter is evidence of non-compliance, not a new statutory documentary duty.

## (d) Failure to notify the respondent within 48 hours

**Accepted structure:** `Section5BNotificationFailureIdentityLink` binds the direction provider, furnishing provider, actor/provider relationship, intended respondent, furnished information, direction and (where a notification occurred) the notification identity evidence. Wrong provider, respondent, information or direction remains a failure; absence of a notification is distinct.

**Provenance gap:** the notification record has time/content fields and identity equality, but no first-class electronic-message artifact identity, provider transmission-record identity or source record linking the message to the respondent's destination. The model does not yet distinguish a message composed/sent from evidence that the provider's system recorded the transmission. Do not impose a receipt/read requirement absent statutory text.

## Execution order

1. Implement and verify the s 5B(11)(b) affidavit-document provenance link, starting with the four route contexts above.
2. Add typed source-artifact links for s 5B(11)(a) direction service and response records, while preserving the calendar proof as a separate input.
3. Extend the s 5B(11)(c) record join with provenance for Form 24/Form 26 affidavits and service evidence; do not conflate identity matching with authenticity.
4. Add a s 5B(11)(d) electronic-notification artifact link, without adding delivery/read receipt as a statutory element.
5. Reconcile each artifact type against the enacted forms, Regulations 19–20/32 and the prescribed forms before asserting any field or workflow.



## s 5B(11)(b) provenance implementation started

Added `Section5BFalseAffidavitRouteContext` and `Section5BFalseAffidavitDocumentIdentityLink` in `DomesticViolence/Section5BServiceTiming.lean`. The context sum distinguishes all four statutory routes and carries their route-specific transaction identifiers. The link binds the same affidavit identity across the court record and route context, binds the deponent to the offence actor, binds the actor to the provider or employee relationship, and records prescribed-form and oath/affirmation provenance. For the s 5B(6)(c) additional-evidence route only, the link also requires the affidavit to form part of the proceedings record, reflecting the express statutory condition.

The s 17(3) false-affidavit projection now consumes this document-identity link rather than the bare route/falsity assessment. The factual proposition that a statement is materially false remains an external evidentiary/legal input; the identity link does not prove falsity or authenticity. Positive examples cover all four contexts; negative examples reject an affidavit identity mismatch, route-context substitution and absence from the record for s 5B(6)(c).

**Accepted:** exact-head full CI [51842452736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51842452736) passed for code head `d96542d304e06dbb33669396c04636cbe2984a15`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## Remaining route-source joins for s 5B(11)(b)

The new link is a provenance skeleton with typed route contexts, not yet a direct join to every pre-existing source record. Its `contextInAffidavit` and `contextInCourtRecord` are identity copies; they do not yet consume the existing provider-application decision record for s 5B(3)(b), the Form 24 challenge filing for s 5B(6)(b), or the Form 25/Form 26 additional-evidence request and affidavit record for s 5B(6)(c). The next refinement should replace these duplicated context values with route-specific source-link constructors that consume those existing records. The s 5B(1)(b) information affidavit needs a matching direction/application source record. Prescribed-form and oath provenance are currently abstract facts, not form-instance or commissioner identity evidence. Do not claim full affidavit authenticity from this increment.


## (d) electronic-message provenance implementation — 25 December 2026

The previously identified provenance gap is now closed at the model level. Added `Section5BProviderTransmissionRecord`, which identifies the transmission record, message artifact and content, actual sending provider, direction, destination, destination owner, information item, transmission-attempt time and whether the attempt was recorded. `Section5BRespondentNotificationProvenanceLinked` joins these identities to the notification and court-record copies. `Section5BNotificationFailureSourceProvenanceLinked` keeps no-notification as an explicit absence branch and requires a source record when a notification event is asserted.

Positive and negative regressions cover valid continuity, substituted artifact, wrong destination/provider, missing record, a traceable but wrongly addressed destination, and no-notification absence. No receipt/read acknowledgement or successful delivery is inferred. The source-provenance predicate is separate from the s 17(3) offence predicate. Exact-head full CI [51847705441](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51847705441) passed for `5223b05daebfdd682d8c8d68bfd35f4f9f1a95b3`.

Next: continue the s 5B(11)(c) varied-order source join and U-028.


## Calendar-source provenance — 25 December 2026

The court-day calendar now has source-linked records for the weekday anchor, national public-holiday schedule and court-specific closure schedule. Each record binds its source identity and relevant date/list data to the calendar assessment; calendar validity requires all three links. Exact-head CI [51851318774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851318774) passed. This closes the model-contract gap, not the external-source gap: fixture IDs are synthetic, and U-028 remains open until actual authoritative source documents and court-specific closure notices are reconciled.


## (a) direction/service/response documentary provenance implementation — 25 December 2026

Added `Section5BDirectionServiceSourceEvidence` for the Form 16 direction, Regulation 32 service return and conditional electronic transmission-proof artifact. The source packet binds the direction/provider/case and service-event identities to the existing Regulation 15 service join. Electronic service requires a distinct proof artifact tied to the same event; the in-person route explicitly has no electronic-proof artifact. Added optional `Section5BProviderResponseSourceEvidence` for Regulation 16/Form 18, linked to its source document, artifact, ICMS capture, court submission, direction, provider, case and affidavit.

The composite `Section5BFailureToFurnishDocumentaryProvenanceLink` consumes the calendar-verified and actor/provider-bound failure assessment, service join, service source packet and any supplied response record. It does not infer response adequacy/timeliness from Form 18's existence, nor infer non-response from the absence of an artifact. Source-origin and authenticity-assessment propositions remain explicit evidence inputs. Code commit: `f081eb50c3a19a1e5459ab6174fdc8d612db3fc7`. Exact-head full CI pending; acceptance is withheld until executable inventory passes.


### (a) verification correction — 25 December 2026

The first exact-head run [51851901863](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851901863) failed in executable inventory after the module build passed. The regression block was initially placed before the shared Regulation 15/16 fixtures and used mismatched event IDs. The corrected tests now follow the shared fixtures and use the established calendar fixture identities: direction 700, service event 800, provider 11. Corrected code head `22a8eb4334f6c93e69eeeee7c79c87ef2778a444`; exact-head run [51852228329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852228329) is queued. The increment remains unaccepted pending executable inventory.


### (a) outstanding Form 19/Form 22 source join

The new source packet optionally links the Regulation 16/Form 18 provider response. It does not yet link a relied-upon Regulation 17/Form 19 extension/cancellation application and Regulation 19/Form 22 outcome/service record. The existing `Section5BProviderApplicationDecisionIdentityLink` supplies substantive identity continuity but lacks the direct source-artifact/capture/return provenance join required here. Add the paired Form 19/Form 22 records before treating the s 5B(11)(a) documentary chain as complete. Preserve separate granted/refused extension and allowed/refused cancellation outcomes; do not infer a legal outcome from filing alone.


### (a) bounded source-provenance acceptance — 25 December 2026

Exact-head full CI [51853434677](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853434677) passed for `ee507d83e57cae7016539be821d5690eba963cc1`, including executable model inventory. The Form 16 direction, Regulation 32 return, conditional electronic proof and optional Form 18 source link are accepted. The full (a) documentary chain remains open for Form 19/Form 22 extension/cancellation decision provenance and Form 18 timestamp-to-calendar timing. Do not infer authenticity, non-response or timely furnishing from identity continuity alone.


## Form 19/Form 22 extension/cancellation source integration — 26 December 2026

The s 5B-specific source model in `Section5BServiceTiming.lean` is now used by the failure-to-furnish documentary wrapper. `Section5BProviderApplicationDecisionSourceLinked` composes the Form 19 filing source, Form 22 outcome/service-return source, the decision identity and the actual outcome semantics. `Section5BFailureToFurnishApplicationDecisionSourceLinked` adds the base Form 16/Regulation 32/Form 18 documentary packet and requires the decision's direction, service event, provider, extension and cancellation state to agree with the failure assessment.

A positive extension source packet is present in Verification and was included in the full repository verification pass [51867286177](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51867286177). Additional negative regressions now reject substitution of the Form 19 court-submission artifact identity and the Form 22 service-return event identity. Test head `eb1111f449f33273ebcd33ce95289b28c71fa2a8`; exact-head CI pending.

Still required before closing this sub-increment: source-linked scenarios for extension refused, cancellation granted and cancellation refused. Keep the decision result tied to the Form 22 outcome/service record; a filed Form 19 alone must never extend or cancel the direction. Authenticity/source-origin assessments remain distinct from identity continuity and the substantive offence predicate.


## Form 19/Form 22 outcome matrix — verification refinements, 26 December 2026

The application/outcome source model now represents four distinct outcomes: extension granted, extension refused, cancellation granted and cancellation refused. The filing (Regulation 17/Form 19), outcome (Regulation 19/Form 22), service return (Regulation 32) and source artifacts are linked to the same application, direction, provider and service-event identities. The source-linked theorem cases are in `DomesticViolence/Verification.lean` and use `Section5BProviderApplicationDecisionSourceLinked`.

The first exact-head runs exposed two classes of proof defect: a granted-cancellation theorem was paired with the refused outcome join; and the refused cancellation proof did not unfold the exact refused-outcome join in its final proof. The former was corrected at `072d9bd4e8efdcd132b45f469d36bc122fb41535`; the latter at `76e2412b31caf4f2e5ae22130c2b435ad13198c5`. Runs `51870821616` and `51870923466` failed before the latter correction. Exact-head run `51871276907` is running for the corrected join.

A further negative test rejects an unsuccessful Form 22 outcome when reasons for refusal are not recorded. This preserves the Regulation 19 compliance requirement; an unsuccessful outcome is not accepted merely because the outcome flag is set. Test head `fc3434f8188925e5fce1cdf4f6ae7d3f75a7ceaf`; its own exact-head run `51870923466` also encountered the still-unfixed refused-cancellation theorem and therefore does not yet verify the whole increment.

**Acceptance remains withheld** until the corrected exact-head run passes the full Lean build and executable model inventory. Then verify the response-clock consequence explicitly: a refused extension must not activate further ordinary court days; only a granted extension satisfying the affidavit, inability-to-provide-timeously and maximum-period conditions may do so. A cancellation application must not cancel the direction absent a granted cancellation supported by a statutory ground.


### Response-clock consequence proofs — 26 December 2026

The response clock is now tested at the failure predicate, not only at the isolated extension flag. Added a theorem that a refused/ungranted extension cannot satisfy `Section5BServiceLinkedExtensionPermitted`; and a theorem that, after more than five ordinary court days from completed service, non-furnishing plus no court cancellation satisfies `Section5BFailureToFurnishInTime` when no extension was granted. The proof uses the grant flag, not mere application existence. Code head `188fe55f5f34444937432232938e3929a5f5a2c9`; exact-head CI `51871488544` queued. This does not yet close the source-linked outcome matrix or external court-calendar source reconciliation.


### Form 19/Form 22 outcome matrix — accepted, 26 December 2026

The corrected four-outcome source-linked matrix passed exact-head full CI [51871276907](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51871276907) at `76e2412b31caf4f2e5ae22130c2b435ad13198c5`. This includes extension granted/refused, cancellation granted/refused, Form 19 artifact and Form 22 service-return identity continuity, and rejection of an unsuccessful Form 22 outcome lacking recorded reasons. The distinct response-clock consequence theorem increment is pending run `51871488544`.


### Response-clock consequence proofs — accepted

Exact-head full CI [51871488544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51871488544) passed for `188fe55f5f34444937432232938e3929a5f5a2c9`, including the full Lean build and executable model inventory. The model now proves both that an ungranted/refused extension cannot satisfy the service-linked extension predicate and that after more than five ordinary court days from completed service, non-furnishing with no cancellation satisfies the failure predicate where no extension was granted. The four-outcome Form 19/Form 22 source matrix remains accepted under `51871276907`.
