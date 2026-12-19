# SAPS National Instruction 7/1999 — V04.00 source and discrepancy audit

**Review date:** 19 December 2026  
**Status:** official 57-page source verified; existing operational models remain partial; three material textual discrepancies require legal resolution.

## 1. Controlling source and version

The controlling revised instrument reviewed is SAPS National Instruction 7 of 1999, Domestic Violence, V04.00, amended by Consolidation Notice 06 of 2023, effective 24 April 2023. The official SAPS PDF is 57 pages and contains 21 numbered topics.

- SAPS official V04.00 PDF: https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf
- Government Notice R.3364, Government Gazette 48517, 4 May 2023: https://media.lawlibrary.org.za/media/legislation/310942/source_file/4a07ca478e06ce9a/national-instruction-7-of-1999-domestic-violence.pdf
- SAPS Resource Centre lists the revised instruction as uploaded 25 April 2023: https://www.saps.gov.za/resource_centre/rc_index.php

R.3364 states that the revised National Instruction issued under DVA s 18(3) is published for general information and identifies the National Commissioner as issuer. The Gazette notice itself is four pages; the operative 57-page instruction is hosted by SAPS.

## 2. Full topic/page map

| Topic | Subject | PDF pages |
|---|---|---:|
| 1 | Background | 2 |
| 2 | Purpose | 2 |
| 3 | Scope | 3 |
| 4 | Regulatory framework | 3 |
| 5 | Definitions | 4–15 |
| 6 | Responsibilities of station commander | 15–16 |
| 7 | CSC commander: receiving complaints | 17–18 |
| 8 | Receiving a report at a police station | 19–20 |
| 9 | Responsibility of a member | 21–22 |
| 10 | Securing a scene | 22–26 |
| 11 | General assistance | 26 |
| 12 | Shelter assistance | 27–28 |
| 13 | Medical treatment | 29 |
| 14 | Form 1 and explanation | 30–33 |
| 15 | Specific statutory powers/duties | 33–44 |
| 16 | Incident records | 45–47 |
| 17 | Non-compliance and Secretariat notification | 48–49 |
| 18 | Records and reporting of complaints against members | 50–51 |
| 19 | Reporting on incidents | 52–53 |
| 20 | Incidents involving a member | 54–56 |
| 21 | Implementation | 57 |

The contents page and all 57 pages were reviewed. Existing `DomesticViolence/NationalInstruction.lean` contains selected typed operational clusters across topics 6–21, but it is not yet a paragraph-by-paragraph formalisation of the entire instruction. `DomesticViolence/NationalInstructionAudit.lean` records version metadata and material source conflicts rather than treating all instruction statements as valid statutory law.

## 3. Material source discrepancies

### 3.1 Paragraph 8(5)(b): penalty for section 2B failure

V04.00 paragraph 8(5)(b), PDF page 20, states that an adult who fails to comply with the section 2B reporting obligation commits an offence and may be sentenced to a fine or five years' imprisonment.

The current Act's section 17(4), as inserted by Act 14 of 2021, provides a maximum of three months' imprisonment or a fine or both for the section 2B(4) offence. The National Instruction cannot amend the Act's penalty. The five-year statement is therefore not encoded as the penalty; it is recorded as an apparent instrument error requiring formal correction/clarification by SAPS.

### 3.2A Paragraph 10(3)(c): respondent and complainant nexus

The mandatory-arrest instruction applies to a respondent at the scene whom the member reasonably suspects committed an offence containing an element of violence against a complainant. The model now makes the defined respondent relationship and the offence-against-the-complainant nexus explicit in addition to scene presence, violence element and member-attributed reasonable suspicion. This prevents a violent offence against an unrelated person from satisfying the instruction's mandatory domestic-violence arrest rule. The separate paragraph 10(3)(b) discretionary route remains available for any suspected offence against the complainant by a person who is or has been in the domestic relationship. The distinct Act s 3(2) reasonable-grounds-belief standard remains separately modelled; this correction does not resolve the epistemic-threshold discrepancy.

### 3.2 Paragraph 10(3)(c): mandatory arrest epistemic threshold

V04.00 paragraph 10(3)(c), PDF page 25, describes the mandatory section 3(2) arrest threshold using “reasonably suspects”. Act section 3(2) states that the peace officer must arrest where they have reasonable-grounds belief that the respondent committed an offence containing an element of violence against a complainant.

The instruction's wording is not silently treated as equivalent to the enacted Act wording. The model records the two predicates separately and does not use the instruction to lower the statutory threshold. This is a material interpretation/correction issue for independent South African legal review and SAPS clarification.

### 3.3 Paragraph 10(2): entry threshold

V04.00 paragraph 10(2), PDF pages 23–24, refers to an offence containing an element of violence, including common assault. Act section 3A refers to an offence containing an element of physical violence. These formulations are separately recorded; no blanket equivalence is assumed. The precise scope of the instruction's operational guidance must be assessed against the Act and the facts of any contemplated entry.

### 3.3A Paragraph 10(2)(a)–(c): private-residence entry route

V04.00 paragraph 10(2)(a), printed pp. 23–24, creates a permissive no-warrant entry route only where both (i) the member receives information that an offence containing an element of violence (including common assault) has been committed against the complainant, and (ii) the member reasonably suspects that a person who may furnish information about that offence is in a private residence. The examples (cries for help, visible injuries/weapons, signs of a struggle, or a witness account) are illustrative indicators, not a closed list or additional cumulative elements.

The power is to enter that residence to interrogate the information-holder and obtain a statement. Paragraph 10(2)(b) requires an audible demand for admission and notification of the purpose. If an occupier does not provide admission, the member may use only force reasonably necessary to overcome resistance; refusal does not itself compel force. Paragraph 10(2)(c) requires a SAPS 206 record of observations (including injuries, threats and property damage), information conveyed and persons interrogated. If no person is reasonably believed to be in danger, the member must withdraw and record the reasons; if a person is in danger, the paragraph 10(3) response follows.

The NIPrivatePremisesEntryFacts model now distinguishes power availability from its exercise: it requires both source gateways, attributes the suspicion to the SAPS member, limits the purpose, makes the audible demand/purpose notice conditions of exercising the route, and makes force conditional on refusal plus a member-determined necessity assessment. Positive, permissive-non-exercise, wrong-actor and unnecessary-force regressions are added. The separate paragraph 10(2)(c) recording/withdrawal model remains in place.

This instruction-level entry wording remains distinct from Act section 3A's physical-violence formulation. The model does not treat paragraph 10(2) as amending or enlarging the Act. The substantive interaction and lawful scope of this instruction-level power require independent South African legal review and SAPS clarification.

### 3.3B Paragraph 10(4)(a)–(b): incident weapon search and seizure

V04.00 paragraph 10(4)(a), printed p. 26, gives a member a discretionary no-warrant power to enter and search a place or search a person, and to seize arms or ammunition, for the purposes in Firearms Control Act s 102(1)(a)–(e), where the member has reason to believe either (i) a person has threatened or expressed an intention to kill or injure themselves or another person by means of a firearm or other weapon, or (ii) a person possesses a firearm whose possession is not in that person's or another person's interest because of physical/mental condition, inclination to violence (whether or not an arm was used), or dependence on intoxicating liquor or a narcotic-effect drug.

The search and seizure are distinct exercises of the permissive power. A search does not itself establish that an arm or ammunition was found or seized; the model must not turn the power into a mandatory seizure duty. If a firearm is seized under this paragraph, paragraph 10(4)(b) requires the member to ascertain whether it is licensed and, if not, record the relevant charge in the docket.

NIIncidentWeaponSeizureFacts now distinguishes warrantless search from warrantless seizure. Both exercises require the member-attributed reason-to-believe gateway and the s 102 purpose; seizure requires an arm/ammunition seizure, while a search-only route does not. A firearm seizure requires the licensing check and, if unlicensed, the docket charge. Positive and negative regressions preserve the discretionary search-only route and the post-seizure duties.

### 3.4 Topics 11–13: assistance, shelter and medical treatment (printed pp. 26–29)

Topic 11(1) makes docket opening and registration conditional on a criminal charge being laid by the complainant; counselling/conciliation cannot be used to avoid that duty. Paragraph 11(2) requires assistance reasonably required when the member locates the complainant after receiving a complaint or the complainant reports at the CSC. Paragraph 11(3)(a) separately requires assistance required by station orders, including assistance to lay a criminal charge. Family/friend contact is a qualified discretionary power only where reasonable. Paragraph 11(4) requires an Occurrence Book record at the CSC, with a CAS number if a docket is opened, or a Pocket Book (SAPS 206) record elsewhere. Paragraph 11(5) requires compliance with National Instruction 2 of 2012 where a member attends to the complainant; the external instruction's detailed procedure is not inferred here.

