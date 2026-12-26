# R.3289 regulations 1–37 — substantive formalisation audit

**Source:** Government Notice R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Official Gazette PDF:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Printed pages:** regs 1–8 appear on Gazette pp. 268–272 (PDF pages 3–7).

## Implemented regulatory rules

| Regulation | Formalised content | Lean model |
|---|---|---|
| 1 | Act-term incorporation; electronic service media; ICMS; material interest; official languages; older-person thresholds; online portal; social media; Act identity; original-document status; conditional audio-visual oath procedure. | Regulation1ElectronicServiceMedium / Regulation1OfficialLanguage / Regulation1OlderPersonAgeThreshold / Regulation1DocumentOrigin / Regulation1ElectronicOathProcedure and associated predicates. |
| 2 | Section 2(b) notice must correspond substantially with Form 1. | Regulation2Notice / Regulation2Compliant |
| 3 | If reasonably possible, explain the statutory assistance, protection-order and monitoring options, criminal-complaint right and notice purpose; hand/read/direct to website; inquire about understanding and further information; provide requested explanation; identify clerk and online routes. | Regulation3Explanation / Regulation3Compliant |
| 4 | Functionary report corresponds substantially with Form 2, is prepared and signed, and is submitted by hand or electronically to a social worker or SAPS member. | Regulation4FunctionaryReport / Regulation4Compliant |
| 5 | Adult report is made as soon as possible as a signed affidavit substantially corresponding with Form 3, submitted by hand or electronically to a social worker or SAPS member. | Regulation5AdultReport / Regulation5Compliant |
| 6 | Form 4 shelter/public-health-establishment list and Form 5 notice; publication, delivery, access directions and conditional official-language availability. | Regulation6ListAndNotice / Regulation6Compliant |
| 7 | Form 6 application channels, mandatory affidavit contents, representative affidavit particulars, written-consent/Form 7 condition subject to s 4(3)(b) exceptions, and optional supporting affidavits. | Regulation7Application / Regulation7Compliant |
| 8 | Pre-application information notice (Form 8) to unrepresented applicants; language, reading assistance, understanding/further-information checks, requested explanation, written confirmation, ICMS capture and court-file retention; multilingual portal copy and portal confirmation; extension to s 4(3) applicants. | Regulation8ClerkInformation / Regulation8Compliant |

## Regulation 32(15) and Form 41 — applicant-stated likelihood

The Gazette's regulation 32(15) requires a person seeking alternative service to provide reasons why the proposed method will result in successful service. Form 41 makes the attribution explicit: the declarant states, "I believe" the proposed method will result in successful service and supplies reasons. This is the requesting person's belief, not a judicial finding; the court's authorisation is a separate subsequent event under regulation 32(16), recorded on Form 42.

The Lean model now uses `LikelihoodAssessment.ServiceRequesterDetermined` for the Form 41 assertion, preserving the person requesting service as decision-maker and the positive likelihood conclusion as a separate proposition. Regressions reject a court-attributed conclusion and an applicant assessment that does not conclude likely success. The model does not require the evidence-basis audit fields as additional statutory elements.

## Regulations 4–5 — actor-attributed reporting triggers

The Gazette's regulation 4(1) (printed p. 270) assigns the reasonable-grounds belief/suspicion to the functionary who must prepare Form 2; regulation 5(1) (same page) assigns the knowledge/belief/suspicion trigger to the adult reporter who must submit the Form 3 affidavit. Regulation 4(2) requires the signed Form 2 report to be submitted by hand or electronically to a social worker or SAPS member; regulation 5(2) applies the same submission channels to the adult's signed affidavit.

The Lean rules now use the shared `ReasonableGroundsAssessment` with role-specific gates: `FunctionaryDetermined` for regulation 4 and `AdultReporterDetermined` for regulation 5. Regulation 5 preserves knowledge as a separate alternative without a reasonable-grounds assessment. Regressions reject the wrong actor and missing belief/suspicion determination, and retain the independent knowledge route. Evidence provenance is not made an additional statutory trigger.

## Formalisation boundaries and interpretation flags

- “Corresponds substantially” is preserved as an evidential/validation input. The model does not claim that a form's title or existence proves substantial correspondence.
- Regulations 4 and 5 permit hand or electronic submission; the model expressly rejects the online-portal channel for these reports, because the Gazette names only hand or electronic submission.
- Regulation 6's chosen-language duty is conditional on reasonable possibility; the model does not turn that qualifier into an absolute obligation.
- Regulation 7's literal requirement that a representative affidavit state grounds for material interest is recorded. Its interaction with the Act's distinct functionary and materially-interested-person routes under s 4(3) requires qualified legal review; the model does not silently resolve any tension.
- Regulation 8's portal confirmation is conditional on portal use; it is not imposed on hand/electronic applicants. Its multilingual portal availability requirement is separately represented.
- `DomesticViolence/RegulationSemantics.lean` now contains typed models for regulations 9–37, including regulations 10 and 32. This is an implementation inventory, not closure of C1: source-unit reconciliation, paragraph-level legal-effect mapping, identity/case joins, exception coverage, amendment overlays and cross-regulation workflows remain outstanding. Regulation 9 repository capture, interim/final order process, ECSP, costs, appeals and financial assistance still require source-to-model audit and integration.


## Regulation 1 — definitions and interpretation (26 December 2026)

Regulation 1 is now explicitly represented rather than being omitted from the substantive audit. The model covers the defined electronic-service media, ICMS meaning, material-interest categories, the exact 11 official languages, sex-specific older-person age thresholds, the open-ended online-portal and social-media definitions, Act identity, original-document effect for all four source classes, and the conditional audio-visual oath route with signature-before-oath ordering. See `source/regulation-1-definitions-interpretation-2026-12-26.md` for the source-unit table, modelling boundaries and review questions. This closes the previously unrepresented Regulation 1 definition layer; it does not close the overall Regulations 1–37 reconciliation.

## Code and tests

DomesticViolence/RegulationSemantics.lean contains the typed rules and positive/negative regressions are in DomesticViolence/Verification.lean. The module is imported by the public aggregate DomesticViolence.lean. The exact-code CI result is recorded in the completion progress ledger once the aggregate build and model inventory pass.


## Regulation 3 — actor and recipient refinement (26 December 2026)

A source-to-model pass against R.3289, regulation 3(1)(a)–(h), identified that the existing explanation predicate represented the content and conditional steps but did not explicitly encode the SAPS-member actor or the alternative explanation recipient. The model now records the responsible actor identity and SAPS qualification, and distinguishes an explanation to the complainant from one to a person acting on the complainant's behalf. The representative route requires a distinct recipient identity; the subsequent notice handover, reading, website direction and inquiries remain directed to the complainant as the regulation specifies. All duties remain conditional on reasonable possibility. Positive and negative regressions cover both recipient routes, identity mismatch, non-SAPS actor, missing identity and omitted statutory content.

