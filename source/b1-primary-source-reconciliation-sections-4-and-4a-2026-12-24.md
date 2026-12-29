# B1 primary-source reconciliation — sections 4 and 4A

**Review date:** 24 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**Coverage:** DVA ss 4 and 4A  
**Status:** focused source-unit tranche reconciled; repository implementation dependency remains explicit.

## 1. Controlling instrument and commencement

Act 14 of 2021, section 7 substitutes section 4 of the principal Act; section 8 inserts section 4A after section 4. Act 14/2021 s 28(1) makes their commencement proclamation-dependent; the actual date is not established by permitted text. The enacted amendment is in GG 45824, printed pp. 22–28.

Primary source: [Act 14 of 2021, official Gazette PDF](https://www.justice.gov.za/legislation/acts/2021-014.pdf), especially s 7 at printed pp. 22–24 and s 8 at pp. 24–28.

## 2. Section 4 hierarchy and legal-effect disposition

The B1 register records the parent-child structure for all 21 labelled units in s 4.

- **s 4(1):** paragraphs (a) and (b) are siblings. Paragraph (b) contains subparagraphs (i) and (ii); subparagraph (i) contains (aa) and (bb). The two (aa)/(bb) units are the clerk and electronic filing routes; the urgent out-of-hours/day route is the sibling subparagraph (ii), not a child of (i).
- **s 4(2):** paragraphs (a) and (b) separately require information about available relief and the right to lodge a criminal complaint, where applicable. The trigger is an unrepresented complainant or a person referred to in subsection (3).
- **s 4(3):** paragraph (a) identifies who may bring an application on behalf of the complainant: a functionary or another person with a material interest in the complainant's wellbeing. Paragraph (b) establishes written consent as the default and lists two court-assessed exceptions in (i) and (ii). The child exception requires the court to consider the application to be in that child's best interests; the other exception turns on the court's opinion that the person cannot provide the required consent.
- **s 4(4):** separate subsection; any child, or a person on behalf of a child, may apply without consent or assistance of a parent, guardian or any other person. It is not nested under s 4(3)(b).
- **s 4(5):** out-of-hours consideration is discretionary and requires the court's reasonable belief that the complainant is suffering or may suffer harm if the application is not dealt with immediately.
- **s 4(6):** supporting affidavits may accompany the application; this is permissive.
- **s 4(7):** paragraphs (a) and (b) are siblings. Paragraph (a) requires the clerk to capture applications, supporting affidavits and prescribed information in the repository. Paragraph (b) requires immediate submission to the court of the application lodged under s 4(1)(b)(i) and supporting affidavits.

The repository capture duties in s 4(7)(a) are part of the enacted section 4 text. Their effective commencement date is not established by permitted text because Act 14/2021 s 28(1) requires a proclamation. Their technical implementation must be read alongside s 6A, whose commencement and operational status this project does not assert.

## 3. Section 4A hierarchy and legal-effect disposition

The B1 register records the parent-child structure for all 28 labelled units in s 4A.

- **s 4A(1):** paragraphs (a) and (b) are alternative temporal routes for a complainant sharing a joint residence with the respondent to apply for a safety-monitoring notice.
- **s 4A(2):** paragraphs (a) and (b) are alternative filing routes: clerk of the court or electronic lodgement.
- **s 4A(3)–(5):** separate subsections for supporting affidavits, clerk submission and prompt judicial consideration/evidence.
- **s 4A(6):** paragraphs (a) and (b) are cumulative grounds: reasonable grounds for believing the parties share a joint residence, and reasonable grounds to suspect that the respondent poses a threat to personal safety. The court may issue a notice when satisfied of both.
- **s 4A(7):** court discretion to direct the station commander to arrange any or all of the listed actions. Paragraphs (a), (b) and (c) are siblings. Paragraph (c) contains (i) entry and private communication, and (ii) reasonably required force to overcome resistance.
- **s 4A(8):** notice service on the station commander and respondent; the Annexure referred to in subsection (7)(a) is not disclosed to the respondent.
- **s 4A(9):** paragraph (a) contains three separate clerk duties: outcome notification, notification following service/return, and forwarding a certified copy. Paragraph (b) separately requires repository capture of the application, notice, service returns and station commander information.
- **s 4A(10)–(12):** separate subsections for execution in the prescribed manner, expiry reporting by the station commander or delegate, and national instructions by the National Commissioner in consultation with the Director-General.

The repository capture duty in s 4A(9)(b) is preserved as enacted text. Its implementation dependency on s 6A is not collapsed into an assumption that the repository has been legally commenced or made operational.

## 4. Formalisation implications

This tranche identifies several semantic boundaries that must remain explicit in the model:

1. The s 4(3)(b)(i) best-interests exception is not interchangeable with the s 4(3)(b)(ii) inability-to-consent exception.
2. Section 4(4) is an independent child-application route and must not inherit the s 4(3) representative-applicant material-interest/consent requirements.
3. Section 4(7)(a) repository capture and s 4(7)(b) court submission are different clerk actions and have different destinations.
4. Section 4A(6)(a) and (b) are cumulative judicial grounds, whereas s 4A(7)(a)–(c) describe discretionary operational directions.
5. Section 4A(7)(c) entry/force powers are conditional; force is bounded by what is reasonably required to overcome resistance.
6. Section 4A(8)'s Annexure non-disclosure rule is distinct from service of the notice itself.
7. Section 4A(9)(a)(ii) notification follows service or receipt of a return; it is not the same event as the initial outcome notification in (i).
8. Section 4A(9)(b) repository capture remains distinct from service and notification.

These are source-derived semantic boundaries for later B2 and Lean review, not a declaration that all corresponding model paths have been independently accepted.

## 5. Reconciliation result

- Section 4 B1 labelled units checked: **21**.
- Section 4A B1 labelled units checked: **28**.
- Section-component headings checked: **2**.
- Total rows updated: **51**.
- Nested hierarchies (aa)/(bb), Roman subparagraphs and multi-stage s 4A duties reconciled to the enacted amendment.
- The two repository capture duties are recorded without assuming s 6A commencement or operational readiness.

B1 register update commit: `9570b3b65f7a8795e2c5369a63e08c37d7619160`.

## 6. Next work

Continue in provision order with sections 5 and 5A. Preserve the multi-stage s 5 application consideration, interim-order issuance, service and return-date architecture; distinguish the separate witness-attendance process in s 5A. The s 5 source history includes Act 55/2003 and Act 14/2021 and requires the version register to control each operative interval.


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
