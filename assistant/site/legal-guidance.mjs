/**
 * Deterministic, curated legal-route synthesis for common DVA research questions.
 * This is an evidence-selection and presentation layer, not a legal decision engine.
 */
const ROUTES = [{
  id: "harassment-protection",
  matches: /(?:what (?:do|can|should) i do if|what can i do when|if someone is|someone is|being)\s+(?:someone\s+)?(?:harass(?:ing|es|ed)|stalk(?:ing|s)?)/i,
  title: "What can I do if someone is harassing me?",
  introduction: "The Domestic Violence Act may provide a protection-order route where the conduct falls within its definition of domestic violence and the parties have a qualifying domestic relationship. The correct route depends first on who is responsible and the relationship between you.",
  sections: [
    {
      title: "1. Identify the applicable legal route",
      body: [
        "The Act's definition of domestic violence includes harassment. That does not mean every unwanted or unpleasant interaction automatically qualifies: the statutory definition and the facts must be considered.",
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
  id: "protection-order-application",
  matches: /\b(?:how\s+(?:do|can)\s+i\s+)?(?:apply\s+for|get|obtain|make\s+an?\s+application\s+for)\s+(?:a\s+)?(?:domestic\s+violence\s+)?protection\s+order\b|\bprocess\s+for\s+(?:a\s+)?protection\s+order\b/i,
  title: "How do I apply for a protection order?",
  introduction: "The Domestic Violence Act provides a court application process for a person who meets its requirements. The key questions are whether the relationship falls within the Act, which court has jurisdiction, and what protection is justified by the circumstances.",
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
}];

export function buildLegalGuidance(question, corpus) {
  if (typeof question !== "string" || !question.trim() || !corpus || !Array.isArray(corpus.provisions)) return null;
  const route = ROUTES.find((item) => item.matches.test(question));
  if (!route) return null;
  const byLogicalId = new Map(corpus.provisions.map((item) => [item.logical_id, item]));
  const logicalIds = [...new Set(route.sections.flatMap((section) => section.provisions))];
  const evidence = logicalIds.map((id) => byLogicalId.get(id)).filter(Boolean);
  const available = new Set(evidence.map((item) => item.logical_id));
  const sections = route.sections.map((section) => ({
    ...section,
    provisions: section.provisions.filter((id) => available.has(id)),
  })).filter((section) => section.provisions.length);
  return {
    id: route.id, title: route.title, introduction: route.introduction,
    sections, nextSteps: route.nextSteps, qualification: route.qualification,
    evidence: evidence.map((item) => ({
      id: item.id, logical_id: item.logical_id, heading: item.heading,
      provision_path: item.provision_path, legal_review_status: item.legal_review_status,
      temporal_status: item.temporal_status,
    })),
    missingEvidence: logicalIds.filter((id) => !available.has(id)),
  };
}