Source-unit record: `source/regulation-3-actor-recipient-reconciliation-2026-12-26.md`. This is a refinement of the existing Regulation 3 rule, not a claim that the full regulation set or Form 1 schema is complete.

## Regulation 4 — explicit Form 2 submission event (26 December 2026)

The source requires more than preparation, substantial correspondence and signature: Regulation 4(2) says the duly completed and signed Form 2 report **must be submitted** to a social worker or SAPS member by hand or electronically. The former predicate restricted the channel to hand/electronic but did not independently encode the submission event. Added `reportSubmitted` as a necessary condition after the Regulation 4 trigger, with a negative regression proving that a prepared and signed report not actually submitted is non-compliant. No deadline beyond the enacted text has been invented. See `source/regulation-4-form2-submission-reconciliation-2026-12-26.md`.

## Regulations 4–5 — protected-person scope of reporting triggers (26 December 2026)

Regulations 4(1) and 5(1) are limited to a child, person with a disability or older person. The earlier trigger models encoded the reporting actor and epistemic threshold but did not encode the protected-person class, permitting an overbroad trigger. Added `RegulationProtectedPersonClass` with exactly those three classes. Regulation 4 requires a class when the functionary's reasonable-grounds trigger applies; Regulation 5's trigger requires the adult reporter, a protected-person class and either knowledge or the adult reporter's own reasonable-grounds determination. The independent knowledge route and actor-attributed assessments remain distinct. Negative regressions reject an omitted class. See `source/regulations-4-5-protected-person-trigger-reconciliation-2026-12-26.md`.

## Regulation 6 — separate Form 5 handover requirement (26 December 2026)

The source requires the Form 5 notice to be **handed to the complainant** (Regulation 6(2)), in addition to corresponding substantially with Form 5. The previous `Regulation6Compliant` predicate encoded form correspondence but not the handover act. Added `noticeHandedToComplainant`, with a negative regression showing that form correspondence alone is insufficient. The Form 4 list's separate hand/electronic delivery to the complainant or representative remains unchanged. The chosen-language condition remains qualified by reasonable possibility.

The Gazette's Regulation 6(3) cross-reference to the notice “referred to in subregulation (3)” is retained as a source-text anomaly; the model encodes the accessibility duty without silently correcting the printed cross-reference. See `source/regulation-6-form5-handover-reconciliation-2026-12-26.md`.

## Regulation 7 — actual Form 6 submission event (26 December 2026)

Regulation 7(1) requires the completed Form 6 to be submitted to the clerk in person, electronically or through the online portal. The prior model recorded the channel but not the fact of submission. Added `applicationSubmittedToClerk` as an independent requirement; the versioned Form 6A path inherits it through `Regulation7Compliant`. Added a negative regression for a completed application that was never submitted. The representative-application and s 4(3)(b) consent branches are unchanged. See `source/regulation-7-form6-submission-reconciliation-2026-12-26.md`.

## Regulation 8 — designated clerk actor in pre-application information process (26 December 2026)

The Regulation 8 procedure already represented the Form 8 handover, reading assistance, inquiries, requested explanation, written confirmation, ICMS/court-file capture, multilingual portal availability and portal confirmation. The model did not separately encode that the duties are assigned to the clerk of the court. Added clerk identity and clerk-office qualification, required when the pre-application trigger applies, with a negative regression for a non-clerk actor. The s 4(3) extension and portal confirmation condition remain intact. See `source/regulation-8-clerk-identity-reconciliation-2026-12-26.md`.

## Regulations 9–10 — additional substantive model

Regulation 9(1)(a)–(s) is now represented by a closed 19-constructor document-kind type, with a completeness theorem proving every constructor appears in the inventory. The capture record also binds the repository operation to a positive clerk identity and an explicit clerk-of-court qualification, reflecting the actor assigned by Regulation 9(1). Each capture record requires scan/conversion to a repository-compatible format, upload under a case/unique reference, party names, identity numbers and dates of birth, legal-practitioner particulars, return date when applicable, and upload as soon as possible after submission/filing. This does not deem the integrated repository operational or s 6A commenced; those remain separate status/evidence gates.

Regulation 10 now models the Form 9/Form 10 route and the distinct actor/deadline chain: clerk notice within two hours, immediate service on station commander, immediate assignment, member service attempt within 24 hours, and conditional post-attempt branches. Successful service requires immediate complainant contact and a service return as soon as reasonably possible and within 12 hours; non-service requires contact for whereabouts assistance, a reasoned non-service return within 12 hours, and the same clerk notification/capture workflow. The member's Form 11 report includes contact details, injury/threat, property damage/threat, animal harm/threat and medical/shelter referrals. The 24-hour duty is modelled as an attempt, not as a guarantee of successful service.


## Regulations 11–13 — interim order, show-cause and complainant service

Regulation 11 requires the interim order to correspond substantially with Form 12; certified copies of the order, application and supporting affidavit are served on the respondent under regulation 32 as soon as possible, with the 24-hour maximum expressly modelled for in-person service. The clerk must immediately notify the complainant of issue through a permitted channel.

Regulation 12 requires Form 13 and service of the notice, application and supporting affidavits under regulation 32. Where no interim order was issued, the clerk must notify the complainant of that fact, the notice to show cause and the hearing date. Regulation 13 separately requires the certified interim-order copy and original warrant to be served on the complainant under regulation 32.

The model keeps regulation 32's service mechanics as a referenced condition; regulations 32 and related alternative-service procedures remain to be formalised. The 24-hour in-person rule is not incorrectly imposed as an unconditional electronic-service deadline.


## Regulation 14 — subpoenas and witness/document production

Regulation 14 distinguishes a witness subpoena (Form 14) from a subpoena to produce a book, document or object (Form 15). It requires the appearance date/time, physical court address and courtroom, non-compliance consequences, and audio-visual contact particulars where that option is suitable. Service may be by hand or electronically; a copy is given on hand service, and the person serving explains the purpose and consequences. A production subpoena additionally requires explanation of the right to object. Return of service and duplicate subpoena go to the clerk and are captured on ICMS/repository; service must be at least 10 days before hearing.

For production, the material is due before noon on the day before hearing, by hand, electronically if practical or portal if practical. Objections must be written before that deadline, notify the clerk in person/electronically with grounds, and be raised by attendance at the hearing. Audio-visual testimony has a conditional branch: the link is sent before hearing; if the witness fails to attend, proof of link and any response is submitted; if unable to connect, the witness reports the inability to the clerk for assistance.

