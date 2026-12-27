# Regulation 26 Form 34 field-level source reconciliation — 26 December 2026

## Authority

Government Gazette 48428, 14 April 2023, Domestic Violence Regulations, 2022:
- Regulation 26(1)–(4), Gazette pp. 281–282.
- Form 34, Gazette pp. 349–351.

Official instrument: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf

## Field reconciliation

| Form 34 source field / requirement | Lean representation |
|---|---|
| Court district, court location and application reference | Separate mandatory heading fields in `Regulation26Form34Content`, independently of the internal court/case identities. |
| Applicant heading name and ID number/date of birth | Separate required heading fields; applicant identity is joined to the complainant identity because Part A is expressly completed by the complainant. |
| Respondent heading name and ID number/date of birth | Separate required heading fields; respondent-heading identity is joined to the respondent particulars in Part A. |
| Complainant surname, full names, ID number/date of birth, home/temporary address, home/contact telephone, work address, work telephone and occupation | Separate required propositions in `Regulation26Form34Content`. |
| Protection-order date, issuing court and respondent | Separate required propositions; protection-order identity is joined to the originating protection-order identity. |
| Respondent surname, full names, ID number/date of birth, home address, home telephone, work address and work telephone | Separate required propositions; respondent identity is joined between Form 34 and the protection-order record. |
| Request for second/further warrant for complainant's protection | `warrantRequiredForComplainantProtectionRecorded`. |
| Existing warrant executed and cancelled, or lost/destroyed | Typed `Regulation26ExistingWarrantDisposition`; Form 34 content must agree with the top-level Regulation 26 disposition. |
| Circumstances of loss/destruction | Required only for `.lost` or `.destroyed`; not imposed for `.executedAndCancelled`. |
| Deponent identity, signature and date | The deponent is now a distinct identity field and must equal the complainant identity; signature and date remain separate required propositions. This enforces Form 34 Part A's “to be completed by complainant” instruction. |
| Commissioner questions and recorded answers: understanding; objection to oath; oath binding on conscience | Separate question/answer propositions for all three Form 34 Part B checks. |
| Commissioner's acknowledgement; deponent signature/thumb print/mark in commissioner's presence; sworn/affirmed place and date | Separate required propositions. |
| Commissioner full names, designation, appointment area and business address | Separate required propositions. |

## Model boundaries

The content model verifies that the prescribed information and certification fields are represented as completed. It does not establish that the answers are true, that the commissioner is legally qualified, that the oath/affirmation was validly administered, or that the affidavit satisfies every legal rule outside the stated Regulations and Form 34. Those remain evidential/legal-review matters.

The typed content is joined to the Regulation 26 case, complainant, protection-order and respondent identities. The existing-warrant identity remains linked to the affidavit; the further-warrant identity remains linked to the repository, relevant-information capture, police bundle and complainant notification. Same-day capture, police submission and electronic complainant notification remain separately modelled under Regulation 26(4).

## Verification

Positive regressions cover the executed-and-cancelled branch and the lost branch with circumstances recorded. Negative regressions reject missing complainant work-address information, missing conscience-answer evidence, a lost/destroyed branch without circumstances, and a respondent identity substituted in Form 34. Exact-head CI is pending.


### Identity provenance extension

Form 34's court identity is joined to the court identity in both the affidavit and the protection-order record. The respondent identity is joined between Form 34, the affidavit source record and the protection-order record. The corresponding source-evidence predicate requires positive identity keys and equality across these records. Regressions reject a substituted court or respondent identity in the protection-order source evidence. Exact-head CI pending.


### Verification integration corrections

The executable inventory identified two old direct `Regulation26FurtherWarrant`/`Regulation27BreachAffidavit` examples that needed the new typed content fields. Those literals now include the positive Form 34/Form 35 content fixtures. The Regulation 26 lost/destroyed examples now change both the outer disposition and Form 34's disposition/circumstances together, preserving the conditional Form 34 semantics. The relevant proof scripts now unfold the content predicate. Corrected exact-head CI pending.


### Conditional-field precision

