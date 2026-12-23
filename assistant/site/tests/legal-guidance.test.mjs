import assert from "node:assert/strict";
import { test } from "node:test";
import { buildLegalGuidance } from "../legal-guidance.mjs";

const corpus = { provisions: [
  { id: "s1", logical_id: "DVA-116-1998-s1", heading: "Definitions", provision_path: ["1. Definitions"], legal_review_status: "not_independently_reviewed", temporal_status: { currentness_note: "Uncertified" } },
  { id: "s2", logical_id: "DVA-116-1998-s2", heading: "Duty to assist", provision_path: ["2. Duty to assist"], legal_review_status: "not_independently_reviewed", temporal_status: { currentness_note: "Uncertified" } },
  { id: "s4", logical_id: "DVA-116-1998-s4", heading: "Application", provision_path: ["4. Application"], legal_review_status: "not_independently_reviewed", temporal_status: { currentness_note: "Uncertified" } },
  { id: "s5", logical_id: "DVA-116-1998-s5", heading: "Interim order", provision_path: ["5. Interim"], legal_review_status: "not_independently_reviewed", temporal_status: { currentness_note: "Uncertified" } },
  { id: "s6", logical_id: "DVA-116-1998-s6", heading: "Final order", provision_path: ["6. Final"], legal_review_status: "not_independently_reviewed", temporal_status: { currentness_note: "Uncertified" } },
  { id: "s7", logical_id: "DVA-116-1998-s7", heading: "Court powers", provision_path: ["7. Powers"], legal_review_status: "not_independently_reviewed", temporal_status: { currentness_note: "Uncertified" } },
  { id: "s8", logical_id: "DVA-116-1998-s8", heading: "Warrant", provision_path: ["8. Warrant"], legal_review_status: "not_independently_reviewed", temporal_status: { currentness_note: "Uncertified" } },
  { id: "s13", logical_id: "DVA-116-1998-s13", heading: "Service of documents", provision_path: ["13. Service"], legal_review_status: "not_independently_reviewed", temporal_status: { currentness_note: "Uncertified" } },
  { id: "s14", logical_id: "DVA-116-1998-s14", heading: "Legal representation", provision_path: ["14. Legal representation"], legal_review_status: "not_independently_reviewed", temporal_status: { currentness_note: "Uncertified" } },
] };

test("missed court-date questions receive urgent triage and role-specific DVA return-date guidance", () => {
  for (const question of [
    "I missed my court date to appear in court, what can I do?",
    "I forgot my court date for a protection order hearing.",
    "I could not attend the return date for my domestic violence protection order.",
    "What happens if I did not attend court on the return date?",
    "What happens if I don't attend court?",
    "What happens if I couldn't attend court?",
    "What happens if I was unable to attend the hearing?",
    "I don't know if I missed my court date.",
    "I am the respondent and missed the protection order hearing.",
    "I am the complainant and missed my court date.",
    "Both of us missed the return date for the protection order.",
  ]) {
    const answer = buildLegalGuidance(question, corpus);
    assert.ok(answer, question);
    assert.equal(answer.id, "missed-court-date");
    assert.equal(answer.sections.length, 4);
    assert.deepEqual(answer.evidence.map(item => item.logical_id), [
      "DVA-116-1998-s5", "DVA-116-1998-s6"
    ]);
    const answerText = answer.sections.flatMap(section => section.body).join(" ");
    assert.match(answerText, /contact the clerk|contact the court/i);
    assert.match(answerText, /complainant/i);
    assert.match(answerText, /respondent/i);
    assert.match(answerText, /interim protection order/i);
    assert.match(answerText, /prima facie evidence/i);
    assert.match(answerText, /balance of probabilities/i);
    assert.match(answerText, /or discharge the matter/i);
    assert.match(answer.qualification, /criminal, civil, family or other proceeding/i);
    assert.equal(answer.missingEvidence.length, 0);
  }
});

test("future or explicitly negated court-date concerns do not trigger missed-date guidance", () => {
  for (const question of [
    "I don't want to miss my court date. What should I bring?",
    "I have not missed my court date; what should I bring?",
    "I didn't miss my court date.",
    "I never want to miss my court date.",
    "How can I avoid missing my court hearing?",
  ]) {
    assert.equal(buildLegalGuidance(question, corpus), null, question);
  }
});