The Lean model preserves witness and production routes, conditional hand-copy and audio-visual requirements, the 10-day minimum, pre-hearing production and objection deadlines, and the audio-visual failure/assistance branches.


## Regulations 15–22 — ECSP direction, evidence and tariff workflow

The model now formalises the provider-facing sequence:

- **Reg 15:** Form 16 direction, hand/electronic service and ICMS capture of the direction/return; if a tariff order is made after inquiry, Form 17 and service on the person liable to pay.
- **Reg 16:** provider Form 18 affidavit sent to clerk by hand/electronically; clerk uploads/captures and submits to court.
- **Reg 17:** provider extension/cancellation application on Form 19 affidavit, filed by hand/electronically; clerk captures and submits.
- **Reg 18:** Form 20 additional-evidence request, provider service and capture of request/return; Form 21 provider affidavit; clerk capture and submission to court.
- **Reg 19:** Form 22 outcome served on provider; clerk captures form and return on ICMS/repository.
- **Reg 20:** Form 23 removal order and immediate electronic service no later than one hour after order; conditional provider Form 24 challenge within 14 days after service; conditional Form 25/26 additional-evidence request/affidavit; and Form 27 variation/set-aside order only where the court is satisfied of good cause. The model now represents that satisfaction through `GoodCauseAssessment.CourtDetermined`, separately from evidence provenance.
- **Reg 21:** provider changes of particulars are notified to the Communications DG in writing; the provider list and amendments are made available on the department's internal website; and the Communications DG emails or hand-delivers the list to the Justice DG. The joined `Regulation21ProviderListJoin` consumes the Act's `Section5BProviderListFacts`/ `Section5BProviderListCompliant` predicate for compilation/maintenance, required provider particulars, notification without undue delay and all-courts availability. It links the provider/change notice, changed particulars, list/version, amendment and recipient identities. The two DG roles are distinct and are not forced to share an identity.
- **Reg 22:** a State tariff-refund order, if made, must correspond substantially with Form 28. The detailed join binds the matter, prior State payment order, actual payment, provider and amount; it distinguishes refund to complainant, person acting on the complainant's behalf, respondent and no-refund-to-State. Amounts use integer cents; positive and negative branch regressions are recorded in `source/regulations-21-22-ecsp-list-refund-2026-12-24.md`.

Conditionality is preserved: the model does not require a tariff order, provider challenge, additional-evidence request, good-cause variation, or State refund where that procedural event has not occurred. It does not infer the underlying section 5B merits or tariff quantum.


## Regulations 23–31 and 33–37 — final orders, warrants, breach, appeals and administration

- **Reg 23:** Form 29 where an interim order issued except the CPA s 60(12) route; Form 30 where no interim order issued or the order is under s 60(12). The model requires mutually exclusive form selection, DVA treatment of the CPA order and transfer of the criminal-court record to the protection-order clerk. The original final order is joined to respondent hand service; the certified copy and original warrant are joined to a separate complainant hand-service event. Regulation 32 actor, return, deadline and identity conditions are consumed. The original-order/certified-copy wording tension between regs 23(3)(a) and 32(2)(a)(i) is preserved for legal review. Successful-service joins and the respondent non-service/alternative-service path are verified. The alternative path requires the Form 40 return, immediate clerk notification, Form 41 request, requester-attributed positive likelihood assessment and Form 42 authorisation, with order/case/recipient/requester/form identities linked. The model does not assert subsequent successful substituted service.
- **Reg 24:** Form 31 is conditional on extension/discharge; Form 32 is conditional on extension of the interim order/return date. No event creates no form/service duty. The model has separate complainant/respondent Regulation 32 successful-service joins, with clerk actor and case/order/form/party/return identity continuity. If the clerk cannot serve one or both parties, the Form 40/Form 41/court-approach branch joins Regulation 32's requester-attributed likelihood and Form 42 authorisation, linking the intended party, requester and form identities. Regulation 24(5)'s Form 40/41 capture timing is preserved as a separate fact; its chronology relative to unsuccessful service remains open for legal review.
- **Reg 25:** court-authorised/issued Form 33 warrant; same-day ICMS capture and repository upload; certified warrant copy plus protection-order copy sent by hand/electronic means to the complainant's chosen police station. The join links warrant/order/case, complainant's station choice, police destination and all same-day dates. For hand delivery, the protection-order copy is also certified under Regulation 32(2)(b)(ii); electronic delivery does not receive an invented certification requirement.
- **Reg 26:** Form 34 affidavit, express protection ground and typed existing-warrant disposition (executed-and-cancelled/lost/destroyed); court-authorised further warrant; same-day integrated-repository capture of warrant and relevant information; certified further-warrant copy plus protection-order copy to complainant's chosen station by hand/electronic means; electronic complainant notification. The model links existing/further warrant, order, case, complainant, chosen station, submission and notification identities and preserves the distinction from Regulation 25 (no ICMS capture requirement is imported).
- **Reg 27:** Form 35 breach affidavit identifies the precise term and manner/extent of breach; order/warrant delivered to police, with no certification required where both are electronic.
- **Reg 28:** Form 36 written notice, ICMS capture, SAPS docket/prosecutor and protection-order-clerk copies, offence consequence for failure to appear/remain, and conditional warrant issue on court satisfaction from duplicate notice.
- **Reg 29:** Form 37 notice to area station commander and National Commissioner within 24 hours of final order; regulation 32 service and ICMS capture.
- **Regs 30–31:** Form 38 variation/set-aside application by hand/electronic filing; Form 39 notice forwarded by clerk to both parties by hand/electronic means.
- **Reg 33:** appeals/reviews register, notices/outcomes/orders, ICMS and repository capture.
- **Reg 34:** discretionary State service-cost assistance after proof where a party lacks means at the relevant time; witness assistance follows the Magistrates' Courts Act.
- **Reg 35:** 2017 legal-aid regulations apply insofar as relevant to complainant, respondent, person with disability, older person or child.
- **Reg 36:** repeal of R.1311/1999 and continuity of prior acts under corresponding new provisions.
- **Reg 37:** regulations commenced on Gazette publication, 14 April 2023.

Regulation 32 (service and filing of documents) is now represented by five coordinated typed models: service authority/method, service return, electronic proof, non-service and alternative service, and amended documents. It is no longer an unmodelled regulation. The five models still require complete source-unit/paragraph reconciliation, explicit cross-regulation joins with regulations 11–31, and tests that establish each statutory exception and filing condition from the current instrument version.


## Regulation 32 — common service and filing rules

