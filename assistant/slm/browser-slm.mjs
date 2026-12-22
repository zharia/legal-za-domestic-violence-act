/** Optional browser-local, source-grounded SLM for research-answer drafts. */
export const DEFAULT_SLM_MODEL = "onnx-community/Qwen2.5-0.5B-Instruct";
export const TRANSFORMERS_MODULE = "https://cdn.jsdelivr.net/npm/@huggingface/transformers@3.7.2";

const SYSTEM_PROMPT = [
  "You are a cautious South African statutory research assistant.",
  "Use only the supplied provision records and source metadata. Do not use outside knowledge.",
  "Do not invent statutory wording, dates, commencement, amendments, legal effect, procedures, cases or citations.",
  "Distinguish enacted primary sources from secondary comparison transcriptions and identify source limitations.",
  "If the supplied records do not answer the question, say so and set insufficient_evidence to true.",
  "Do not give urgent safety instructions or represent this draft as legal advice.",
  "Return one JSON object only with answer (string), citations (string array), and insufficient_evidence (boolean).",
  "Every substantive legal proposition must be supported by supplied provision IDs in citations.",
  "Citations must contain only exact provision IDs supplied in the evidence payload.",
].join(" ");

export function buildGroundedMessages(question, records, asOf = null) {
  if (typeof question !== "string" || !question.trim() || question.length > 2000) throw new TypeError("question must contain 1 to 2000 characters");
  if (asOf !== null && (typeof asOf !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(asOf))) {
    throw new TypeError("as_of must be null or a canonical ISO date");
  }
  if (!Array.isArray(records) || records.length < 1 || records.length > 4) throw new TypeError("one to four resolved provision records are required");
  const evidence = records.map((record) => {
    const provision = record?.provision;
    if (!provision || typeof provision.id !== "string" || typeof provision.text !== "string") throw new TypeError("each evidence record must contain an exact resolved provision");
    return {
      provision_id: provision.id, logical_id: provision.logical_id, path: provision.provision_path,
      heading: provision.heading, exact_text: provision.text.slice(0, 9000),
      text_truncated: provision.text.length > 9000,
      legal_review_status: provision.legal_review_status, temporal_status: provision.temporal_status,
      limitations: provision.limitations ?? [],
      sources: (record.sources ?? []).map((source) => ({
        instrument_title: source.instrument_title, source_type: source.source_type,
        gazette: source.gazette, locator: source.locator,
        source_review_status: source.source_review_status, official_url: source.official_url,
      })),
    };
  });
  return [
    { role: "system", content: SYSTEM_PROMPT },
    { role: "user", content: JSON.stringify({
      question,
      requested_as_of: asOf,
      historical_scope_notice: asOf
        ? "The date is a retrieval constraint. Unknown commencement or end dates remain indeterminate; do not infer historical legal applicability."
        : "No historical date was requested.",
      corpus_notice: "Experimental corpus; independent legal review outstanding; currentness not certified.",
      evidence,
    }) },
  ];
}

export function buildRerankMessages(question, records) {
  if (typeof question !== "string" || !question.trim() || question.length > 2000) {
    throw new TypeError("question must contain 1 to 2000 characters");
  }
  if (!Array.isArray(records) || records.length < 1 || records.length > 20) {
    throw new TypeError("one to twenty resolved candidate records are required");
  }
  const candidates = records.map((record) => {
    const provision = record?.provision;
    if (!provision || typeof provision.id !== "string" || typeof provision.text !== "string") {
      throw new TypeError("each candidate must contain an exact resolved provision");
    }
    return {
      provision_id: provision.id,
      path: provision.provision_path,
      heading: provision.heading,
      text_excerpt: provision.text.slice(0, 3000),
      legal_review_status: provision.legal_review_status,
      temporal_status: provision.temporal_status,
    };
  });
  return [
    {
      role: "system",
      content: "You are a retrieval relevance ranker. Rank only the supplied statutory provision candidates for relevance to the user's question. Do not answer the legal question or assess legal correctness. Return one JSON object with ranked_provision_ids, containing every supplied provision_id exactly once, in descending relevance order. Never invent, omit or duplicate an ID.",
    },
    { role: "user", content: JSON.stringify({ question, candidates }) },
  ];
}

