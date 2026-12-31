# Ontology of the Domestic Violence Act 116 of 1998

## 1. Purpose, scope and authority

This ontology models the concepts, actors, relationships, conduct, legal instruments, procedures, powers, duties, evidence, information systems and institutional accountability expressed in the **Domestic Violence Act 116 of 1998 (South Africa)** as represented by this repository's consolidated Markdown source.

It is a structured representation of that document, not an independent statement of South African law. The source file records that its consolidation is updated to **3 April 2024** and was last checked on **19 December 2026**. Section 6A is marked in the source as having a commencement date **to be proclaimed**. The source conversion itself warns that statutory wording has not been independently legally verified and that apparent source-text errors have been retained. Those qualifications apply equally to this ontology.

**Primary source:** [Domestic Violence Act 116 of 1998](../source/domestic-violence-act-116-of-1998.md).

### 1.1 Legislative purpose

The Act's stated purpose is to afford victims of domestic violence the maximum protection that the law can provide and to introduce measures ensuring that relevant organs of state give full effect to the Act. Its operative centre is the application for, issue, content, service, recording and enforcement of protection orders, together with connected protective, procedural and institutional measures. The long title and Preamble are interpretive context and Act-scope metadata, not free-standing powers, offences, remedies or actor-specific duties. The Preamble's references to the Constitution and named UN Conventions are recorded as interpretive referents; this ontology does not determine treaty status, direct effect or incorporation. The Arrangement of Sections is a navigation index inserted by Act 14 of 2021, not an additional set of operative rules.

The preamble situates the Act in relation to:
- domestic violence as a serious social evil occurring in a wide range of domestic relationships;
- the vulnerability of victims and the inadequacy of remedies previously available;
- constitutional rights to equality and freedom and security of the person; and
- South Africa's international commitments concerning violence against women and children, including the named UN conventions on discrimination against women and the rights of the child.

## 2. Ontological conventions

- **Class / concept:** a kind of thing recognised by the Act.
- **Individual / instance:** a particular person, court, application, order, incident, record or other occurrence.
- **Relationship:** a legally relevant association between concepts or instances.
- **Rule / constraint:** a condition, threshold, duty, power, prohibition, deadline or consequence expressed by the Act.
- **Section reference:** the statutory location in the source document; subsection and paragraph references are included where material.
- **Must / may / may not:** retain the Act's distinction between mandatory duties, discretionary powers and prohibitions. Do not normalize them into interchangeable permissions.

The ontology distinguishes a person's role in a particular proceeding from their general identity. One person may occupy more than one role, and roles are relational and context-dependent.

## 3. Core domain model

The principal conceptual chain is:

1. A **domestic relationship** connects a **complainant** and a **respondent**.
2. An alleged or established **act of domestic violence** is conduct by the respondent against the complainant, which may include conduct executed through a **third party actor**.
3. A complainant, or a permitted representative on the complainant's behalf, may make an **application for a protection order**.
4. A **court** considers the application and evidence and may or must issue an **interim protection order** or a **final protection order**, depending on the statutory conditions.
5. A protection order may impose prohibitions, conditions, obligations and other directions under section 7.
6. The order is served, recorded, supported by a warrant of arrest, and enforced through the statutory mechanisms.
7. Functionaries, police, court personnel, service providers and state institutions have duties that support protection, reporting, adjudication, service delivery, information handling and accountability.

## 4. Persons, roles and protected interests

### 4.1 Principal proceeding roles

| Concept | Definition / role in the Act | Key relations |
|---|---|---|
| **Complainant** | A person who is or has been in a domestic relationship with a respondent and who is or has been subjected, or allegedly subjected, to domestic violence; includes any child in the complainant's care. | Has a domestic relationship with respondent; is the person to be protected; may apply personally or through an eligible applicant. |
| **Respondent** | A person who is or has been in a domestic relationship with a complainant and who has or allegedly has committed domestic violence against the complainant, personally or by using a third party actor. | Alleged/actual perpetrator in the application; subject to protection-order terms and enforcement. |
| **Related person** | A member of the complainant's family or household, or a person in a close relationship with the complainant. | May be threatened, harmed, monitored or otherwise implicated in conduct relevant to the complainant; safety and identifying details may be protected. |
| **Third party actor** | A person who is not and has not been in a domestic relationship with the complainant, who conspired with, was procured by, or was used by the respondent to commit domestic violence, and who committed or allegedly committed the act or aided or allegedly aided the respondent. | Acts at the respondent's instigation or with the respondent's use; the respondent is treated as having personally committed the act for this Act. |
| **Witness** | A person whose evidence, or whose book, document or object, appears essential to a just decision; may be subpoenaed or warned to remain. | Supplies evidence; can be required to attend and remain; non-compliance may be an offence. |
| **Child** | A person under 18 years. | May be a complainant; may apply without parental consent or assistance; may be a child in the complainant's care or affected by proceedings; child welfare and best interests inform specified powers. |
| **Person with a disability** | A person whose ability to function or perform daily activities is moderately to severely limited by a physical, sensory, communication, intellectual, mental or psychological impairment. | May be a complainant; triggers specified reporting, service, risk-assessment and support provisions. |
| **Older person** | The Act uses this class in its reporting and protection provisions and refers to the Older Persons Act for elder abuse. | May be a complainant; subject of mandatory reporting in section 2B and functionary duties in section 2A. |
| **Care giver** | A person over 18 who, in relation to a child, person with a disability or older person, takes responsibility for meeting daily needs or is in substantial contact with that person. | Has a care relationship with a protected/vulnerable person; is also a defined type of functionary. |

### 4.2 Domestic relationship

A domestic relationship is a relationship between complainant and respondent arising where they:

1. are or were married, including under any law, custom or religion;
2. live or lived together in a relationship in the nature of marriage, whether or not married or able to marry, and whether of the same or opposite sex;
3. are parents of a child or have or had parental responsibility for that child, whether or not simultaneously;
4. are family members related by consanguinity, affinity or adoption;
5. are or were engaged, dating or in a customary relationship, including an actual or perceived romantic, intimate or sexual relationship of any duration; or
6. are or were in a close relationship and share or shared the same residence.

**Close relationship** is assessed by the court with regard to degree of trust, dependence and commitment, duration, frequency of contact, and intimacy. These are assessment criteria, not a checklist that the text makes cumulatively mandatory.

### 4.3 Other defined professional and institutional roles

- **Functionary:** a medical practitioner, social worker, educator or care giver; health-care personnel whose category/class is designated by the Director-General: Health under section 18B; an official employed by a public health establishment whose category/class is so designated; or another person designated by the Minister by Gazette notice under section 2A(1). The two section 18B categories are conditional, not automatic.
- **Medical practitioner:** a person registered under the Health Professions Act 1974.
- **Health care personnel:** personnel under the National Health Act 2003 who belong to a category or class designated as functionaries by a section 18B directive.
- **Official in the employ of a public health establishment:** an employee of such an establishment who belongs to a category or class designated by the Director-General: Health under section 18B.
- **Educator:** a person who teaches, educates or trains others, or provides professional educational services (including professional therapy and educational psychological services) at the statutory classes of public/independent schools, public/private colleges, qualifying further-education institutions or public/private higher-education institutions. A person appointed exclusively to perform extracurricular duties is expressly included.
- **Social worker:** a person registered under section 17 of the Social Service Professions Act 1978.
- **Member of the South African Police Service (SAPS):** a member as defined in the South African Police Service Act 1995.
- **Peace officer:** a peace officer as defined in the Criminal Procedure Act 1977.
- **Clerk of the court:** a clerk appointed under section 13 of the Magistrates' Courts Act 1944, including an assistant clerk so appointed.
- **Sheriff:** a sheriff appointed under section 2(1), or an acting sheriff appointed under section 5(1), of the Sheriffs Act 1986.
- **Director-General:** Director-General: Justice and Constitutional Development.
- **Minister:** the Cabinet member responsible for administration of justice. Under s 2A(1), that defined office-holder may designate an otherwise-unenumerated person by Gazette notice through either a person-class/category route or an employment-by-entity-class/category route. The actor link is effective-dated and does not itself assert that a real designation notice exists.
- **Electronic communications service provider (ECSP):** a person or entity licensed or exempted under Chapter 3 of the Electronic Communications Act 2005 to provide a qualifying DVA electronic communications service. The service must consist wholly or mainly of conveyance over an electronic communications network; broadcasting services are excluded. The DVA expressly includes a computer system in the network concept.
- **Administrator of the integrated electronic repository:** a fit and proper person appointed or designated by the Director-General, with the expertise, experience, conscientiousness and integrity specified in section 6A; accountable to the Director-General.



### 4.4 Emergency monetary relief

The definition has two branches: (1) compensation for enumerated monetary losses suffered before or at the time of issue of a protection order as a result of domestic violence; and (2) maintenance for a child, person with a disability or older person in the complainant's care, where the respondent has a duty of care, pending finalisation of Maintenance Act proceedings. The compensation heads include earnings, medical/optical/dental and related expenses, relocation/accommodation, household necessities, education, transport, and psychosocial services/counselling. The formal model preserves the distinct predicates and does not determine quantum or the court's separate power to grant relief.

## 5. Domestic violence: conduct taxonomy

The defined concept **domestic violence** includes the listed statutory categories, each subject to its own constituent qualifiers. The concluding harm / reasonable-belief threshold is attached to residual paragraph (j) only; it is not a free-standing condition for paragraphs (a)–(i).

### 5.1 Enumerated forms

1. **Physical abuse**
   - physical violence or threats of physical violence;
   - deprivation of liberty or threats to deprive liberty;
   - non-consensual administration, attempted administration or threatened administration of specified drugs, scheduled substances or other harmful substances that affect or may affect judgment or decision-making or harm health or wellbeing;
   - withholding or threatening to withhold medication.

2. **Sexual abuse**
   - conduct abusing, humiliating, degrading or otherwise violating the complainant's sexual integrity;
   - whether or not the conduct constitutes a sexual offence under the Criminal Law (Sexual Offences and Related Matters) Amendment Act 2007.

3. **Emotional, verbal or psychological abuse**
   - degrading, manipulating, threatening, offensive, intimidating or humiliating conduct causing mental or psychological harm;
   - includes insults, ridicule, name-calling, threats of emotional pain, obsessive possessiveness or jealousy seriously invading privacy/liberty/integrity/security, specified property damage, harm or threats to animals whose welfare affects the complainant, non-consensual disclosure or threatened disclosure of sexual orientation or other private information, threats involving death/injury/property damage to another person, and threats of suicide or self-harm.

4. **Economic abuse**
   - deprivation of resources legally due or required by necessity, including specified household, housing and education expenses;
   - unauthorised disposal of household effects or property in which the complainant has an interest;
   - unauthorised use of complainant's financial resources;
   - coercion to relinquish control of assets or income, or to sign a document enabling another person to manage the complainant's finances.

5. **Intimidation**
   - violence or property damage, threats thereof, deprivation or threatened deprivation of liberty, or electronically conveyed threats inducing fear of violence or property damage;
   - the conduct must be intended to compel the complainant to do something they may lawfully abstain from, or abstain from something they may lawfully do.

6. **Harassment**
   - unreasonable following, watching, stalking, pursuing or accosting the complainant or a related person;
   - unreasonable loitering near places where the complainant or related person resides, works, does business, studies or happens to be, where the statutory fear is inspired;
   - repeated electronic-service contact, whether or not conversation or information results;
   - repeated delivery or placement of packages, communications or objects;
   - unauthorised access to communications or electronic communications;
   - non-consensual monitoring or tracking of movements, activities or interpersonal associations, including by technology;
   - unauthorised entry into complainant-exclusive parts of a shared residence or other property;
   - unreasonable interference with property exclusively used by or possessed by the complainant;
   - disclosure to the complainant, or causing receipt by the complainant, of specified abusive, degrading, offensive, humiliating, sexually violating or fear-inducing communications;
   - disclosure or making available to another person of communications concerning the complainant with specified private, sexually violating, abusive, degrading, offensive, humiliating or fear-inducing content.

