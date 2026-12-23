import assert from "node:assert/strict";
import { test } from "node:test";
import { fallbackPassage } from "../legal-extracts.mjs";

test("fallback excerpt centres a later body-text match instead of showing only the provision opening", () => {
  const opening = "Preliminary statutory wording without the queried subject. ".repeat(12);
  const target = "The respondent must be notified of the return date before the hearing.";
  const trailing = "Further administrative wording that is not part of the match. ".repeat(12);
  const source = opening + target + trailing;
  const result = fallbackPassage(source, "respondent return date", 120);

  assert.equal(result.matched, true);
  assert.match(result.text, /respondent must be notified/i);
  assert.ok(result.text.startsWith("…"), "the excerpt should signal omitted preceding text");
  assert.ok(result.text.endsWith("…"), "the excerpt should signal omitted following text");
  assert.ok(result.text.length <= 122, "only the two omission markers may exceed the source window");
  assert.notEqual(result.text, source.slice(0, 120) + "…");
});

test("fallback excerpt labels heading-only hits honestly and preserves the provision opening", () => {
  const source = "A short opening paragraph with no occurrence of the query.";
  const result = fallbackPassage(source, "respondent");

  assert.equal(result.matched, false);
  assert.equal(result.text, source);
});

test("fallback excerpt validates its configured window", () => {
  assert.throws(() => fallbackPassage("text", "text", 20), RangeError);
});