export function parseRerankOrder(raw, allowedProvisionIds) {
  if (typeof raw !== "string") throw new TypeError("SLM rerank response must be text");
  const cleaned = raw.replace(/^\\s*\\x60\\x60\\x60(?:json)?\\s*/i, "").replace(/\\s*\\x60\\x60\\x60\\s*$/, "").trim();
  const first = cleaned.indexOf("{");
  const last = cleaned.lastIndexOf("}");
  if (first < 0 || last <= first) throw new Error("SLM did not return a rerank JSON object");
  let value;
  try { value = JSON.parse(cleaned.slice(first, last + 1)); }
  catch { throw new Error("SLM returned malformed rerank JSON"); }
  if (!Array.isArray(value.ranked_provision_ids)) throw new Error("SLM rerank response has no ranked_provision_ids array");
  const allowed = [...allowedProvisionIds];
  const ranked = value.ranked_provision_ids;
  if (ranked.length !== allowed.length || new Set(ranked).size !== ranked.length ||
      ranked.some((id) => typeof id !== "string" || !allowed.includes(id))) {
    throw new Error("SLM rerank order must be an exact permutation of supplied candidate IDs");
  }
  return { ranked_provision_ids: ranked };
}

function extractGeneratedText(output) {
  const generated = output?.[0]?.generated_text;
  if (typeof generated === "string") return generated;
  if (Array.isArray(generated)) {
    const last = generated.at(-1);
    if (typeof last?.content === "string") return last.content;
  }
  throw new Error("SLM returned an unsupported generation shape");
}

export function parseGroundedAnswer(raw, allowedProvisionIds) {
  if (typeof raw !== "string") throw new TypeError("SLM response must be text");
  const cleaned = raw.replace(/^\s*```(?:json)?\s*/i, "").replace(/\s*```\s*$/, "").trim();
  const first = cleaned.indexOf("{");
  const last = cleaned.lastIndexOf("}");
  if (first < 0 || last <= first) throw new Error("SLM did not return a JSON answer object");
  let value;
  try { value = JSON.parse(cleaned.slice(first, last + 1)); } catch { throw new Error("SLM returned malformed answer JSON"); }
  if (typeof value.answer !== "string" || !value.answer.trim() || !Array.isArray(value.citations) || typeof value.insufficient_evidence !== "boolean") {
    throw new Error("SLM answer does not satisfy the grounded-answer contract");
  }
  const allowed = new Set(allowedProvisionIds);
  const citations = [...new Set(value.citations)];
  if (citations.some((id) => typeof id !== "string" || !allowed.has(id))) throw new Error("SLM cited a provision that was not supplied as evidence");
  if (!value.insufficient_evidence && citations.length === 0) throw new Error("SLM answer has no verifiable provision citations");
  return { answer: value.answer.trim(), citations, insufficient_evidence: value.insufficient_evidence };
}

export async function createLocalSlm({
  modelId = DEFAULT_SLM_MODEL, runtimeUrl = TRANSFORMERS_MODULE,
  runtimeLoader = (url) => import(url), webgpuAvailable = Boolean(globalThis.navigator?.gpu),
  onProgress = () => {},
} = {}) {
  const device = webgpuAvailable ? "webgpu" : "wasm";
  const runtime = await runtimeLoader(runtimeUrl);
  if (!runtime?.pipeline || !runtime?.env) throw new Error("Transformers.js runtime is unavailable");
  runtime.env.allowRemoteModels = true;
  runtime.env.useBrowserCache = true;
  const pipelineOptions = {
    dtype: "q4",
    progress_callback: (progress) => onProgress(progress),
  };
  if (webgpuAvailable) pipelineOptions.device = "webgpu";
  const generator = await runtime.pipeline("text-generation", modelId, pipelineOptions);
  return Object.freeze({
    modelId,
    device,
    async rerank(question, records) {
      const messages = buildRerankMessages(question, records);
      const output = await generator(messages, { max_new_tokens: 160, do_sample: false, return_full_text: false });
      return parseRerankOrder(extractGeneratedText(output), records.map((record) => record.provision.id));
    },
    async answer(question, records, asOf = null) {
      const messages = buildGroundedMessages(question, records, asOf);
      const output = await generator(messages, { max_new_tokens: 480, do_sample: false, return_full_text: false });
      const parsed = parseGroundedAnswer(extractGeneratedText(output), records.map((record) => record.provision.id));
      return { ...parsed, model_id: modelId };
    },
  });
}