7. **Sexual harassment**
   - unwelcome sexual attention where the respondent knows or ought reasonably to know it is unwelcome;
   - unwelcome explicit or implicit behaviour, suggestions, gestures, remarks or communications, including electronic communications, of a sexual nature or concerning the complainant's or a related person's sexual orientation, gender or gender expression, which offends, intimidates or humiliates;
   - implied or expressed promise of reward for compliance with a sexually oriented request;
   - implied or expressed threat of reprisal, or actual reprisal, for refusal of a sexually oriented request.

8. **Related person abuse**
   - threats to the complainant of violence against or property damage to a related person;
   - threats to a related person of violence against or property damage to that person;
   - threats to a related person of violence against or property damage to the complainant;
   - violence against or property damage to a related person;
   - where the actions can in the circumstances be regarded as causing harm to the complainant.

9. **Spiritual abuse**
   - advocating hatred against the complainant because of religious or spiritual beliefs where this constitutes incitement to harm;
   - preventing exercise of constitutional freedoms of conscience, religion, thought, belief and opinion, including external manifestation of convictions;
   - manipulating religious or spiritual convictions to justify or rationalise abuse.

10. **Damage to property**
    - wilful damage or destruction, or threats to damage or destroy, property belonging to, possessed or controlled by the complainant, or in which the complainant has a vested interest.

11. **Elder abuse**
    - abuse of an older person as contemplated in section 30(2) of the Older Persons Act 2006, occurring within a domestic relationship.

12. **Coercive behaviour**
    - compelling or forcing the complainant to abstain from doing anything they have a lawful right to do, or to do anything they have a lawful right to abstain from doing.

13. **Controlling behaviour**
    - behaviour having the effect of making the complainant dependent on or subservient to the respondent, including isolation from support, exploitation of resources/capacities for personal gain, deprivation of means of independence/resistance/escape, and regulation of everyday behaviour.

14. **Exposing a child to domestic violence**
    - intentionally causing a child to see or hear domestic violence, or to experience its effects.

15. **Unauthorised entry**
    - entry without consent into the complainant's permanent or temporary residence where the parties do not share it; or into the complainant's workplace or place of study where the parties do not share that workplace or place of study.

16. **Residual conduct**
    - other intimidating, threatening, abusive, degrading, offensive or humiliating behaviour towards the complainant, where it harms or inspires the reasonable belief that harm may be caused.

### 5.2 Related concepts that must not be collapsed

- **Communication** (for the harassment definition) is a means of imparting information or ideas, including letters, texts, photos, video and audio recordings, but excludes an electronic communication.
- **Electronic communication** is an electronic representation of information disclosed through an electronic communications service; it includes voice, sound, data, text, video, animation, visual and moving images, and real, simulated or manipulated pictures, or parts/combinations thereof.
- **Disclose by means of an electronic communications service** includes sending to an intended or other recipient, storing on a network where view/copy/download is possible, or making available a link to such stored content.
- **Electronic communications identity number** is a technical identification label representing the origin or destination of electronic communication.
- **Electronic communications network** has the meaning in the Electronic Communications Act 2005 and includes a computer system.
- **Electronic communications service** conveys electronic communication over an electronic communications network, excluding broadcasting services.
- **Host** (section 5B(12)) means storing electronic communication on a network used to provide an electronic communications service, where it can be viewed, copied or downloaded.

These terms are related but not synonymous: content, communication channel/service, network, provider, identity number, disclosure act and hosting are distinct ontology nodes.

## 6. Places, property, objects and protected interests

- **Residence:** any part of a structure used as a natural person's residence, including buildings, houses, rooms, sheds, huts, tents, mobile homes, caravans, boats or other places, whether or not others also occupy it.
- **Joint residence / shared residence:** a residence shared by complainant and respondent; relevant to safety monitoring notices, exclusion conditions, entry and service.
- **Complainant-exclusive area/property:** a part of a joint residence used exclusively by the complainant, or other property of the complainant; relevant to harassment.
- **Workplace / place of study / place of business:** relevant to domestic-relationship jurisdiction, unauthorised entry, harassment, protection-order restrictions and service.
- **Property interest:** ownership is not the only relevant connection; possession, control or a vested interest may bring property within the damage-to-property definition.
- **Weapon:** (a) airgun, ammunition, imitation firearm, muzzle-loading firearm, firearm or handgun as defined in the Firearms Control Act 2000; or (b) another object likely to inflict grievous bodily harm or a dangerous wound if used to commit assault.
- **Household pet / other animal:** an animal whose welfare affects the complainant's wellbeing may be relevant to emotional, verbal or psychological abuse.
- **Personal property:** property which may be collected with police assistance under a protection-order condition.

## 7. Legal instruments and records

### 7.1 Protective and procedural instruments

- **Application for protection order:** prescribed-form application to a court, ordinarily ex parte at initiation; may be lodged with the clerk or electronically, with a direct-to-court route for urgent applications outside ordinary court hours / on non-court days.
- **Supporting affidavit:** affidavit by a person with knowledge of the matter accompanying an application or safety-monitoring application.
- **Interim protection order (IPO):** order under section 5(2), issued without prior notice to the respondent where prima facie evidence of domestic violence, harm or possible harm, and immediate necessity for protection are established.
- **Final protection order (FPO):** order under section 6 following the statutory non-appearance or hearing pathways and applicable evidential test.
- **Protection order:** an order issued under section 5 or 6; in section 6 the term excludes an interim protection order.
- **Domestic violence safety monitoring notice:** notice under section 4A authorising specified police safety-monitoring activity in relation to a complainant and respondent sharing a joint residence.
- **Warrant of arrest:** authorised when an IPO or FPO is issued; execution is suspended subject to compliance with section 7 terms, and the warrant remains in force unless the protection order is set aside or the warrant is cancelled after execution.
- **Notice to appear:** written notice handed to respondent where police consider arrest grounds insufficient after a reported breach, requiring appearance before court on specified charge/date/time.
- **Court direction:** includes directions to an ECSP to furnish particulars, and other directions made under the Act.
- **Subpoena:** compels witness attendance or production of a book, document or object.
- **Return date:** date specified in an IPO or notice for respondent to show cause, or for the matter to proceed.
- **Return of service:** record confirming service of documents.
- **Affidavit / declaration / oral evidence / record:** evidentiary forms recognised in proceedings.
- **Directives:** instruments issued under sections 6A, 18A and 18B, and relevant national instructions/policy directives under section 18.
- **Regulations:** subordinate rules made under section 19; “this Act” includes the regulations.
- **Prosecution policy and policy directives:** instruments determined/issued by the National Director of Public Prosecutions under section 18(2).
- **National instructions:** instructions issued by the National Commissioner of SAPS under section 18(3), including instructions for safety monitoring under section 4A(12).
- **Law report:** bona fide report of proceedings that does not identify parties or witnesses, within section 11(2)(b).

### 7.2 Repository and case records

The integrated electronic repository for domestic violence protection orders is a statutory information system which the Director-General must develop, establish and maintain (section 6A). Its conceptual contents include, where specified:
- applications and supporting affidavits;
- other prescribed application information;
- interim and final protection orders;
- warrants of arrest;
- returns of service;
- written notice of an anticipated return date;
- safety-monitoring applications and notices;
- returns of service of safety-monitoring notices on respondent and station commander;
- other prescribed information.

The repository ontology also includes:
- **capture:** storing documents in the manner and format provided by section 6A directives;
- **administrator:** responsible for repository administration, management and administrative control, directive compliance, and accountable to the Director-General;
- **authorised party:** a person or class authorised to access repository documents/records by directive;
- **interface:** specified interface between repository and authorised parties;
- **information security:** standards governing security of the repository;
- **retention and production:** secure retention and later production of records required for Act purposes;
- **processing:** processing of information through the repository.

The Act's text assigns repository governance and detailed technical/access/security rules to directives; this ontology does not invent those specifications.

## 8. Court, jurisdiction and adjudication

### 8.1 Court

For this Act, **court** means a magistrate's court for a district contemplated in the Magistrates' Courts Act 1944. The court receiving a section 4(1) application must satisfy that defined class; the application/qualified-court identity and district are correlated in `Section4CourtDefinitionLink`. This does not itself establish territorial jurisdiction, which remains a separate application assessment. The court is the decision-maker for applications, orders, evidence, conditions, service directions, costs, variation, setting aside and related determinations.

### 8.2 Jurisdiction

A court in an area has jurisdiction if:
- the complainant permanently or temporarily resides, studies, carries on business or is employed there;
- the respondent permanently or temporarily resides, studies, carries on business or is employed there; or
- the cause of action arose there.

No specific minimum period is required for the residence/study/business/employment connections in section 12(1)(a) or (b). A protection order is enforceable throughout the Republic.

### 8.3 Evidence and standards

- The court may consider additional evidence, including oral evidence or affidavits, under section 5(1) and section 4A.
- Supporting affidavits may accompany applications.
- A child-welfare investigation may, where circumstances permit, be undertaken by a Family Advocate or designated social worker under section 5(1A).
- Interim-order threshold: prima facie evidence of respondent's commission/commission-in-progress, complainant suffering or likely to suffer harm, and immediate necessity of the order (section 5(2)).
- Final-order pathway after an opposed hearing: finding on a balance of probabilities that the respondent committed or is committing domestic violence (section 6(2), (4)).
- In the specified non-appearance pathway following an interim order, the court must be satisfied of proper service and prima facie evidence (section 6(1)).
- In the no-interim-order pathway, after proper service and hearing, the court applies the balance-of-probabilities test (section 6(1A)).
- A court may subpoena witnesses or production of material essential to a just decision (section 5A).
- Information supplied by an ECSP under section 5B forms part of evidence the court may consider.

### 8.4 Existing and reciprocal orders

Before issuing an IPO or FPO, the court must establish whether another order against either party may bear on the application. Pending applications between the same parties must be dealt with together, with an adjournment for a section 6 hearing and directions on notification/service. Existing orders must be recorded and ordinarily not contradicted by a new order. Urgent relief may nevertheless be issued notwithstanding another order, for a limited period that affords an opportunity to seek amendment, variation or setting aside of the other order (section 5C).

## 9. Procedural lifecycle

This is a conceptual lifecycle, not a claim that every matter follows every branch.

### Stage A — Incident, disclosure or suspicion
1. An incident or alleged incident of domestic violence occurs or is reported.
2. SAPS assistance duties arise at the scene, as soon as reasonably possible thereafter, or when the incident is reported (section 2).
3. A peace officer may or must arrest without warrant in the circumstances and on the thresholds set out in section 3.
4. SAPS may enter a private residence without warrant for the limited evidence-gathering purpose and subject to the conditions in section 3A.

### Stage B — Reporting and protective referral
1. Functionary obtains information in course of duties and reasonably believes/suspects that a child, person with a disability or older person may be a complainant: section 2A process applies.
2. In other circumstances, an adult who knows, believes or reasonably suspects domestic violence against a child, person with a disability or older person must report as soon as possible: section 2B.
3. Reports use prescribed form/manner and set out grounds.
4. Good-faith reporting protections and confidentiality apply as specified; failure to comply with section 2B(1) is an offence.
5. Functionaries conduct risk assessments and may provide or refer for services under section 2A and directives under section 18B.

### Stage C — Application
1. Complainant may apply ex parte in prescribed form/manner (section 4).
2. A functionary or person with a material interest in complainant wellbeing may apply on complainant's behalf, ordinarily with written consent; statutory exceptions apply for a child where the court considers it in the child's best interests, or a person unable to provide required consent.
3. A child, or a person on behalf of a child, may apply without parent/guardian/other-person consent or assistance.
4. Supporting affidavits may accompany the application.
5. The clerk captures the application and related materials in the repository and immediately submits the specified application materials to the court.
6. If urgent harm may occur without immediate consideration, court may consider outside ordinary court hours or on a non-court day.

