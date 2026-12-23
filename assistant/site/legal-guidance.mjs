/**
 * Deterministic, curated legal-route synthesis for common DVA research questions.
 * This is an evidence-selection and presentation layer, not a legal decision engine.
 */
const ROUTES = [{
  id: "missed-court-date",
  matches: /^(?!.*\b(?:(?:do not|don't|dont)\s+(?:want|wish|intend|plan)|never\s+(?:want|wish|intend|plan))\s+to\s+miss\b)(?!.*\b(?:did not|didn't|didnt|have not|haven't|havent|has not|hasn't|hasnt|never)\s+miss(?:ed)?\b)(?!.*\b(?:avoid|prevent)\w*\b.{0,60}\b(?:miss|missing|forget|forgetting)\b)(?:[\s\S]*?\b(?:i\s+)?(?:missed|miss|forgot|forget|failed to attend|did not attend|could not attend|couldn't attend|was unable to attend|was late for)\b.{0,100}\b(?:court|hearing|appearance|return date|court date)\b|[\s\S]*?\b(?:court date|return date|court hearing)\b.{0,100}\b(?:missed|miss|forgot|failed to attend|did not attend|could not attend|couldn't attend|unable to attend)\b|[\s\S]*?\b(?:i\s+)?(?:don't know|do not know|am not sure|am unsure)\b.{0,50}\b(?:missed|forgot)\b.{0,80}\b(?:court|hearing|appearance|return date|court date)\b|[\s\S]*?\bwhat happens if i (?:do not|don't|did not|didn't|could not|couldn't) (?:go|appear|attend) (?:to |in |at )?court\b|[\s\S]*?\bwhat happens if i was unable to attend (?:court|the hearing|the return date)\b)/i,
  title: "I missed a court date — what should I do?",
  introduction: "Act promptly. First contact the court that was due to hear the matter (using the case number on your papers) and ask what happened, whether an order or warrant was issued, and what date or step now applies. Do not assume the case was dismissed, automatically postponed or that nothing happened. The legal consequences depend on the type of case and your role. The Domestic Violence Act rules below apply only if this was a protection-order proceeding under that Act.",
  sections: [
    {
      title: "1. Take these steps now, whatever the type of case",
      body: [
        "Contact the clerk or court office as soon as it opens. Give the case number, the court name, the date you missed and whether you are the complainant/applicant, respondent, accused or another party. Ask the court to confirm the recorded outcome, whether an order, warrant or judgment was made, whether a new date was allocated, and how to obtain a copy of the relevant record or order.",
        "If you have an attorney or legal representative, contact them immediately and ask them to check the court record and advise what application or explanation is required. If you missed the date because of illness, transport failure, an emergency or another serious reason, preserve supporting proof and write down a dated account while events are fresh. Do not assume that sending an email or explanation itself restores the hearing.",
        "If you are an accused person, were released on bail, or have reason to think a warrant may have been issued, treat this as urgent: contact your attorney and the court promptly. Do not ignore a warrant or breach any bail condition. The consequences in criminal proceedings are not determined by the Domestic Violence Act guidance on this page."
      ],
      provisions: []
    },
    {
      title: "2. If this was a Domestic Violence Act case and you are the complainant/applicant",
      body: [
        "The result depends on whether an interim protection order had already been issued. If there was an interim order and you (the complainant) did not attend the return date, section 6(2A) says the court must extend the interim protection order and the return date. The clerk must notify you of the extended date. If you also missed the extended date, the court may discharge the interim order.",
        "If no interim protection order had been issued and you did not attend the return date, section 6(2B) says the court may, after considering evidence previously received, either set a new return date for oral evidence or discharge the matter. The clerk must notify the parties if a new date is set.",
        "Do not guess which outcome occurred. Contact the clerk of the court that issued the notice, give the case number, and ask whether the matter was postponed, discharged, or an interim order extended. Ask for the written order or notice and the next date. If the matter was discharged or the interim order was set aside, get legal advice promptly about whether a fresh application or other step is available."
      ],
      provisions: ["DVA-116-1998-s5", "DVA-116-1998-s6"]
    },
    {
      title: "3. If this was a Domestic Violence Act case and you are the respondent",
      body: [
        "If an interim protection order was in force and you missed the return date, section 6(1) provides that the court must issue a final protection order if it is satisfied that you were properly served and the application contains prima facie evidence of domestic violence.",
        "If no interim order had been issued, section 6(1A) provides for the court to hear the matter in your absence if proper service is established. If, after considering the evidence, the court finds on a balance of probabilities that domestic violence was committed or is being committed, it must issue a final protection order.",
        "Contact the court immediately to establish whether a final order was made and obtain a copy. If an order exists, read every term and comply with it; do not contact the complainant in a way the order prohibits. Obtain legal advice urgently about the record and any lawful procedure available to address the outcome. Do not assume that explaining your absence informally cancels or suspends an order."
      ],
      provisions: ["DVA-116-1998-s5", "DVA-116-1998-s6"]
    },
    {
      title: "4. If both parties missed a Domestic Violence Act return date",
      body: [
        "Where an interim protection order had been issued, section 6(2A) requires the court to extend the interim order and the return date when both parties fail to appear. The clerk must notify both parties of the extended date. The court may discharge the interim order if the complainant also fails to attend that extended date.",
        "Where no interim order had been issued, section 6(2B) allows the court, after considering evidence previously received, to set a new date for oral evidence or discharge the matter. The clerk must notify the parties if a new date is set.",
        "Check the court record rather than relying on an assumption that the matter remains pending. If you have not received notice of the outcome or new date, contact the clerk and ask for the recorded order and confirmation of the next step."
      ],
      provisions: ["DVA-116-1998-s5", "DVA-116-1998-s6"]
    }
  ],
  nextSteps: [
    "Find your case number and the court name on the notice, summons or previous order.",
    "Contact that court immediately and ask for the recorded outcome, any order or warrant, and the next date. Request a copy of the order or notice.",
    "Tell your attorney or legal representative what happened. Preserve evidence explaining why you were absent.",
    "If this was a Domestic Violence Act matter, establish whether you were the complainant/applicant or respondent and whether an interim protection order had been issued; those facts change the section 6 consequences."
  ],
  qualification: "This is general procedural information, not a determination of what happened in your case or advice on a criminal, civil, family or other proceeding. Sections 5 and 6 discussed here concern Domestic Violence Act protection-order proceedings only. The repository corpus is experimental, has not received independent legal review and is not certified as current. Confirm the court record and current procedure with the clerk or a South African legal practitioner. If there may be a warrant, bail issue or final protection order, seek advice urgently."
}, {
  id: "harassment-protection",
  matches: /(?:what (?:do|can|should) i do if|what can i do when|if someone is|someone is|being)\s+(?:someone\s+)?(?:harass(?:ing|es|ed)|stalk(?:ing|s)?)|\b(?:my|a|the)\s+(?:neighbou?r|colleague|co-worker|coworker|landlord|tenant|friend|family member|ex-partner|partner|relative)\s+(?:(?:is|keeps?)\s+)?(?:harass(?:ing|es|ed)|stalk(?:ing|s)?)\b/i,
  title: "What can I do if someone is harassing me?",
  introduction: "The Domestic Violence Act (DVA) may provide a protection-order route where the conduct falls within its definition of domestic violence and the parties have a qualifying domestic relationship. The correct route depends first on who is responsible and the full relationship between you. Do not decide from a label alone: a neighbour, colleague, landlord or stranger is not automatically inside or outside the statutory definition. If the DVA relationship requirement is not met, the Protection from Harassment Act may provide a separate route, subject to its own requirements.",
  sections: [
    {
      title: "1. Identify the applicable legal route",
      body: [
        "The Act's definition of domestic violence includes harassment. That does not mean every unwanted or unpleasant interaction automatically qualifies: the statutory definition and the facts must be considered. Equally, do not assume that a person is outside the DVA merely because they are described as a neighbour, colleague or another non-family contact; assess the actual relationship against section 1.",
        "If the person is not someone against whom the DVA route applies, section 1(2)(a) preserves a possible application under the Protection from Harassment Act 17 of 2011, where its own requirements are met. Section 1(2)(b) permits that application to be made at the same time as a DVA section 4 application."
      ],
      provisions: ["DVA-116-1998-s1"]
    },
    {
      title: "2. Consider an application for a protection order",
      body: [
        "Section 4 allows a complainant to apply to a court with jurisdiction in the prescribed form and manner. The application is made ex parte, meaning the respondent is not first notified as a condition of making the application.",
        "Ordinary filing is through the clerk of the court or the court's electronic address. The Act also provides a distinct urgent route for applications outside ordinary court hours or on non-court days.",
        "If you are unrepresented, the clerk has statutory information duties, including explaining available relief and the right to lodge a criminal complaint where an offence has been committed. Supporting affidavits from people with relevant knowledge may accompany the application; section 4(6) does not make them universally mandatory."
      ],
      provisions: ["DVA-116-1998-s2", "DVA-116-1998-s4"]
    },
    {
      title: "3. Understand the interim and final-order stages",
      body: [
        "The court must consider the application as soon as reasonably possible. Under section 5(2), an interim protection order must issue where the statutory threshold is met: prima facie evidence of domestic violence, resulting actual or possible harm, and immediate necessity for protection. The respondent need not first be notified.",
        "The matter then proceeds under section 6. The court considers the applicable procedural route and evidence before deciding whether to issue a final protection order. An interim order and a final order are distinct stages, and an interim order takes effect on service of its existence and content on the respondent."
      ],
      provisions: ["DVA-116-1998-s5", "DVA-116-1998-s6"]
    },
    {
      title: "4. Prepare a clear record of what happened",
      body: [
        "As a practical preparation step—not a special statutory filing requirement—keep a dated chronology of incidents, preserve original messages and call records where available, and note witnesses or other people with direct knowledge. Keep copies of material you may wish to show a legal adviser or the court.",
        "The court's powers under section 7 and the warrant provisions in section 8 are relevant to the terms and enforcement architecture of protection orders. The precise relief appropriate to a particular case depends on the facts and the court."
      ],
      provisions: ["DVA-116-1998-s7", "DVA-116-1998-s8"]
    }
  ],
  nextSteps: [
    "Work out whether the person is in a qualifying domestic relationship with you; that determines whether the DVA route is potentially available.",
    "If it is, approach the clerk of a court with jurisdiction about the prescribed section 4 application and available assistance.",
    "If the person is outside that relationship, ask specifically about the Protection from Harassment Act route preserved by DVA section 1(2)(a)."
  ],
  qualification: "This is a structured research explanation, not a determination that the conduct meets a statutory test or that a court will grant an order. The repository corpus is experimental, has not received independent legal review, and is not certified as current. Verify the operative law and prescribed process with an appropriate South African legal practitioner or court official. Do not rely on this research interface for an urgent safety decision."

}, {
  id: "third-party-protection-application",
  matches: /\bcan (?:someone|anyone|a person) apply for (?:a )?protection order on (?:my|their|someone's) behalf\b|\b(?:apply|application) for (?:a )?protection order on (?:my|their|someone's|a child's) behalf\b|\bcan (?:a )?child apply for (?:a )?protection order\b|\bcan i (?:apply for|get) (?:a )?(?:domestic violence )?protection order for (?:my|a|the) child\b/i,
  title: "Can someone apply for a protection order on another person's behalf?",
  introduction: "This answer explains who may apply under section 4 of the Domestic Violence Act (DVA); it does not establish that the DVA applies to the underlying conduct or relationship. The Act's section 1 definitions still govern whether a DVA protection-order application is available. Where it does apply, a functionary or another person with a material interest in the complainant's wellbeing may apply on the complainant's behalf, subject to consent rules and specific exceptions. Children have an express route of their own.",
  sections: [
    {
      title: "1. A person with a material interest may apply on the complainant's behalf",
      body: [
        "Under section 4(3), a functionary or another person who has a material interest in the complainant's wellbeing may bring a protection-order application on the complainant's behalf.",
        "The application ordinarily requires the complainant's written consent. The consent requirement does not apply where the complainant is a child and the court considers the application to be in that child's best interests, or where the court considers the complainant unable to provide the required consent."
      ],
      provisions: ["DVA-116-1998-s4"]
    },
    {
      title: "2. A child may apply without parental consent or assistance",
      body: [
        "Section 4(4) provides that any child, or any person on behalf of a child, may apply to the court for a protection order without the consent or assistance of a parent, guardian or any other person.",
        "This is a distinct statutory route; it does not require the child to first obtain a parent's permission."
      ],
      provisions: ["DVA-116-1998-s4"]
    },
    {
      title: "3. The clerk has information duties where the applicant is unrepresented",
      body: [
        "Under section 4(2), if the complainant or a person applying under subsection (3) is not represented by a legal practitioner, the clerk of the court must explain the relief available under the Act and the right to lodge a criminal complaint if an offence has been committed."
      ],
      provisions: ["DVA-116-1998-s4"]
    }
  ],
  nextSteps: [
    "If you are applying for another person, identify your role and the material interest you have in their wellbeing.",
    "Obtain the complainant's written consent unless one of the statutory exceptions applies; the court decides whether the child-best-interests or inability-to-consent exception is met.",
    "For a child, section 4(4) allows the child or another person on the child's behalf to apply without parental or guardian consent or assistance."
  ],
  qualification: "This explains the application routes in section 4; it does not determine whether a particular person qualifies to apply or whether a court will grant an order. The repository corpus is experimental, has not received independent legal review and is not certified as current. Confirm the prescribed process with the clerk of the court or a South African legal practitioner."
}, {
  id: "respondent-received-protection-order-notice",
  matches: /^(?=[\s\S]*\b(?:protection order|domestic violence|DVA)\b)[\s\S]*?(?:\b(?:what do i do|what should i do|what must i do|how do i respond)\b.{0,100}\b(?:receive(?:d)?|get|got|served with|given)\b.{0,80}\b(?:notice|papers|documents|application)\b.{0,80}\bprotection order\b|\b(?:i have been|i've been|i was) served with\b.{0,80}\b(?:notice|papers|documents|application)\b.{0,80}\bprotection order\b|\b(?:receive(?:d)?|get|got|served with)\b.{0,80}\b(?:notice to (?:respond|show cause)|notice calling on (?:me|the respondent) to show cause)\b|\bhow (?:do|can) i oppose (?:a|the) protection order\b|\brespondent.{0,60}\breturn date\b|\b(?:i have received|i've received|i got|i was served with) an? interim protection order\b|\b(?:i am|i'm) the respondent in (?:a|the) protection order application\b)/i,
  title: "I have received notice about a protection order — what must I do?",
  introduction: "Treat the return date on the court papers as important. Under section 5, you may have been served with an interim protection order, or with the application and a notice to show cause because no interim order was issued. Read the documents carefully: the steps and legal effect are different.",
  sections: [
    {
      title: "1. Identify exactly what the court has served",
      body: [
        "If the papers include an interim protection order, section 5(3) says the respondent must be served with the application and supporting material, the recorded evidence, and the original interim order. The order calls on the respondent to show cause on the return date why it should not be made final.",
        "If there is no interim order, section 5(4) requires service of certified copies of the application and supporting affidavits together with a prescribed notice calling on the respondent to show cause on the stated return date why a protection order should not be issued.",
        "Do not assume that a notice to show cause is itself a final protection order. Check whether a separate interim order is included and read every prohibition, condition and date on it."
      ],
      provisions: ["DVA-116-1998-s5"]
    },
    {
      title: "2. Attend court on the return date if you wish to oppose the order",
      body: [
        "Section 6(2) deals with a respondent who appears on the return date to oppose the issuing of a protection order. The court must hear the matter, consider the evidence already received and may consider further affidavits or oral evidence as it directs.",
        "The Act does not say that every respondent must file a written opposing affidavit within 10 days. Section 5(5) instead says the return date may not be less than 10 days after service. It also permits the respondent to anticipate the return date on not less than 24 hours' written notice to the complainant and the court. Do not mistake that minimum interval for a universal 10-day filing deadline.",
        "If you cannot attend, contact the court clerk and a legal practitioner immediately. Do not simply ignore the date or assume that sending a letter will replace appearing in court."
      ],
      provisions: ["DVA-116-1998-s5", "DVA-116-1998-s6"]
    },
    {
      title: "3. Prepare the facts and evidence you want the court to consider",
      body: [
        "Read the application and each supporting affidavit. Make a point-by-point note of what you admit, dispute or cannot verify. Gather relevant messages, documents, photographs, records and witness details, preserving original material and dates.",
        "Prepare to explain your version clearly and why you oppose the order or any particular terms. The court may direct further affidavits or oral evidence. If there is a dispute of fact, section 6(2)(c) allows the court, on application by either party, to adjourn the matter to allow further evidence; where an interim order is in place, the court must extend it in that situation.",
        "Section 14 allows either party to be represented by a legal practitioner. If you cannot afford service costs, section 13(2) says the regulations must provide for State financial assistance in qualifying circumstances; ask the clerk about the current process."
      ],
      provisions: ["DVA-116-1998-s6", "DVA-116-1998-s13", "DVA-116-1998-s14"]
    },
    {
      title: "4. Do not disregard an interim order or the consequences of missing court",
      body: [
        "If an interim protection order has been served, section 5(6) says it takes effect when its existence and content have been served on you. Comply with its terms while it remains in force unless a court changes or sets it aside. A notice without an interim order is a different situation, but you must still take the return date seriously.",
        "If you do not appear, the court may proceed. Under section 6(1), where an interim-order return date applies, the court must issue a final order if proper service is proved and the application contains prima facie evidence of domestic violence. Under section 6(1A), where no interim order was issued, the court must hear the matter and, if it finds on a balance of probabilities that domestic violence was committed or is being committed, it must issue a final order."
      ],
      provisions: ["DVA-116-1998-s5", "DVA-116-1998-s6"]
    }
  ],
  nextSteps: [
    "Check the return date, court name and case number immediately. Keep the notice, application, affidavits, proof of service and every page of any interim order together.",
    "Determine whether an interim protection order is included. If it is, read and obey its terms from service; do not treat it as merely an invitation to attend.",
    "If you oppose the application, prepare your response and evidence and attend the stated return date. Ask the clerk promptly how the court wants further affidavits or documents delivered.",
    "Obtain legal advice as soon as possible, particularly if the return date is close, the papers are incomplete, or you dispute important facts. Section 14 permits legal representation."
  ],
  qualification: "This is general procedural information based on sections 5, 6, 13 and 14 of the Domestic Violence Act; it cannot assess the papers you received or replace advice on your case. The repository corpus is experimental, has not received independent legal review and is not certified as current. The actual notice and any interim order control the dates and terms you must address. If you share the wording of the notice with personal details removed, the document type and next procedural step can be identified more precisely."
}, {
  id: "protection-order-application",
  matches: /^(?!.*\b(?:change|changed|vary|varied|set aside|cancel|cancelled|remove|removed|where i (?:live|work|study)|where (?:the )?respondent lives|where (?:the )?incident happened|in a different (?:town|area|province))\b).*?\b(?:(?:how\s+(?:do|can)\s+i\s+)?(?:apply\s+for|get|obtain|make\s+an?\s+application\s+for|need|want)\s+(?:a\s+)?(?:domestic\s+violence\s+)?(?:protection|restraining)\s+order|process\s+for\s+(?:a\s+)?(?:protection|restraining)\s+order)\b/i,
  title: "How do I apply for a protection order?",
  introduction: "This answer explains the Domestic Violence Act (DVA) application process only; it does not establish that the Act applies to your circumstances. The DVA route requires conduct within the Act and a qualifying domestic relationship under section 1. In South African DVA terminology, the remedy is a protection order; if you use “restraining order” colloquially, this route does not decide whether a different remedy is appropriate. The key questions are whether the relationship falls within the Act, which court has jurisdiction, and what protection is justified by the circumstances.",
  sections: [
    {
      title: "1. Check whether the Act applies to the relationship",
      body: [
        "The DVA applies to domestic violence in a qualifying domestic relationship. Section 1 defines both concepts; the relationship is not limited to people who are or were married.",
        "The application route and who may apply are governed by section 4. If the relationship does not fall within the DVA, a different legal route may be relevant."
      ],
      provisions: ["DVA-116-1998-s1", "DVA-116-1998-s4"]
    },
    {
      title: "2. Make an application at a court",
      body: [
        "Section 4 provides for an application to a court with jurisdiction, in the prescribed form and manner. The application is made ex parte: the respondent is not first notified as a precondition to lodging it.",
        "The Act provides for assistance through the clerk of the court, including information about available relief and the application process. It also contains an urgent application route for circumstances outside ordinary court hours or on non-court days."
      ],
      provisions: ["DVA-116-1998-s2", "DVA-116-1998-s4"]
    },
    {
      title: "3. The court considers whether an interim order is justified",
      body: [
        "Under section 5, the court considers the application and must issue an interim protection order when the statutory requirements are met. These include prima facie evidence of domestic violence, actual or possible harm, and the immediate need for protection.",
        "An interim order is not the same as a final order. The Act sets out how the respondent is notified and how the matter proceeds."
      ],
      provisions: ["DVA-116-1998-s5"]
    },
    {
      title: "4. The matter proceeds to a decision on a final order",
      body: [
        "Section 6 governs the later hearing and the court's decision whether to issue a final protection order. Section 7 sets out the court's powers and the kinds of terms that may be included.",
        "The particular order depends on the evidence, the statutory requirements and the court's decision."
      ],
      provisions: ["DVA-116-1998-s6", "DVA-116-1998-s7"]
    }
  ],
  nextSteps: [
    "Identify the relationship between you and the respondent and check it against the DVA definition of domestic relationship.",
    "Approach the clerk of a court with jurisdiction and ask for the prescribed section 4 application and assistance with completing it.",
    "Write down the incidents in date order and retain relevant messages, records and witness details that may assist the application."
  ],
  qualification: "This is a general explanation of the Act's application route, not a decision that the Act applies to a particular relationship or that an order will be granted. The corpus is experimental, has not received independent legal review and is not certified as current. Confirm the current prescribed forms and process with the court or a South African legal practitioner."
}, {
  id: "protection-order-variation",
  matches: /^(?!.*\b(?:pending|interim)\b.{0,100}\b(?:protection order )?application\b)(?!.*\b(?:withdraw|withdrawal|cancel|cancelled|dismiss)\b.{0,60}\bapplication\b)(?!.*\b(?:postpone|postponement|reschedule|adjourn|adjournment|move|change)\b.{0,60}\b(?:hearing|court date|return date)\b)(?:\bhow do i get (?:a|the) protection order (?:removed|cancelled)\b|\bhow do i have (?:a|the) protection order (?:changed|varied|set aside|cancelled|removed)\b|\b(?:i want to|i need to|i would like to)\s+(?:change|vary|set aside|cancel|remove)\s+(?:a|the)\s+protection order\b|\b(?:can i|how can i|how do i)\s+(?:change|vary|set aside|cancel|remove)(?: or (?:change|vary|set aside|cancel|remove))?\s+(?:a|the)\s+protection order\b|\bcan (?:a|the) protection order be (?:changed|varied|set aside|cancelled|removed)(?: or (?:changed|varied|set aside|cancelled|removed))?\b|\b(?:variation|varying|setting aside|cancelling|cancellation) of (?:a|the) protection order\b)/i,
  title: "Can a protection order be changed or set aside?",
  introduction: "Section 10 provides a court process for a complainant or respondent to apply to vary or set aside a final protection order. The other party must receive written notice, and the court must be satisfied that the statutory grounds are met.",
  sections: [
    {
      title: "1. Either party may apply to the court",
      body: [
        "Under section 10(1), a complainant or respondent may apply in the prescribed manner for the variation or setting aside of a protection order issued under section 6. The applicant must give written notice to the other party and the court concerned.",
        "If the other party opposes the application, they must give written notice within 10 days after service of the application notice, setting out the grounds and facts relied on."
      ],
      provisions: ["DVA-116-1998-s10"]
    },
    {
      title: "2. The court must consider the statutory grounds",
      body: [
        "Section 10(2) allows the court to grant the application if it is satisfied that circumstances have changed materially since the original order, good cause has been shown, and proper service has been effected on the respondent.",
        "Where the complainant applies to vary or set aside the order, the court may not grant the application unless satisfied that it is made freely and voluntarily."
      ],
      provisions: ["DVA-116-1998-s10"]
    },
    {
      title: "3. The parties must be notified of the result",
      body: [
        "If the protection order is varied or set aside, section 10(3) requires the clerk of the court to forward the prescribed notice to both the complainant and the respondent."
      ],
      provisions: ["DVA-116-1998-s10"]
    }
  ],
  nextSteps: [
    "Approach the court concerned and ask for the prescribed section 10 process for varying or setting aside a final protection order.",
    "Give written notice to the other party and the court, and set out the material change in circumstances and the reasons supporting the application.",
    "If you are the complainant, ensure that any application to set aside or vary the order is made freely and voluntarily; the court must be satisfied of this."
  ],
  qualification: "This is a general explanation of the section 10 procedure, not a prediction that the court will vary or set aside a particular order. The repository corpus is experimental, has not received independent legal review and is not certified as current. Confirm the prescribed process and current law with the court or a South African legal practitioner."
}, {
  id: "court-jurisdiction",
  matches: /\b(?:(?:which|what) court (?:can i apply to|has jurisdiction)|where can i apply for (?:a )?protection order|do i have to apply (?:where|in the area where) (?:the )?respondent lives|must i apply (?:where|in the area where) (?:the )?respondent lives|can i apply (?:for (?:a )?protection order )?(?:where i (?:live|work|study)|where (?:the )?incident happened|in a different (?:town|area|province)))\b/i,
  title: "Which court can I apply to?",
  introduction: "Section 12 gives several possible territorial connections for a protection-order application. You are not confined to a court near the respondent, and the Act does not require a minimum period of residence for the residence-based connections it lists.",
  sections: [
    {
      title: "1. A court may have jurisdiction through either party or the events",
      body: [
        "Section 12(1) gives jurisdiction to a court in an area where the complainant permanently or temporarily resides, studies, carries on business or is employed; where the respondent does any of those things; or where the cause of action arose.",
        "The statutory options are alternatives. The appropriate court therefore depends on the connection between the area and the complainant, respondent or events."
      ],
      provisions: ["DVA-116-1998-s12"]
    },
    {
      title: "2. No minimum residence period is required",
      body: [
        "Section 12(2) expressly says that no specific minimum period is required in relation to the residence or other personal connections in section 12(1)(a) and (b).",
        "A protection order granted under the Act is enforceable throughout South Africa under section 12(3)."
      ],
      provisions: ["DVA-116-1998-s12"]
    }
  ],
  nextSteps: [
    "Identify the areas where you or the respondent live, work, study or carry on business, and where the relevant events occurred.",
    "Ask the clerk of a court in one of those areas to confirm its jurisdiction and assist with the section 4 application process.",
    "If you have moved recently, explain that fact; section 12(2) does not impose a minimum residence period for the listed connections."
  ],
  qualification: "This is a general explanation of the territorial-jurisdiction provisions, not a determination that a particular court has jurisdiction on your facts. The repository corpus is experimental, has not received independent legal review and is not certified as current. Confirm the appropriate court and current procedure with the clerk or a South African legal practitioner."
}, {
  id: "domestic-violence-definition",
  matches: /\b(?:what (?:counts as|is) domestic violence|define domestic violence|meaning of domestic violence|examples of domestic violence)\b/i,
  title: "What counts as domestic violence?",
  introduction: "The Act uses a broad definition. It covers specified forms of abuse and other conduct, but the DVA protection-order route also depends on the relationship between the complainant and respondent.",
  sections: [
    { title: "1. The Act lists several forms of abuse and harmful conduct", body: [
      "Section 1 includes physical abuse, sexual abuse, emotional, verbal or psychological abuse, economic abuse, intimidation, harassment, sexual harassment, related-person abuse, spiritual abuse, damage to property, elder abuse, coercive behaviour, controlling behaviour and exposing a child to domestic violence.",
      "The definition also addresses certain non-consensual entry into a complainant's residence, workplace or place of study where the parties do not share that place, and other intimidating, threatening, abusive, degrading, offensive or humiliating behaviour."
    ], provisions: ["DVA-116-1998-s1"] },
    { title: "2. The conduct must meet the definition's harm requirement", body: [
      "The listed conduct is framed by the concluding requirement in section 1: it must harm the complainant or inspire the reasonable belief that harm may be caused to the complainant. The label alone does not decide whether particular facts meet the statutory definition."
    ], provisions: ["DVA-116-1998-s1"] },
    { title: "3. The DVA route depends on a domestic relationship", body: [
      "Section 1 defines domestic relationship through several categories, including present or former marriage, certain cohabiting relationships, parenthood or parental responsibility, family relationships, engagement or dating relationships, and qualifying close relationships involving a shared residence.",
      "The Act's complainant and respondent definitions connect the protection-order route to that domestic relationship. A person outside the definition may need to consider another legal route."
    ], provisions: ["DVA-116-1998-s1", "DVA-116-1998-s4"] }
  ],
  nextSteps: [
    "Identify the conduct and compare it with the categories and harm requirement in section 1.",
    "Check the relationship against the statutory definition of domestic relationship.",
    "If both appear relevant, read section 4 on applying for a protection order and seek help from the clerk of a court with jurisdiction."
  ],
  qualification: "This is a structured explanation of the repository's experimental comparison text, not a finding that particular conduct is domestic violence or that a protection order will be granted. The corpus is not independently legally reviewed or certified as current. Verify the operative law with a South African legal practitioner or court official."
}, {
  id: "protection-order-terms",
  matches: /\b(?:what (?:can|does) (?:a|the) protection order (?:include|do|say|cover)|what can (?:the )?court (?:order|prohibit)|what conditions can (?:a|the) protection order include|terms of (?:a|the) protection order|what protection can (?:i|get|the court provide)|can (?:a|the) protection order (?:stop|prevent|prohibit) (?:the respondent|someone|him|her|them) from|can (?:the )?court (?:order|prohibit) .{1,100} under (?:a|the) protection order)\b/i,
  title: "What can a protection order include?",
  introduction: "Section 7 describes prohibitions and additional conditions a court may include in a protection order. The terms depend on the statutory powers, the evidence and the circumstances of the case.",
  sections: [
    { title: "1. The order can prohibit domestic violence and specified conduct", body: [
      "Section 7(1) allows the court to prohibit the respondent from committing or attempting domestic violence, or getting another person to do so. It also lists restrictions concerning entry into shared or specified residences, the complainant's residence, workplace or place of study, and disclosure of specified communications.",
      "The court may also prohibit another act specified in the order. Some residence-related prohibitions have additional statutory conditions."
    ], provisions: ["DVA-116-1998-s7"] },
    { title: "2. The court may add conditions needed for safety and wellbeing", body: [
      "Under section 7(2), the court may impose additional conditions it considers reasonably necessary for the complainant's protection, safety, health or wellbeing. The section gives examples, including seizure of a weapon under section 9 and police assistance when collecting personal property."
    ], provisions: ["DVA-116-1998-s7", "DVA-116-1998-s9"] },
    { title: "3. Other forms of relief may be available", body: [
      "Section 7 also addresses rent or mortgage obligations in a specified shared-residence situation, emergency monetary relief, and matters concerning a child's contact with the respondent. It contains safeguards concerning disclosure of the complainant's or a related person's address and contact details.",
      "These are powers the court may exercise under the section; they are not automatic terms in every protection order."
    ], provisions: ["DVA-116-1998-s7"] }
  ],
  nextSteps: [
    "Write down the specific conduct or risk that the order needs to address.",
    "When applying under section 4, explain the protection sought and the facts supporting it.",
    "Ask the clerk of the court or a legal practitioner about the relevant section 7 powers and any supporting evidence."
  ],
  qualification: "This is a general map of powers described in the repository's experimental comparison text. It does not predict which conditions a court will impose. The text is not independently legally reviewed or certified as current; verify the operative law and procedure before relying on it."
}, {
  id: "protection-order-breach",
  matches: /^(?!.*\b(?:bail|bail conditions|release conditions|criminal case|criminal proceedings)\b)(?:\b(?:what happens (?:if|when)|what can i do if|what should i do if)\s+(?:(?:the|a)\s+)?(?:respondent|someone|they|he|she|my (?:partner|ex))\s+(?:breach(?:es|ed)?|contraven(?:es|ed)|breaks?|violat(?:es|ed)|ignore(?:s|d)?|disobey(?:s|ed)?|does not (?:follow|obey|comply with))\s+(?:(?:the|a)\s+)?(?:protection order|order)\b|what happens (?:if|when) (?:the )?(?:protection order|order) (?:is )?(?:breached|violated|broken|ignored|not obeyed|not followed)\b|\b(?:my|the) (?:partner|ex|boyfriend|girlfriend|husband|wife)\b.{0,40}\b(?:keeps?|continues? to)\s+(?:contact(?:ing)?|messag(?:ing)?|call(?:ing)?|approach(?:ing)?)\s+me\b.{0,80}\b(?:no[- ]contact|contact ban)\b|what (?:do|must) (?:the )?police do (?:if|when) (?:the )?(?:protection order|order) (?:is )?(?:breached|violated|broken)\b)/i,
  title: "What happens if a protection order is breached?",
  introduction: "A breach of a prohibition, condition, obligation or order in section 7 is an offence. Section 8 sets out a specific process for taking the warrant and a prescribed affidavit to the police; the Act distinguishes the circumstances for arrest from those for a notice to appear.",
  sections: [
    {
      title: "1. Keep the protection order and report the alleged breach",
      body: [
        "Section 8 provides for a warrant of arrest to be authorised when a protection order is issued, with execution suspended while the respondent complies with the order. The warrant remains in force unless the protection order is set aside or the warrant is cancelled after execution.",
        "For the section 8(4) process, the complainant may give a member of the South African Police Service the warrant together with an affidavit in the prescribed form stating that the respondent has contravened a prohibition, condition, obligation or order in the protection order."
      ],
      provisions: ["DVA-116-1998-s8"]
    },
    {
      title: "2. The police must assess the risk and follow the statutory route",
      body: [
        "If the police member has reasonable grounds to suspect that the complainant is suffering or may suffer harm because of the alleged breach, the member must immediately arrest the respondent, subject to section 8(5).",
        "The member must consider the risk to the safety, health or wellbeing of the complainant or a related person and damage to property; the seriousness of the alleged breach; how long ago it occurred; and the nature and extent of harm previously suffered in the domestic relationship.",
        "If the member considers there are insufficient grounds for arrest under that test, the member must immediately give the respondent a prescribed written notice to appear in court on the stated date and time. A duplicate original is sent to the clerk of the court."
      ],
      provisions: ["DVA-116-1998-s8"]
    },
    {
      title: "3. Breach is a criminal offence",
      body: [
        "Section 17(1)(a) makes it an offence to contravene a prohibition, condition, obligation or order imposed under section 7. On a first conviction, the penalty is a fine or imprisonment for up to five years, or both. On a second or subsequent conviction, the penalty is a fine or imprisonment for up to 10 years.",
        "When the warrant and affidavit are handed to the police, section 8(6) also requires the member to inform the complainant of the right to lay a charge at the same time, if applicable, and explain how to do so."
      ],
      provisions: ["DVA-116-1998-s17", "DVA-116-1998-s8"]
    }
  ],
  nextSteps: [
    "Keep a copy of the protection order and record the alleged breach, including dates, times, messages, witnesses and any resulting harm.",
    "Ask the clerk of the court about the warrant and the prescribed section 8(4) affidavit; the Act's police process requires those documents.",
    "If there is immediate danger, contact the South African Police Service or emergency services without waiting to complete paperwork."
  ],
  qualification: "This explains the statutory breach and enforcement route; it does not determine whether a particular event is a breach or predict whether an arrest will occur. The repository corpus is experimental, has not received independent legal review and is not certified as current. Verify the operative law and prescribed forms with a South African legal practitioner or court official."
}

];

export function buildLegalGuidance(question, corpus) {
  if (typeof question !== "string" || !question.trim() || !corpus || !Array.isArray(corpus.provisions)) return null;
  const route = ROUTES.find((item) => item.matches.test(question));
  if (!route) return null;
  const byLogicalId = new Map(corpus.provisions.map((item) => [item.logical_id, item]));
  const logicalIds = [...new Set(route.sections.flatMap((section) => section.provisions))];
  const evidence = logicalIds.map((id) => byLogicalId.get(id)).filter(Boolean);
  const available = new Set(evidence.map((item) => item.logical_id));
  const missingEvidence = logicalIds.filter((id) => !available.has(id));
  // Never present a curated legal route as complete when any declared
  // supporting provision is absent. Let the caller fall back to corpus search.
  if (missingEvidence.length) return null;
  return {
    id: route.id, title: route.title, introduction: route.introduction,
    sections: route.sections, nextSteps: route.nextSteps, qualification: route.qualification,
    evidence: evidence.map((item) => ({
      id: item.id, logical_id: item.logical_id, heading: item.heading,
      provision_path: item.provision_path, legal_review_status: item.legal_review_status,
      temporal_status: item.temporal_status,
    })),
    missingEvidence,
  };
}