Regulation 32 is now represented as a coordinated family of typed models:

1. **Service authority and method:** the special hand-service documents (interim order/show-cause with supporting documents, and final order where respondent was absent) are limited to clerk, sheriff or peace officer; otherwise the clerk serves unless the Act/Regulations specify another actor. This is distinct from the regulation 32(7) return-filer set (clerk, SAPS member or sheriff) and the regulation 32(13)(a) failed-hand-service actor set (SAPS member or sheriff). Hand service requires a certified copy; forwarded documents are sent electronically or as certified hand copies. A non-SAPS member of the 32(1) authorised service-actor set may request SAPS assistance where resistance is encountered or reasonably anticipated; the typed server category and SAPS-membership flag are constrained to agree. The party requiring service bears the service cost.
2. **Returns:** a return of service records date/time, destination address/email/social-media details and, for hand service, the recipient's full names and age and (if not the intended person) their relationship to the intended recipient. A non-service return states the reason and attempts made. Returns are filed as soon as possible and within 24 hours of service/attempt.
3. **Electronic transmission and proof:** electronic transmission is subject to s 13(1)(b), uses fax or another electronic medium, has the force of the original, and requires delivery proof, return of service and attachment/retention; the typed event now binds the delivery report and return to the same service-event identity and binds the attachment to that specific return. Electronic filing proof is retained. A document served electronically is treated as an original and need not be certified.
4. **Non-service and alternative service:** where hand service fails because the respondent cannot be located or has moved to another police-station or sheriff service area, the member or sheriff required to serve files the non-service return; upon receipt, the clerk requests new details, amends and signs the address/details, and forwards to the police station or sheriff serving the respondent's new area; the destination is a closed typed choice, not an arbitrary endpoint. If no permitted method can serve the person, the clerk immediately notifies the person requiring service after receipt of the non-service return so substituted service may be pursued. Form 41 supports either a specific proposed manner accompanied by reasons why it will succeed, or a request that the court determine the appropriate manner; if authorised, the court issues Form 42. The Form 40 non-service return is explicitly joined to the subsequent Form 41 request, and the complete Form 40→Form 41→Form 42 chain carries the same failed-service event, case/application and intended recipient through to the court order. Form 41 distinguishes a specific proposed manner with reasons from a request for the court to determine the appropriate manner; Form 42 records the court's grant/refusal, the authorised manner where granted, the magistrate's signature and the order date.
5. **Amended documents:** the clerk captures amended documents, updates ICMS and repository information, and captures amended documents in the regulation 9 list in the integrated repository.

The Lean model keeps service actor/method, return content and filer, filing channel, deadline, electronic transmission/proof, non-service routing, alternative-service request and authorisation, return-filing channel and clerk destination, and amended-document capture as separate structures. Return filing is linked to the exact Form 40 return and its originating service event; the Form 32(13)(c) amended routing document is joined to the same document and service event captured under 32(17). The event records bind evidence, returns, intended recipients, requesting parties and amended documents to their originating service/application identities. It does not assume a successful service event: successful service and non-service are alternative branches. The cross-reference to section 13(1)(b) remains an explicit external legal condition. The distinct actor sets are 32(1) (clerk/sheriff/peace officer), 32(7) (clerk/SAPS member/sheriff) and 32(13)(a) (SAPS member/sheriff). Exact-head verification of the latest actor and provenance refinements is tracked in `docs/COMPLETION_PROGRESS.md`.


## Regulation 1 — definitions, originals and electronic oath/affirmation

Regulation 1 imports Act-defined terms and adds the following meanings: “electronically” includes fax, email, SMS, MMS and other social media; ICMS is the integrated case management system; material interest includes economic, financial, physical, psychological, medical or emotional wellbeing; official language is the 11-language statutory list; older person follows the sex-specific age thresholds in the Older Persons Act (male 65+, female 60+); online portal is the web-based entryway for applications and related information/documents; social media includes internet-based websites/applications and social-networking or micro-blogging tools; “the Act” is the DVA.

A document is regarded as original if scanned from an original, created electronically, or uploaded to/downloaded from the integrated repository or online portal. Where a document requiring oath/affirmation is submitted electronically or through the portal, the clerk may administer the oath/affirmation by audio-visual communication, provided the document is signed before the oath/affirmation is administered. Original status does not by itself establish authenticity, signature authority, admissibility or truth.


### Regulation 1(1) — R.7372 of 2026: definition of “sign”

Government Notice R.7372, Government Gazette 54519, 17 April 2026, amended regulation 1(1) by inserting a definition of “sign”. A sign means affixing/appending a signature, including an electronic signature comprising the signer's initial or name in any font, style or size intended by that person to serve as a signature, and including an advanced electronic signature under the Electronic Communications and Transactions Act 25 of 2002; “signed” has the corresponding meaning. The model now requires an affixed/appended mark and then either (a) an initial/name intended as a signature, or (b) an advanced electronic signature meeting the incorporated ECTA definition. The model does not infer identity, authority, integrity, authenticity or evidential admissibility from the mark alone.

Official instrument: https://www.gov.za/sites/default/files/gcis_document/202604/54519rg11932gon7372.pdf

## Regulation 7(1A) — integrated Form 6A information flow (24 December 2026)

The 2025 R.5966 amendment is now modelled not only as a versioned prohibition on serving Form 6A, but as an identity-linked information flow. `Regulation7Form6AInformationFlow` joins the application, office-use record and respondent-service bundle to the same application identity. The office-use record has the office-use destination; the respondent-facing bundle has the respondent-service destination and must contain no Form 6A fields. The amendment is applied prospectively from 7 March 2025.

Positive and negative regressions include a concrete same-application flow, a substituted respondent-service application identity and a non-empty respondent-facing Form 6A bundle. This closes a typed model gap between the previously separate application and bundle predicates; it does not establish that the production ICMS/service-bundle implementation has been integration-tested.

Source note: `source/regulation-7-form6a-integrated-information-flow-2026-12-24.md`. Exact-head full CI [run 51479331611](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51479331611) passed against code head `03344c1420eef205dd5e69aebd0214f53758d00a`. R.5966/D4 remains partial for field-level required/optional and conditional semantics, actual capture/storage/service integration, and independent legal review.

## Regulation 10 — safety-monitoring workflow, identity continuity and Form 11 (24 December 2026)

The source-to-model audit identified several material distinctions missing from the earlier typed workflow. Initial inability to serve the application or notice triggers a complainant whereabouts contact even if service later succeeds; a non-service return is required only if the respondent remains unserved despite that assistance. The model now separates these states and preserves the independent 24-hour service-attempt, 12-hour service/non-service return and 48-hour Form 11 filing periods.

