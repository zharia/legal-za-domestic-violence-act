import { queryTokens } from "./search-terms.mjs";

const TOKEN_RE = /[\p{L}\p{N}]+/gu;
const FIELD_WEIGHTS = Object.freeze({ heading: 3, path: 2.5, text: 1 });
const BM25_K1 = 1.2;
const BM25_B = 0.75

function tokenize(value) {
  return [...value.matchAll(TOKEN_RE)].map((match) => match[0].toLowerCase());
}

function sectionReference(query) {
  const match = query.match(/(?:\b(?:sections?|ss?)\s*|§\s*)(\d+[a-z]?(?:\(\d+[a-z]?\)|\([a-z]\))*)/i);
  if (match) return match[1].toLowerCase();
  const bare = query.trim().match(/^(\d+[a-z]?(?:\(\d+[a-z]?\)|\([a-z]\))*)$/i);
  return bare ? bare[1].toLowerCase() : null;
}

function provisionReferenceLabels(provision) {
  const labels = new Set();
  for (const segment of provision.provision_path) {
    const match = segment.match(/^\s*(\d+[a-z]?(?:\(\d+[a-z]?\)|\([a-z]\))*)/i);
    if (match) labels.add(match[1].toLowerCase());
  }
  return labels;
}

function isoDate(value) {
  if (typeof value !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(value)) {
    throw new TypeError("as_of must be an ISO date string");
  }
  const parsed = new Date(`${value}T00:00:00.000Z`);
  if (Number.isNaN(parsed.valueOf()) || parsed.toISOString().slice(0, 10) !== value) {
    throw new TypeError("as_of must be a valid calendar date");
  }
  return value;
}

async function sha256Hex(value) {
  if (!globalThis.crypto?.subtle) {
    throw new Error("Web Crypto is required to verify corpus/index integrity");
  }
  const bytes = new TextEncoder().encode(value);
  const digest = await globalThis.crypto.subtle.digest("SHA-256", bytes);
  return [...new Uint8Array(digest)].map((byte) => byte.toString(16).padStart(2, "0")).join("");
}

function validateProvenance(corpus) {
  if (!Array.isArray(corpus.sources) || !Array.isArray(corpus.provisions) || !Array.isArray(corpus.legal_events)) {
    throw new TypeError("corpus provenance collections are invalid");
  }
  const sources = new Map(corpus.sources.map((source) => [source.id, source]));
  if (sources.size !== corpus.sources.length) throw new Error("corpus contains duplicate source IDs");
  const provisions = new Map(corpus.provisions.map((provision) => [provision.id, provision]));
  if (provisions.size !== corpus.provisions.length) throw new Error("corpus contains duplicate provision IDs");
  for (const provision of provisions.values()) {
    if (!sources.has(provision.instrument_id)) throw new Error(`provision references missing instrument source: ${provision.id}`);
    if (!Array.isArray(provision.source_ids) || provision.source_ids.length === 0 ||
        provision.source_ids.some((sourceId) => !sources.has(sourceId))) {
      throw new Error(`provision references missing provenance source: ${provision.id}`);
    }
    if (!sources.has(provision.legal_operation?.authority_source_id)) {
      throw new Error(`provision references missing legal-operation authority: ${provision.id}`);
    }
  }
  const eventIds = new Set();
  for (const event of corpus.legal_events) {
    if (eventIds.has(event.id)) throw new Error("corpus contains duplicate legal-event IDs");
    eventIds.add(event.id);
    if (!provisions.has(event.provision_id) || !sources.has(event.authority_source_id) ||
        !sources.has(event.enacted_source_id)) {
      throw new Error(`legal event contains a dangling provision or source reference: ${event.id}`);
    }
  }
}

