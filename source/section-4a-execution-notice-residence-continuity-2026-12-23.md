# Section 4A(10) — execution continuity to the issued notice and joint residence

**Date:** 23 December 2026  
**Source:** DVA s 4A(7)(b)–(c) and s 4A(10), inserted by Domestic Violence Amendment Act 14 of 2021 s 8, Government Gazette 45824, printed pp. 24–26; commencement 14 April 2023 under Proclamation R.117 of 2023, Government Gazette 48419. Exact enacted text: `source/section-4a-exact-gazette-collation.md`.  
**Lean:** `Application.lean` — `Section4ANoticeIssuanceFacts.noticeIdentity`, `Section4AExecutionFacts.noticeIdentity`, `Section4AExecutionFacts.residenceIdentity`, `Section4AExecutionResidenceDefinitionLink`, `Section4AExecutionResidenceDefinitionLinkedCompliant`, `section4a_execution_requires_same_notice_and_defined_residence`; `Verification.lean` — positive and mismatch regressions.  
**Status:** exact-head CI passed in [run 51414443607](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51414443607), code head `d9d3f6b4a82aeb259bedf46ac45d31e067cd4312`.

## 1. Gap addressed

The existing s 4A(10) model required the member executing a directed visit/entry to be the same qualified SAPS member assigned in the monitoring terms. The s 4A(1), (5)–(6) residence-definition link separately established a qualifying joint residence and tied it to the complainant/respondent identities and sworn-information assessment.

Those two links were not yet joined at execution. The model could therefore establish the correct member and separately establish the correct residence, without proving that the execution event concerned that same notice and that same joint residence.

## 2. New execution join

The notice-issuance record and execution record now carry optional correlation IDs:
- `noticeIdentity` identifies the issued notice;
- `residenceIdentity` identifies the joint residence visited or entered.

`Section4AExecutionResidenceDefinitionLink` composes the existing qualified-member continuity predicate with the notice's `Section4ANoticeResidenceDefinitionLink`. Whenever the notice directs a visit or entry, compliance now requires:
1. the notice's court-assessed joint residence is a qualifying `IsDvaResidence`;
2. the relation record binds that residence to the same complainant and respondent;
3. the execution notice ID matches the issued notice ID; and
4. the execution residence ID matches the residence established in that notice.

The requirement is conditional on a directed visit/entry. It does not invent an execution event where the notice contains no such direction. Existing prescribed-manner, actual-entry, prevention and same-qualified-member conditions remain in force.

## 3. Regressions

- Positive: the executing member is qualified and continuous; the execution notice ID matches; the executed residence ID matches the same qualifying joint residence and parties.
- Negative: execution under a different notice ID is rejected.
- Negative: execution at a different residence ID is rejected.
- Existing tests continue to reject a different or missing executing-member identity and preserve the no-visit/no-entry boundary.

## 4. Limits

The IDs are formal correlation tokens, not proof of real-world identity or occupancy. The source's prescribed execution manner and the relevant National Instructions remain external legal/instrument dependencies. This closes only the s 4A execution-to-notice/residence join; it does not close all s 4A source/instrument questions or the Act-wide A5 definition-use reconciliation.


## Section 4A(8)-(9) notice-service identity and artifact continuity — 27 December 2026

The earlier Section 4A lifecycle model checked that an issued notice was served on the respondent and station commander in the prescribed manner, that the confidential annexure was not disclosed to the respondent, and that the clerk notified the complainant and forwarded a certified copy. It did not yet join those outcomes to the same identified notice and the three separate delivery artifacts.

Added `Section4ANoticeServiceIdentityEvidence` and `Section4ANoticeServiceIdentityEvidenceLinked` in `Application.lean`. The link requires the notice identity and its document/artifact identity; separate respondent and station-commander service-event/artifact identities; recipient identity continuity for each service record; a separately identified complainant forwarding event and certified-copy artifact; clerk identity continuity; and a positive annexure identity/artifact with an explicit non-disclosure condition. The notice's complainant/respondent identities must match the service packet, and the respondent/station-commander served-document identities and complainant-forwarded certified-copy document must all identify the same notice document. The existing issuance, service and clerk-administration compliance predicates remain independently required.

Positive and negative regressions cover a coherent packet, substituted notice identity, substituted station-commander recipient, substituted complainant copy recipient and disclosure of the confidential annexure. This increment adds identity/artifact continuity; it does not prove that service or forwarding occurred in the external world. Exact-head CI pending.


### Section 4A lifecycle composition and no-issue boundary — 27 December 2026

Added `Section4ANoticeLifecycleServiceIdentityLink` and `Section4ANoticeLifecycleServiceIdentityLinkedCompliant`. This composes the new identity/artifact packet with the complete notice lifecycle: an issued notice must have the linked respondent/station-commander service and complainant certified-copy packet; where no notice is issued, the identity packet must be absent. Projection theorems expose both branches. This avoids a detached identity record and prevents phantom service evidence on a no-issue outcome. Exact-head CI pending for code head `cfec3bdf9e510862351977bdd1668240f9aa48d1`.


### Section 4A service-packet acceptance and court composition — 27 December 2026