The assigned member is identity-linked across the service attempt, contact on receipt, post-service/whereabouts contacts, applicable return and Form 11. The same complainant and safety-monitoring notice remain linked across the workflow. Form 11 now models contact-time/method reporting, whether the complainant or a related person appeared hurt or threatened, property/animal information, conditional information given where the complainant appeared hurt or threatened, one Form 11 for every complainant contact and the monitoring outcome, the 48-hour deadline after expiry of the notice period, and clerk capture on ICMS. Medical/shelter/criminal-complaint information is recorded when actually given; the model does not invent a universal referral duty.

Source note: `source/regulation-10-safety-monitoring-identity-and-report-2026-12-24.md`. Exact-head full CI [51562142803](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51562142803) passed against code head `e8dddca73914344f82846f0e09e5df6852ab0c70`, including the Lean build, proof-hole check and executable model inventory. The Reg 9–10 application/notice/workflow case-reference join is implemented. It remains partial because the respondent return, station-commander return and Form 11/ICMS capture are not yet all linked to the same repository case record. The full Regulations 1–37 source-to-predicate audit remains open.


### Form 10 order addendum — 24 December 2026

The Form 10 court-order terms prescribed under regulation 10(2) are now modelled and included in overall Regulation 10 compliance. The model captures the court's preconditions, immediate member contact after receipt using an Annexure channel, shared-residence hand-service attempt, private complainant communication and wellbeing check, conditional entry/force threshold, unserved-notice contact with the complainant or representative, and the six-hour return by hand/electronically.

The six-hour Form 10 return and regulation 10(5)(b)(iv)–(v)'s 12-hour post-service/post-inability return periods are kept as separate constraints. Their legal relationship remains unresolved; the model does not silently select one. Exact-head CI [51560401298](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51560401298) passed against `e2339da47f3232ab0c7444af69d9c83ae30d6689`.


### Form 10 expiry and expiry-report addendum — 24 December 2026

The Form 10 model now includes the order's service date and stated expiry date, requires the expiry not to precede service, constrains the expiry-report actor to the station commander or delegate, and represents submission of that report to court within 48 hours after expiry. This is a separate report from Form 11: Form 11 is completed by the assigned member and filed with the clerk within 48 hours after expiry of the safety-monitoring notice period. The actor category is represented, but the expiry-report actor is not yet linked to a case-specific person identity.

Exact-head CI [51562142803](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51562142803) passed against `e8dddca73914344f82846f0e09e5df6852ab0c70`.


## Regulation 9–10 return-record integration — 24 December 2026

The repository join has been extended beyond the application and notice. It now includes separate Regulation 9 capture records for (i) the respondent service/non-service return and (ii) the station-commander service return. Each of the four records is bound both to the same non-empty case/unique reference and to the same safety-monitoring notice identity carried by the Regulation 10 workflow.

The model distinguishes a respondent service return from a respondent non-service return and requires the recorded outcome to match the workflow branch: successful service pairs with a service return; inability persisting despite complainant assistance pairs with a non-service return. The station-commander return remains a separate prescribed record.

Regression coverage now includes valid service and non-service joins, mismatched application/notice/respondent-return/station-return case references, mismatched notice identity, empty case reference, substituted Regulation 10 workflow reference and an outcome mismatch. Exact-head full CI [51563386198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51563386198) passed against code head `7620ca804fa5246aa9c776ea24a84f70838cd9a9`, including Lean build, proof-hole check and executable model inventory.

The remaining Reg 9–10 gap is Form 11/ICMS capture integration: the Form 11 report is modelled in Regulation 10, but the report and the clerk's ICMS capture are not yet joined as a repository record to the same case and notice identity. This model still does not prove the deployed ICMS implementation.


## Form 11 / ICMS case and notice identity integration — 24 December 2026

A separate `Regulation10Form11RepositoryCapture` now models the Form 11 report as an ICMS capture record. It carries the case/unique reference, notice identity, complainant identity and reporting-member identity, together with the Form 11 correspondence, 48-hour filing, one-form-for-every-contact, monitoring-outcome and ICMS-capture requirements.

`Regulation10Form11RepositoryCaptureLinked` binds those values to the Regulation 10 workflow. The extended `Regulation9To10RepositoryJoin` now requires the Form 11 capture to use the same case/unique reference and notice identity as the four Regulation 9 records and the Regulation 10 workflow, and to identify the same complainant and assigned member.

Regression coverage includes rejection of a Form 11 record with a substituted case reference, a substituted notice identity and a missing ICMS capture. The positive service and non-service repository joins both include Form 11 capture. Exact-head full CI [51564262344](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51564262344) passed against code head `df7b8c2d1a1aeb11132e5fd0dad391f9e3373c52`, including the Lean build, proof-hole check and executable model inventory.

This is a typed model of the required record linkage, not proof that the deployed ICMS stores or enforces those identities correctly. The next tranche is the Regulation 11–32 service join, beginning with interim-order service and the common service authority/return/electronic-proof rules.


## Regulation 11–32 integration — 24 December 2026

Regulation 11 interim-order service is now joined to Regulation 32 authority, return and electronic-proof predicates, with intended-respondent and service-event identity continuity. Exact-head full CI [51565390070](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51565390070) passed against `742dd553ff488190c1295684b52b372bf7dbff90`. Regulations 12–31 remain to be integrated in source order.


## Regulation 12–13 joined service formalisation — 24 December 2026

The Regulation 12 model now requires a Form 13 notice with its specified return date, certified copies of the application and supporting affidavits, and service of that bundle on the respondent under Regulation 32. If no interim protection order is issued, the clerk must notify the complainant of the non-issue, show-cause notice and hearing date; the three notices are not imposed where an interim order was issued. The Reg 12–32 join binds case reference, intended respondent across the notice/application/affidavit/return, complainant identity, return/hearing date and service-event identity.

Regulation 13 now has a separate Reg 13–32 join for service on the complainant of the certified interim-order copy and original warrant. The model binds the case, underlying order, complainant recipient, service return and event identity. Both joins consume the common Reg 32 authority, return, electronic proof, non-service/alternative-service and amended-document predicates.

Positive in-person and electronic branches and negative identity/date/mode regressions passed exact-head full CI [51574376115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51574376115) against `75de44263ed939f1d359ef82ca79a7a6a8a0530b`, including executable model inventory. See `source/regulation-12-13-regulation-32-service-join-2026-12-24.md` and `source/r3289-subregulation-unit-ledger-2026-12-24.md`.

The full Regulations 1–37 source-to-model reconciliation remains open; Regulations 14–31 are the next delegated-instrument work sequence.