### Stage D — Safety monitoring branch
A complainant sharing a joint residence with respondent may apply for a safety-monitoring notice simultaneously with the protection-order application, in the pre-final-order interval where no interim order has issued, or while an IPO/FPO is in force. The prescribed-form condition applies only to the last route. The court may issue a notice only on sworn/affirmed information and the two court-attributed grounds; satisfying the gateway does not compel issue. An issued notice is linked to prescribed service on both the station commander and respondent, clerk notification/capture, any specified monitoring terms and execution, and the expiry report. If entry resistance is overcome by force, actual resistance and reasonable necessity are both required. The electronic-contact annexure is not disclosed to respondent.

### Stage E — Consideration and interim stage
1. Court considers application as soon as reasonably possible and may receive additional evidence.
2. Where circumstances permit, court may cause child-welfare investigation.
3. If section 5(2) thresholds are met, court must issue an IPO notwithstanding lack of prior notice to respondent.
4. If no IPO is issued, respondent is served with application and notice to show cause on return date.
5. Service, complainant notification and repository capture follow statutory steps.
6. Return date may not be less than 10 days after service, subject to respondent's ability to anticipate it on at least 24 hours' written notice.
7. IPO takes effect when its existence and content are served on respondent and remains in force until set aside by a competent court.

### Stage F — Electronic communication evidence/removal branch
Where it is necessary to determine whether an electronic communication used to commit domestic violence was disclosed by respondent:
1. Court may adjourn and direct a believed-capable ECSP to provide prescribed particulars by affidavit.
2. Provider has five ordinary court days, subject to statutory extension/cancellation applications.
3. Provider may seek extension or cancellation on the stated grounds; court considers and decides.
4. Provider must notify respondent within 48 hours after furnishing information.
5. Information furnished forms part of evidence the court may consider.
6. If a protection order issues, court must simultaneously order the relevant hosting/disclosing provider to remove the communication or disable access immediately.
7. Provider may apply within 14 days to set aside or amend that removal/access-disabling order.
8. Provider non-compliance and specified false statements are offences.
9. Costs/tariffs are governed by section 5B(9)-(10) and section 15(2).

### Stage G — Final hearing and order
1. Respondent may appear to oppose or fail to appear.
2. The court applies the appropriate service and evidential pathway under section 6.
3. The court must extend the IPO in specified non-appearance scenarios; may discharge it in the stated circumstances.
4. The court may manage disputed facts, extend the IPO, and regulate questioning/cross-examination as specified.
5. On the applicable statutory finding, the court issues an FPO.
6. The original order is served on respondent; certified copy and warrant are served on complainant; copies are forwarded to the complainant's chosen police station; records are captured.
7. FPO takes effect when existence and content are served on respondent and remains in force until set aside; noting an appeal does not automatically suspend execution, subject to statutory qualifications.

### Stage H — Content, enforcement and ancillary action
1. Section 7 prohibitions/conditions/obligations may restrict conduct, entry, residence access, communications and other specified acts.
2. Court may order additional protective measures, personal-property collection assistance, rent/mortgage obligations, emergency monetary relief, child-contact restrictions/conditions and specified referral for substance-abuse enquiry.
3. Court must authorise a warrant of arrest when issuing an IPO/FPO; execution is suspended while respondent complies with order terms.
4. On alleged breach, complainant may present warrant and affidavit to SAPS. Depending on reasonable grounds and risk of harm, member must arrest or issue notice to appear.
5. Court may order seizure of weapons on statutory grounds; firearm fitness process may follow.
6. Protection orders are enforceable throughout South Africa.

### Stage I — Variation, review and conclusion
1. Complainant or respondent may apply on written notice to vary or set aside an FPO.
2. Court requires material change, good cause and proper service; complainant's application must be free and voluntary.
3. Appeal and review are governed by the Magistrates' Courts Act 1944 and Superior Courts Act 2013.
4. The FPO remains in force until set aside; appeal does not itself suspend execution.
5. The Act preserves specified prior proceedings/orders under the repealed provisions of the Prevention of Family Violence Act 1993.

## 10. Protection-order content model

A section 7 order can express one or more of the following:

### 10.1 Prohibitions
- committing or attempting domestic violence;
- enlisting another person's help to commit domestic violence;
- entering a shared residence, where the statutory best-interests condition is met;
- entering a specified part of a shared residence;
- entering complainant's residence;
- entering complainant's workplace or place of study;
- preventing complainant from entering or remaining in a shared residence or specified part;
- disclosing specified electronic communications or making specified communications available;
- committing another act specified in the order.

### 10.2 Additional conditions and positive obligations
- a discretionary order under s 7(2)(a)(i) to seize a defined weapon in the respondent's possession or control, where reasonably necessary; the weapon must satisfy one of the s 1 definition limbs and the condition's respondent/item identities must match. Actual seizure and the s 9 custody process remain separate events;
- police accompaniment to collect personal property;
- respondent's rent or mortgage payment obligations in the specified shared-residence exclusion context;
- emergency monetary relief for monetary losses and specified maintenance pending maintenance proceedings;
- child contact refusal or conditional contact where in the child's best interests;
- referral/order to appear for a substance-abuse enquiry in the circumstances in section 7(4A);
- any further conditions reasonably necessary to protect and provide for complainant's safety, health or wellbeing.

### 10.3 Privacy and non-disclosure
The complainant's and related person's physical, home, study and work addresses/contact details are omitted unless necessary to the order's terms. The court may give protective directions. Where complainant or related person is a child, the specified addresses must not be disclosed until a children's court inquiry has been held.

## 11. Arrest, weapons and enforcement

### 11.1 Arrest at incident
- Section 3(1): peace officer **may** arrest without warrant on reasonable suspicion, assessed by that attending peace officer, of respondent committing domestic violence constituting an offence.
- Section 3(2): peace officer **must** arrest without warrant where, at the scene, reasonable grounds support belief respondent committed domestic violence constituting an offence containing an element of violence against complainant.
- These are distinct thresholds and must not be conflated.

### 11.2 Warrant and alleged breach
- Court authorises warrant upon issuing IPO/FPO.
- Warrant execution is suspended subject to compliance with section 7 terms.
- On complainant's warrant and affidavit alleging breach, the SAPS member assesses whether there are reasonable grounds to suspect that the complainant is suffering or may suffer harm, taking into account all four statutory factors: risk to safety/health/wellbeing/property, seriousness, time elapsed and prior harm in the domestic relationship.
- The member's assessment has one of two exclusive outcomes: reasonable grounds to suspect harm, which requires immediate arrest; or insufficient grounds for arrest, which requires the prescribed written notice and immediate handoff/forwarding steps. These are not independent Boolean decisions.
- Member must inform complainant of right to lay a criminal charge, if applicable, and explain how.

### 11.3 Weapon seizure
The court must order SAPS seizure of a weapon specified in the order if evidence satisfies either:
- respondent threatened or expressed intention to kill/injure self, a person in the domestic relationship, a related person or any other person, whether or not using the weapon; or
- possession is not in the best interests of respondent or another person in the domestic relationship because of respondent's state of mind/mental condition, inclination to violence, or use/dependence on intoxicating liquor or drugs.

Firearms and other defined weapons have different custody/return/forfeiture pathways under section 9. A final protection order triggers specified notification and firearm-fitness steps under the Firearms Control Act 2000.

## 12. Electronic communications evidence and provider obligations

This subdomain connects domestic violence, electronic communications, evidentiary attribution and remedial removal.

### 12.1 Distinct entities
- electronic communication (content);
- disclosure (act of sending, storing accessibly, or linking);
- electronic communications identity number (origin/destination label);
- sender / assigned identity-number holder / recipient;
- electronic communications network;
- electronic communications service;
- hosting provider;
- disclosing provider;
- electronic communications service provider;
- court direction;
- provider affidavit and particulars;
- removal or access-disabling order;
- respondent notification;
- provider compensation tariff and costs;
- offence for non-compliance / false statement.

### 12.2 Particulars which may be sought
The court direction may seek:
- identity number from which communication originated;
- assigned person's name, surname, identity number and address;
- information indicating whether communication was or was not sent from one identity number to another;
- information assisting identification of discloser or provider serving that person;
- information assisting identification of provider hosting or used to disclose the communication;
- provider assessment of ability to remove the communication/link or disable access.

The Act does not make the provider's information automatically conclusive: it is evidence for the court to consider.

## 13. Duties, powers and accountability

### 13.1 SAPS and peace officers
- SAPS assistance and rights-information duties (s 2).
- Arrest powers/duties (s 3).
- Evidence-gathering entry power under specified conditions (s 3A).
- Safety-monitoring execution under notice and national instructions (s 4A).
- Enforcement of breach and complainant information duties (s 8).
- Weapon seizure and firearm-related actions (s 9).
- National instructions; non-compliance constitutes misconduct and may trigger disciplinary proceedings and reporting (s 18).

### 13.2 Functionaries and adult reporters
- Functionary designation (s 2A(1)).
- Functionary reporting duty for suspected child, disabled or older complainant (s 2A(2)).
- Functionary risk assessment and possible service/referral (s 2A(2)).
- Good-faith immunity and confidentiality (s 2A(3)).
- Adult mandatory reporting in other circumstances for child, disabled or older complainants (s 2B(1)-(3)).
- Failure to report under s 2B(1) is an offence (s 2B(4)).

### 13.3 Court clerks and service officers
- Application intake, information about relief/criminal complaint, repository capture and submission (s 4).
- Notices and notification to parties; service arrangements and returns; repository capture (ss 5, 6).
- Safety-monitoring application processing, notification, certified copies, capture and reports (s 4A).
- Service by clerk, sheriff or peace officer; alternative service by court order where prescribed service cannot be effected (s 13).
- Directives and disciplinary provisions for clerks (s 18A).

### 13.4 Courts
- Adjudicate, receive evidence, issue orders and notices, regulate hearings, protect privacy, determine jurisdiction and service, order costs, vary/set aside orders, and exercise powers under sections 4–16.
- Must establish relevant existing orders/applications before issuing orders (s 5C).
- Must authorise warrant upon issuing IPO/FPO (s 8).
- Must order weapon seizure when s 9 conditions are met.
- May not refuse relief merely because another legal remedy exists (s 7(7)(a)).

### 13.5 ECSPs
- Furnish specified particulars by affidavit when directed (s 5B).
- May seek extension/cancellation on statutory grounds.
- Notify respondent within 48 hours after furnishing particulars.
- Comply with removal/access-disabling orders and variations.
- Update provider particulars for the Director-General's list.
- Non-compliance and material false statements attract offence provisions.

### 13.6 Executive, prosecutorial and oversight institutions
- Director-General: repository, administrator, directives for repository, clerk directives, and coordination functions specified by the Act.
- Minister: regulations, specified directives submission, tariffs, and statutory consultation/oversight functions.
- National Director of Public Prosecutions: prosecution policy and directives in consultation with Minister and after consultation with Directors of Public Prosecutions.
- National Commissioner of SAPS: national instructions and reporting.
- Civilian Secretariat for Police Service: receives reports of SAPS non-compliance, reports to Parliament and may direct otherwise in a particular disciplinary case.
- Directors-General of Health, Social Development, Basic Education, Higher Education and Training, and Communications and Digital Technologies: section 18B directives with specified consultations.
- Information Regulator: consulted on repository directives.
- Parliament: receives policies, instructions, directives, regulations and periodic accountability reports as specified.
- Legal Aid South Africa: consulted on regulations for legal aid in appropriate cases.
- Accredited shelters and public health establishments: part of the support/referral service ecosystem.

## 14. Procedure safeguards, costs and confidentiality