test("missed court-date route does not replace the distinct respondent-notice route", () => {
  const answer = buildLegalGuidance("I have received an interim protection order. What must I do?", corpus);
  assert.ok(answer);
  assert.equal(answer.id, "respondent-received-protection-order-notice");
});

test("natural-language harassment questions explain both routes without deciding the relationship", () => {
  for (const question of [
    "What do I do if someone is harassing me?",
    "My neighbour is stalking me; what can I do?",
    "A colleague keeps harassing me. What are my options?",
  ]) {
    const candidate = buildLegalGuidance(question, corpus);
    assert.ok(candidate, question);
    assert.equal(candidate.id, "harassment-protection");
    assert.equal(candidate.sections.length, 4);
    const fullText = [candidate.introduction, ...candidate.sections.flatMap(section => section.body), ...candidate.nextSteps].join(" ");
    assert.match(fullText, /qualifying domestic relationship/i);
    assert.match(fullText, /Protection from Harassment Act/i);
    assert.match(fullText, /neighbour, colleague/i);
  }
  const answer = buildLegalGuidance("What do I do if someone is harassing me?", corpus);
  assert.deepEqual(answer.evidence.map(item => item.logical_id), [
    "DVA-116-1998-s1", "DVA-116-1998-s2", "DVA-116-1998-s4",
    "DVA-116-1998-s5", "DVA-116-1998-s6", "DVA-116-1998-s7", "DVA-116-1998-s8"
  ]);
  assert.equal(answer.missingEvidence.length, 0);
  assert.match(answer.qualification, /independent legal review/i);
});


test("respondent notice question explains both section 5 service routes and the return-date procedure", () => {
  for (const question of [
    "What do I do if I receive a notice to respond to a protection order?",
    "I have been served with a notice to show cause about a protection order. What should I do?",
    "How do I oppose a protection order?",
  ]) {
    const answer = buildLegalGuidance(question, corpus);
    assert.ok(answer);
    assert.equal(answer.id, "respondent-received-protection-order-notice");
    assert.equal(answer.sections.length, 4);
    assert.deepEqual(answer.evidence.map(item => item.logical_id), [
      "DVA-116-1998-s5", "DVA-116-1998-s6", "DVA-116-1998-s13", "DVA-116-1998-s14"
    ]);
    const text = answer.sections.flatMap(section => section.body).join(" ");
    assert.match(text, /no interim order/i);
    assert.match(text, /interim protection order/i);
    assert.match(text, /return date/i);
    assert.match(text, /not be less than 10 days after service/i);
    assert.match(text, /universal 10-day filing deadline/i);
    assert.match(text, /balance of probabilities/i);
    assert.match(text, /takes effect when its existence and content have been served/i);
    assert.equal(answer.missingEvidence.length, 0);
  }
});

test("respondent notice route recognises direct interim-order service wording", () => {
  for (const question of [
    "I have received an interim protection order.",
    "I was served with an interim protection order.",
    "I am the respondent in the protection order application. What happens next?",
  ]) {
    const answer = buildLegalGuidance(question, corpus);
    assert.ok(answer, question);
    assert.equal(answer.id, "respondent-received-protection-order-notice");
  }
});

test("respondent notice route requires an identifiable DVA protection-order context", () => {
  for (const question of [
    "I received a notice to show cause about a protection order.",
    "Regarding the protection order, I received a notice to show cause.",
    "I am the respondent in a domestic violence protection order application and my return date is next week.",
    "I have been served with papers for a protection order. What must I do?",
  ]) {
    const answer = buildLegalGuidance(question, corpus);
    assert.ok(answer, question);
    assert.equal(answer.id, "respondent-received-protection-order-notice");
  }
  for (const question of [
    "I received a notice to show cause in an employment matter.",
    "I was served with a notice to show cause in a civil claim.",
    "I am the respondent and my return date is next week.",
    "The respondent in my contract dispute has a return date.",
  ]) {
    assert.equal(buildLegalGuidance(question, corpus), null, question);
  }
});