Topic 12 requires suitable-shelter assistance or arrangements, compliance with station orders, and at least provision of local organisation names/contact numbers/addresses. Contacting an organisation and arranging transport are request-triggered; organisation contact is additionally qualified by reasonable possibility. Police-vehicle shelter transport is a last resort, only if a vehicle is available and no other transport exists, with the complainant informed of own-risk transport. Assistance records use the same CSC/other-location split.

Topic 13 requires the member to ask whether medical treatment is required and, if so, assist or arrange it. A criminal charge triggers issue of both J88 and SAPS 308 for completion by a registered medical practitioner. Where possible and transport is available, the member must arrange transport to the practitioner. Police-vehicle medical transport is only a last resort where a vehicle is available and no other transport exists, with an own-risk warning. Medical-assistance records additionally describe injuries observed by the member.

The model was corrected in this increment: the National Instruction 2 of 2012 referral is now conditional on attendance to the complainant, rather than imposed on every generic assistance record; the docket trigger is explicitly a charge laid by the complainant; station-order assistance is separately mandatory when required; and shelter/medical station-order compliance is explicit. Added regressions for the conditional NI 2/2012 boundary, station-order omission, missing CAS number and missing observed-injury record. Existing shelter/medical conditional and last-resort transport tests remain. This does not claim to formalise the external NI 2/2012 procedure itself.


### 3.5 Topic 14(1)–(7): Form 1 handover, language and acknowledgement (printed pp. 30–32)

The source makes Form 1 handover conditional on it being reasonably possible. The member must ascertain the language understood by the complainant. For an official language, the appropriate translated form is used; where the member can speak and understand it, the member hands over and explains it, otherwise an available person is requested to explain it or reasonable steps are taken to find such a person. For a non-official language, the member conveys the contents directly if able, otherwise requests an available communicator or takes reasonable steps to find one. Search steps under paragraph 14(4)(c) are recorded in the Occurrence Book at a CSC (with CAS number if a docket is opened) or in SAPS 206 elsewhere. The complainant is asked to sign the relevant entry; where the complainant refuses or cannot sign, a witness to the explanation is asked to certify that fact. Paragraph 14(7) applies the same procedure where another person acts on the complainant's behalf.

The model retains separate official/non-official routes and the search-found/no-person-found branches. New regressions confirm that the handover duty is not made absolute where it is not reasonably possible, that omission of handover is non-compliant where reasonably possible, and that the signature/witness sequence is conditional on the paragraph 14(4)(c) search-record trigger. Existing regressions cover the available/found interpreter and communicator branches, recording location/CAS, witness status and representative handling. This is a selected formalisation of topic 14, not yet a complete field-by-field model of every Form 1 operational record.


### 3.6 Topic 16(1)–(10): incident registers, municipal referrals and records control (printed pp. 45–47)

Topic 16 is now separated into its actual event triggers rather than a single “incident occurred” Boolean. Under 16(1), incidents reported to a police station are entered in SAPS 508(b), with station-commander responsibility for an accurate register. Under 16(3), a member documents the response to every incident attended on SAPS 508(a), regardless of whether a criminal offence was committed. Paragraph 16(8)(a) additionally requires the particulars in SAPS 508(b) when a complainant has been attended to, irrespective of an earlier entry, with all columns completed. Receipt of a protection order and reporting of a contravention each create a new complete SAPS 508(b) entry under 16(8)(b)–(c).

Paragraph 16(2) provides a distinct municipal-police transfer route: where a complainant arrives at a police station to lay a charge arising from a domestic-violence incident first reported to a municipal police service, the member requests the complainant's municipal SAPS 508(a); if no copy is available, the member contacts the municipal office to obtain it; the incident is entered in red ink in SAPS 508(b), the municipal register's monthly serial is recorded in Column 6, and a docket is opened and registered on CAS.

Paragraph 16(4) requires reasons to be recorded in both the Pocket Book and Occurrence Book when a member attends a scene and neither charges nor arrests follow. Paragraph 16(5) routes certified protection-order/warrant copies to the CSC selected by the complainant. Paragraph 16(6) requires SAPS 264 process-register particulars before filing, under Standing Order (General) 307. Paragraph 16(7) requires copies of every received protection order, safety-monitoring notice and warrant to be filed together in a separate 39/4/3/1 file, with a case number and after-hours accessibility, under the Registration and Record Control Procedure. Paragraphs 16(9)–(10) require inspections under the applicable SAPS prescripts and disposal under approved disposal authorisation.

The Lean model now separates incident-response records, station-register triggers, municipal-police transfer, court-document routing/process-register/file controls, and inspection/disposal governance. Regressions cover no-trigger cases, attended-complainant entries, new entries for protection orders/contraventions, municipal-copy retrieval and Column 6/red-ink/CAS requirements, dual no-charge/no-arrest reason records, and inspection/disposal controls. Standing Order (General) 307 and the Registration and Record Control Procedure are referenced as external prescripts; their full contents are not invented. The inspection predicate preserves the external inspection framework rather than hard-coding unverified operational steps.


## 4. Other high-value operative clusters verified

The source confirms, among other matters:

- Topic 6: station commander liaison with Social Development/Community Police Forum, support-service directory, six-monthly updates, copies in CSC and patrol vehicles, local station orders, radio-control sharing and regular member training.
- Topics 7–8: third-party telephone/in-person report dispatch; Form 2 functionary reports; Form 3 adult reports; no turning complainants away; investigation and professional treatment.
- Topics 9–10: safety-first response, separation, private-premises entry, Pocket Book records, discretionary and mandatory arrest, firearm seizure and licensing checks.
- Topics 11–14: general assistance, shelter and transport assistance, medical care/J88/SAPS 308, Form 1 and language/interpretation/read-back/acknowledgement procedures.
- Topic 15: safety-monitoring service and 24-hour/12-hour/48-hour deadlines; firearm seizure under court order and fitness inquiry; warrant execution/breach response; protection-order service and returns; accompaniment to collect personal property.
- Topic 16: SAPS 508(a), 508(b), process register and file-control obligations.
- Topics 17–18: misconduct and exemption route, SAPS 508(e)/(f), 48-hour reporting, monthly escalation chain and disciplinary codes.
- Topic 19: monthly incident return and district/provincial consolidation.
- Topic 20: special treatment, notification and firearm/fitness controls where a member is involved.
- Topic 21: provincial monitoring, discipline/criminal charges where applicable, and SOP authority.

These are not all yet represented at paragraph-level in Lean. The existing module's typed predicates cover selected clusters, not every branch, field, deadline, role or exception.

## 5. Formal audit

`DomesticViolence/NationalInstructionAudit.lean`:
- records R.3364/GG 48517, V04.00, effective date and 57-page/21-topic metadata;
- records the paragraph 8(5)(b) five-year vs Act three-month penalty discrepancy;
- keeps the paragraph 10(3)(c) “reasonable suspicion” wording separate from the Act's “reasonable grounds belief”; and
- keeps paragraph 10(2)'s entry wording separate from the Act s 3A physical-violence threshold.

The existing `NationalInstruction.lean` selected models are retained. No unsupported claim of full paragraph formalisation is made.

## 6. Closure requirements

C8 remains open until every numbered and lettered paragraph in topics 1–21 has a source locator, disposition and model or reasoned non-mechanisable classification; every operative rule has positive, negative, boundary and exception tests; all forms and cross-referenced National Instructions are mapped; the three discrepancies above are resolved by authoritative correction or reasoned legal interpretation; and an independent South African legal review is recorded.


## Additional typed operational clusters — 19 December 2026

`DomesticViolence/NationalInstruction.lean` now adds explicit predicates for:

- Topic 6: six-monthly support-directory review, copies in CSC/patrol vehicles, local station orders, radio-control contact details and member training.
- Topics 7–8: third-party telephone/in-person dispatch without delay, reporter/incident particulars, Form 2 functionary reports, Form 3 adult reports and criminal docket opening when an offence is disclosed.
- Topics 11–13: shelter/transport, medical referral, J88 and SAPS 308 assistance documentation where relevant.
- Topic 15(1): initial complainant contact as soon as possible after assignment; service as soon as possible and no later than 24 hours after assignment; whereabouts assistance if not served within 24 hours; immediate complainant contact after successful service; return within 12 hours after service or inability despite complainant assistance; and a Form 11 expiry report within 48 hours.
- Topic 16: SAPS 508(a), SAPS 508(b), domestic-violence register and docket/process-file controls.
- Topic 19: monthly incident return and district/provincial consolidation, kept separate from misconduct returns.
- Topic 21: provincial monitoring, escalation, applicable discipline/criminal process and station/member implementation.

Positive examples cover the principal branches; non-service is not forced to satisfy the successful-service return. These are additional clusters, not a complete paragraph-by-paragraph model of V04.00. Topics 1–5 now have reasoned front-matter dispositions and a definition crosswalk in `NationalInstructionFrontMatter.lean`; topic 5 external enactment versions remain to be verified. Topics 6–21 retain unmodelled subparagraphs, details and exceptions. The three material discrepancies in section 3 remain unresolved by authoritative SAPS/legal clarification.


## Actor attribution for paragraph 10 thresholds

The full instruction text assigns paragraph 10(2) private-residence entry and paragraph 10(3)(c) mandatory arrest suspicion to the SAPS member ("the member"). The Act's s 3(2) threshold is separately expressed as reasonable-grounds belief by a peace officer. `NationalInstructionAudit.lean` now models the Instruction's suspicion as a `ReasonableSuspicionAssessment.SAPSMemberDetermined` and the Act threshold as a `ReasonableBeliefAssessment.PeaceOfficerDetermined`. The paragraph 10(2) entry suspicion is likewise SAPS-member-attributed. The different standards and actors remain separate; no equivalence or implied amendment is assumed. Primary source: [National Instruction V04.00, paras 10(2)–(3), pp. 23–25](https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf).


## 7. Topics 1–5 — front matter and definition crosswalk

The 2023 V04.00 source places topics 1–2 (Background and Purpose) on printed p. 2, topic 3 (Scope) on p. 3, topic 4 (Regulatory framework) on p. 3, and topic 5 (Definitions) on pp. 4–15.

`DomesticViolence/NationalInstructionFrontMatter.lean` now gives each topic an explicit disposition:
- Topic 1 is contextual background, not a freestanding operational duty.
- Topic 2 is the instruction's interpretive purpose (direction to members responding to complaints to comply with the Act), not a separate power or offence.
- Topic 3 is an operative scope condition applying to all SAPS members, expressly including reservists.
- Topic 4 is a cross-instrument reference register of all 15 instruments listed by the Instruction. "Informed by" is preserved as a reference relationship, not treated as proof that every external instrument is current or fully incorporated.
- Topic 5 enumerates all 23 defined terms and gives each its exact printed page or page span. Concepts already formalised in the Act model reuse aliases to those canonical types/predicates; external CPA/FCA references remain versioned dependencies. The instruction-specific Community Service Centre Commander definition has its own two-route predicate. The weapon definition reuses the canonical `WeaponClass` and adds the residual-object condition that the object be likely to inflict grievous bodily harm or a dangerous wound if used to commit an assault.

Regression coverage checks the five topic dispositions, the 15 framework references, all 23 definition locators, the member/reservist scope, the two CSC commander routes and the residual-object weapon conditions. This closes the former source-index-only treatment of topics 1–5 at the front-matter/definition-crosswalk level. It does not close C8: topic 5 still depends on external enactment version verification, and topics 6–21 remain selected operational clusters rather than paragraph-complete models.


## Topics 1–5 definition-model refinement — 19 December 2026

The front-matter module now gives the topic 5(a) care-giver and 5(j) educator definitions their own executable predicates rather than relying solely on semantic crosswalk labels. A care-giver must be older than 18 and either take responsibility for meeting the daily needs of, or be in substantial contact with, a child, person with a disability or older person. The exact-age-18 negative case is proved. The educator inventory enumerates the eight listed institution categories (public/independent schools; public/private colleges; public/private further-education-and-training institutions; public/private higher-education institutions) and preserves teaching/educating/training and professional educational services as alternatives. The special inclusion of professional therapy and educational-psychological services is restricted to public and independent schools; a regression rejects those special-service-only routes at non-school institutions. These are the NI's own definitions; they are not substituted for the DVA's separate definitions. The care-giver predicate is proved extensionally equal to the Act's canonical `IsCareGiver`; the NI disability definition reuses the Act's six-domain `DisabilityStatus` type and its moderate-to-severe limitation gate. The explicit inclusion of persons appointed exclusively to perform extracurricular duties is also represented as non-disqualifying and covered by a positive witness.

Source: official SAPS V04.00 PDF, printed pp. 4 and 12–13. The remaining defined terms are crosswalked to existing Act/external-law semantic anchors; the crosswalk is not a claim that every incorporated external instrument has been fully version-audited. Compile-time checks now also prove that all 23 definition constructors are unique and that the 23 semantic anchors are pairwise distinct; this prevents silent omission or accidental many-to-one collapse in the topic 5 inventory. The combined caregiver, disability, educator and uniqueness regression suite passed exact-head pinned Lean CI at commit `4e10d5d6a7147772cc5038c42a0f621f4b603644` (run 50510031110).

## 8. Topics 9–10 — member attendance, scene safety, arrest and weapon seizure

The source text for topic 9 is printed pp. 21–22; topic 10 is printed pp. 22–26. `DomesticViolence/NationalInstruction.lean` now expands these selected clusters:

- Topic 9: the attending member must assess danger, take reasonable steps to secure the scene and protect the complainant; once secured, render reasonable assistance, provide/explain Form 1 where reasonably possible, assist with shelter and medical treatment, investigate and gather all available evidence.
- Topic 10(1): the "should not go alone" wording is a qualified recommendation, not converted into an unconditional duty. The scene model distinguishes outside-building immediate-danger interviews and responses from inside-building offence-suspicion assessment, statement-taking, docket-opening and the paragraph 10(3) response.
- Topic 10(2)(c): post-entry SAPS 206 records cover observations/injuries, information conveyed and persons interrogated; no-danger findings require withdrawal and recorded reasons, while danger requires paragraph 10(3) action.
- Topic 10(3): discretionary arrest for a suspected offence against a complainant by a person in a domestic relationship is separate from the instruction's mandatory violence-element arrest threshold. The latter preserves the SAPS-member suspicion actor and the requirement to arrest all suspected respondents. The scene model treats separation of complainant and respondent as conditional on it being necessary, matching the Instruction's 'may require' wording. This remains distinct from the Act's reasonable-grounds-belief predicate in `NationalInstructionAudit.lean`.
- Topic 10(4): the two Firearms Control Act s 110(1) grounds are separated; warrantless search/seizure is conditional on the member's reason to believe and the stated purpose, followed by firearm-licence checking and charge recording if unlicensed.

Positive, negative and conditional-branch regressions cover the principal paths. The 21-topic register marks topics 9–10 as expanded operational clusters, not complete topics; paragraph-level details and cross-referenced instrument review remain open.


## 9. Topic 14 — Form 1 language routes and acknowledgement

Topic 14 runs from printed pp. 30–33 (the final representative-application paragraph continues onto p. 33). `NationalInstruction.lean` now separates the official-language and non-official-language routes. Official-language routes require use of the prescribed translation and distinguish a member who can explain the notice, an available interpreter, an interpreter found after reasonable search, and no interpreter found after reasonable search. Non-official-language routes distinguish direct communication, an available communicator, a communicator found after reasonable search, and no communicator found after reasonable search.

The acknowledgement model records the location-specific Occurrence Book/SAPS 206 route, CAS number where a docket is opened, the request that the complainant sign, witness certification where the complainant refuses or cannot sign, and application of the same procedure to a person acting on the complainant's behalf. Positive, negative and route-specific regressions cover the principal branches. Topic 14 is marked an expanded selected cluster, not a complete topic; exact paragraph-level source reconciliation and cross-referenced NI 2/2012 remain open.


## 10. Topics 12–13 — shelter, medical treatment and assistance recording

Topic 12 is printed pp. 27–28; topic 13 pp. 29–30. `NationalInstruction.lean` now models the baseline shelter assistance and local provider particulars, organisation contact on request where reasonably possible, transport assistance on request, and the police-vehicle last-resort/availability/no-other-transport/own-risk conditions. Medical treatment requires the member to ask whether treatment is needed, assist or arrange treatment where needed, issue J88 and SAPS 308 for registered-practitioner completion when a criminal charge is laid, and arrange transport where possible and available. Police-vehicle medical transport carries the same last-resort and own-risk constraints.