- **Ex parte initiation:** application may be brought without prior notice to respondent.
- **Notice and opportunity to respond:** service and return-date process provides respondent opportunity to show cause and oppose.
- **Legal representation:** any party may be represented. **Appeal/review:** the appeal and review provisions contemplated in both the Magistrates' Courts Act 1944 and Superior Courts Act 2013 apply to proceedings under the DVA; this is a bounded incorporation, not a formalisation of either external Act.
- **Witness support:** court may subpoena; non-compliance is criminalised.
- **Attendance restrictions:** proceedings are limited to specified participants and support persons, subject to court discretion and interests of justice.
- **Publication prohibition:** no person may publish information that might directly or indirectly reveal a party's identity; court may prohibit publication of other information, subject to the bona fide anonymised law-report exception.
- **Service:** immediate service at residence or business/employment/study place in prescribed manner; special personal service rules where parties share residence; alternative manner may be ordered.
- **Financial assistance:** regulations must provide for State assistance to complainant/respondent unable to pay service fees; section 19 allows regulations for witness assistance and legal aid in appropriate cases.
- **Costs:** section 15(1) permits a conduct-based costs order against any party where the court is satisfied of frivolous, vexatious or unreasonable conduct. Under s 15(2), issue of a final protection order requires a costs order against the respondent; the four enumerated service/section 5B heads are included where costs under those heads were incurred. This is distinct from the discretionary misconduct gateway.
- **Privacy:** sensitive addresses/contact details omitted or protected as provided by section 7(5); repository access/security/retention governed by directives.

## 15. Offences and consequences

The Act creates or recognises offences for:
- contravening a section 7 prohibition, condition, obligation or order;
- contravening the party-identity publication prohibition in section 11(2)(a);
- failing to comply with a publication direction under section 11(2)(b);
- wilfully making a materially false statement in the specified affidavit or declaration;
- failure to attend/remain/produce material when subpoenaed or warned under section 5A;
- ECSP/provider or employee failure to furnish information within the statutory period, material false statements, non-compliance with removal/access orders, or failure to notify respondent under section 5B;
- adult failure to report under section 2B(1);
- contravention of regulations where regulations create an offence.

Penalties differ by offence class and prior conviction. For s 17(1)(b), the identity-publication offence requires both information capable of identifying a party and publication; for s 17(1)(c), an issued s 11(2)(b) court direction and failure to comply are separate required facts. Paragraph (d) expressly requires a qualifying affidavit/declaration route, material falsity and wilfulness cumulatively. The model does not import paragraph (d)'s express wilfulness qualifier into paragraphs (b) or (c), and does not purport to exclude common-law fault. See [the section 17 publication-offence element audit](../source/section-17-publication-offence-elements.md). The ontology deliberately links each offence to its operative provision rather than treating all non-compliance as one generic offence.

Separate institutional consequences include:
- SAPS non-compliance as misconduct and possible disciplinary proceedings (s 18(4));
- directives requiring adequate disciplinary steps for clerk/functionary non-compliance (ss 18A(3), 18B(3)).

## 16. Costs, monetary relief and support services

### 16.1 Emergency monetary relief
Compensation for monetary losses suffered before or at issue of a protection order as a result of domestic violence, including loss of earnings; medical, optical, dental and related expenses; relocation/accommodation; household necessities; education; transport; psychosocial services and counselling. It also includes maintenance of a child, person with a disability or older person in complainant's care, to whom respondent owes a duty of care, pending finalisation of maintenance proceedings.

### 16.2 Other financial mechanisms
- rent/mortgage payment obligations in the shared-residence exclusion context;
- State assistance with service fees for parties without means;
- possible State payment of ECSP-related costs after the court's means inquiry, subject to section 15 and available resources;
- compensation tariffs for ECSP work;
- costs orders for frivolous, vexatious or unreasonable conduct;
- mandatory respondent costs for listed services where an FPO issues;
- legal aid at State expense in appropriate cases through regulations and consultation with Legal Aid South Africa.

### 16.3 Services and referrals
The Act's service ecosystem includes shelters, accredited shelters, public health establishments, medical treatment, social work, psychosocial services and counselling, relocation/accommodation assistance, risk assessment, child-welfare investigation and other services under section 18B directives.

## 17. External legal instruments referenced by the Act

These are dependencies, interpretive sources or statutes amended by the Act; their full content is not part of this ontology unless expressly incorporated by the Domestic Violence Act text.

| Instrument | Relationship to this Act |
|---|---|
| Constitution of the Republic of South Africa | Preambular rights context: equality; freedom and security of the person; conscience, religion, thought, belief and opinion. |
| Magistrates' Courts Act 1944 | Defines court/clerk; jurisdictional and procedural context; appeal/review framework. |
| Criminal Procedure Act 1977 | Defines peace officer; private-residence entry interaction; arrest and Schedule amendment. |
| Protection from Harassment Act 2011 | Concurrent/alternative relief against qualifying third party actor conduct; amended by Schedule. |
| Firearms Control Act 2000 | Weapon/firearm definitions, seizure, fitness assessment and Schedule amendment. |
| Electronic Communications Act 2005 | Defines electronic communications network/service/provider framework. |
| Protection of Personal Information Act 2013 | Information Regulator consulted on repository directives. |
| National Health Act 2003 | Defines health care personnel/public health establishment. |
| Older Persons Act 2006 | Source for elder-abuse concept and older-person protection. |
| Children's Act 2005 | Designated social worker and child-care/protection investigation. |
| Mediation in Certain Divorce Matters Act 1987 | Family Advocate investigation concerning child welfare. |
| Maintenance Act 1998 | Maintenance proceedings and interim maintenance-related relief. |
| South African Police Service Act 1995 | SAPS member definition, instructions and misconduct context. |
| Civilian Secretariat for Police Service Act 2011 | Establishes Secretariat and oversight role. |
| National Prosecuting Authority Act 1998 | Director of Public Prosecutions and National Director framework. |
| Superior Courts Act 2013 | Appeal/review framework; amended by Schedule. |
| Health Professions Act 1974 | Medical practitioner registration. |
| Social Service Professions Act 1978 | Social worker registration. |
| Sheriffs Act 1986 | Sheriff appointment. |
| Drugs and Drug Trafficking Act 1992 | Referenced drug definition in physical abuse. |
| Medicines and Related Substances Act 1965 | Referenced scheduled-substance definition in physical abuse. |
| Criminal Law (Sexual Offences and Related Matters) Amendment Act 2007 | Referenced to clarify sexual abuse is not limited to conduct constituting a sexual offence. |
| Prevention of and Treatment for Substance Abuse Act 2008 | Respondent referral/enquiry mechanism under section 7(4A). |
| South African Schools Act 1996; Further Education and Training Colleges Act 2006; Higher Education Act 1997 | Institutional scope of educator definition. |
| Prevention of Family Violence Act 1993 | Specified provisions repealed; prior applications, proceedings and interdicts saved/deemed under this Act. |

## 18. Schedule: amendments to other laws

Section 20 and the Schedule amend:
1. **Criminal Procedure Act 1977:** section 40(1)(q), concerning warrantless arrest where a person is reasonably suspected of domestic violence as contemplated in section 1 and constituting an offence in terms of any law.
2. **Firearms Control Act 2000:** Schedule 2, item 7(e), concerning the Domestic Violence Act or Protection from Harassment Act.
3. **Protection from Harassment Act 2011:** section 1(2) and section 10(5)(a), concerning relief under the Domestic Violence Act and the interaction of protection-order remedies.
4. **Superior Courts Act 2013:** section 47(1), creating the stated exception for applications under the Domestic Violence Act in the provision concerning civil proceedings against judges.


### Section 1(2) third-party remedy relationships

- A **qualifying third-party actor** may be the respondent to a preserved Protection from Harassment Act remedy where the conduct would amount to DVA domestic violence if committed by a respondent and constitutes harassment under that Act.
- That paragraph (a) application may be made simultaneously with a DVA section 4 application.
- The paragraph (a) remedy and paragraph (c) personal attribution are distinct: the former preserves a route against the third-party actor under the PHA; the latter attributes third-party conduct to the respondent for DVA purposes.
- The ontology records the PHA harassment qualification as an external interface, not as an assertion that the PHA has been formalised here.

## 19. Principal relationship inventory

The following predicates form a practical graph vocabulary for indexing, cross-linking and knowledge representation:

| Subject | Relationship | Object / target | Source anchor |
|---|---|---|---|
| Complainant | hasDomesticRelationshipWith | Respondent | s 1 |
| Domestic relationship | may ariseFrom | Marriage, cohabitation, parenthood, family tie, engagement/dating/customary relationship, qualifying close relationship | s 1 |
| Respondent | commitsOrAllegedlyCommits | Act of domestic violence | s 1 |
| Respondent | uses | Third party actor | s 1(1), (2) |
| Third party actor | commitsOrAids | Act of domestic violence | s 1 |
| Complainant | mayBeProtectedBy | Protection order | ss 4–7 |
| Applicant-on-behalf | appliesFor | Protection order | s 4(3) |
| Child | mayApplyFor | Protection order | s 4(4) |
| Court | hasJurisdictionBy | Complainant/respondent territorial connection or cause of action | s 12 |
| Court | considers | Application and evidence | ss 5–6 |
| Court | issues | Interim/final protection order | ss 5–6 |
| Protection order | imposes | Prohibition/condition/obligation/order | s 7 |
| Protection order | authorises | Warrant of arrest | s 8 |
| Respondent | mustComplyWith | Protection order | ss 7–8, 17 |
| Complainant | reportsBreachUsing | Warrant and affidavit | s 8(4) |
| SAPS member | arrestsOrIssuesNoticeTo | Respondent | s 8(4) |
| Court | mayImposeSeizureConditionFor | Section 1 defined weapon in respondent possession/control | s 7(2)(a)(i) |
| Section 7 seizure condition | refersSeizureProcessTo | SAPS seizure and custody pathway | s 9 |
| Court | ordersSeizureOf | Weapon | s 9 |
| Clerk/sheriff/peace officer | serves | Statutory document | s 13 |
| Clerk of court | captures | Prescribed records | ss 4–6A |
| Director-General | establishesAndMaintains | Integrated electronic repository | s 6A |
| ECSP | furnishes | Particulars to court | s 5B |
| Court | ordersRemovalOrDisablingOfAccessTo | Electronic communication | s 5B(6) |
| Functionary | reportsAndAssessesRiskFor | Child/person with disability/older person who may be complainant | s 2A |
| Adult person | mustReport | Suspected domestic violence against child/person with disability/older person | s 2B |
| SAPS | assistsAndInforms | Complainant | s 2 |
| Prosecuting authority | appliesPolicyTo | Offences arising from domestic violence | s 18 |
| SAPS member | nonComplianceConstitutes | Misconduct | s 18(4) |
| Court | variesOrSetsAside | Final protection order | s 10 |
| Party | mayAppealOrSeekReviewOf | Proceedings | s 16 |

## 20. Normative constraints and important distinctions

1. **Allegation versus finding:** complainant/respondent definitions and application-stage thresholds expressly include alleged conduct; a final order after hearing requires the applicable statutory finding. Do not model an allegation as a judicial finding.
2. **Relationship is a gateway:** the Act's complainant/respondent structure depends on a domestic relationship as defined. A third party actor need not have such a relationship; respondent attribution is addressed separately.
3. **Domestic violence is broader than physical assault:** the statutory taxonomy includes economic, psychological, spiritual, sexual, coercive, controlling, technological/communication-related and other forms.
4. **Residual-conduct threshold:** the concluding harm / reasonable-belief phrase is attached to residual paragraph (j), not to every listed form (a)–(i). Each constituent form retains its own statutory qualifiers.
5. **May versus must:** statutory discretion and mandatory obligations are distinct. Preserve modal force in any rule engine.
6. **Interim versus final order:** separate instruments, thresholds, service rules and procedural pathways. Section 6's definition of protection order excludes an interim protection order in that section.
7. **Issue versus effectiveness:** the Act specifies that an IPO/FPO takes effect when existence and content have been served on respondent. Do not equate issuance with service-based effectiveness.
8. **Warrant versus arrest:** warrant authorisation is made with the order; execution is suspended subject to compliance. Breach response has a separate risk assessment and arrest/notice decision.
9. **Protection order versus criminal prosecution:** the Act expressly preserves the right to lay a criminal complaint and contains prosecution rules. A protection-order application is not itself a criminal conviction or prosecution.
10. **Third-party conduct:** a respondent who uses a third party actor is treated as having personally committed the relevant act for purposes of this Act; section 1(2) also preserves specified relief under the Protection from Harassment Act.
11. **Other remedies:** the availability of other legal remedies alone is not a ground to refuse protection-order relief.
12. **Existing orders:** courts must check and account for other orders and pending reciprocal applications; urgent temporary relief is expressly accommodated.
13. **Privacy is substantive:** anonymity, protected addresses, restricted attendance, publication restrictions and repository access controls are part of the statutory architecture.
14. **Repository technical detail is delegated:** do not infer access roles, interfaces, security controls, retention periods or data schema beyond what directives are to specify.
15. **Commencement and consolidation caveat:** the source records section 6A as awaiting proclamation and includes a consolidation/editorial caveat. Any implementation must verify current commencement and subsequent amendments against authoritative legislation before treating this model as current law.