test("variation route recognises ordinary-language removal wording", () => {
  const variationCorpus = { provisions: [
    ...corpus.provisions,
    { id: "s10", logical_id: "DVA-116-1998-s10", heading: "Variation or setting aside of protection order", provision_path: ["10. Variation or setting aside"] },
  ] };
  for (const question of [
    "How do I get a protection order removed?",
    "Can a protection order be removed?",
    "I want to cancel a protection order.",
    "I need to remove the protection order.",
    "How do I have a protection order set aside?",
  ]) {
    const answer = buildLegalGuidance(question, variationCorpus);
    assert.ok(answer, question);
    assert.equal(answer.id, "protection-order-variation");
  }
});

test("variation route does not conflate pending applications or hearing changes with final-order variation", () => {
  const variationCorpus = { provisions: [
    ...corpus.provisions,
    { id: "s10", logical_id: "DVA-116-1998-s10", heading: "Variation or setting aside of protection order", provision_path: ["10. Variation or setting aside"] },
  ] };
  for (const question of [
    "I want to withdraw my protection order application.",
    "How do I cancel a pending protection order application?",
    "Can I withdraw the application before the return date?",
    "I need to postpone my protection order hearing.",
    "How do I reschedule the return date?",
    "Can the court move my hearing to another date?",
    "How do I change the date of my court appearance?",
  ]) {
    assert.equal(buildLegalGuidance(question, variationCorpus), null, question);
  }
});

test("protection-order application question recognises ordinary-language paraphrases", () => {
  for (const question of [
    "How do I apply for a protection order?",
    "I need a protection order.",
    "How do I get a restraining order?",
    "Can I get a protection order?",
    "I want a protection order.",
  ]) {
    const answer = buildLegalGuidance(question, corpus);
    assert.ok(answer, question);
    assert.equal(answer.id, "protection-order-application");
    assert.equal(answer.sections.length, 4);
    assert.deepEqual(answer.evidence.map(item => item.logical_id), [
      "DVA-116-1998-s1", "DVA-116-1998-s4", "DVA-116-1998-s2",
      "DVA-116-1998-s5", "DVA-116-1998-s6", "DVA-116-1998-s7"
    ]);
    assert.equal(answer.missingEvidence.length, 0);
    assert.match(answer.sections[1].body.join(" "), /ex parte/i);
    assert.match(answer.nextSteps.join(" "), /clerk of a court/i);
    assert.match(answer.introduction, /South African DVA terminology/i);
    assert.match(answer.introduction, /does not establish that the Act applies/i);
    assert.match(answer.introduction, /qualifying domestic relationship/i);
  }
});

test("child-beneficiary application wording routes to the third-party and child rules", () => {
  for (const question of [
    "Can I apply for a protection order for my child?",
    "Can I get a protection order for the child?",
  ]) {
    const answer = buildLegalGuidance(question, corpus);
    assert.ok(answer, question);
    assert.equal(answer.id, "third-party-protection-application");
    assert.deepEqual(answer.evidence.map(item => item.logical_id), ["DVA-116-1998-s4"]);
    assert.match(answer.sections[1].body.join(" "), /without the consent or assistance of a parent/i);
    assert.match(answer.introduction, /does not establish that the DVA applies/i);
    assert.match(answer.introduction, /section 1 definitions/i);
  }
});

test("ambiguous or unrelated legal questions do not receive a falsely specific answer route", () => {
  for (const question of [
    "What is the penalty for breach?",
    "How do I change my court date?",
    "What does the police do?",
    "Can I get an order?",
    "Protection order",
  ]) {
    assert.equal(buildLegalGuidance(question, corpus), null, question);
  }
});

test("keyword-only harassment searches remain statutory search, not a falsely personalised answer", () => {
  assert.equal(buildLegalGuidance("Harassment", corpus), null);
  assert.equal(buildLegalGuidance("section 4 application", corpus), null);
});


test("domestic-violence definition question explains conduct, harm and relationship elements", () => {
  const answer = buildLegalGuidance("What counts as domestic violence?", corpus);
  assert.ok(answer);
  assert.equal(answer.id, "domestic-violence-definition");
  assert.equal(answer.sections.length, 3);
  assert.deepEqual(answer.evidence.map(item => item.logical_id), ["DVA-116-1998-s1", "DVA-116-1998-s4"]);
  assert.match(answer.sections[0].body.join(" "), /economic abuse/i);
  assert.match(answer.sections[1].body.join(" "), /reasonable belief/i);
  assert.match(answer.sections[2].body.join(" "), /domestic relationship/i);
  assert.equal(answer.missingEvidence.length, 0);
});