async function validatePair(corpus, index) {
  if (index?.index_format_version !== "1.0.0") throw new Error("unsupported search-index format version");
  if (index.corpus_version !== corpus?.corpus_version) throw new Error("search index and corpus versions do not match");
  if (!Array.isArray(corpus.provisions) || !Array.isArray(index.documents) || !index.postings) {
    throw new TypeError("corpus or index structure is invalid");
  }
  const provisions = new Map(corpus.provisions.map((item) => [item.id, item]));
  const documents = new Map(index.documents.map((item) => [item.id, item]));
  if (provisions.size !== corpus.provisions.length || documents.size !== index.documents.length ||
      provisions.size !== documents.size || [...provisions.keys()].some((id) => !documents.has(id))) {
    throw new Error("search index document set does not match corpus provisions");
  }
  // The lexical index must be the exact deterministic projection of corpus
  // text. Reject omissions, duplicate entries, inflated frequencies and
  // fabricated tokens rather than trusting externally supplied postings.
  const expectedPostings = {};
  for (const provision of provisions.values()) {
    const fields = {
      heading: provision.heading,
      path: provision.provision_path.join(" "),
      text: provision.text,
    };
    for (const [field, value] of Object.entries(fields)) {
      const frequencies = new Map();
      for (const token of tokenize(value)) frequencies.set(token, (frequencies.get(token) ?? 0) + 1);
      for (const [token, frequency] of frequencies) {
        (expectedPostings[token] ??= []).push({
          document_id: provision.id, field, frequency,
        });
      }
    }
  }
  const sortPostings = (postings) => Object.fromEntries(
    Object.entries(postings).sort(([left], [right]) => left.localeCompare(right))
      .map(([token, entries]) => [token, [...entries].sort((left, right) =>
        left.document_id.localeCompare(right.document_id) || left.field.localeCompare(right.field))]),
  );
  if (JSON.stringify(sortPostings(index.postings)) !== JSON.stringify(sortPostings(expectedPostings))) {
    throw new Error("search index postings do not match corpus-derived token frequencies");
  }

  for (const [id, provision] of provisions) {
    const document = documents.get(id);
    if (document.text_sha256 !== await sha256Hex(provision.text)) throw new Error(`search index text hash does not match corpus provision: ${id}`);
    if (document.logical_id !== provision.logical_id) throw new Error(`search index logical ID does not match corpus provision: ${id}`);
    if (document.legal_review_status !== provision.legal_review_status) throw new Error(`search index legal-review status does not match corpus provision: ${id}`);
    if (JSON.stringify(document.temporal_status) !== JSON.stringify(provision.temporal_status)) {
      throw new Error(`search index temporal status does not match corpus provision: ${id}`);
    }
  }
  for (const [token, entries] of Object.entries(index.postings)) {
    if (!token || token !== token.toLowerCase() || !Array.isArray(entries)) {
      throw new Error("search index contains a non-canonical token or posting list");
    }
    for (const entry of entries) {
      if (!provisions.has(entry.document_id)) throw new Error(`search index posting references missing provision: ${entry.document_id}`);
      if (!Object.hasOwn(FIELD_WEIGHTS, entry.field)) throw new Error(`search index contains unsupported field: ${entry.field}`);
      if (!Number.isSafeInteger(entry.frequency) || entry.frequency < 1) throw new Error("search index posting frequency must be a positive integer");
    }
  }
}

function temporalDecision(provision, asOf) {
  if (!asOf) return { include: true };
  const temporal = provision.temporal_status;
  if (!temporal.effective_from) {
    return { include: true, warning: "Effective-from date is unknown; historical applicability cannot be determined." };
  }
  if (asOf < temporal.effective_from) return { include: false };
  if (!temporal.effective_to) {
    return { include: true, warning: "Effective-to boundary is not established; retrieval does not confirm that this version remained in force on the requested date." };
  }
  if (asOf >= temporal.effective_to) return { include: false };
  return { include: true };
}