The Section 4A(8)-(9) service identity/artifact packet and its lifecycle wrapper passed pinned Lean build, proof-hole scan and executable model inventory at code head `cfec3bdf9e510862351977bdd1668240f9aa48d1` in [CI run 52024669768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52024669768). The model now requires an issued notice's identity packet to be present and rejects a phantom packet when no notice issues. A further composition, `Section4ACourtDefinitionServiceIdentityLinkedCompliant`, now combines that lifecycle packet with the qualified-court/application link; exact-head CI for this final composition is pending at code head `546d6de158fca073c048a9b349815c073ef21e7b` (run 52024972353).


### Section 4A(11) expiry-report identity and delegation evidence — 27 December 2026

The expiry-report limb previously required the report to be filed after expiry, contain prescribed information and be filed with the clerk in the prescribed manner, but did not identify the report, the notice it concerned, the expiry event, the submitting actor or the receiving clerk. Added `Section4AExpiryReportIdentityEvidence` and `Section4AExpiryReportIdentityEvidenceLinked`. The record now binds the report to the same issued notice, a positive expiry-event identity, distinct report/document/artifact identities, the submitting actor, station commander and clerk identities, and the clerk's filing record. The closed submitter role is enforced: a station commander must match the station-commander identity and cannot carry phantom delegation evidence; a delegate must be distinct and carry positive delegation and delegation-artifact identities attributed to that station commander.

The lifecycle identity wrapper now requires an expiry-report identity packet if and only if the notice period has expired; no packet is accepted before expiry. Positive fixtures cover station-commander and delegate filing. Negative regressions reject a substituted notice, substituted clerk, and missing delegation artifact. The first proof attempt used an outdated conjunction projection after extending the lifecycle predicate; CI exposed it, and the projection theorem was corrected. Failed intermediate run 52025300944 remains in Actions history. Corrected source code head `a5e47112407c368ea684d332616b1c599b446360` passed pinned Lean build; executable inventory is running in run 52025357184. Verification head `af52abccfcef8d8170916a3a065e70263aaa5ca2` has passed the pinned Lean build and is awaiting executable model inventory in run 52025412583.


### Section 4A(11) — expiry event joined to the underlying expiry record — 27 December 2026

The expiry-report evidence previously linked the notice identity to the expiry record and repeated an expiry-event identity inside the report, but did not independently require that event identity to occur in the underlying expiry record. Added `expiryEventIdentityInExpiryRecord` and require it to equal the positive expiry-event identity, alongside the existing report-side match. The positive fixture now carries one event identity through the expiry record and report; a negative regression rejects a report that substitutes a different event in the expiry record. This closes a documentary cross-record join, not the factual question whether the notice period actually expired; that remains represented by the separate lifecycle predicate and external evidence. Exact-head CI pending.


### Section 4A(11) — expiry-report filing event provenance — 27 December 2026

Extended the report identity packet with a distinct filing-event identity, independently matched to the clerk's filing record. This is separate from the expiry event (the event which causes the reporting duty) and from the report's document and artifact identities. The positive fixture carries the same filing-event identity through both records; a negative regression rejects a filing record that substitutes another event. The model therefore distinguishes the underlying expiry, the act of filing, and the report artifact, rather than collapsing them into a single boolean or identifier. Exact-head CI pending.


### Section 4A(11) — statutory qualification for the delegate submitter — 27 December 2026

A further actor-qualification gap was found in the newly typed expiry-report identity packet. It identified a distinct delegate, a delegation record and a delegation artifact, but those identifiers alone did not encode the statutory qualifications that the delegate must be a member of SAPS under the station commander's command and be authorised in writing by that station commander. The evidence model now separately requires (i) SAPS-member status, (ii) the under-command relationship, and (iii) recorded written delegation. The station-commander branch expressly rejects phantom delegate/delegation assertions. Positive fixtures cover the station commander and a properly qualified delegate; negative regressions reject a non-SAPS submitter, a delegate outside the station command, and absent written authority. These are modelled evidence propositions; the model does not authenticate a real-world appointment or delegation document. Exact-head CI pending.


**Typed-definition refinement:** delegate membership is not left as an untyped Boolean. The delegate branch now carries an optional `SAPSMemberQualification` and requires `IsDvaSAPSMember`; the station-commander branch must carry no delegate qualification. Regressions reject both an absent qualification and a supplied qualification that fails the Act's section 1 SAPS-member definition. This consumes the repository's canonical statutory definition rather than duplicating it locally.


**Delegation-record continuity refinement:** the delegate's positive delegation and delegation-artifact identities must now each match their corresponding identity inside the delegation record. The station-commander branch carries neither identity. Regressions reject a substituted delegation record identity and a substituted written-authority artifact identity. This closes the model-level detached-token gap; authenticity and legal sufficiency of the actual written authorisation remain matters for source evidence and external validation.


**Proof correction / CI audit:** the first typed-qualification regressions left `IsDvaSAPSMember` opaque to `simp`, so two concrete proofs remained unsolved. The formalisation build caught this before acceptance. The regressions now explicitly unfold the canonical definition; the failed intermediate run 52029955584 remains in Actions history. Corrected exact-head verification is pending in run 52030550387, which has passed the pinned Lean build and is currently executing the model inventory; no green status is claimed for this correction until the executable inventory completes.