A shared assistance-record model covers topics 11(4), 12(3) and 13(3): Occurrence Book at the CSC with CAS number when a docket is opened, or SAPS 206 elsewhere; medical-assistance records additionally describe observed injuries. Positive and negative regressions exercise the conditional transport, treatment, form-issuance and recording branches. Topics 12–13 are marked expanded selected clusters, not complete topics; station-order, referral and external NI 2/2012 details remain open.


## 12. Topics 17–18 — member non-compliance, discipline and misconduct returns

Topic 17 occupies printed pp. 48–50. The model in `DomesticViolence/NationalInstruction.lean` separates: misconduct arising from a member's failure to comply with an Act/Instruction obligation; investigation/finalisation as soon as possible; the member commander's duty to institute discipline; the exceptional application for exemption with a reasoned report and the listed supporting documents attached where applicable; the 30-day commander-to-district and 14-day district-to-provincial stages; immediate provincial submission on agreement; the 30-day no-response status follow-up; monthly disciplinary progress and implementation reports; and Provincial Compliance Forum representation.


**Topic 17 exemption/discipline interaction correction:** the default duty to institute disciplinary proceedings now has an explicit, narrow exception only where the Civilian Secretariat has granted the exemption contemplated in paragraph 17(4)–(8). A pending application or a commander's opinion alone does not displace the duty. The new NIMisconductResolutionCompliant relation requires a granted exemption to be supported by the reasoned application, commander-to-district 30-day step, district agreement and 14-day submission, and provincial agreement/immediate submission. Regressions distinguish ordinary discipline, a granted valid exemption, and a purported exemption without the district/provincial chain. This connects previously separate predicates and prevents a bare exemption application from being treated as permission to omit discipline. Code commit 8f2f3abdff495bc960daa0fa37a64140a1cafda7 passed full pinned Lean CI, including executable model inventory, in run 50514184852.

Topic 18 occupies printed pp. 50–52. It separately models SAPS 508(e) allegation reporting within 48 hours of commander awareness to all three prescribed offices; station-level complaint/proceedings/recommendation records; the third/seventh/tenth working-day monthly SAPS 508 return chain; SAPS 508(f) outcome reporting within 48 hours of awareness to the same three offices; carry-forward of unresolved matters under the original serial number; and the seven outcome codes. These are misconduct controls, not the distinct topic 19 domestic-violence incident-statistics return.

Verification contains positive and negative regressions for recipient omissions, both 48-hour clocks, monthly return destinations/deadlines and serial retention. Topic 17 and 18 page locators are respectively pp. 48–50 and pp. 50–52. Both are marked expanded operational clusters, not complete paragraph-by-paragraph closures; cross-referenced Discipline Regulations and Civilian Secretariat procedures remain external dependencies.

## 11. Topic 11 — general assistance and criminal-charge registration

Topic 11 is printed pp. 26–27. `NIGeneralAssistanceFacts` now formalises the duty to render assistance reasonably required, the requirement to open and register a docket for investigation when a criminal charge is laid, and the prohibition on substituting counselling/conciliation for that docket. It preserves family/friend support contact as a qualified "may" power where reasonable, rather than making it mandatory. The model also records the external requirement to follow National Instruction 2 of 2012 (Victim Empowerment) without pretending to formalise that separate instruction's contents. Positive and negative regressions cover docket registration, impermissible diversion and the reasonableness condition on optional support contact.


## 12. Topic 15(1) — safety-monitoring notice execution and records

Topic 15(1) spans printed pp. 33–38. The expanded Lean model adds three distinct layers:
- `NISafetyMonitoringAssignmentFacts`: immediate station-commander assignment; court-directed contact/visit intervals; initial complainant contact and danger response; service of the respondent's copy without the Annexure within 24 hours; mode-appropriate explanation of the member's authority and duties; immediate post-service complainant contact; whereabouts assistance and Pocket Book record when service is not achieved; 12-hour service/non-service returns; and action/complainant-signature records.
- `NISafetyMonitoringInteractionFacts`: required enquiries about harm to the complainant/related person, property and animals; recording responses and date/time; conditional medical/shelter/criminal-charge referrals; Occurrence Book entries for email contacts; Pocket Book observations and complainant signature after visits.
- `NISafetyMonitoringFileControlFacts`: single Form 11 expiry report within 48 hours; separate monthly file reference 39/4/2/3; all notices received that month and proof of clerk receipt filed.

The earlier service-return model remains as a focused 12-hour/48-hour timing invariant. Positive and negative regressions cover assignment, service, danger, non-service, interaction, and filing. Topic 15(2)–(4) remain partially modelled; the register therefore marks topic 15 as expanded, not complete.


## 13. Topic 15(2) — court-ordered weapon seizure and custody

Topic 15(2) is printed pp. 38–39. `NICourtOrderedWeaponSeizureFacts` models the court order and respondent possession/control trigger; seizure and hand-in at the station; SAPS 13 tagging; retention for the court-determined period; FCA ss 102/103 process for the listed categories; NI 8/2017 and Standing Order (General) 336 exhibit procedures; court-only disposal and return; and the final-order station-commander's licence/permit/competency check, s 102 fitness inquiry and report to the Divisional Commissioner.

## Topic 15(3)–(5) — warrant breach response, document service and property collection

Topic 15(3) is printed pp. 39–40. `NIWarrantBreachExecutionFacts` now joins the member-attributed reasonable-suspicion assessment to the four harm factors in `NIBreachResponseFacts`. It models complainant delivery of the warrant and affidavit, the electronic-document certification exception, immediate arrest where the member suspects harm, the intoxication override, and the insufficient-grounds Form 36 route with first-court-day date, certificate, contravention docket, duplicate notice and court delivery. The complainant's simultaneous-charge right and explanation are separately represented.

Topic 15(4) is printed pp. 41–43. `NIProtectionOrderServiceFacts` now distinguishes interim/final and shared/non-shared residence routes: personal service in the shared-residence case; hand/electronic service where residences are separate; the 24-hour/48-hour limits and applicable application/evidence bundle; Form 40 completion and filing within 24 hours of service/attempt; conditional service of the complainant's copy and original warrant; electronic delivery evidence; non-service after reasonable locating steps; and SAPS 5, Pocket Book and Occurrence Book controls. The earlier `NIDocumentServiceFacts` remains as a focused invariant. Both subtopics are expanded selected models, not a claim that external form/instruction contents have been formalised.

Topic 15(5) is printed pp. 43–44. `NIPropertyCollectionAssistanceFacts` now models court-ordered accompaniment, the place and property specified in the order, safety as the member's purpose (not ownership adjudication), audible demand and notice of purpose before private-dwelling entry, and arranging a reasonable alternative time if no other peace officer is available. `NIPropertyCollectionForceAuthorised` preserves the conditional force threshold after refusal, including reasonable necessity; `NIPropertyCollectionArrestAuthorised` records the contempt consequence and conditional arrest power. Positive/negative regressions cover safe accompaniment, scheduling, demand/refusal and the force preconditions.

**Textual anomaly verified in page image:** the official Government-hosted V04.00 PDF page image, printed p. 38, visibly reads "initiation firearm" in topic 15(2)(b). The topic 5(w) weapon definition and the Firearms Control Act category use "imitation firearm". This confirms that the discrepancy is in the printed instrument, not merely its text extraction. The Lean category remains `initiationFirearmAsPrinted`; it is not silently normalised. Whether the printed word is a drafting error remains open pending an official erratum or SAPS clarification (U-051).


## 14. Topic 16 — incident register, municipal-police transfer and file control

Topic 16 is printed pp. 45–47. Lean structures `NIIncidentRegisterEntryFacts`, `NIMunicipalPoliceIncidentTransferFacts` and `NIIncidentFileControlFacts` cover:
- SAPS 508(b) entries for every reported incident, station-commander accuracy oversight, and fresh fully completed entries for each attended complainant, protection-order receipt and reported breach, regardless of prior entries;
- SAPS 508(a) completion for every attended complainant regardless of whether an offence was committed;
- municipal-police first-report transfer: request the SAPS 508(a) copy, contact the municipal office if unavailable, red-ink entry, municipal monthly serial in column 6 and CAS docket registration;
- monthly 39/4/2/3 files for SAPS 508(a) forms, including the month in the reference;
- Pocket Book and Occurrence Book reasons when no charge or arrest follows scene attendance;
- SAPS 264 process-register entry before filing protection orders/safety-monitoring notices under Standing Order (General) 307;
- separate 39/4/3/1 protection-order/notice/warrant files with case number and after-hours accessibility; SAPS 5 diary copies and service-step records for protection orders received for service;
- inspection under applicable prescripts and disposal only under approved authorisation.