## Regulation 14 subpoena service integration — 24 December 2026

Regulation 14's existing semantic model is now joined to Regulation 32. The join binds Form 14/Form 15 subpoena identity, affected person, duplicate return, case reference and ICMS/repository capture; requires clerk service; preserves the original subpoena and copy-given hand-service rule; and binds service return/electronic proof to the same service event. It retains the 10-day-before-hearing condition, while Regulation 32 supplies the separate 24-hour return deadline. Positive in-person/electronic service and production/objection/audio-visual branches, plus negative recipient/actor/capture regressions, passed exact-head CI [51575534104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51575534104) against `32266c356de896f2c197ac67a8e86bfa8c1fdba5`.

Source note: `source/regulation-14-regulation-32-subpoena-service-join-2026-12-24.md`. Next: Regulations 15–22 ECSP procedures, then 23–31. The full source-to-model reconciliation remains open.


## Regulations 15–17 ECSP procedure — 24 December 2026

Regulation 15 now models two distinct service events: the Form 16 direction to the ECSP and, if made, the Form 17 tariff order to the person liable to pay. Each event is joined to Regulation 32; the direction and its return are also linked to the ICMS capture. Regulations 16 and 17 model Form 18 and Form 19 as provider filings to the clerk, with direction/provider/case/document identity continuity through ICMS capture and court submission. The filing channel is explicitly restricted to hand or electronic submission, not an unmentioned portal route.

Exact-head full CI [51576652986](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51576652986) passed against `5128ae5ff085f6664908faa8e1ea3a1750c38660`. Source note: `source/regulations-15-17-ecsp-procedure-2026-12-24.md`. Regulations 18–31 and the full source-to-model audit remain open.


## Regulations 21–22 — source-unit and Act-interface addendum

The Regulation 21 model is joined to the Act s 5B(8) provider-list predicate, not merely to the three regulation-level events. It preserves the Act's required list particulars and availability-to-all-courts duty, and distinguishes the Communications DG who receives provider change notices from the Justice DG who receives the list. The Regulation 22 Form 28 model now captures the prior State order/payment, same matter/provider/payment identities, paid amount and each prescribed recipient alternative. Exact-head full CI [51584964736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51584964736) passed against code head `7af61400a28f643aec2d0caf3d41c69557229291`.

Source-unit table and limitations: `source/r3289-subregulation-unit-ledger-2026-12-24.md` and `source/regulations-21-22-ecsp-list-refund-2026-12-24.md`.


## Regulation 23 — final-order service integration addendum

The Form 29/Form 30 route is now mutually exclusive and tested for interim, no-interim and CPA s 60(12) cases. The CPA route requires both DVA treatment of the criminal-court order and transfer of the criminal proceedings record to the protection-order clerk. Respondent original-order service and complainant certified-copy-plus-warrant service are separate Regulation 32 hand-service events with linked party/order/case/return identities. The original-order/certified-copy text tension is preserved. Exact-head full CI [51587755270](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51587755270) passed against `8a79f70154c47bb820dfa40a96b587d7f9feb1c7`.

Source note: `source/regulation-23-final-order-reg32-service-join-2026-12-24.md`. Non-service/alternative-service joins for Regulation 23 remain outstanding.


The Regulation 23 non-service/alternative-service route is now represented and tested for the respondent bundle. Exact-head full CI [51588656367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51588656367) passed against `37861e4b724ae1d77779ad60ce152a335510b9ee`. The complainant-specific alternative-service scenario coverage and full source-unit audit remain open.


## Regulation 24 — conditional form issuance and party-specific service addendum

Form 31 is required for extension/discharge; Form 32 only for extension. The model does not impose service where neither event occurs. Each party's successful service is a separate Regulation 32 join, and each unsuccessful-service route is joined to Forms 40/41 and Form 42 with case/order/party/requester identities. The Reg 24(5) capture timing issue is explicitly retained. Exact-head full CI [51589815063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51589815063) passed against `fe953532e72f334aadc8212a2ce9800223d5db40`.

Source note: `source/regulation-24-forms31-32-party-service-2026-12-24.md`.


## Regulation 25 — Form 33 warrant and same-day police delivery addendum

The model now distinguishes the court's warrant authorisation/issue, Form 33 correspondence, same-day ICMS capture, repository upload and police-station submission. The warrant copy is certified; the protection-order copy is separately represented and must be certified when hand-delivered under Regulation 32(2)(b)(ii). Warrant, order, case, complainant station choice and destination identities are linked. Exact-head full CI [51590502291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51590502291) passed against `acee62273c4b68c252a0ca6baa6f663d9826240c`.

Source note: `source/regulation-25-form33-warrant-issue-police-delivery-2026-12-24.md`.


## Regulation 26 — Form 34 and further-warrant workflow addendum

The model distinguishes the executed-and-cancelled, lost and destroyed existing-warrant dispositions; requires the affidavit to record the disposition and protection ground; and requires a court-authorised/issued further warrant. The clerk's same-day repository capture, police delivery and electronic complainant notice are separately represented and identity-linked. Regulation 25's ICMS capture duty is not imported. Exact-head full CI [51591491206](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51591491206) passed against `650082af71a2b1f9e6d4b85f8323517e7f056e02`.

Source note: `source/regulation-26-form34-further-warrant-2026-12-24.md`.


## Regulation 28 — Form 36 written notice (24 December 2026)

The Regulation 28 model has been strengthened from a coarse Boolean summary into typed Form 36 content, separate ICMS and police-copy duties, alternative failure-to-appear/remain offence conditions, conviction/sentence boundary, and a discretionary warrant gateway based on the duplicate notice. It links the case, respondent, police member, hearing and notice identities across the notice, ICMS, docket, clerk copy, certificate and duplicate. The model explicitly preserves that the court may decline to issue a warrant even when the gateway is satisfied.

Source note: `source/regulation-28-form36-written-notice-2026-12-24.md`. Exact-head full CI [51603643867](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51603643867) passed against `035f053b4a4848fa124a8dec9a9eb982fd176dec`, including executable model inventory.


## Regulation 29 — Form 37 notification and Regulation 32 service integration

Regulation 29 now has typed Form 37 content, a closed four-way respondent-area basis, separate National Commissioner and area-specific station commander recipients, the "as soon as reasonably possible" predicate and the 24-hour outer limit. Both recipient services are separately represented and consume Regulation 32 return semantics. The ICMS capture predicate requires service to both recipients first. The identity link joins the case, parties, final order, station commander, station, respondent area, National Commissioner, clerk and Form 37 across the chain.