## 21. Section-to-ontology coverage index

| Section | Ontology domain |
|---|---|
| Preamble | Purpose, constitutional and international context |
| 1 | Definitions; persons; relationships; conduct taxonomy; electronic communications; third-party attribution |
| 2 | SAPS assistance and rights information |
| 2A | Functionary designation, mandatory reporting, risk assessment, referral, immunity/confidentiality |
| 2B | Adult reporting duty and offence |
| 3 | Warrantless arrest and peace-officer assistance |
| 3A | SAPS entry into private residence for evidence |
| 4 | Application, applicants, consent, child access, evidence, repository intake |
| 4A | Safety-monitoring notice and police monitoring |
| 5 | Interim order, evidence, child-welfare inquiry, service and return date |
| 5A | Witness attendance, subpoena and offence |
| 5B | ECSP particulars, electronic evidence, removal/access disabling, costs and offences |
| 5C | Existing/reciprocal orders and applications |
| 6 | Final order, hearing, evidential standards, service, repository and effect |
| 6A | Integrated electronic repository governance and directives |
| 7 | Protection-order prohibitions, conditions, monetary relief, child contact, privacy and referrals |
| 8 | Warrant of arrest, breach response, arrest/notice and risk factors |
| 9 | Weapon seizure, custody, forfeiture and firearm fitness |
| 10 | Variation and setting aside |
| 11 | Attendance restrictions, in-camera proceedings and publication prohibition |
| 12 | Jurisdiction and national enforceability |
| 13 | Service of documents and State assistance |
| 14 | Legal representation |
| 15 | Costs |
| 16 | Appeal and review |
| 17 | Offences and penalties |
| 18 | Prosecution policy, SAPS instructions, misconduct and oversight reporting |
| 18A | Clerk directives and discipline |
| 18B | Multi-department directives, services, shelters, education and risk assessment |
| 19 | Regulations, legal aid and financial assistance |
| 19A | Parliamentary submission timelines and reporting on delay |
| 20 | Amendment of other laws |
| 21 | Repeal and savings |
| 22 | Short title and commencement |
| Schedule | Amendments to Criminal Procedure Act, Firearms Control Act, Protection from Harassment Act and Superior Courts Act |

## 22. Intended use and limits

This ontology is suitable as a foundation for:
- a section-linked legal knowledge graph;
- navigation from a procedural stage to the governing statutory provisions;
- controlled vocabularies for people, conduct, orders, evidence, records and institutions;
- structured extraction and cross-referencing of duties, powers, thresholds, deadlines and consequences;
- a legal-process visualisation or document index.

It is not, without further authoritative verification and formal legal review, a legal opinion, a complete statement of every related statute, a machine-executable ruleset, or proof that all referenced provisions/directives have commenced or been issued. Any downstream application should preserve the source section anchors and distinguish the Act's express rules from implementation choices.


## 13. Sections 2A and 2B — vulnerable-person reporting

The ontology distinguishes two non-interchangeable reporting pathways:

- **Functionary report (s 2A):** a functionary obtains information in the course of duties/functions, evaluates it, and on reasonable grounds believes or suspects that a child, person with a disability or older person may be a complainant. The functionary must report without delay using the prescribed form, record reasons, submit to a social worker or SAPS member in the prescribed manner, and conduct the statutory risk assessment.
- **Residual adult report (s 2B):** outside the section 2A(2) circumstances, an adult who knows, believes or suspects on reasonable grounds that domestic violence has been committed against a child, person with a disability or older person must report as soon as possible, using the prescribed form, recording reasons and submitting in the prescribed manner to a social worker or SAPS member.

The ontology keeps the report trigger, report process, risk assessment, further services, immunity, confidentiality and offence consequence as distinct concepts. The reasonable-grounds belief/suspicion is actor-attributed: the functionary must make the s 2A assessment, while the adult reporter must make the s 2B assessment. Belief and suspicion remain alternatives. Section 2B's separate knowledge alternative carries no reasonable-grounds qualifier. The formal model separates the substantive determination from evidence provenance, which is not silently imposed as an extra statutory element. Good-faith immunity is not the reporting duty; reporter-identity confidentiality is subject to the interests-of-justice exception. Further services under section 2A(2)(c) are a discretionary power after risk-assessment evaluation, not an extra element of the mandatory reporting sequence. Section 2B(4)'s offence consequence attaches to failure to comply with subsection (1), not automatically to every defect in a prescribed report.

**Formal source and scope record:** [Sections 2A and 2B primary-source record](../source/sections-2a-2b-reporting.md). **Lean model:** `DomesticViolence/Reporting.lean`. This ontology does not supply the contents of forms or section 18B directives, nor does it decide whether a particular person's belief or suspicion meets the statutory standard.


## 14. Sections 3 and 3A — arrest and evidence entry

The section 3 arrest powers are not a single threshold:
- **Section 3(1):** a peace officer attending the scene may arrest without warrant on reasonable suspicion that the respondent committed an act of domestic violence constituting an offence under any law. The subsection does not expressly require the respondent to be at the scene.
- **Section 3(2):** a peace officer must arrest without warrant a respondent at the scene where there are reasonable grounds to believe the respondent committed an act of domestic violence constituting an offence containing an element of violence against a complainant.
- **Section 3(3):** responding non-SAPS peace officers have additional assistance duties, with medical-necessity and reasonable-possibility qualifications and a conditional prescribed-notice branch where no protection order is issued and no application is pending.

Section 3A is a separate SAPS evidence-gathering power. It requires a report of an alleged offence containing an element of physical violence during a domestic-violence incident, reasonable suspicion that a potential information-holder is in a private residence, and entry for interrogation and statement-taking. Audible demand and notification of purpose are mandatory; force after non-admission is constrained by reasonable necessity.

**Formal source record:** [Sections 3 and 3A](../source/sections-3-3a-arrest-and-entry.md). **Lean model:** `DomesticViolence/ArrestAndEntry.lean`. This model is not a general warrantless-search authority and does not replace the Criminal Procedure Act, constitutional arrest safeguards or operational SAPS instructions.


## 15. Application, monitoring and adjudication workflow

### 15.1 Application and safety-monitoring concepts

- **Protection application:** a prescribed ex parte application by a complainant to a court with jurisdiction; may be lodged with the clerk or electronically, with a separate urgent direct-to-court route subject to court direction.
- **Representative applicant:** a functionary or materially interested person subject to the statutory consent/exception rules; child applications have separate no-parental-consent routes.
- **Interim protection order:** urgent provisional protection issued where prima facie evidence of domestic violence, actual/possible harm and immediate necessity are all established. It becomes effective on service of its existence and content.
- **Final protection order:** order issued after the statutory return-date/hearing route and applicable evidentiary threshold.
- **Domestic violence safety-monitoring notice:** a separate notice available where complainant and respondent share a joint residence, with three distinct filing windows and a prescribed monitoring period/conditions.
- **Safety-monitoring member:** SAPS member assigned by the station commander to contact/visit the complainant, preserve confidentiality of the electronic-contact annexure, record observations and report to court.
- **Return date:** ordinary return date at least ten days after service, subject to the statutory anticipated-date procedure with at least 24 hours' written notice to complainant and court.

### 15.2 Procedural transitions

The statutory process is not a single linear state machine: interim and no-interim routes differ, and section 4A safety monitoring may be concurrent with or subsequent to the protection application.

1. A complainant or eligible representative lodges a prescribed application.
2. Court/clerk processing and evidence submission occur as soon as reasonably possible.
3. Court may issue interim protection, or may proceed by notice to show cause without interim protection.
4. If interim order issues, respondent service activates it; the clerk then notifies complainant and serves the certified order and original warrant on complainant, before forwarding copies to the complainant's chosen police station.
5. At return date, non-appearance and opposed-hearing routes have different consequences, including mandatory extension in specified complainant-absence cases.
6. Final order service activates the final order; variation/set-aside, appeal/review and breach enforcement remain separate legal transitions.

## 16. Electronic communications provider process

- **Electronic communications service provider (ECSP):** provider potentially able to furnish particulars relevant to identifying whether/how the respondent disclosed an electronic communication used in domestic violence.
- **Disclosure direction:** court direction for specified information, furnished by prescribed affidavit; default response within five ordinary court days, with one further five-day extension on affidavit and statutory grounds.
- **Removal/disabling order:** order issued simultaneously with the protection order to the hosting/disclosing provider; provider has a 14-day challenge route on prescribed affidavit and good cause.
- **Respondent notification:** provider electronically informs respondent within 48 hours after furnishing information, including information, direction reference number and issuing court address.
- **Host:** person storing an electronic communication on a service network where it can be viewed, copied or downloaded.
- **Provider list:** Director-General-maintained list with provider name, physical/postal addresses, electronic contact details and responsible persons; providers notify changes without undue delay.

## 17. Protection terms, warrants and weapons

Section 7 protection terms include enumerated prohibitions and ancillary conditions, subject to best-interests and reasonable-necessity constraints. Shared-residence exclusion requires the complainant's best interests. Address/contact details are protected; child physical home/work addresses have a distinct prohibition pending children's court inquiry.

Section 8 warrant authorisation is simultaneous with interim/final order issue and execution is suspended subject to compliance. Breach response requires consideration of four risk factors and separates immediate arrest from written-notice fallback.

Section 9 weapon seizure has two alternative statutory evidentiary grounds. Firearms/arms and other weapons follow different custody regimes. Forfeiture of other weapons is discretionary and requires one of the enumerated grounds; it is not an automatic consequence of seizure.

## 18. Institutional and delegated instruments

- **Section 6A repository governance:** DG establishes and maintains the integrated repository; administrator must be fit and proper and accountable to DG; directives require consultation with administrator and Information Regulator. These duties remain conditional on section 6A commencement.
- **National Instruction 7/1999 V04.00:** SAPS operational instrument, effective 24 April 2023, amended by Consolidation Notice 06 of 2023. It operationalises scene response, complaint reception, assistance, safety monitoring, service, records and misconduct reporting. It does not amend the Act.
- **Section 18A directives:** clerk/court-administration duties in R.3282.
- **Section 18B directives:** instruments issued by the five named Directors-General. Statutory subjects include vulnerable-person services and protective handling, adult services, police/peace-officer scene assistance, public education and complaint channels, accredited shelters and minimum service conditions, risk assessment/referral, and discipline. The typed acceptance model is in `DomesticViolence/DepartmentalDirectives.lean`; final published text, consultations, Gazette and parliamentary evidence remain unverified.
- **Section 18(2) policy directives:** NDPP prosecutorial policy/directives; full Part 28 text and approval/issue evidence remain outstanding in the source corpus.

## 19. Source currency and amendment lineage

The Justice-hosted principal Act consolidation identifies its update date as 14 April 2023. Section 19 of the Judicial Matters Amendment Act 15 of 2023, effective 3 April 2024, substituted section 17(1)(d) to include a declaration relating to any application under the Act, in addition to the specified affidavit. The repository's amendment/source register records this later change. The 2023 consolidation must not be treated as a complete current text.

R.7372 (17 April 2026) amended the Regulations definition of "sign". Proclamation 199 of 2024 transferred ministerial administration/powers to the Minister of Justice and Constitutional Development. Section 6A remains modelled as awaiting a commencement proclamation; absence of a later proclamation from a targeted search is not proof of non-existence.