The new positive/negative regressions test repeat entries, municipal transfer alternatives, file and register controls, and conditional disposal. The topic 16(5) clerk-copy route now requires certified copies of protection orders/warrants to be forwarded to the complainant's chosen CSC. Topic 16(9) now distinguishes first-level inspection under SO (G) 301 and 256, second-level inspection under NI 2 of 2015 and 13 of 2016, and provincial inspection under SO (G) 225. These are registered as external prescripts, not falsely treated as fully formalised here. Topic 16 is marked an expanded selected cluster, not complete; the external process-control and inspection instruments remain versioned dependencies.


## 15. Topic 19 — complete monthly incident reporting return

Topic 19 is printed pp. 52–53. `NIIncidentMonthlyReturnFacts` records the fourteen prescribed categories as optional typed values, so an explicit zero is distinguishable from an omitted category. The s 102 inquiry category includes both its count and the status of each inquiry; the arms/weapons category expressly records items kept in the SAPS 13 store. The model requires all categories, supporting documents, station submission before the third working day, district consolidation of all station returns before the seventh working day, and provincial consolidation of all area returns before the tenth working day. Regressions prove a complete all-zero return is valid, an omitted category is invalid, and a missed district deadline is invalid. The earlier high-level monthly reporting model remains for compatibility; this is the detailed source-level return model.


## 17. Topic 20 — incidents involving a SAPS member

Topic 20 occupies printed pp. 54–56. The expanded Lean model in `DomesticViolence/NationalInstruction.lean` separates the member-respondent and member-complainant routes. For an alleged member-respondent, the attending member makes a Pocket Book entry and reports to the command chain; SAPS 508(c) is completed and forwarded to the alleged respondent member's commander within 48 hours after the attending member's commander is informed; that commander then forwards copies within 48 hours of receipt to the Provincial Heads for Visible Policing, Discipline Management and Health and Wellness, and the relevant district commissioner.

A member against whom a protection order is issued or a domestic-violence charge is laid must report it and provide the order/details. The commander considers placement away from domestic-violence complainants, investigates official-firearm authorisation, records and reports the decision, and follows NI 4 of 2016 and NI 3 of 2019. A statutory firearm disqualification prohibits issue. A sworn statement alleging unfitness under FCA s 102(1), or the commander's independent awareness, triggers precautionary removal of both official and private firearms pending the inquiry.

For a member complainant, the attending member completes SAPS 508(d) and forwards it to the three prescribed offices. The member's commander informs the complainant of available support services and encourages their use. SAPS 508(c) and 508(d) are treated confidentially. Positive and negative regressions cover the two 48-hour clocks, recipient completeness, disqualification, precautionary dispossession, SAPS 508(d) and confidentiality. The attending-member report now explicitly triggers the commander-informed event for the SAPS 508(c) clock; a regression rejects a missing commander notification. Code commit fec49d37da130c8640e6ad282c8817298bea74ae passed full pinned Lean CI, including executable model inventory, in [run 50514405795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50514405795). Topic 20 is an expanded selected cluster; NI 4/2016, NI 3/2019 and the underlying FCA procedures remain external dependencies.


## 16. Topic 21 — implementation oversight and Divisional Commissioner powers

Topic 21 is printed p. 57. The source trigger in 21(1) is specifically a member's contravention of **the National Instruction**, not a general contravention of the Act. `NIProvincialImplementationOversightFacts` therefore requires the Provincial Commissioner to monitor compliance and, on that trigger, to ensure that the member's commander institutes disciplinary steps and criminal charges where applicable. The model separately records the Provincial Commissioner's ensuring action and the commander's resulting action; it does not collapse the two actors. The criminal-charge branch is conditional on applicability. `NIDivisionalCommissionerImplementationAuthorityFacts` preserves topic 21(2) as permissive authority: issuing SOPs and developing/implementing monitoring and evaluation measures are not converted into mandatory acts in every case, but any such action must be attributable to the Divisional Commissioner and within the Instruction's scope. Regressions cover the precise trigger, commissioner-to-commander responsibility, the conditional criminal-charge branch and permissive non-exercise. Topic 21 remains an expanded selected cluster, not a full formalisation. Exact code commit `aa641ace7fc6308a8d39128dc8ac319af9134ef7` passed full pinned Lean CI, including executable model inventory, in [run 50516234700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50516234700).


## 19. Topics 6–8 — station readiness and complaint intake

Topic 6 spans printed pp. 15–17. The expanded model separates the station commander's liaison with Social Development, the Community Police Forum and other local institutions; identification of willing/able support organisations; service, after-hours/weekend/public-holiday availability, fee and contact particulars; hospital, ambulance and medical-practitioner information; six-monthly directory updating; always-available CSC documents and attending-vehicle copies; station orders on service information and requested access/medical assistance; station-specific special-needs instructions; distribution of directory/orders and updates to a multi-station radio-control commander; and regular member training.

Topic 7 (pp. 17–18) and topic 8 (pp. 19–20) now distinguish third-party/telephone dispatch from a complainant's in-person CSC report. The dispatch route requires sufficient incident information, a vehicle from the appropriate station/radio unit without unreasonable delay, and briefing the crew on alleged violence/threat, complainant identity and respondent firearm possession. A complainant reporting in person at the CSC triggers the paragraph 9(2)(a)–(d) response. Any person reporting to a member must be treated professionally, reassured that the report is serious and will be investigated, not turned away, and actioned under paragraph 8. The functionary Form 2 and adult Form 3 routes remain distinct; the adult reporter's identity is confidential.

Verification includes positive/negative regressions for incomplete support directories, missing station orders, conditional radio distribution, omitted crew firearm information, and adult reporter confidentiality. The 21-topic register now marks topics 6–8 expanded selected clusters. The external content of referenced support organisations and cross-referenced paragraphs remains a dependency; topic 6–8 paragraph-by-paragraph completion is not claimed.


### Topic 1(1)–(3) and topic 2 paragraph formalisation — 19 December 2026

The exact SAPS V04.00 text on printed p. 2 has now been represented in `NIBackgroundFacts` and `NIPurposeAssessment` in `NationalInstructionFrontMatter.lean`. Topic 1's nine source propositions preserve the background's seriousness/incidence, vulnerability, varied forms and relationship range, the Act's protective purpose and state-effect measures, and the receiving member's statutory powers/obligations. These are recorded as context and are not converted into freestanding duties. Topic 2's purpose predicate requires clear direction for a member responding to a domestic-violence complaint, with that direction aimed at compliance with obligations under the Act. Added constructive projection and Verification regressions. Topic 3 scope remains separately operative; topic 4's fifteen references remain a non-incorporation register. Source: SAPS V04.00, topics 1–2, printed p. 2; https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf#page=2.


## Topic 7(2)–(3) — endeavour standard and independent dispatch duty

A targeted semantic review found that the earlier NIComplaintIntakeDispatchCompliant predicate treated successful acquisition of sufficient incident information as a condition of dispatch. That is stronger than the source. Topic 7(2), printed p. 18, requires the CSC commander/member receiving the report to endeavour to obtain sufficient information; topic 7(3) separately requires dispatch without unreasonable delay for a report received by either prescribed route and briefing the crew on (i) alleged violence/threat, (ii) complainant identity and (iii) respondent firearm possession. The instruction does not make successful acquisition of every desired fact a precondition to dispatch.

The model now records reasonableEndeavourToObtainSufficientIncidentInformation separately from dispatch and crew briefing. A positive regression permits the endeavour to be genuine even where the available information remains incomplete, while preserving all dispatch/briefing duties; a negative regression rejects omission of the endeavour. This is a correction of the semantic threshold, not a relaxation of dispatch. Source: official SAPS V04.00, topic 7(2)–(3), printed p. 18, https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf#page=18. The remaining topic 7–8 branches and source-to-model audit remain open.


## Topic 8(4)–(5) — reporting routes and penalty conflict (printed pp. 19–20)