The Form 34 loss/destruction narrative is an implication, not an exclusive branch. It is required for a lost or destroyed existing warrant; the executed-and-cancelled branch is not required to omit any additional circumstances. A positive regression covers additional circumstances on the executed branch, while a negative regression still rejects omission on the destroyed branch.


### Exact-head CI acceptance — 26 December 2026

The Form 34 field-level model, court/respondent identity joins and conditional loss/destruction rule passed the pinned Lean build and executable model inventory in [run 51998406451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51998406451), code head `f8c45f10ae81a3c8a7843fc4ec0b34dea13df5f0`).

### Form 34 deponent-to-complainant identity — 27 December 2026

Form 34 Part A is expressly designated “To be completed by complainant”. The model now carries a positive `deponentIdentity` and requires it to equal the complainant identity in the affidavit. A negative regression rejects a different deponent even where all complainant particulars and the signature/date fields are otherwise complete. This is an identity-consistency check, not proof of the real-world signatory's identity or the truth of the affidavit.


### Regulation 26 operational-artifact provenance — 27 December 2026 (superseded constraint)

Extended `Regulation26FurtherWarrantSourceEvidence` beyond distinct operation-record identities. The repository warrant capture, relevant-information capture, police-station submission and electronic complainant notification now each carry a separate positive artifact identity and the corresponding identity recorded by that operation. The initial revision also required all four binary artifact identities to be mutually distinct. **That additional constraint was removed as over-restrictive:** a warrant artifact may legitimately be reused across destination operations. The enduring requirements are distinct operation-record identities and exact per-record artifact matching; see the later “Artifact identity precision correction” and accepted CI entry below. Existing distinct record identities, same-day equality, warrant/order/case/party/station continuity and source-origin assertions remain in force.

Positive fixture updated. Negative regressions reject a mismatched repository-capture artifact, reuse of the warrant-capture artifact for relevant information, and a zero-valued complainant-notification artifact. This closes a model-level evidence gap: a distinct operation record could previously exist without identifying the concrete artifact it captured or transmitted. It does not prove that external repository, police or notification systems actually performed the operation. Code commit `898e833d4b4094b8233354b2afc6d10d8974a41f`; verification commit `ad0f17556ce6deb499a81c756486130c41f9bbb3`. Exact-head CI pending.


### Exact-head acceptance — Regulation 26 operation-artifact provenance

The four distinct Regulation 26 operational artifacts (repository warrant capture, relevant-information capture, police submission and complainant notification), their operation-record matches and pairwise distinctness passed the pinned Lean build, proof-hole scan and executable model inventory at code head `ad0f17556ce6deb499a81c756486130c41f9bbb3`, Actions run [52052643839](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52052643839). The preceding semantics-only commit failed model inventory because the positive fixture had not yet been extended; the fixture commit passed. The later audit/ledger/progress commits are documentation-only.


### Regulation 26 relevant-information capture source origin — 27 December 2026

The Regulation 26 source packet now records source-origin evidence separately for the repository capture of the further warrant and for the capture of the relevant information associated with that warrant. These are distinct operations with distinct operation records and artifact identities; a single repository-capture origin assertion cannot stand in for both. Added a negative regression that removes only the relevant-information capture's source-origin assertion. The identity, artifact/record matching, same-day sequence, and warrant/case/party/station joins remain unchanged. This records provenance of the evidence source; it does not prove that the repository operation occurred. Exact-head CI pending.


### Artifact identity precision correction — 27 December 2026

The earlier note described the four Regulation 26 destination artifacts as mutually distinct. That was unnecessarily restrictive: the same digital warrant artifact may legitimately be reused across more than one destination operation. The model retains distinct positive operation-record identities and requires each operation record to identify the artifact it handled, but it no longer requires the underlying binary artifact identities to be pairwise different. A positive regression explicitly permits the same warrant artifact to be referenced by repository and relevant-information capture records. The distinct notification artifact remains linked to its own notification record. This correction preserves documentary provenance without inventing a separate-file requirement.


### Exact-head acceptance — Regulation 26 artifact/source-origin precision