## 20. Formalisation coverage and limits

The ontology now links to the Lean modules for sections 4–17, 19 and 21, section 6A governance, National Instruction operational clusters and core prescribed-form field inventories. This is not proof of full semantic coverage. The 93 ActRule rows have active-module routing, but the per-rule semantic review, nested-unit dispositions, per-unit Lean proof/test acceptance and reverse source-to-Lean traceability remain open. The section 1 prescribed-use master inventory currently covers 27 operationally joined use-sites across ss 2, 2A, 2B, 3 and 5B; the remaining sections still require source-first consumer closure. The current DVA-only source boundary keeps delegated regulation contents, prescribed-form schemas and external service procedures opaque; they are not silently treated as completed or imported. The 57-page National Instruction paragraph crosswalk, actual section 18B/Part 28 instruments, reports and independent legal review remain separate outstanding work.


## Section 18A clerk-directive instrument (R.3282 of 2023)

The section 18A instrument is a distinct delegated instrument issued by the Director-General: Justice and Constitutional Development and published as Government Notice R.3282 in Gazette 48419 on 14 April 2023. Its nine directives govern: (1) instrument definitions; (2) staff knowledge, compliance, annual training and court resources; (3) monthly after-hours rosters and escalation; (4) delivery of Form 1 information notices; (5) assistance with Form 6 and online applications, including read-back and safety-monitoring information; (6) separate processing for platform and off-platform electronic applications; (7) confidentiality; (8) service and forwarding time standards; and (9) misconduct and applicable public-service disciplinary procedures. The Director-General's issuance and Gazette publication do not, by themselves, establish the prior parliamentary submission required by Act s 18A(2). That legal-effect condition is modelled as a separate fact and remains evidentially unresolved. See [the R.3282 source/model record](../source/section-18a-r3282-clerk-directives.md).


## Section 18B — multi-department directives and evidence state

The issuing authorities are the five Directors-General named in s 18B(1), distinct from the seven Cabinet portfolios to be consulted. Three additional institutional consultees are the Justice Director-General, NDPP and SAPS National Commissioner. The eight mandatory s 18B(2)(a)–(h) subjects and s 18B(3) disciplinary safeguard are represented in the statutory model. The instrument's Gazette publication and prior parliamentary submission under s 18B(4) are separate requirements. The evidence model distinguishes development references and draft approval from final text, Gazette publication and pre-effect parliamentary submission. Current source evidence includes a DBE annual-report reference to approved drafts and a Health Department presentation referring to developed directives; neither establishes a final section 18B instrument issued by all five named Directors-General. The final texts, tabling evidence, effective dates and currency remain unverified. See [the section 18B source/evidence audit](../source/section-18b-departmental-directives.md).


### Section 18B service and safeguard requirements

The statutory subject list is operationalised as distinct requirement groups rather than a single generic coverage flag. Child, disability-accessible and older-person services remain distinguishable from adult services. Scene assistance separately accounts for the complainant and affected children. Public education includes the Act/functionary duties and the institutions through which complaints about functionaries, SAPS members and peace officers may be made. Shelter governance is limited to the enacted requirements: designation of accredited shelters and standards/minimum conditions for the provision of services in those shelters. The Act does not itself prescribe accreditation criteria, staffing ratios, detailed safety specifications or monitoring mechanisms in s 18B(2)(f)–(g). Risk assessment is linked to a service/referral decision. Disciplinary provisions are separately represented.

These fields are statutory acceptance criteria, not evidence that an extant departmental instrument contains any particular protocol. The actual five-department directive text and its statutory lifecycle evidence remain outstanding. See [the section 18B source/evidence register](../source/section-18b-departmental-directives.md).


## Amendment chronology and source currency

The primary enactment chronology is formalised in `DomesticViolence/AmendmentChronology.lean`. It distinguishes the 2021 amendment's immediate s 19A commencement, general 2023 commencement and uncommenced s 6A from the 2024 Judicial Matters Amendment Act change to s 17(1)(d). The official 2023 consolidation is not treated as current without the 2024 overlay. See `source/primary-act-amendment-chronology.md`.


### Section 6A commencement evidence

Section 6A's implementation duties are activated only by express Presidential commencement proclamation. The formal model requires a Gazette evidence record before changing the status from awaiting proclamation. The latest bounded official-source audit is dated 19 December 2026; no later proclamation was located. Repository development or a general statement about the wider Amendment Act is not a substitute.


### Close relationship (s 1(1))

A close relationship is a judicially evaluative category. The five statutory criteria (trust; mutual dependence/commitment; duration; contact frequency; intimacy) are considerations, not five cumulative factual elements. The separate s 1(1)(f) domestic-relationship limb requires that the parties share or have shared the same residence. The Lean model preserves the court's conclusion as an input and does not automate evidential evaluation. Source audit: `source/section-1-close-relationship-definition-audit.md`.


## Regulatory signature (R.7372 of 2026)

A regulatory “sign” is an act of affixing or appending a signature. It includes an electronic signature consisting of the signer's initial or name in any font, style or size where that person intends it to serve as a signature, and an advanced electronic signature under ECTA 25 of 2002. This concept is distinct from proof of identity, authority, document integrity, authenticity or admissibility. The formal model represents affixing/appending as a necessary condition and then tests either the intended initial/name route or the ECTA advanced-signature route.


### National Instruction front matter — source distinctions

Topics 1–2 of SAPS National Instruction 7/1999 V04.00 distinguish contextual statements about domestic violence and the Act from the Instruction's interpretive purpose of directing members' complaint responses towards compliance with Act obligations. Topic 3 defines the Instruction's personnel scope (all SAPS members, including reservists). Topic 4 identifies fifteen instruments by which the Instruction is *inter alia* informed; this is a reference relationship and does not itself establish currentness, incorporation or precedence of each external instrument. Formal predicates and source locators are maintained in `DomesticViolence/NationalInstructionFrontMatter.lean`.


### National Instruction topic 7 — report, endeavour and dispatch

The intake ontology distinguishes (1) a report arriving through a prescribed channel, (2) the receiving official's duty to endeavour to obtain sufficient incident information, and (3) the separate dispatch/crew-briefing duty. InformationObtained is not equivalent to ReasonableEndeavourToObtainInformation: the source requires the latter, not guaranteed success. Dispatch is triggered by the prescribed report route and is not conditioned on complete information being obtained. Crew briefing has three distinct data obligations: alleged violence/threat, complainant identity, and respondent firearm possession. The executable relation is NIComplaintIntakeDispatchCompliant in DomesticViolence/NationalInstruction.lean.


### National Instruction topic 8 — typed reporting routes

NIReportingSubmissionRoute is a closed four-case ontology for the two expressly authorised submission channels (hand/electronic) and two recipients (social worker/police official). Form 2 and Form 3 implementation records each carry one route. This route is not a new statutory reporting threshold; it refines the operational transmission layer while reusing the Act's section 2A/2B semantics. The adult Form 3 confidentiality safeguard remains a distinct concept. The five-year NI penalty statement and three-month Act maximum are conflicting source assertions, not values to be merged.


**Implementation correction:** the initial route refinement did not successfully attach the route field to the Form 2/Form 3 structures, and its first Verification edit contained escaped newline text. Both defects were corrected in code commits `4a7545a45814c89175ad1b20272dfea42e5232d2` and `234ac5dce86006efb2b818c821f0c57afb2368f5`. The current model records the typed route on both implementation records; the four-case inventory is checked in Verification. Exact-head CI is pending.


## Topic 8(6)–(10) — reception, dispatch and complainant-at-CSC branches

The source audit now separates topic 8(6) reception safeguards (serious treatment, no turning away, action under paragraph 8) from topic 8(7) professional treatment/reassurance and the conditional dispatch route in topics 7(2)–(3)/8(8)–(9). Topic 8(10) remains a separate branch: where the complainant personally reports at the CSC, the commander ensures paragraph 9(2)(a)–(d) steps. The detailed intake predicate retains the source's 'endeavour' standard and the 'without unreasonable delay' dispatch standard with all three crew particulars.

Removed the earlier NIComplaintDispatchCompliant summary predicate. It used 'without delay' and a generic incident-information record, which could be read as stricter than the source and did not preserve the three distinct crew-briefing particulars or correct source routing. The remaining NIComplaintReceptionCompliant predicate is now narrowly scoped to paragraph 8(6), with criminal-charge/docket duties left to topic 11. Added positive/negative reception regressions. Code commits: 669576319940e93cd0c337c63159a7a506d0c740, a44713dc5e44620b5590f76e7fd74fead8d3ab0d, 526f5c140209ec7973fb8bca4b9e8521dba467b5, f64644b3e4ff36615604db0d3fe324a3b4650ea5, 518d4275e2424e67aa98ed002aa4e570040f4336. Exact-head CI pending.


**Verification corrections and current source state:** the first route-field regressions exposed two Lean issues: constructor notation was ambiguous in the record literals, and removal of the obsolete dispatch summary block also removed the route type declaration. Both were corrected by fully qualifying all four constructors in Verification and restoring the closed `NIReportingSubmissionRoute` declaration/list/theorem in `NationalInstruction.lean`. Current corrective code commit: `9981cc85b4feb8888e35c2e04972e464cd6251b0`; preceding Verification correction: `6c6e08af22d74544ccf27e60608f2b5233d1da98`. The restored route definition subsequently passed the full workflow, including executable inventory, in run 50511600913. Earlier intermediate failures are retained as genuine failures, not hidden.


**Route closure refinement:** exact code commit `9981cc85b4feb8888e35c2e04972e464cd6251b0` passed the full pinned Lean workflow, including executable model inventory, in [CI run 50511600913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511600913). Added constructive theorems proving that every Form 2 and Form 3 record's route belongs to the four permitted route set, with Verification projections, in commits `a25c7c25e78d09071cb47347475be94c515b1324` and `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`. The additional route-membership proofs passed the full workflow, including executable inventory, in [run 50511724762](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511724762). Latest main head `850eeb5561ac2979b2f065994215b9f19b9bb1f0` contains only documentation changes after verified code commit `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`; no workflow run is associated with that exact README head.

## 10. SAPS scene-response and private-residence entry concepts

- **Scene attendance:** an attending SAPS member's safety assessment, reasonable scene-security steps and protection of the complainant; post-security assistance, Form 1, shelter/medical arrangements and evidence gathering are subsequent conditional duties.
- **Information-holder in private residence:** a person whom a SAPS member reasonably suspects may furnish information about an alleged offence containing an element of violence against the complainant and who is believed to be in a private residence.
- **Instruction-level entry power:** a permissive, no-warrant route under National Instruction 7/1999 paragraph 10(2), conditioned on both the violent-offence information and the member-attributed information-holder suspicion. It is limited to interrogation and obtaining a statement.
- **Entry demand and purpose notice:** the audible demand for admission and notification of purpose required before exercising the paragraph 10(2) route.
- **Necessary entry force:** force that may be used only where an occupier does not provide admission and only to the extent reasonably necessary to overcome resistance; refusal alone does not compel force.
- **SAPS 206 entry record:** record of observations, information conveyed and persons interrogated, with reasons for withdrawal where no person is reasonably believed to be in danger.
- **Distinct statutory entry threshold:** the Instruction's “element of violence” language is not silently equated with the Act s 3A “element of physical violence” formulation.

- **Incident weapon-search power:** a permissive SAPS-member power under National Instruction 7/1999 paragraph 10(4) to search a place or person without a warrant on either of the specified reason-to-believe grounds, for Firearms Control Act s 102(1)(a)–(e) purposes.
- **Incident weapon seizure:** a distinct exercise of that power to seize arms or ammunition; a search alone does not establish that a weapon was found or seized. A seized firearm triggers a licence check and, if unlicensed, recording of the relevant charge.

## 11. Assistance, referral and assistance records