The official V04.00 text specifies that a section 2A functionary report is completed on Form 2 and submitted by hand or electronically to a social worker or police official. The adult section 2B report is made as soon as possible, by hand or electronically, to either recipient, in the form of the Form 3 affidavit. The Lean crosswalk now uses the closed NIReportingSubmissionRoute sum type to distinguish all four permitted channel/destination combinations for each form; this is deliberately separate from the statutory trigger, epistemic actor, reasons, risk assessment and timing model in Reporting.lean. Form 3 confidentiality remains a separate safeguard and must not be confused with good-faith immunity or the Act's interests-of-justice confidentiality exception.

Paragraph 8(5)(b) states a five-year imprisonment exposure, whereas Act s 17(4) states a maximum of three months. NationalInstructionAudit.lean preserves the 60-month/3-month discrepancy; the NI figure is not imported as the statutory offence penalty and no silent harmonisation is made. The discrepancy remains for legal disposition. Source: SAPS V04.00 topics 8(4)–(5), printed pp. 19–20, https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf#page=20; Domestic Violence Act s 17(4).


**Implementation correction:** the initial route refinement did not successfully attach the route field to the Form 2/Form 3 structures, and its first Verification edit contained escaped newline text. Both defects were corrected in code commits `4a7545a45814c89175ad1b20272dfea42e5232d2` and `234ac5dce86006efb2b818c821f0c57afb2368f5`. The current model records the typed route on both implementation records; the four-case inventory is checked in Verification. Exact-head CI is pending.


## Topic 8(6)–(10) — reception, dispatch and complainant-at-CSC branches

The source audit now separates topic 8(6) reception safeguards (serious treatment, no turning away, action under paragraph 8) from topic 8(7) professional treatment/reassurance and the conditional dispatch route in topics 7(2)–(3)/8(8)–(9). Topic 8(10) remains a separate branch: where the complainant personally reports at the CSC, the commander ensures paragraph 9(2)(a)–(d) steps. The detailed intake predicate retains the source's 'endeavour' standard and the 'without unreasonable delay' dispatch standard with all three crew particulars.

Removed the earlier NIComplaintDispatchCompliant summary predicate. It used 'without delay' and a generic incident-information record, which could be read as stricter than the source and did not preserve the three distinct crew-briefing particulars or correct source routing. The remaining NIComplaintReceptionCompliant predicate is now narrowly scoped to paragraph 8(6), with criminal-charge/docket duties left to topic 11. Added positive/negative reception regressions. Code commits: 669576319940e93cd0c337c63159a7a506d0c740, a44713dc5e44620b5590f76e7fd74fead8d3ab0d, 526f5c140209ec7973fb8bca4b9e8521dba467b5, f64644b3e4ff36615604db0d3fe324a3b4650ea5, 518d4275e2424e67aa98ed002aa4e570040f4336. Exact-head CI pending.


**Verification corrections and current source state:** the first route-field regressions exposed two Lean issues: constructor notation was ambiguous in the record literals, and removal of the obsolete dispatch summary block also removed the route type declaration. Both were corrected by fully qualifying all four constructors in Verification and restoring the closed `NIReportingSubmissionRoute` declaration/list/theorem in `NationalInstruction.lean`. Current corrective code commit: `9981cc85b4feb8888e35c2e04972e464cd6251b0`; preceding Verification correction: `6c6e08af22d74544ccf27e60608f2b5233d1da98`. The restored route definition subsequently passed the full workflow, including executable inventory, in run 50511600913. Earlier intermediate failures are retained as genuine failures, not hidden.


**Route closure refinement:** exact code commit `9981cc85b4feb8888e35c2e04972e464cd6251b0` passed the full pinned Lean workflow, including executable model inventory, in [CI run 50511600913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511600913). Added constructive theorems proving that every Form 2 and Form 3 record's route belongs to the four permitted route set, with Verification projections, in commits `a25c7c25e78d09071cb47347475be94c515b1324` and `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`. The additional route-membership proofs passed the full workflow, including executable inventory, in [run 50511724762](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511724762). Latest main head `850eeb5561ac2979b2f065994215b9f19b9bb1f0` contains only documentation changes after verified code commit `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`; no workflow run is associated with that exact README head.


**Topic 16 model reconciliation:** the first implementation pass encountered duplicate type declarations because the repository already contained richer canonical topic 16 predicates. Those duplicates were removed and the new regressions were redirected to the existing NIIncidentRegisterEntryFacts, NIMunicipalPoliceIncidentTransferFacts, NIIncidentFileControlFacts, NIClerkCertifiedCopyDistributionFacts and NIIncidentRecordInspectionFacts models. The reconciled test commit 05de95063f0996efd0f9daf413a4db082e071efe passed full CI, including executable inventory, in run 50513779425. A subsequent audit found an unconditional inspection conjunct in the combined file-control predicate, despite the separate inspection model correctly gating inspection on records existing. That unconditional requirement has been removed; the new correction is pending exact-code CI.


**Topic 16 trigger and legacy-predicate correction:** full CI for the conditional inspection change in code commit ead6545d1115028c3242d8978eea543566cc7c38 passed in run 50513883686. A further audit removed the unused NIIncidentRecordControls predicate, whose single incidentOccurred trigger incorrectly bundled SAPS 508(a), register and process-file duties despite their distinct statutory triggers. The replacement operational models preserve separate attendance, station-report, order-receipt and contravention triggers. Removal commit 7025460abc6e7b03681a6df0b86c5c5972cbbc53 is undergoing exact-code CI.


### Topic 6(8) — conditional radio-control distribution (19 December 2026)

A semantic review found that the generic station operational-controls predicate had made provision of radio-control contact details unconditional, while the dedicated topic 6(8) distribution predicate correctly gated radio-control distribution on the existence of a multi-station radio-control area. The generic predicate now carries that same condition: absence of such an area does not create a radio-control distribution breach; where the area exists, the contact-detail duty applies. The separate predicate continues to cover delivery of the original directory/station orders and later updates. Positive, negative and boundary regressions cover both branches. This is a narrow model correction; it does not close topic 6 paragraph reconciliation or C8. Source: SAPS National Instruction 7/1999 V04.00, topic 6(8), printed pp. 15–16, official SAPS PDF https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf.


### Topic 6(7)(c) — station-specific discretionary content (19 December 2026)

The official V04.00 text requires the station commander to issue station orders containing the mandatory service-information and requested-assistance procedures in subparagraphs (a) and (b). Subparagraph (c) concerns any other station-area treatment matter, including complainants with special needs, **which the commander deems necessary**. The former model incorrectly made special-needs-specific additional instructions an unconditional component of every station order. `NIStationOrdersFacts` now represents the commander's necessity determination separately and requires the corresponding additional instruction only when that determination is made. Positive, negative and boundary regressions distinguish (i) no additional matter deemed necessary, (ii) a deemed-necessary matter correctly covered, and (iii) a deemed-necessary matter omitted. The mandatory (a)/(b) content and issuance of station orders remain unconditional. Primary source: SAPS National Instruction 7/1999 V04.00, topic 6(7), printed pp. 16–17, official SAPS PDF https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf.


### Topics 6(3)–(4) — unconditional medical-resource directory (19 December 2026)

A second review found the directory predicate had incorrectly placed compilation, inclusion of hospitals/ambulance services/medical practitioners, retention of the original list and six-monthly updating inside the branch where willing-and-able support organisations had been identified. V04.00 topic 6(3)–(4) states the list-compilation and update duties independently; only the per-organisation service-detail enquiry in topic 6(2) is conditional on identified organisations. The predicate now keeps per-organisation services/hours/fees/contact details conditional, while requiring a compiled directory containing medical-resource information, retained original and six-monthly update in all cases. Regressions cover an empty support-organisation result with the medical directory still compiled/maintained, and failure to include medical resources. Primary source: official SAPS V04.00 PDF, topic 6(1)–(4), printed pp. 15–16: https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf.


**Topic 6(1) outcome distinction:** the station commander is obliged to liaise and identify willing/able organisations; the existence of such an organisation is not itself within the commander's control and is not made a compliance condition. The model now requires the liaison/identification exercise, while treating actual identification as the trigger for collecting per-organisation details. The directory and medical-resource duties remain mandatory irrespective of that outcome. The empty-organisation regression therefore verifies that the station commander can comply despite no willing/able support organisation being found.


### Topics 8(6)–(10) — separate universal reception from conditional dispatch (19 December 2026)

