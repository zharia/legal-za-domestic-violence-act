import assert from "node:assert/strict";
import { test } from "node:test";
import { buildGroundedMessages, buildRerankMessages, createLocalSlm, parseGroundedAnswer, parseRerankOrder } from "../browser-slm.mjs";
const record = { provision: { id: "DVA-test-s2A", logical_id: "DVA-s2A", provision_path: ["Section 2A"], heading: "Functionaries", text: "Exact statutory text.", legal_review_status: "not_independently_reviewed", temporal_status: { effective_from: "2023-04-14", effective_to: null }, limitations: ["Secondary comparison source."] }, sources: [{ instrument_title: "Act 14 of 2021", gazette: "GG 45824", locator: "p. 18" }] };
test("grounded prompt carries exact evidence and provenance", () => {
  const messages = buildGroundedMessages("What does section 2A require?", [record], "2024-01-01");
  assert.equal(messages.length, 2);
  assert.match(messages[1].content, /Exact statutory text/);
  assert.match(messages[1].content, /Act 14 of 2021/);
  assert.match(messages[1].content, /2024-01-01/);
  assert.throws(() => buildGroundedMessages("Question", [record], "2024-1-1"), /as_of/);
  assert.match(messages[0].content, /Do not invent statutory wording/);
});
test("answer parser allow-lists citation IDs", () => {
  const value = parseGroundedAnswer(JSON.stringify({ answer: "Functionary framework.", citations: ["DVA-test-s2A"], insufficient_evidence: false }), ["DVA-test-s2A"]);
  assert.deepEqual(value.citations, ["DVA-test-s2A"]);
  assert.throws(() => parseGroundedAnswer(JSON.stringify({ answer: "Unsupported.", citations: ["DVA-fabricated"], insufficient_evidence: false }), ["DVA-test-s2A"]), /not supplied as evidence/);
});
test("answer parser requires citations or explicit insufficiency", () => {
  assert.throws(() => parseGroundedAnswer(JSON.stringify({ answer: "Uncited claim.", citations: [], insufficient_evidence: false }), ["DVA-test-s2A"]), /no verifiable provision citations/);
  assert.equal(parseGroundedAnswer(JSON.stringify({ answer: "Evidence is insufficient.", citations: [], insufficient_evidence: true }), ["DVA-test-s2A"]).insufficient_evidence, true);
});
test("local SLM prefers WebGPU and falls back to browser WASM", async () => {
  let pipelineOptions;
  const runtime = { env: {}, pipeline: async (_task, _model, options) => {
    pipelineOptions = options;
    return async (messages) => {
      const content = messages[0].content.includes("retrieval relevance ranker")
        ? JSON.stringify({ ranked_provision_ids: ["DVA-test-s2A"] })
        : JSON.stringify({ answer: "Supported draft.", citations: ["DVA-test-s2A"], insufficient_evidence: false });
      return [{ generated_text: [...messages, { role: "assistant", content }] }];
    };
  } };
  const model = await createLocalSlm({ webgpuAvailable: true, runtimeLoader: async () => runtime });
  const rerank = await model.rerank("Explain section 2A", [record]);
  assert.deepEqual(rerank.ranked_provision_ids, ["DVA-test-s2A"]);
  const answer = await model.answer("Explain section 2A", [record], "2024-01-01");
  assert.equal(pipelineOptions.device, "webgpu");
  assert.equal(pipelineOptions.dtype, "q4");
  assert.equal(runtime.env.useBrowserCache, true);
  assert.equal(answer.citations[0], "DVA-test-s2A");
  const cpuModel = await createLocalSlm({ webgpuAvailable: false, runtimeLoader: async () => runtime });
  assert.equal(cpuModel.device, "wasm");
  assert.equal(pipelineOptions.device, undefined);
});
test("rerank prompt is source-grounded and rank output is an exact candidate permutation", () => {
  const messages = buildRerankMessages("Which provision addresses this?", [record]);
  assert.match(messages[1].content, /Exact statutory text/);
  assert.deepEqual(parseRerankOrder(JSON.stringify({
    ranked_provision_ids: ["DVA-test-s2A"],
  }), ["DVA-test-s2A"]).ranked_provision_ids, ["DVA-test-s2A"]);
  assert.throws(() => parseRerankOrder(JSON.stringify({
    ranked_provision_ids: ["DVA-fabricated"],
  }), ["DVA-test-s2A"]), /exact permutation/);
  assert.throws(() => parseRerankOrder(JSON.stringify({
    ranked_provision_ids: ["DVA-test-s2A", "DVA-test-s2A"],
  }), ["DVA-test-s2A"]), /exact permutation/);
});
