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
] };

test("natural-language harassment question assembles the connected legal route", () => {
  const answer = buildLegalGuidance("What do I do if someone is harassing me?", corpus);
  assert.ok(answer);
  assert.equal(answer.sections.length, 4);
  assert.deepEqual(answer.evidence.map(item => item.logical_id), corpus.provisions.map(item => item.logical_id));
  assert.equal(answer.missingEvidence.length, 0);
  assert.match(answer.qualification, /independent legal review/i);
});


test("protection-order application question assembles a practical, source-linked route", () => {
  const answer = buildLegalGuidance("How do I apply for a protection order?", corpus);
  assert.ok(answer);
  assert.equal(answer.id, "protection-order-application");
  assert.equal(answer.sections.length, 4);
  assert.deepEqual(answer.evidence.map(item => item.logical_id), [
    "DVA-116-1998-s1", "DVA-116-1998-s4", "DVA-116-1998-s2",
    "DVA-116-1998-s5", "DVA-116-1998-s6", "DVA-116-1998-s7"
  ]);
  assert.equal(answer.missingEvidence.length, 0);
  assert.match(answer.sections[1].body.join(" "), /ex parte/i);
  assert.match(answer.nextSteps.join(" "), /clerk of a court/i);
});

test("keyword-only harassment searches remain statutory search, not a falsely personalised answer", () => {
  assert.equal(buildLegalGuidance("Harassment", corpus), null);
  assert.equal(buildLegalGuidance("section 4 application", corpus), null);
});

test("missing corpus provisions are reported rather than fabricated", () => {
  const partial = { provisions: corpus.provisions.filter(item => item.logical_id !== "DVA-116-1998-s5") };
  const answer = buildLegalGuidance("What can I do if someone is harassing me?", partial);
  assert.ok(answer);
  assert.ok(answer.missingEvidence.includes("DVA-116-1998-s5"));
  assert.ok(!answer.sections.some(section => section.provisions.includes("DVA-116-1998-s5")));
});