The official text separates (i) every incident reported to SAPS being viewed seriously and the reporter not being turned away (topic 8(6)), (ii) professional treatment and reassurance for a person reporting to a member (topic 8(7)), and (iii) the dispatch/information duty in topics 8(8)–(9), triggered specifically by a telephone report to the CSC/radio control unit by the complainant or any other person, or an in-person CSC report by someone other than the complainant. The former combined predicates required the paragraph 8 dispatch action for every report and bundled no-turn-away with member-facing professional treatment. `NIComplaintIntakeDispatchFacts` now distinguishes any Service report, member-received reports, and the two dispatch-trigger modes; no-turn-away is universal to a Service report, professional treatment/reassurance is triggered by reporting to a member, and dispatch remains conditional on the specified modes. The generic reception predicate no longer duplicates/overstates dispatch. Regressions cover no dispatch trigger with no turn-away, turning away such a report, and the separate dispatch crew-firearm briefing failure. Primary source: SAPS V04.00, printed pp. 19–21, especially topic 8(6)–(10), official PDF https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf.


**Topic 8 no-turn-away trigger refinement:** the model now also treats the complainant's own in-person report at the CSC as a Service report for the no-turn-away rule, while leaving the distinct dispatch trigger unchanged. Thus an in-person complainant cannot be turned away merely because the telephone/third-party dispatch trigger is absent. The broad reception predicate no longer duplicates or mandates the specialised dispatch action; that action remains in the mode-specific intake predicate. The generic predicate's stale tests were updated to the corrected three-fact reception model.


**Topic 7(2) / 8(8) terminology precision:** the source says the receiver must "endeavour to obtain sufficient information". The model field was renamed from `reasonableEndeavour...` to `endeavourMade...` so it does not introduce an additional express reasonableness qualifier absent from the Instruction. The field remains a duty to make an endeavour, not a guarantee that all information will be obtained. The conditional dispatch and crew briefing duties remain separately required.


### Topic 8(5)(c) — confidentiality subject to the Act's justice exception (19 December 2026)

The Instruction says the adult reporter's identity should be kept confidential. The canonical Act section 2B(3)(b), however, expressly entitles the reporter to confidentiality **unless the interests of justice require otherwise**. The prior Instruction-level predicate required confidentiality in every case and therefore omitted the statutory exception. It now permits disclosure only on the express interests-of-justice branch, while retaining confidentiality as the default. The Form 3 implementation and standalone reporter-confidentiality models share that boundary. Regressions cover default confidentiality, prohibited disclosure absent the exception, and disclosure where the statutory exception applies. Primary sources: SAPS V04.00 topic 8(5)(c), printed p. 20, https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf; Domestic Violence Act 116 of 1998, s 2B(3)(b), official Justice-hosted consolidated Act https://www.justice.gov.za/legislation/acts/1998-116.pdf.


**Integrated verification:** model commit `4470cb5b8d0426e59473884f28cac7b9c91a6112` and the integrated station-order/intake/confidentiality regression commit `572ca2962a7ceed0f508a8d5b5b83d9634fe33f8` passed the complete pinned Lean workflow in [CI run 50517950263](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50517950263). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all passed. Earlier failures were limited to stale Verification proof branches/field fixtures exposed by the new cases; these were corrected, not bypassed. Subsequent documentation-only commits are not represented as exact-head CI-tested.


**Final CI confirmation:** integrated code commit `572ca2962a7ceed0f508a8d5b5b83d9634fe33f8` completed successfully in [run 50517950263](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50517950263). All steps passed, including the executable model inventory. The later changes to source audit, ontology, traceability, checklist and progress ledger are documentation-only and are not represented as exact-head CI-tested.


### Topic 9(2)(a) — assistance only to the extent reasonably required (19 December 2026)

The source requires the attending member to render assistance "as may reasonably be required in the circumstances" once the scene is secured. The previous scene-attendance predicate required `reasonableAssistanceRendered` unconditionally. It now distinguishes whether assistance is reasonably required and imposes the rendering duty only on that trigger. Positive, negative and boundary regressions cover no-assistance-needed, required-and-rendered, and required-but-not-rendered cases. The other post-security duties (Form 1 where reasonably possible, shelter/medical assistance, investigation and evidence gathering) remain separately represented. Primary source: SAPS V04.00 topic 9(2)(a), printed p. 21, official PDF https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf.


**CI confirmation:** code commit `48bde599500adbb6c1619f932192e368b05263bd` passed all pinned Lean workflow steps, including executable model inventory, in [run 50518176606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518176606). Later documentation-only commits are not claimed as exact-head CI-tested.


### Removal of unused aggregate assistance abstraction (19 December 2026)

Removed the unused `NIAssistanceFacts` / `NIAssistanceCompliant` aggregate. It bundled shelter, medical-treatment enquiry/assistance, Form 1 and language handling as unconditional conjuncts, obscuring the distinct triggers and feasibility qualifications already represented in the more specific topic 11–14 models. Repository search confirmed no callers or verification examples depended on it. The detailed models remain canonical; no operative duty was removed from those models. Code commit `c903b2a0ca3e360fa0f9b01a176a6fac6f10d6b0`; CI pending.


**CI confirmation:** code commit `c903b2a0ca3e360fa0f9b01a176a6fac6f10d6b0` passed all pinned Lean workflow steps, including executable model inventory, in [run 50518353768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518353768). The cleanup is verified; later documentation-only commits are not claimed as exact-head CI-tested.


### Topic 10(2)(a)–(b) — evidentially supported suspicion and force necessity (19 December 2026)

The paragraph 10(2) entry power requires information that an offence containing an element of violence was committed against the complainant, together with the SAPS member's reasonable suspicion that a person who may furnish information is in the private residence. The earlier predicate checked the member attribution and the boolean suspicion conclusion but did not require the assessment's evidence basis to be supported. It now requires `ReasonableSuspicionAssessment.Valid` and attributes the decision expressly to the SAPS member. Similarly, force after refusal of the audible demand is limited to a member-determined necessity assessment whose evidence basis is supported (`NecessityAssessment.Valid`); a bare necessity assertion is insufficient. The permissive nature of the entry power is preserved: availability does not compel entry. Added regressions for non-exercise, a fully supported entry/force route, unsupported suspicion and unsupported force necessity. This does not resolve the separately recorded difference between topic 10(2)'s instruction wording and Act s 3A; statutory supremacy and the unresolved source conflict remain explicit. Primary source: SAPS National Instruction 7/1999 V04.00, topic 10(2), printed pp. 22–23, official PDF https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf.


**CI verification:** model commit `562d2a0af78b6a9572f071480a81fb08b0df3251` and regression commit `f220a9c1030c8c613b7ba5b7222dacc1851dafed` passed the full pinned Lean workflow in [run 50518750549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518750549). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all completed successfully. No check was bypassed. Later documentation-only commits are not claimed as exact-head CI-tested.


## Topic 10(3)–(4) statutory cross-reference reconciliation — 19 December 2026

### Arrest: National Instruction wording and amended Act s 3

The official V04.00 Instruction's topic 10(3)(b) describes a discretionary power for a member who suspects a person in or formerly in a domestic relationship of having committed any offence against the complainant. Topic 10(3)(c) says a member must arrest where the member reasonably suspects a respondent at the scene committed an offence containing an element of violence against a complainant. The amended Domestic Violence Act s 3, effective 14 April 2023, uses distinct statutory formulations: s 3(1) permits arrest by a peace officer attending the scene who reasonably suspects an act of domestic violence constituting an offence; s 3(2) requires arrest of a respondent at the scene where the peace officer has reasonable grounds to believe that the respondent committed an act of domestic violence constituting an offence containing an element of violence against a complainant. The Instruction's s 3(2) paraphrase says “reasonably suspects”, not the Act's “on reasonable grounds believe”. These standards are not treated as synonyms.

The Lean model now keeps the Instruction's suspicion triggers separate from the Act's statutory power/mandatory-duty predicates. DVASection3_1ArrestPowerAvailable requires scene attendance, an act of domestic violence, an offence in law and a supported SAPS-member suspicion assessment; the Instruction's broader wording is retained as a distinct threshold and is not by itself enough to establish the statutory power. DVASection3_2ArrestRequired uses a supported reasonable-belief assessment attributed to the SAPS member, together with the statutory scene/respondent/domestic-violence/violence-element conditions. NIParagraph10_3cInstructionStatutoryConflict exposes cases where the Instruction's suspicion trigger is present but the Act's reasonable-belief threshold is not. NIArrestAtSceneCompliant requires arrest on the Act s 3(2) threshold and preserves the all-suspected-respondents requirement. The model does not convert the Instruction's lower wording into an independent statutory arrest authority. The discrepancy is referred for SAPS/legal clarification.