The corrected Regulation 26 model—distinct operation records, per-record positive artifact matching, separate source-origin evidence for relevant-information capture, and permission to reuse a digital warrant artifact across destination operations—passed the pinned Lean build, proof-hole scan and executable model inventory at code head `ce9c511a677c613d73bd666f99cfe72d460ea34d`, Actions run [52053878021](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52053878021). The separate relevant-information source-origin addition passed at `0253163914a659a41405ea9e9dc6e0e29126766a`, run 52053596277. Earlier intermediate failures remain in Actions history; the final fixtures and corrected predicate pass.


### Regulation 26 affidavit submission-mode enforcement — 27 December 2026

A review against Regulation 26(3) found that `affidavitSubmissionMode` was declared but never consumed by `Regulation26Compliant`; the model could therefore label an affidavit as hand-delivered while providing no hand-submission evidence, or claim both routes simultaneously. Added explicit `affidavitSubmittedByHand` and `affidavitSubmittedElectronically` evidence. The selected mode now requires its corresponding submission fact and rejects the opposite route. The positive electronic fixture now proves the electronic path; the base positive fixture proves hand delivery. Negative regressions reject electronic-only evidence under the hand mode and dual-route evidence under the single selected mode. This models the two permitted methods without preferring one. Statutory basis: Regulation 26(3), Gazette 48428, 14 April 2023, printed p. 281. Exact-head CI pending.


### Regulation 26 affidavit submission route and clerk-record agreement — 27 December 2026

Regulation 26(3)'s affidavit submission mode is now operational rather than descriptive. The model requires evidence that the affidavit was submitted by the selected route (hand delivery or electronic submission), rejects evidence for the mutually exclusive route, and binds the route recorded in the clerk-side source evidence to the mode selected in the further-warrant event. Positive fixtures cover both hand and electronic submission; negative fixtures reject hand-mode/electronic-only evidence, a contradictory clerk record, and dual-route evidence under one selected mode. This is a consistency model for the permitted alternatives; it does not independently attest to a clerk's external actions. The electronic-source positive fixture was moved after its mode declaration after CI exposed a Lean declaration-order error. That error is retained in Actions history; corrected exact-head CI is running at commit `57d448d04d6a839c1b5d1fbec174da62b0eca533`, run 52060702615.


### Regulation 26 Form 34 court-heading fields — 27 December 2026

The official Form 34 heading separately provides fields for the magistrate's court district, the place at which the court is held, and the application number. The existing Form 34 model had positive court and case identities, but those identities alone did not establish that all three prescribed heading fields were recorded. Added `identifiesCourtDistrict`, `identifiesCourtSittingPlace` and `recordsApplicationNumber` to `Regulation26Form34Content` and made all three mandatory. The positive fixture now records each field; three independent negative regressions reject omission of each field, including omission of the application number despite the model's internal case identity being present. Source: Government Gazette 48428, Form 34, printed pp. 349–350 / PDF pages 84–85, lines 3841–3849. Exact-head CI pending.


### Exact-head verification — Regulations 25 and 26 form-field refinements — 27 December 2026

- **Regulation 25 / Form 33:** typed content now includes the enumerated protection-order breach trigger, and the ordinary warrant-join predicate directly binds Form 33 applicant/respondent identities to the complainant/respondent identities already linked through the protection order and station choice. The positive join and negative identity-substitution/wording regressions passed at code head `15aaeb3578d456f0c7f71c7829adf79e1cddc81f`, Actions run [52077434481](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52077434481). The earlier run `52077019999` built Lean but failed inventory because the Form 33 completeness predicate was not unfolded in the join proofs; this was corrected and the subsequent run passed.
- **Regulation 26 / Form 34:** the typed form now requires the court district, court sitting place and application number as distinct prescribed heading fields, independently of internal case/court identities. Three omission regressions passed at code head `b8f24ccb7df352db28dabebf37152d3f7239baee`, Actions run [52077883392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52077883392). The earlier semantics-only run `52077731229` failed inventory because the existing positive fixture had not yet been updated; the immediately following fixture commit passed.