- **Reasonably required complainant assistance:** assistance required by circumstances when a member locates the complainant after receiving a complaint or the complainant reports at the CSC.
- **Station-order assistance:** assistance specifically required by station orders, including help to lay a criminal charge; it is modelled separately from the general circumstances-based duty.
- **Complainant-laid criminal charge:** the trigger in National Instruction 7/1999 topic 11(1) for opening and registering a docket for investigation; counselling or conciliation cannot be substituted.
- **Victim-empowerment referral:** compliance with National Instruction 2 of 2012 where a member attends to the complainant. The referenced instruction remains an external dependency until its authoritative version and operative procedure are separately audited.
- **Assistance record location:** assistance at a CSC is recorded in the Occurrence Book, with a CAS number if a docket is opened; assistance elsewhere is recorded in the attending member's Pocket Book (SAPS 206).
- **Shelter assistance:** suitable-shelter assistance/arrangements and local provider particulars, with organisation contact and transport arrangement duties triggered by the complainant's request and applicable qualifications.
- **Medical-treatment assistance:** ask whether treatment is required; if required, assist or arrange it. A criminal charge triggers J88 and SAPS 308 for registered-practitioner completion.
- **Last-resort police transport:** police-vehicle transport for shelter or medical treatment is permitted only as a last resort, where a vehicle is available and no other transport exists, with the complainant informed of own-risk transport.
- **Observed-injury record:** where medical assistance is recorded, observed injuries are included in the relevant Occurrence Book or Pocket Book entry.

- **Form 1 rights-notice handover:** the member's duty to provide and explain the prescribed rights notice is conditional on reasonable possibility and requires ascertaining the language understood by the complainant.
- **Official-language explanation route:** use the prescribed translation; a member who can speak/understand the language explains it directly, otherwise an available interpreter is requested or reasonable steps are taken to find one.
- **Non-official-language explanation route:** the member conveys the contents directly if able, otherwise uses an available communicator or reasonable search.
- **Form 1 language-search acknowledgement:** search steps are recorded in the appropriate Occurrence Book or Pocket Book; the complainant is asked to sign, with witness certification if the complainant refuses or cannot sign. The same procedure applies to a person acting for the complainant.

## 12. Incident records and register control

- **SAPS 508(a) response record:** documents a member's response to each attended domestic-violence incident regardless of whether a criminal offence was committed.
- **SAPS 508(b) incident register:** records incidents reported to a police station and requires station-commander accuracy oversight; a complainant attended to, protection-order receipt and reported contravention each trigger the specified complete/new-entry treatment.
- **Municipal-police incident transfer:** where a complainant arrives to lay a domestic-violence charge first reported to a municipal police service, the member obtains the municipal SAPS 508(a), records a red-ink entry and municipal monthly serial in SAPS 508(b) Column 6, and opens/registers a CAS docket.
- **No-charge/no-arrest reasons record:** where a member attends a scene but neither lays a charge nor makes an arrest, reasons are recorded in both the Pocket Book and Occurrence Book.
- **SAPS 264 process register:** records received protection orders or safety-monitoring notices before filing, following Standing Order (General) 307.
- **Protection-order records file:** received protection orders, safety-monitoring notices and warrants are held together in a separate 39/4/3/1 file with case number and after-hours accessibility, following the Registration and Record Control Procedure.
- **Record inspection and disposal:** inspection follows the applicable SAPS prescripts; disposal follows approved disposal authorisation.

- **Disciplinary exemption:** the exceptional route under National Instruction 7/1999 topic 17(4)–(8) by which the Civilian Secretariat may grant an exemption from institution of disciplinary proceedings. A commander's opinion or pending application does not itself displace the default disciplinary duty; the prescribed commander, district and provincial escalation chain must be followed.


## National Instruction 7/1999 — topic 21 implementation governance

- **Provincial Commissioner compliance monitoring:** a mandatory oversight duty under topic 21(1).
- **Instruction-contravention trigger:** the topic 21(1) escalation trigger is a member's contravention of the National Instruction; it must not be broadened to every contravention of the Domestic Violence Act merely because the Instruction elsewhere addresses Act duties.
- **Provincial-to-commander ensuring duty:** once the trigger is met, the Provincial Commissioner must ensure that the member's commander institutes disciplinary steps and, where applicable, criminal charges. The Provincial Commissioner's ensuring action and the commander's implementation are distinct actor-attributed events.
- **Conditional criminal-charge branch:** criminal-charge action is required only where applicable; the model does not impose it in every disciplinary case.
- **Divisional Commissioner implementation authority:** topic 21(2) confers permissive powers to issue SOPs and develop/implement monitoring and evaluation measures. Non-exercise is not itself a breach; any exercise must be attributable to the Divisional Commissioner and remain within the Instruction's subject matter.


- **Conditional radio-control distribution:** station-level contact-detail and document-distribution duties are triggered by the existence of a multi-station radio-control area. They are not universal requirements for every station; updates follow changes to the directory or station orders.


- **Station orders — mandatory and discretionary content:** topic 6(7)(a)–(b) require service-information and requested-assistance procedures in station orders. Topic 6(7)(c) covers additional station-area treatment matters (including special needs) only where the station commander deems them necessary. The additional content must not be treated as universally mandatory.


- **Support directory:** identifying willing/able support organisations triggers per-organisation details (services, availability, fees and contacts). Compilation of the directory, inclusion of hospitals/ambulance/medical-practitioner resources, retention of the original and six-monthly updating remain separate station-commander duties, even where no support organisation is identified.


- **Identification outcome vs duty:** the station commander must undertake the prescribed liaison/identification exercise; a positive result (an organisation actually willing and able) is not itself a condition of compliance. Per-organisation data collection is triggered only when such organisations are identified.


- **Complaint reception and dispatch:** all reports to SAPS must be taken seriously and not turned away; professional treatment/reassurance applies when a person reports to a member. The dispatch/crew-briefing duty is conditional on the specific telephone or third-party in-person report modes in topic 8(8)–(9), rather than every report.


- **No-turn-away scope:** the no-turn-away rule covers each report mode represented in the model, including the complainant's own in-person CSC report. This does not convert that report into the separate third-party/telephone dispatch trigger.


- **Information-gathering standard:** topics 7(2) and 8(8) require an endeavour to obtain sufficient information. The model does not add an express reasonableness qualifier and does not convert the endeavour into a guarantee of success.


- **Adult reporter confidentiality:** default confidentiality is subject to the Domestic Violence Act s 2B(3)(b) exception where the interests of justice require disclosure. The National Instruction's confidentiality direction is not modelled as removing the statutory exception.


- **Reasonably required assistance:** the attending member must render assistance to the extent reasonably required by the circumstances; the model does not demand a positive assistance act where no assistance is reasonably required.


- **Assistance modelling:** avoid an aggregate predicate that treats shelter, medical care, Form 1 and language handling as unconditional conjuncts. Use the paragraph-specific models with their own need, request, charge and reasonable-possibility triggers.


- **Private-premises entry (topic 10(2)):** the no-warrant power is permissive and requires both statutory gateways plus a supported reasonable-suspicion assessment attributed to the SAPS member. Force after refusal requires a supported necessity assessment by that member. A subjective conclusion without an evidence basis is not sufficient. The topic 10(2) / Act s 3A formulation difference remains unresolved and must not be silently harmonised.


- **Arrest threshold separation (topic 10(3)):** keep the National Instruction's suspicion wording distinct from the amended Domestic Violence Act s 3(1) suspicion power and s 3(2) reasonable-grounds-belief duty. The Instruction's topic 10(3)(c) “reasonably suspects” wording does not replace the Act's “on reasonable grounds believe” requirement. The statutory s 3(2) predicate, not the Instruction's paraphrase, governs the mandatory-arrest duty; mismatches are explicitly flagged for legal clarification.
- **Firearm search/seizure cross-reference (topic 10(4)):** FCA s 110(1) imports CPA Chapter 2. A warrantless search requires a CPA s 20 article ground and the s 22 consent or warrant-plus-urgency route. Force must satisfy s 27 necessity and demand/notice rules or its destruction/disposal exception. Keep FCA s 110(1) article scope distinct from the Instruction's broader phrase “any weapon”. Model FCA s 102(1)(a)–(e) purposes individually.


**CI verification:** the complete topic 10(3)–(4) code and regression set at code commit `951b267f5cc3fa83db91336a010410c81aab96c9` passed the pinned Lean workflow in [run 50519880451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50519880451). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all passed. Earlier runs in this increment exposed stale predicate references, fixture elaboration and proof-unfolding errors; these were corrected in source and the final run passed without bypassing any check. Documentation-only commits following the verified code commit are not represented as exact-head CI-tested.


- **Chapter 2 premises entry (topic 10(4)):** keep CPA s 25(1) warrant entry and s 25(3) warrantless entry distinct from CPA s 22 warrantless search. Section 25(1) has two alternative substantive grounds: a qualifying State-security/law-and-order threat connected with a meeting at the premises, or a qualifying offence/preparation ground. Both require issuance by a magistrate or justice, sworn information and territorial competence, subject to the narrow s 25(1A) listed-offence exception. Section 25(2) requires the warrant still to be in force. Section 25(3) requires separate supported SAPS-member reasonable-belief assessments that a warrant would issue on the substantive/territorial facts and that delay would defeat its object; it does not require an oath where no warrant is applied for. Article presence for a s 20 search also requires a supported SAPS-member reasonable-suspicion assessment. Only the s 25(3) route can support the topic 10(4) action when it is expressly without warrant; a s 25(1) warrant remains a separate warrant-based route. Entry purpose, s 20 article grounds, reasonable time and consequential seizure conditions remain explicit. This FCA s 110 / CPA Chapter 2 pathway is separate from DVA s 3A's limited interrogation/statement entry power.


**Topic 10(4) Chapter 2 verification:** model commit `aa518823bcfed4ed4f16362e60404af8b14783a3` and regression commit `3ec449fb11ab4935deeb390d97edcfdf26eede29` passed the pinned Lean workflow, including executable model inventory, in [run 50522033199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50522033199).

## FCA s 110 / CPA Chapter 2: incorporation, not freestanding warrantless authority

**Statutory interpretation constraint.** FCA s 110(1) incorporates CPA Chapter 2, with necessary changes, for entry, search and seizure of the specified firearm-control articles. The phrase “without a warrant” is in NI 7/1999 topic 10(4)(a), not FCA s 110(1). The Instruction's citation does not displace the incorporated Chapter's safeguards.

**Distinct authority predicates**
- `FCASection110Chapter2Application`: the article and operation fall within FCA s 110(1)'s subject matter; this selects the applicable Chapter 2 framework but does not itself authorize warrantless action.
- `CPASection22WarrantlessSearchAuthority`: consent satisfying s 22(a), or reasonable grounds for both a s 21(1)(a) warrant and delay defeating the search under s 22(b). Search authority is not a general forced-premises-entry authority.
- `CPASection25WarrantAuthority`: s 25(1) sworn-information, substantive-ground and territorial requirements, plus s 25(2) warrant-in-force status.
- `CPASection25WarrantlessEntryAuthority`: s 25(3)'s cumulative reasonable-grounds beliefs that a warrant would issue under s 25(1)(a) or (b) and that delay would defeat its object, together with the s 25(1)(i)–(iii) operation constraints.
- `DVASection3AEntryAuthority`: independent DVA entry power, limited to its specified violent-offence/information-gathering trigger and interrogation/statement purpose.

**Non-implication rules**
1. `FCASection110Chapter2Application` does not imply `CPASection22WarrantlessSearchAuthority` or `CPASection25WarrantlessEntryAuthority`.
2. NI 10(4)'s reason-to-believe conditions and FCA s 102(1)(a)–(e) purposes do not, without additional facts, imply CPA s 25(3)'s warrant-availability and urgency elements.
3. FCA s 110(2)'s added CPA s 20(d) firearm article ground does not itself prove the premises offence/meeting nexus required by s 25(1)(a)/(b).
4. A CPA s 22 search basis is not interchangeable with CPA s 25(3) warrantless premises entry.
5. DVA s 3A does not enlarge firearm search/seizure authority, and FCA s 110 does not enlarge DVA s 3A.