export async function createSearchClient(corpus, index) {
  validateProvenance(corpus);
  await validatePair(corpus, index);
  const provisions = new Map(corpus.provisions.map((item) => [item.id, item]));

  return Object.freeze({
    resolveProvision(provisionId) {
      if (typeof provisionId !== "string" || !provisionId) throw new TypeError("provision_id must be a non-empty string");
      const provision = provisions.get(provisionId);
      if (!provision) throw new RangeError(`unknown provision_id: ${provisionId}`);
      const sourcesById = new Map(corpus.sources.map((source) => [source.id, source]));
      return {
        corpus_version: corpus.corpus_version,
        provision: structuredClone(provision),
        sources: provision.source_ids.map((sourceId) => structuredClone(sourcesById.get(sourceId))),
        legal_events: corpus.legal_events.filter((event) => event.provision_id === provisionId).map((event) => structuredClone(event)),
      };
    },
    async search(request) {
      if (request?.contract_version !== "1.0.0") throw new TypeError("unsupported search contract version");
      if (typeof request.request_id !== "string" || request.request_id.length < 1 || request.request_id.length > 128) {
        throw new TypeError("request_id must be a string from 1 to 128 characters");
      }
      if (typeof request.query !== "string" || !request.query.trim() || request.query.length > 2000) {
        throw new TypeError("query must contain 1 to 2000 characters");
      }
      const limit = request.limit ?? 10;
      if (!Number.isSafeInteger(limit) || limit < 1 || limit > 50) throw new TypeError("limit must be an integer from 1 to 50");
      const asOf = request.as_of === undefined ? null : isoDate(request.as_of);
      const terms = [...new Set(queryTokens(request.query))];
      const reference = sectionReference(request.query);
      const scores = new Map();
      const matched = new Map();
      const explanations = new Map();
      const add = (id, field, contribution, label) => {
        scores.set(id, (scores.get(id) ?? 0) + contribution);
        if (!matched.has(id)) matched.set(id, new Set());
        matched.get(id).add(field);
        if (!explanations.has(id)) explanations.set(id, []);
        explanations.get(id).push(label);
      };

      // BM25F-style scoring normalises term frequency by provision length.
      const fields = ["heading", "path", "text"];
      const lengths = new Map();
      for (const [id, provision] of provisions) {
        lengths.set(id, {
          heading: tokenize(provision.heading).length,
          path: tokenize(provision.provision_path.join(" ")).length,
          text: tokenize(provision.text).length,
        });
      }
      const averageLengths = Object.fromEntries(fields.map((field) => [
        field, [...lengths.values()].reduce((sum, item) => sum + item[field], 0) / Math.max(provisions.size, 1),
      ]));
      const documentFrequency = new Map();
      for (const token of terms) {
        for (const field of fields) {
          documentFrequency.set(token + "|" + field,
            (index.postings[token] ?? []).filter((posting) => posting.field === field).length);
        }
      }
      for (const token of terms) {
        for (const posting of index.postings[token] ?? []) {
          if (!provisions.has(posting.document_id)) throw new Error(`index references missing provision: ${posting.document_id}`);
          const field = posting.field;
          const df = documentFrequency.get(token + "|" + field) ?? 0;
          if (!df) continue;
          const count = provisions.size;
          const inverseFrequency = Math.log(1 + (count - df + 0.5) / (df + 0.5));
          const average = averageLengths[field];
          const length = lengths.get(posting.document_id)[field];
          const normaliser = average ? BM25_K1 * (1 - BM25_B + BM25_B * length / average) : BM25_K1;
          const tf = posting.frequency;
          const contribution = FIELD_WEIGHTS[field] * inverseFrequency * (tf * (BM25_K1 + 1)) / (tf + normaliser);
          add(posting.document_id, field, contribution, `bm25:${field}:${token} (+${contribution.toFixed(6)})`);
        }
      }
      if (reference) {
        for (const [id, provision] of provisions) {
          const exactReference = reference.includes("(")
            ? provisionReferenceLabels(provision).has(reference)
            : provision.logical_id.toLowerCase().endsWith(`-s${reference}`);
          if (exactReference) add(id, "path", 100, "exact-section-reference (+100.00)");
        }
      }
      const phrase = terms.join(" ");
      if (phrase) {
        for (const [id, provision] of provisions) {
          if (phrase === tokenize(provision.heading).join(" ")) add(id, "heading", 20, "exact-heading (+20.00)");
        }
      }
      const warnings = [];
      if (!terms.length && !reference) warnings.push("Your search contains only common words; add a meaningful topic, legal term or section number.");
      if (corpus.corpus_status !== "production") warnings.push("Experimental corpus: records are not cleared for production legal use.");
      if (corpus.legal_review_status !== "approved") warnings.push("Independent legal review is outstanding.");
      if (!corpus.currentness_certified) warnings.push("Corpus currentness is not certified.");
      if (asOf) warnings.push("Historical date is a retrieval constraint, not a legal opinion on applicability.");

      const results = [];
      for (const [id, score] of scores) {
        const provision = provisions.get(id);
        const decision = temporalDecision(provision, asOf);
        if (!decision.include) continue;
        if (decision.warning) warnings.push(`${provision.logical_id}: ${decision.warning}`);
        results.push({
          provision_id: id,
          logical_id: provision.logical_id,
          score: Math.round((score + Number.EPSILON) * 1e6) / 1e6,
          matched_fields: [...matched.get(id)].sort(),
          legal_review_status: provision.legal_review_status,
          temporal_status: provision.temporal_status,
          explanation: explanations.get(id),
        });
      }
      results.sort((left, right) => right.score - left.score || left.provision_id.localeCompare(right.provision_id));
      return {
        contract_version: "1.0.0",
        request_id: request.request_id,
        corpus_version: corpus.corpus_version,
        results: results.slice(0, limit),
        warnings: [...new Set(warnings)].sort(),
      };
    },
  });
}