### Weapon search/seizure: FCA s 110 imports CPA Chapter 2

Topic 10(4) cites Firearms Control Act s 110(1). That subsection applies Criminal Procedure Act Chapter 2, with necessary changes, to entry, search and seizure of the article classes listed in s 110(1); it is not modelled as a freestanding, unrestricted warrantless-search power. CPA s 20 defines the article grounds; FCA s 110(2) inserts an additional s 20(d) firearm/ammunition ground where a person's physical or mental condition makes them incapable of proper control or presents a danger of harm. CPA s 22 permits a warrantless search only with consent to search and seizure, or where reasonable grounds support both that a warrant would issue and that delay would defeat the object of the search. CPA s 27 governs force against resistance: force must be reasonably necessary and the audible-demand/purpose-notice proviso applies, except where there are reasonable grounds to think the article may be destroyed or disposed of if the demand is made.

The model now requires: (i) an article within FCA s 110(1)'s list; (ii) at least one CPA s 20 ground, including the additional FCA s 110(2) ground; (iii) the CPA s 22 consent or urgency route for a warrantless search/seizure; and (iv) CPA s 27 necessity and demand/exception controls if force is used. The member's reason-to-believe is now a supported, member-attributed ReasonableBeliefAssessment, not a bare boolean. The Instruction's s 102(1)(a)–(e) purpose is enumerated as five separate grounds; the distinct s 102(1)(aA) ground is not silently included in the Instruction's express (a)–(e) reference. Firearm licence checking and docket recording for an unlicensed firearm remain separate subsequent duties.

### Open legal issues

The Instruction's phrase “any weapon” may be broader than the article classes to which FCA s 110(1) applies. The model does not infer that s 110 authorises warrantless seizure of every dangerous weapon. In addition, whether the Instruction's inclination-to-violence or substance-dependence grounds, without a CPA s 20(a)–(c) ground or the specific FCA s 110(2)/CPA s 20(d) condition, independently support a seizure remains for legal review. The s 102(1)(a)–(e) model records the statutory purpose categories; it does not purport to formalise the Registrar's sworn-information and inquiry process under s 102(1)–(2).

Primary sources: SAPS National Instruction 7/1999 V04.00, topic 10(3)–(4), printed pp. 24–26, https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf; Domestic Violence Act s 3, https://www.justice.gov.za/legislation/acts/1998-116.pdf; Criminal Procedure Act ss 20–22 and 27, https://www.justice.gov.za/legislation/acts/1977-051.pdf; Firearms Control Act ss 102 and 110, https://www.saps.gov.za/resource_centre/acts/downloads/juta/act60of2000.pdf.


**CI verification:** the complete topic 10(3)–(4) code and regression set at code commit `951b267f5cc3fa83db91336a010410c81aab96c9` passed the pinned Lean workflow in [run 50519880451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50519880451). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all passed. Earlier runs in this increment exposed stale predicate references, fixture elaboration and proof-unfolding errors; these were corrected in source and the final run passed without bypassing any check. Documentation-only commits following the verified code commit are not represented as exact-head CI-tested.


### Construction resolved: FCA s 110(1) is not itself a warrantless power

The earlier open item was framed inaccurately: the words “without a warrant” do **not** appear in FCA s 110(1). They appear in NI 7/1999 topic 10(4)(a), which cites FCA s 110(1). Section 110(1) says that CPA Chapter 2 applies, with the necessary changes, to entry of premises, search for and seizure of the listed firearm-control articles. It is an incorporation provision, not an independent exception to the Chapter's safeguards. FCA s 110(2) modifies the CPA s 20 article definition by adding the specified firearm/muzzle-loading-firearm/ammunition condition-and-danger ground; s 110(4) preserves powers conferred by other laws. The Constitutional Court has described s 110(1) as applying CPA Chapter 2 to firearm entry, search and seizure (*Minister of Police v Fidelity Security Services (Pty) Ltd* [2022] ZACC 16 at [63]).

The incorporated Chapter supplies distinct routes; they must not be collapsed:

- **CPA s 22:** warrantless search for a s 20 article with the required consent to search and seizure, or on reasonable grounds for both a warrant under CPA s 21(1)(a) and delay defeating the search. This is a search gateway, not the general forced-entry provision.
- **CPA s 25(1)–(2):** warrant-based premises entry on sworn information, either statutory substantive ground, territorial competence (subject to s 25(1A)), and a warrant still in force.
- **CPA s 25(3):** warrantless execution of the acts in s 25(1)(i)–(iii) only where the police official has reasonable grounds to believe both that a warrant would issue under s 25(1)(a) or (b), and that delay would defeat its object. This is the specific Chapter 2 warrantless premises-entry route modelled for the no-warrant topic 10(4) action.

Consequently, NI topic 10(4)'s “without a warrant” description cannot itself supply authority. A no-warrant action must satisfy the applicable Chapter 2 gateway. Where premises entry is attempted without warrant, s 25(3)'s substantive and urgency conditions must be met; a s 22 search gateway is not silently treated as a substitute for s 25(3) entry authority. The Instruction's own reason-to-believe triggers and FCA s 102(1)(a)–(e) purposes do not automatically establish the separate s 25(3) warrant-availability and delay propositions. In particular, the FCA-added CPA s 20(d) article ground does not, by itself, prove the independent s 25(1)(a)/(b) premises nexus required by s 25(3).

This resolves the textual construction question. It does **not** pronounce that every NI 10(4) factual scenario meets s 22 or s 25(3): the member must establish the relevant statutory facts in the particular case. DVA s 3A remains a separate power with its own trigger and limited interrogation/statement purpose; FCA s 110(4) and CPA s 19 preserve other lawful powers but do not enlarge the Chapter 2 routes.

### Premises entry under CPA s 25 — FCA s 110(1) Chapter 2 integration

The model now separates the CPA s 25 premises-entry route from CPA s 22 warrantless search. NIChapter2Section25WarrantAssessment.Available requires issuance by a magistrate or justice, sworn information and either (a) reasonable grounds that internal security or maintenance of law and order is likely to be endangered by or in consequence of a meeting at the premises, or (b) reasonable grounds that an offence has been, is being or is likely to be committed, or that preparations/arrangements for an offence are being or are likely to be made there. Territorial competence is required, subject to s 25(1A)'s listed-offence exception; that exception does not waive the sworn-information or substantive-ground requirements. The s 25(3) warrantless route reuses the substantive and territorial grounds but does not demand an oath where no warrant application is made. It requires separate supported SAPS-member reasonable-belief assessments for both propositions in s 25(3): that a warrant would issue, and that delay would defeat its object. The article-at-premises condition for a s 20 search is separately represented by a supported SAPS-member reasonable-suspicion assessment. NIChapter2Section25Execution.PurposeCompliant requires an investigation/prevention purpose or a properly grounded s 20 article search; consequential seizure is conditional on that search and the article having been found through it. Entry must occur at a reasonable time. The s 25(2) warrant-in-force status is represented separately so an executed or cancelled warrant cannot support a fresh entry. For the National Instruction's expressly warrantless topic 10(4) action, only the s 25(3) branch can be used as an alternative no-warrant entry basis; the s 25(1) warrant branch remains a separate warrant-based entry route.

**Domestic Violence Act boundary:** this FCA s 110 / CPA Chapter 2 pathway is not DVA s 3A. The latter remains a separate, narrowly purposed private-residence entry power for interrogation and obtaining a statement in the specified violent-offence circumstances. Neither route is treated as enlarging the other's purpose or jurisdictional facts.

Primary sources: SAPS National Instruction 7/1999 V04.00, topic 10(4), printed p. 26, https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf; Criminal Procedure Act ss 20–22, 25 and 27, https://www.justice.gov.za/legislation/acts/1977-051.pdf; Firearms Control Act s 110, https://www.saps.gov.za/resource_centre/acts/downloads/juta/act60of2000.pdf; Domestic Violence Amendment Act 14 of 2021, s 6 (DVA s 3A), https://www.gov.za/documents/acts/domestic-violence-amendment-act-14-2021-english-afrikaans-28-jul-2022-0000.