test("protection-order terms question maps discretionary court powers to sections 7 and 9", () => {
  const completeTermsCorpus = { provisions: [
    ...corpus.provisions,
    { id: "s9", logical_id: "DVA-116-1998-s9", heading: "Seizure of weapons", provision_path: ["9. Seizure of weapons"] },
  ] };
  const answer = buildLegalGuidance("What can a protection order include?", completeTermsCorpus);
  assert.ok(answer);
  assert.equal(answer.id, "protection-order-terms");
  assert.equal(answer.sections.length, 3);
  assert.ok(answer.evidence.some(item => item.logical_id === "DVA-116-1998-s7"));
  assert.ok(answer.evidence.some(item => item.logical_id === "DVA-116-1998-s9"));
  assert.equal(answer.missingEvidence.length, 0);
  assert.match(answer.sections[0].body.join(" "), /committing or attempting domestic violence/i);
  assert.match(answer.sections[2].body.join(" "), /not automatic terms/i);
});

test("protection-order terms route recognises practical wording without overmatching", () => {
  const termsCorpus = { provisions: [
    ...corpus.provisions,
    { id: "s9", logical_id: "DVA-116-1998-s9", heading: "Seizure of weapons", provision_path: ["9. Seizure of weapons"] },
  ] };
  for (const question of [
    "What conditions can a protection order include?",
    "Can a protection order stop the respondent from contacting me?",
    "Can the court prohibit him from coming to my workplace under a protection order?",
  ]) {
    const answer = buildLegalGuidance(question, termsCorpus);
    assert.ok(answer, question);
    assert.equal(answer.id, "protection-order-terms");
    assert.equal(answer.missingEvidence.length, 0);
    assert.ok(answer.evidence.some(item => item.logical_id === "DVA-116-1998-s9"));
  }
  for (const question of ["What can a contract include?", "What are the terms of employment?"]) {
    assert.equal(buildLegalGuidance(question, corpus), null, question);
  }
});

test("jurisdiction route recognises residence, work and incident-location paraphrases", () => {
  const jurisdictionCorpus = { provisions: [
    ...corpus.provisions,
    { id: "s12", logical_id: "DVA-116-1998-s12", heading: "Jurisdiction", provision_path: ["12. Jurisdiction"] },
  ] };
  for (const question of [
    "Can I apply for a protection order where I work?",
    "Do I have to apply in the area where the respondent lives?",
    "Can I apply where the incident happened?",
    "Can I apply in a different province from where the respondent lives?",
  ]) {
    const answer = buildLegalGuidance(question, jurisdictionCorpus);
    assert.ok(answer, question);
    assert.equal(answer.id, "court-jurisdiction");
    assert.equal(answer.missingEvidence.length, 0);
  }
  assert.equal(buildLegalGuidance("Where can I apply for a job?", jurisdictionCorpus), null);
});