export async function loadSearchClient({ baseUrl, fetchImpl = globalThis.fetch }) {
  if (typeof fetchImpl !== "function") throw new TypeError("fetch implementation is required");
  const base = new URL(baseUrl, globalThis.location?.href ?? "http://localhost/");
  if (globalThis.location && base.origin !== globalThis.location.origin) {
    throw new Error("corpus assets must be loaded from the application origin");
  }
  if (!base.pathname.endsWith("/")) base.pathname += "/";
  const manifestResponse = await fetchImpl(new URL("manifest.json", base), { credentials: "same-origin" });
  if (!manifestResponse.ok) throw new Error("unable to load legal knowledge manifest");
  const manifest = await manifestResponse.json();
  if (!["1.1.0", "1.2.0"].includes(manifest?.manifest_version) || manifest?.asset_contract_version !== "1.0.0") {
    throw new Error("unsupported legal knowledge manifest or asset contract version");
  }
  const corpusAsset = manifest.assets?.corpus;
  const indexAsset = manifest.assets?.search_index;
  for (const [name, asset] of [["corpus", corpusAsset], ["search index", indexAsset]]) {
    if (!asset || typeof asset.path !== "string" || !asset.path || asset.path.startsWith("/") ||
        asset.path.split("/").includes("..") || !/^[a-f0-9]{64}$/.test(asset.sha256) ||
        !Number.isSafeInteger(asset.size_bytes) || asset.size_bytes < 1) {
      throw new Error(`invalid ${name} asset descriptor in manifest`);
    }
  }
  const [corpusResponse, indexResponse] = await Promise.all([
    fetchImpl(new URL(corpusAsset.path, base), { credentials: "same-origin" }),
    fetchImpl(new URL(indexAsset.path, base), { credentials: "same-origin" }),
  ]);
  if (!corpusResponse.ok || !indexResponse.ok) throw new Error("unable to load versioned legal corpus assets");
  const [corpusText, indexText] = await Promise.all([corpusResponse.text(), indexResponse.text()]);
  for (const [name, content, asset] of [
    ["corpus", corpusText, corpusAsset],
    ["search index", indexText, indexAsset],
  ]) {
    if (new TextEncoder().encode(content).byteLength !== asset.size_bytes) {
      throw new Error(`${name} asset size does not match manifest`);
    }
    if (await sha256Hex(content) !== asset.sha256) {
      throw new Error(`${name} asset checksum does not match manifest`);
    }
  }
  const corpus = JSON.parse(corpusText);
  const index = JSON.parse(indexText);
  if (corpus.corpus_version !== manifest.corpus_version ||
      corpus.corpus_version !== corpusAsset.corpus_version ||
      index.corpus_version !== indexAsset.corpus_version) {
    throw new Error("manifest, corpus and index versions do not match");
  }
  return createSearchClient(corpus, index);
}