**Resolved issue:** FCA s 110(1) contains no “without warrant” wording. The Instruction uses that phrase; lawful no-warrant action must be grounded in the relevant incorporated CPA Chapter 2 route or another independently applicable law. This is a statutory-text conclusion, not a finding that every fact pattern satisfies a route.


## Sections 13(2) and 14 — service-fee assistance and representation

- **Section 13(2) regulatory assistance scheme:** the Ministerial regulation-making framework must provide for State financial assistance to either a complainant or respondent who lacks means to pay fees for any service under the Act. The statutory object is a required regulatory provision covering both party classes. It is not modelled as an automatic, individually quantified payment or as proof that a particular applicant qualifies.
- **Section 14 representation entitlement:** every party to DVA proceedings may be represented by a legal representative. The entitlement belongs to the class `partyToProceedings`; it is not confined to the complainant and does not impose an obligation to retain a representative.
- Lean anchors: `Section13FinancialAssistanceProvisionRequired`, `Section14RepresentationEntitlement`, and `ActActor.partyToProceedings`.


## Section 13(1) — service of documents

- **Ordinary service route:** service is effected immediately on the person affected, at their residence, place of business, employment or study, in the prescribed manner, by a clerk of the court, sheriff or peace officer. The actor and place alternatives are closed statutory sets.
- **Shared-residence personal service:** where complainant and respondent share a residence, the enumerated respondent-document set is handed personally to the respondent and the enumerated complainant-document set is handed personally to the complainant. These are separate recipient/document branches, not a general rule that every document must be hand-served.
- **Alternative service:** only the court may authorise a specified alternative form or manner, and only where the court is satisfied that service in the prescribed manner cannot be effected.
- Lean anchors: `Section13ServiceFacts`, `Section13ServiceCompliant`, `Section13SharedResidenceServiceCompliant`, `Section13AlternativeServiceFacts` and `Section13AlternativeServicePermitted`.


## DVA section 11(1)(b) — preservation of other court powers

The closed-attendance rule in s 11(1)(a) does not limit other powers of the court to hear proceedings in camera or exclude any person. `Section11OtherCourtPower` distinguishes those two preserved power classes; `Section11OtherCourtPowerPreserved` records the non-derogation boundary without creating a new power or importing the source of any other power. Regressions cover both preserved categories and reject a model state in which s 11 limits an independently existing power. Source: `source/domestic-violence-act-116-of-1998.md`, s 11(1)(b). The other power's legal source and exercise conditions remain outside this DVA predicate.


### Section 11 attendance and court-power boundaries

- `Section11AttendancePermitted`: only the listed statutory attendee classes, a person permitted by the court, or an identified support person may attend, subject to an interests-of-justice exclusion. `Section11SupportAttendancePermitted` counts the attendee within the supported party's own set and therefore requires 1–3 persons for that party; the complainant's count does not constrain the respondent's support-person branch, or vice versa. Zero-count and fourth-person cases are rejected independently.
- `Section11OtherCourtPowerPreserved`: s 11(1)(b) preserves other powers to hear in camera or exclude any person. It does not create those powers or specify their independent source/conditions.
- `Section11PublicationProhibited`: direct/indirect party-identification publication remains prohibited; a bona fide non-identifying law report is protected only against a discretionary information-publication direction, not against the separate identity prohibition.


### Section 12 — jurisdiction and nationwide enforceability

- `Section12JurisdictionConnection` enumerates the complainant's and respondent's permanent-residence, temporary-residence, study, business and employment connections separately, together with the cause-of-action location. `CourtHasSection12Jurisdiction` requires at least one such connection.
- `Section12PartyConnectionNoMinimumPeriodRequired` represents the express rule that no specific minimum period applies to the party-based connecting factors.
- `Section12NationwideEnforceability` represents enforceability of an issued protection order at any enforcement location within the Republic.


### Clerk identity and statutory actor links

The section 1 “clerk of the court” concept is not interchangeable with a generic court-administration role. The DVA definition includes a clerk appointed under s 13 of the Magistrates' Courts Act 1944 and an assistant clerk so appointed. The formal model therefore separates the institutional role label from the qualification evidence (`ClerkQualification` / `IsDvaClerkOfCourt`). Cross-section links in `WholeAct.lean` require that qualification for the clerk duties in ss 4(2), 4(7)(a)–(b), 4A(4), 5(7)–(8), 10(3) and the clerk alternative in s 13(1)(a). The s 13 link does not restrict the independent sheriff or peace-officer alternatives. Appointment under the incorporated external Act remains an evidenced input, not a formalisation of that Act.


The section 18A(1) issuer in R.3282 is linked to the section 1 Director-General office-holder definition through `R3282IssuerDefinitionLink`; the same-office-holder identity is explicit, and the existing prior-parliamentary-submission effect gate remains independent.

The clerk-specific disciplinary branch of R.3282 directive 9, issued under DVA s 18A, is linked to the section 1 clerk qualification by `R3282ClerkDisciplinaryDefinitionLink`. This gate applies only to the clerk role, not the separate court-manager, office-manager or supervisor roles. The same-person correspondence is explicit evidence; the model does not infer identity from a role label.

The clerk's s 8(3) role is also actor-qualified: the clerk who issues a second or further warrant must satisfy the same section 1 qualification only after the prescribed affidavit and the stated existing-warrant trigger are present. Section8ReplacementWarrantClerkDefinitionLink preserves the appointed assistant-clerk alternative and does not impose a clerk gate where the s 8(3) trigger is absent.

The clerk's s 9 role is also actor-qualified: for paragraph (a) weapons, the court directs the clerk to refer the evidentiary record to the station commander (s 9(2)); after a final protection order, the clerk notifies the station commander and National Commissioner in the prescribed manner (s 9(4)(a)). The formal links are Section9CustodyClerkDefinitionLink and Section9FinalOrderClerkDefinitionLink. The s 9(2) qualification is not applied to the distinct other-weapon custody route, and the s 9(4)(a) gate is inactive without a final order. External appointment and Firearms Control Act s 102 rules remain evidence inputs.

### Electronic disclosure and the section 5B direction gateway

The DVA's defined “disclose by means of an electronic communications service” concept has distinct send, storage and link routes. The storage/link routes require content on an electronic communications network and actual capability of being viewed, copied or downloaded; sending does not acquire that condition. The section 5B(1) provider-direction model consumes this definition through `Section5BElectronicDisclosureDefinitionLink`, while retaining the separate s 5B necessity and provider-capability gates. This is a DVA cross-reference, not a general ECA model.
### Section 6(6)(a) clerk-forwarding actor qualification

The clerk's duty to forward the certified final protection order and original warrant immediately to the complainant's chosen police station is now connected to the section 1 clerk qualification by Section6ClerkForwardingDefinitionLink. The model requires the same qualified clerk to perform the forwarding after final-order issuance. This is separate from the respondent and complainant service events. The connection deliberately excludes s 6(6)(b) repository capture and does not imply that s 6A has commenced.

### Section 4A notice administration actor attribution

The s 4A(6)–(11) notice lifecycle now records a clerk correlation identifier and section 1 clerk qualification. The Whole-Act link requires the identifier and qualification evidence to match the lifecycle administration record, and regressions preserve both appointed-clerk and appointed-assistant-clerk routes while rejecting an unappointed actor. The identifier is a model-level correlation token only; it does not authenticate a real person. The earlier s 4A(4) processing-to-notice same-person link and wider clerk-use reconciliation remain open.

### Section 6 non-appearance return-date notice actors

The model distinguishes the mandatory s 6(2A)(a) extension route from the discretionary s 6(2B)(a)–(b) route. Under s 6(2A), complainant absence triggers extension of the interim order and return date plus prescribed notice to the complainant; where both parties were absent, the respondent must also be notified. Under s 6(2B), the court may, after considering previously received evidence, set a new oral-evidence date or discharge the matter. Only the new-date outcome triggers prescribed notice to both parties. `Section6MandatoryExtensionClerkDefinitionLink` and `Section6DiscretionaryNewDateClerkDefinitionLink` require the responsible clerk to meet the section 1 qualification when the respective notice duty activates. **Identity limitation:** their same-clerk correspondence fields are still proposition-valued, not typed correlation tokens. The same limitation remains in the s 6(6)(a), s 8(3), s 9(2) and s 9(4)(a) links. The Section 4A token-equality pattern is stronger but remains a model-level correlation only. See `source/clerk-identity-correlation-audit-2026-12-23.md`; conversion and exact-head CI remain outstanding. Exact-head CI for the Section 6 trigger/qualification model passed in run 51260201173.


- **Section 13(1)(b) shared-residence service:** `Section13SharedResidenceDefinitionLink` binds the qualifying s 1 residence and same complainant/respondent pair to the two separate hand-service branches. Positive, wrong-party and no-shared-residence regressions passed exact-head CI [51415179515](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51415179515). Detailed source note: `source/section-13-shared-residence-service-definition-link-2026-12-23.md`.


- **Section 13(1)(a) recipient identity:** `Section13ServiceRecipientIdentityLink` binds the document's affected person to the same identity recorded as served. Mismatch and missing-identity regressions passed exact-head CI [51416087730](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416087730). This is identity consistency, not proof of physical service.

- **Section 13(1)(c) alternative service:** `Section13AlternativeServiceJudicialLink` requires a supported finding by the court itself that prescribed service cannot be effected whenever an alternative order is made. Exact-head CI [51416606028](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416606028).

- **Section 15(2) mandatory costs:** the costs-order recipient must match the respondent named in the final protection order. Mismatched/missing identity regressions passed exact-head CI [51417201081](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51417201081). The four cost heads remain separately conditional on costs being incurred.


### Section 10 — variation/set-aside applicant role

The prescribed application role (complainant or respondent) is linked to the s 10(2) merits assessment. The complainant-only free-and-voluntary proviso is applied only to a complainant applicant and cannot be bypassed by a contradictory merits flag. Exact-head CI [51418944812](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51418944812).


### Court-definition consumer continuity (24 December 2026)

The defined DVA court class is connected to the s 5(1) application-consideration and s 5(2) interim-order decision-maker through an explicit same-court identity link and `IsDvaCourt` qualification. This qualification remains distinct from territorial jurisdiction and from the evidential findings that trigger interim relief. Source/model: `source/section-1-court-definition-section-5-interim-process-link-2026-12-24.md`.


### Court qualification in section 5A witness powers (24 December 2026)

The current defined DVA court class governs both the discretionary s 5A(1) subpoena power and the separate s 5A(2)(b) warning-to-remain power. The subpoena route retains the prescribed-manner and essential-to-just-decision requirements. The warning route concerns a person already attending DVA proceedings who was not subpoenaed as a witness. The same qualified court must conduct the proceedings and exercise the judicial power. The warning event's person-level join to the s 5A(3) offence record remains an explicit outstanding model boundary. Source: `source/section-1-court-definition-section-5a-witness-powers-link-2026-12-24.md`.


### Court qualification in section 5B(1) (24 December 2026)

The section 1 defined DVA court class governs the separate s 5B(1)(a) adjournment and s 5B(1)(b) provider-direction powers. Both are tied to the same proceedings court and qualified judicial actor. The adjournment remains discretionary; both powers retain the shared s 4 application, qualifying electronic-communication and necessity gateway, while the provider direction additionally retains its separate provider-belief condition. Provider qualification and court qualification are distinct typed concepts. Source/model: `source/section-1-court-definition-section-5b-judicial-powers-link-2026-12-24.md`.


### 1.2 Front-matter source and legal-effect boundary

The long title, Preamble and enacting formula are original Act text at GG 19537, printed folio 2. The Arrangement of Sections was inserted by Act 14 of 2021 s 1, GG 45824, printed folios 2 and 4, and commenced on 14 April 2023 under Proclamation R.117/2023. The Arrangement lists 34 entries; the Preamble is a separate component in the 35-component Whole-Act inventory. See `source/b1-primary-source-reconciliation-preamble-and-arrangement-2026-12-24.md`.