Source note: `source/regulation-29-form37-final-order-notification-2026-12-24.md`. Exact-head full CI [51605267944](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51605267944) passed against `b4a0d2a5a6dd9372f36282ea8f5e0268f6f67d51`.


## Regulations 30–34 — Form 38/Form 39, appeals and assistance

The Regulation 30–31 model joins the Form 38 filing and Form 39 notice to the same case, application, parties, applicant, existing protection order and requested relief. Each recipient's Form 39 forwarding is separate and applies the Reg 32 hand/electronic requirements. Regulation 33 distinguishes register entries from ICMS and repository capture, and conditionally captures outcome court orders. Regulation 34 models the discretionary State service-cost order and the complainant/respondent/both means test, with the witness-assistance Magistrates' Courts Act reference kept separate.

Source note: `source/regulations-30-34-variation-appeal-assistance-2026-12-24.md`. Exact-head full CI [51610978458](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51610978458) passed against `5bbda98a6ccbf8960b637ba1062cea9940415a05`.

This is supplementary delegated-instrument progress; it does not displace the principal-Act A1 source-authority gate.


### Regulation 9 — designated capture actor refinement

The repository-capture predicate now identifies the clerk of the court and requires a positive clerk identity as well as the clerk actor qualification. The upload-under-case-or-unique-reference and non-empty reference obligations remain distinct from scan/conversion. The helper theorem projections were corrected after the executable model inventory exposed two incorrect tuple projections; exact-head CI is pending for the corrected head. See [completion progress](../docs/COMPLETION_PROGRESS.md).

### Regulation 10 — Form 10 expiry-report actor linkage

The Form 10 expiry-report actor selection is now bound to the actual submitter and receiving court. A station-commander selection requires the submitter identity to match the station commander; a delegate selection requires explicit authorisation. The record requires positive report, submitter, station-commander and court identities, submission to court, and retains the independent 48-hour deadline. Positive and negative regressions cover both actor routes and the principal failure modes. See [source reconciliation](regulation-10-form10-expiry-report-actor-linkage-2026-12-26.md); exact-head CI pending.


### Regulation 16 — Form 18 field semantics

The Regulation 16 Form 18 filing is now supported by a typed field-level record for the two originating-number information routes, conditional provider/client and communication details, hosting-provider information, removal/disabling assessment, respondent notification within 48 hours and required notice contents, deponent authorisation, confidentiality and sworn-declaration particulars. The Form 18 affidavit/direction/provider identities are joined to the existing ICMS and court-submission identity record. The optional additional-information Part B is not treated as universally mandatory. Exact-head CI pending; see [source reconciliation](regulation-16-form18-field-formalisation-2026-12-26.md).


### Regulation 17 — Form 19 relief-specific semantics

The Regulation 17 Form 19 filing now has a typed content model for provider/deponent identity and authority, clerk/provider contact details, supporting grounds, the five-court-day extension route and the four distinct cancellation grounds. The content is bound to the originating direction, provider and application identities in the filing join. Form 19 is not assigned a confidentiality requirement. Exact-head CI pending; see [source reconciliation](regulation-17-form19-field-formalisation-2026-12-26.md).


Form 19 relief is mutually exclusive: extension requires the further five-court-day request without a cancellation ground; cancellation requires a prescribed cancellation ground and cannot simultaneously request the extension. Negative regression added.


### Cross-regulation evidence joins — Form 18 and Form 19 content

The field-level Form 18 and Form 19 records are propagated into the section 5B documentary/application provenance composites and downstream Regulation 18/19 service joins. Content identities are aligned with the originating direction, provider and application/affidavit records; the cancellation path carries a cancellation ground rather than inheriting the extension form's content.


Form 18 signature semantics were narrowed to the prescribed requirement that the deponent signs in the commissioner's presence; the model does not impose an unstated ordering relative to oath/affirmation administration.


### Regulation 10 — Form 10 expiry-report person attribution (26 December 2026)

The Form 10 expiry-report actor is no longer represented only by a role category and an authorisation proposition. The model now binds the report submitter to the station commander identity when that route is used, or to an explicit delegate identity when the delegate route is used; the delegate route also requires station-commander authorisation. Contradictory/mismatched identities are rejected. Source reconciliation and exact-head CI status are tracked in `source/regulation-10-safety-monitoring-identity-and-report-2026-12-24.md` and `docs/COMPLETION_PROGRESS.md`.


### Regulation 17 — Form 19 deponent-authorisation identity (26 December 2026)

The filing identity join now requires the person identified as Form 19's deponent to match the person identified in the attached provider authorisation. The new negative regression rejects a substituted authorisation identity. This strengthens identity continuity without purporting to adjudicate the instrument's legal sufficiency. Exact-head CI pending; details are in `source/regulation-17-form19-field-formalisation-2026-12-26.md`.


### Regulation 16 — Form 18 deponent-authorisation identity (26 December 2026)

The Form 18 filing join now binds the affidavit's deponent identity to the identity in the attached provider authorisation; a negative regression rejects a substituted authorisation identity. This is identity continuity, not an adjudication of the instrument's legal sufficiency. Exact-head CI pending; see `source/regulation-16-form18-field-formalisation-2026-12-26.md`.


### Regulation 18 — Forms 20 and 21 field-level content (26 December 2026)

Form 20 and Form 21 are now represented by typed field-level content records rather than only grouped compliance propositions. The model captures the prescribed court/provider/clerk contact and identity particulars, selected relief and cancellation ground, request contents, affidavit deadline date/time, confidentiality, signatures and dates, Form 21 response and oath/commissioner particulars. Their request/application/direction/provider/clerk identities and Form 21 affidavit/deponent provenance are joined to the Regulation 32 service event and downstream capture/submission. Negative regressions cover invalid deadline time, missing oath-question answer and deponent substitution. Exact-head CI pending; see `source/regulations-18-19-ecsp-evidence-outcome-2026-12-24.md`.


Form 20's selected cancellation ground is additionally bound to the same cancellation ground in the underlying Form 19 application; a negative Regulation 18–32 regression rejects a mismatch. See the Regulation 18–19 source reconciliation and completion ledger for exact-head CI status.


### Regulation 19 — Form 22 field-level outcome (26 December 2026)

Form 22 now has a typed field-level record for outcome/application/direction/provider identities, selected relief and outcome, conditional reasons, court-directed clerk and provider destination, magistrate signature/date, and clerk completion particulars including Persal number and office stamp. These identities are joined to the underlying Form 19 application and Regulation 32 service record. Exact-head CI pending; see `source/regulations-18-19-ecsp-evidence-outcome-2026-12-24.md`.