test("protection-order breach question explains the police process and offence", () => {
  const breachCorpus = { provisions: [
    ...corpus.provisions,
    { id: "s9", logical_id: "DVA-116-1998-s9", heading: "Seizure of weapons", provision_path: ["9. Seizure of weapons"] },
    { id: "s17", logical_id: "DVA-116-1998-s17", heading: "Offences", provision_path: ["17. Offences"] },
  ] };
  for (const question of [
    "What happens if the respondent breaches a protection order?",
    "What should I do if my ex ignores the protection order?",
    "What happens when the order is not obeyed?",
    "What do police do when the protection order is breached?",
    "What happens when a respondent breaches a protection order?",
    "What happens when the respondent breaches the order?",
    "My ex keeps contacting me even though the order says no contact.",
  ]) {
    const answer = buildLegalGuidance(question, breachCorpus);
    assert.ok(answer, question);
    assert.equal(answer.id, "protection-order-breach");
    assert.equal(answer.sections.length, 3);
    assert.deepEqual(answer.evidence.map(item => item.logical_id), [
      "DVA-116-1998-s8", "DVA-116-1998-s17"
    ]);
    assert.match(answer.sections[1].body.join(" "), /must immediately arrest/i);
    assert.match(answer.sections[1].body.join(" "), /notice to appear/i);
    assert.match(answer.sections[2].body.join(" "), /up to five years/i);
    assert.match(answer.sections[2].body.join(" "), /up to 10 years/i);
    assert.match(answer.sections[2].body.join(" "), /right to lay a charge/i);
    assert.equal(answer.missingEvidence.length, 0);
  }

  // Do not infer breach merely from unwanted contact: the order's terms matter.
  assert.equal(
    buildLegalGuidance("My ex keeps contacting me.", breachCorpus),
    null,
  );
  for (const question of [
    "My ex keeps contacting me even though my bail conditions say no contact.",
    "My ex keeps contacting me despite a no-contact condition in my criminal case.",
    "What happens if someone breaches a no-contact condition imposed as part of bail?",
  ]) {
    assert.equal(buildLegalGuidance(question, breachCorpus), null, question);
  }
});
test("court-jurisdiction question explains the alternative territorial connections", () => {
  const jurisdictionCorpus = { provisions: [
    ...corpus.provisions,
    { id: "s12", logical_id: "DVA-116-1998-s12", heading: "Jurisdiction", provision_path: ["12. Jurisdiction"] },
  ] };
  const answer = buildLegalGuidance("Which court can I apply to?", jurisdictionCorpus);
  assert.ok(answer);
  assert.equal(answer.id, "court-jurisdiction");
  assert.equal(answer.sections.length, 2);
  assert.deepEqual(answer.evidence.map(item => item.logical_id), ["DVA-116-1998-s12"]);
  assert.match(answer.sections[0].body.join(" "), /permanently or temporarily resides/i);
  assert.match(answer.sections[0].body.join(" "), /cause of action arose/i);
  assert.match(answer.sections[1].body.join(" "), /no specific minimum period/i);
  assert.match(answer.sections[1].body.join(" "), /throughout South Africa/i);
  assert.equal(answer.missingEvidence.length, 0);
});

test("protection-order variation question explains notice, grounds and voluntariness", () => {
  const variationCorpus = { provisions: [
    ...corpus.provisions,
    { id: "s10", logical_id: "DVA-116-1998-s10", heading: "Variation or setting aside of protection order", provision_path: ["10. Variation or setting aside"] },
  ] };
  for (const question of [
    "Can a protection order be changed or set aside?",
    "How can I change or cancel a protection order?",
  ]) {
    const answer = buildLegalGuidance(question, variationCorpus);
    assert.ok(answer);
    assert.equal(answer.id, "protection-order-variation");
    assert.equal(answer.sections.length, 3);
    assert.deepEqual(answer.evidence.map(item => item.logical_id), ["DVA-116-1998-s10"]);
    assert.match(answer.sections[0].body.join(" "), /within 10 days/i);
    assert.match(answer.sections[1].body.join(" "), /changed materially/i);
    assert.match(answer.sections[1].body.join(" "), /freely and voluntarily/i);
    assert.match(answer.sections[2].body.join(" "), /both the complainant and the respondent/i);
    assert.equal(answer.missingEvidence.length, 0);
  }
});

test("third-party and child protection-order applications explain the consent rules", () => {
  for (const question of [
    "Can someone apply for a protection order on my behalf?",
    "Can a child apply for a protection order?",
  ]) {
    const answer = buildLegalGuidance(question, corpus);
    assert.ok(answer);
    assert.equal(answer.id, "third-party-protection-application");
    assert.equal(answer.sections.length, 3);
    assert.deepEqual(answer.evidence.map(item => item.logical_id), ["DVA-116-1998-s4"]);
    assert.match(answer.sections[0].body.join(" "), /material interest/i);
    assert.match(answer.sections[0].body.join(" "), /written consent/i);
    assert.match(answer.sections[0].body.join(" "), /unable to provide the required consent/i);
    assert.match(answer.sections[1].body.join(" "), /without the consent or assistance of a parent/i);
    assert.match(answer.sections[2].body.join(" "), /clerk of the court must explain/i);
    assert.equal(answer.missingEvidence.length, 0);
  }
});

test("curated legal guidance falls back when any required corpus provision is missing", () => {
  const partial = { provisions: corpus.provisions.filter(item => item.logical_id !== "DVA-116-1998-s5") };
  assert.equal(buildLegalGuidance("What can I do if someone is harassing me?", partial), null);
});