Both successful code runs passed the pinned Lean build, proof-hole checks and executable model inventory. Intermediate failures remain in the Actions history and are not represented as accepted states. The later documentation commits are being verified separately.


### Form 34 applicant/respondent heading particulars — 27 December 2026

A fresh comparison against the Department of Justice's current official Form 34 (J591) identified a gap not covered by the existing Part A particulars: the form has a separate case-heading block with APPLICANT name and ID number/date of birth, and RESPONDENT name and ID number/date of birth. Those heading fields must not be inferred merely from the later Part A complainant/respondent tables. Added explicit applicant and respondent-heading identities plus four independent required-field propositions to `Regulation26Form34Content`. The applicant identity must equal the complainant identity (Part A is expressly “to be completed by complainant”); the respondent-heading identity must equal the Part A respondent identity. Added negative regressions for applicant identity substitution, omitted applicant name, omitted applicant ID/date of birth, substituted respondent heading identity, and omitted respondent heading ID/date of birth. Official source: Department of Justice, Form 34 (J591), page 1, lines 16–26 and 27–48; page 2, lines 61–76. This is a form-field and identity-consistency requirement; it does not establish the truth of the supplied particulars. Exact-head CI pending.


### Form 34 heading regression completion — 27 December 2026

Completed the heading-field regression matrix with an additional independent negative case for omission of the respondent's name from the case-heading block. The complete set now rejects applicant identity mismatch, omitted applicant name, omitted applicant ID/date-of-birth, respondent-heading identity mismatch, omitted respondent heading name, and omitted respondent heading ID/date-of-birth. These are separate from the Part A complainant/respondent particulars. The source comparison uses the Department of Justice's official Form 34 (J591) PDF, page 1, lines 16–26, and page 2, lines 55–60. Exact-head CI pending.


### Form 34 commissioner signature — 27 December 2026

A second pass over the official Form 34 (J591), page 2, identified the signature line immediately above the Justice of the Peace/Commissioner of Oaths designation. The model already required the commissioner's acknowledgement, full names, designation, appointment area and work address, but did not separately require the commissioner's signature. Added `commissionerSignatureRecorded` to `Regulation26Form34Content` and made it mandatory; both positive Form 34 fixtures now include it, and a negative regression rejects an otherwise complete certification with the commissioner's signature omitted. Official source: Department of Justice, Form 34 (J591), page 2, lines 83–93. This checks presence of the prescribed signature field, not the authenticity or legal qualification of the signatory. Exact-head CI pending.


### Regulation 26(4)(d) electronic-notification content — 27 December 2026

Regulation 26(4)(d) requires the clerk to notify the complainant electronically that **both** the certified copy of the second/further warrant and the protection-order copy have been submitted to the police station chosen by the complainant. The prior model required an electronic notification, a same-day timestamp, a notification artifact and identity joins to the chosen station, but did not require the notification's content to identify both submitted documents and that station. Added three mandatory content propositions to `Regulation26FurtherWarrant`: `notificationStatesCertifiedFurtherWarrantSubmitted`, `notificationStatesProtectionOrderCopySubmitted` and `notificationIdentifiesChosenPoliceStation`. Positive fixtures updated; three independent negative regressions reject omission of each element. This is a content-completeness requirement joined to the existing notification artifact/record and recipient/station identity chain; it does not establish that an external notification service actually delivered the message. Source: Regulation 26(4)(d), Government Gazette 48428, printed p. 281; official Department of Justice Form 34 does not itself define the notification message, so this requirement is grounded in the operative subregulation rather than inferred from the form. Exact-head CI pending.


### Form 34 commissioner signature — exact-head verification — 27 December 2026

The commissioner-signature requirement is now part of the typed Form 34 completeness predicate, and the positive fixture and omission regression pass the pinned Lean build, proof-hole scan and executable model inventory at code head `894db1985bbad988c81ca6a23c350948cb3f971b`, Actions run 52109421040. An intermediate semantics-only run failed because the positive fixture had not yet been extended; the immediately following fixture commit passed. A subsequent documentation commit is being verified separately.