Form 22's selected cancellation ground is now bound to the same ground in the underlying Form 19 application; positive cancellation and negative mismatch regressions have been added. See the Regulation 18–19 source note and completion ledger for exact-head CI status.


The Form 22 content model also requires the provider's complete fax, email, telephone and physical-address contact particulars, separately from the directed clerk's service destination.


Regulation 18 now compares the actual Form 21 affidavit submission timestamp with the date/time deadline stated in Form 20, with a negative test for submission one minute late. See the Regulation 18–19 source note and completion ledger for exact-head CI status.


## Regulation 32–37 provenance and conditionality updates — 26 December 2026

The Forms 40–42 work now includes additional cross-record joins beyond the earlier Form 40/41/42 field models:

- **Regulation 32(1), (4):** service-authority actor/server/document/recipient are joined to the Form 40 event; the service-cost allocation identifies the party requiring service and is tied to the same service event/document/recipient.
- **Regulation 32(2)(a)–(b):** certified-copy handover and the two forwarding methods are separate typed event records, with document and recipient continuity.
- **Regulation 32(3):** the police-assistance request, requested SAPS member and actual rendering member are distinct and joined to the same Form 40 event/server.
- **Regulation 32(8)–(9):** non-service attempts are concrete records joined to event/document/recipient; the filing deadline is minute-precise at 1,440 minutes and uses the Form 40 event timestamp.
- **Regulation 32(5)–(6), (11), (18):** electronic transmission, delivery proof and Form 40 return are joined by service event, sender/server, document, intended recipient and return identity.
- **Regulation 32(13)–(17):** the re-routing and immediate-notice branches are joined to the same non-service return; Form 41 is conditional on the Regulation 32(14) inability-to-serve branch; the Form 41 request is carried into the corresponding Form 42 decision; amended-document identity is joined to capture and system updates.
- **Regulation 33:** register matter, notice, outcome, clerk and optional related-order identities must be positive; the separate register, ICMS and repository duties and conditional order capture remain distinct.
- **Regulation 34:** optional service, order, cost-evidence and means-proof identities, plus their source document/artifact/court-record identifiers, must be positive when present. The State-assistance order remains discretionary and conditional on the statutory means/proof assessment.
- **Regulation 36:** transitional preservation is now linked to an identified prior act and corresponding new provision; only a qualifying act is treated as done under the new Regulations.
- **Regulation 37:** commencement is represented as occurring upon Gazette publication of the Domestic Violence Regulations, 2022 on 14 April 2023.

These are typed model refinements and regression coverage, not proof of real-world service, receipt, document authenticity, factual truth, judicial merits or operational system behaviour. Exact-head verification is tracked in the completion ledger; do not mark these increments complete until both Lean build and executable model inventory pass. The full Regulations 1–37 source-to-model reconciliation and independent South African legal review remain open.


### Regulation 32 electronic-method conditionality correction

The electronic-service/Form 40 join requires the electronic-sending declaration and matching transmission/return evidence but does not forbid a simultaneous hand-service declaration. Regulation 32 does not state that the methods are mutually exclusive; each method's own conditional fields remain independently applicable.


### Regulations 25–26 — positive warrant identity integrity (26 December 2026)

The Regulation 25 and Regulation 26 warrant joins now require positive core identity keys for the case, protection order, warrant(s), complainant, chosen police station and issue day. Equality across the existing court, ICMS/repository, police bundle, affidavit and notification records is retained. Regression coverage rejects mutually consistent zero-valued warrant and case identities. Exact-head CI pending.


### Regulation 26 — Form 34 field-level content and identity linkage

The Form 34 affidavit now has a typed content record covering the complainant's full prescribed particulars, protection-order and respondent particulars, purpose of the further warrant, existing-warrant disposition, and the deponent/commissioner oath-or-affirmation certification fields. Circumstances are required only for the lost/destroyed disposition, not for the executed-and-cancelled branch. Case, complainant, protection-order and respondent identities are linked to the Regulation 26 event; respondent identity is also aligned with the protection-order record. Positive and negative regressions cover conditional content and identity substitution. Exact-head CI pending; see [the completion ledger](../docs/COMPLETION_PROGRESS.md).


### Regulation 26 — Form 34 court/respondent source provenance

The field-level Form 34 model also binds the court identity to the affidavit and protection-order source records, and binds the respondent identity to the affidavit and protection-order record. Source-evidence regressions reject substituted court and respondent identities. Exact-head CI pending; see [the Form 34 source reconciliation](regulation-26-form34-field-reconciliation-2026-12-26.md).


### Regulation 27 — Form 35 field-level content

Form 35 now has a typed field-level record for the complainant/respondent particulars, protection-order date and court, breach dates and places, breached term and full manner/extent details, signature/date, and commissioner Part B questions, answers and attestation. Its complainant, respondent, protection-order, breached-term, breach-event and police-station identities are joined to the existing police-report packet. The existing conditional “reasons, if any” treatment and paper/electronic attachment distinction are preserved. Exact-head CI pending; see [the Form 35 source reconciliation](regulation-27-form35-field-reconciliation-2026-12-26.md).


### Regulation 29 — positive identity integrity

The Form 37 notification workflow now requires positive canonical identities for the case, complainant, respondent, final order, station commander, police station, respondent-area basis, National Commissioner, clerk and Form 37, while retaining all cross-record equality joins. Regressions reject mutually consistent zero case and station-commander identities. Exact-head CI pending.


### Regulations 30–31 — positive identity integrity

The Form 38 application and Form 39 notice workflow now reject zero-valued canonical identities even where duplicated records agree. Positive checks cover case, application, applicant, complainant, respondent, existing protection order and other party in Regulation 30, and case, application, parties, applicant, existing order, Form 39 and clerk in Regulation 31. Existing role-specific party joins and forwarding continuity remain. Exact-head CI pending.


### Regulations 27–28 — positive identity integrity

Regulation 27's Form 35/police packet now requires positive case, protection-order, warrant, complainant, deponent, respondent, breached-term, breach-event and police-station identities. Regulation 28's Form 36/docket/duplicate-notice workflow now requires positive case, respondent, SAPS-member, hearing and notice identities. Regressions reject matching zero case/warrant identities in Regulation 27 and matching zero case/notice identities in Regulation 28. Existing content, handover, docket, clerk-copy and discretionary warrant-gateway rules remain unchanged. Exact-head CI pending.


### Regulations 27–28 identity checks — verification queue

The positive-identity predicates and zero-sentinel regressions for Regulations 27–28 are in the current source head. The Form 35 source-evidence simplification and the adjacent Regulation 24 proof integration were corrected after the previous inventory run failed. Exact-head verification remains pending until the queued workflow completes.
