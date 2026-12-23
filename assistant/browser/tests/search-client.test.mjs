import assert from "node:assert/strict";
import { createHash } from "node:crypto";
import { readFile } from "node:fs/promises";
import { test, before } from "node:test";
import { createSearchClient, loadSearchClient } from "../search-client.mjs";

let corpus;
let index;
let client;

before(async () => {
  const directory = process.env.CORPUS_BUILD_DIR ?? "/tmp/corpus-build-a";
  corpus = JSON.parse(await readFile(new URL(`file://${directory}/corpus.json`), "utf8"));
  index = JSON.parse(await readFile(new URL(`file://${directory}/search-index.json`), "utf8"));
  client = await createSearchClient(corpus, index);
});

test("browser client resolves exact section references", async () => {
  for (const [query, expected] of [
    ["section 2A", "DVA-116-1998-s2A-v2023-04-14"],
    ["section 2B", "DVA-116-1998-s2B-v2023-04-14"],
    ["section 3A", "DVA-116-1998-s3A-v2023-04-14"],
  ]) {
    const response = await client.search({ contract_version: "1.0.0", request_id: query, query });
    assert.equal(response.results[0].provision_id, expected);
  }
});

test("provision reader preserves declared source priority", () => {
  for (const provision of corpus.provisions.filter((item) =>
    ["DVA-116-1998-s4A", "DVA-116-1998-s5A", "DVA-116-1998-s5B", "DVA-116-1998-s5C", "DVA-116-1998-s19A"].includes(item.logical_id)
  )) {
    const detail = client.resolveProvision(provision.id);
    assert.deepEqual(detail.sources.map((source) => source.id), provision.source_ids);
  }
});

test("common stop words do not affect retrieval or receive search highlights", async () => {
  const plain = await client.search({ contract_version: "1.0.0", request_id: "plain", query: "protection order" });
  const natural = await client.search({ contract_version: "1.0.0", request_id: "natural", query: "what is a protection order" });
  assert.deepEqual(natural.results, plain.results);
  const onlyStops = await client.search({ contract_version: "1.0.0", request_id: "stops", query: "a the an and of" });
  assert.equal(onlyStops.results.length, 0);
  assert.ok(onlyStops.warnings.some(item => /only common words/i.test(item)));
});

test("browser lexical search and explanations are deterministic", async () => {
  const request = { contract_version: "1.0.0", request_id: "lexical", query: "private residence" };
  const first = await client.search(request);
  const second = await client.search(request);
  assert.deepEqual(first, second);
  assert.equal(first.results[0].provision_id, "DVA-116-1998-s3A-v2023-04-14");
  assert.ok(first.results[0].explanation.length > 0);
});

test("browser search does not promote incidental numbers to section references", async () => {
  const response = await client.search({
    contract_version: "1.0.0", request_id: "incidental-number", query: "within 2 days",
  });
  assert.ok(response.results.length > 0);
  assert.ok(response.results.every((item) =>
    !item.explanation.includes("exact-section-reference (+100.00)")));
});

test("browser recognises explicit statutory reference forms", async () => {
  for (const query of ["section 2A", "s 2A", "§ 2A", "2A", "section 2A(1)"]) {
    const response = await client.search({ contract_version: "1.0.0", request_id: "ref-form", query });
    assert.equal(response.results[0].provision_id, "DVA-116-1998-s2A-v2023-04-14");
  }
});

test("browser exact section and subsection references resolve to the correct version", async () => {
  const cases = [
    ["section 2", "DVA-116-1998-s2-a-v1999-12-15"],
    ["section 2(a)", "DVA-116-1998-s2-a-v1999-12-15"],
    ["section 2(b)", "DVA-116-1998-s2-b-v1999-12-15"],
    ["section 2(c)", "DVA-116-1998-s2-c-v2023-04-14"],
    ["section 8", "DVA-116-1998-s8-1-v2023-04-14"],
    ["section 8(2)", "DVA-116-1998-s8-2-v1999-12-15"],
    ["section 8(4)", "DVA-116-1998-s8-4-5-v2023-04-14"],
    ["section 8(5)", "DVA-116-1998-s8-4-5-v2023-04-14"],
    ["section 10(3)", "DVA-116-1998-s10-3-v1999-12-15"],
    ["section 11", "DVA-116-1998-s11-1-v1999-12-15"],
    ["section 11(2)", "DVA-116-1998-s11-2-v2023-04-14"],
    ["section 17(1)(d)", "DVA-116-1998-s17-1d-v2024-04-03"],
  ];
  for (const [query, expected] of cases) {
    const response = await client.search({ contract_version: "1.0.0", request_id: "exact-version", query });
    assert.equal(response.results[0].provision_id, expected, query);
    assert.ok(response.results[0].explanation.includes("exact-section-reference (+100.00)"));
  }
});

test("browser BM25 scoring is explained", async () => {
  const response = await client.search({
    contract_version: "1.0.0", request_id: "bm25", query: "private residence",
  });
  assert.equal(response.results[0].provision_id, "DVA-116-1998-s3A-v2023-04-14");
  assert.ok(response.results[0].explanation.some((item) => item.startsWith("bm25:")));
});

test("browser historical date rejects non-canonical and impossible dates", async () => {
  for (const as_of of ["20240101", "2024-1-01", "2024-02-30"]) {
    await assert.rejects(client.search({
      contract_version: "1.0.0", request_id: "bad-date", query: "section 2A", as_of,
    }), /as_of/);
  }
});

test("browser search preserves legal status and temporal warnings", async () => {
  const response = await client.search({
    contract_version: "1.0.0", request_id: "historic", query: "section 2A", as_of: "2024-01-01",
  });
  assert.equal(response.results[0].legal_review_status, "not_independently_reviewed");
  assert.ok(response.warnings.some((item) => item.includes("Effective-to boundary is not established")));
  assert.ok(response.warnings.some((item) => item.includes("Independent legal review is outstanding")));
});

test("browser historical filter excludes pre-commencement provisions", async () => {
  const response = await client.search({
    contract_version: "1.0.0", request_id: "before", query: "section 2A", as_of: "2020-01-01",
  });
  assert.ok(!response.results.some((item) => item.provision_id === "DVA-116-1998-s2A-v2023-04-14"));
});

test("browser client rejects stale and tampered indexes", async () => {
  const stale = structuredClone(index);
  stale.corpus_version = "99.0.0";
  await assert.rejects(() => createSearchClient(corpus, stale), /versions do not match/);
  const tampered = structuredClone(index);
  tampered.documents[0].text_sha256 = "0".repeat(64);
  await assert.rejects(() => createSearchClient(corpus, tampered), /text hash/);
});

test("browser client rejects incomplete, duplicate, inflated and fabricated postings", async () => {
  const duplicate = structuredClone(index);
  const duplicateToken = Object.keys(duplicate.postings)[0];
  duplicate.postings[duplicateToken].push({ ...duplicate.postings[duplicateToken][0] });
  await assert.rejects(() => createSearchClient(corpus, duplicate), /postings do not match/);

  const inflated = structuredClone(index);
  const inflatedToken = Object.keys(inflated.postings)[0];
  inflated.postings[inflatedToken][0].frequency += 1;
  await assert.rejects(() => createSearchClient(corpus, inflated), /postings do not match/);

  const omitted = structuredClone(index);
  delete omitted.postings[Object.keys(omitted.postings)[0]];
  await assert.rejects(() => createSearchClient(corpus, omitted), /postings do not match/);

  const fabricated = structuredClone(index);
  fabricated.postings["fabricated-token"] = [{
    document_id: corpus.provisions[0].id, field: "text", frequency: 1,
  }];
  await assert.rejects(() => createSearchClient(corpus, fabricated), /postings do not match/);
});

test("browser client validates request limits and dates", async () => {
  await assert.rejects(() => client.search({ contract_version: "1.0.0", request_id: "", query: "x" }), /request_id/);
  await assert.rejects(() => client.search({ contract_version: "1.0.0", request_id: "x", query: "x", limit: 0 }), /limit/);
  await assert.rejects(() => client.search({ contract_version: "1.0.0", request_id: "x", query: "x", as_of: "2024-02-31" }), /calendar date/);
});

test("asset loader resolves and verifies immutable assets through the manifest", async () => {
  const urls = [];
  const corpusText = JSON.stringify(corpus);
  const indexText = JSON.stringify(index);
  const digest = (value) => createHash("sha256").update(value, "utf8").digest("hex");
  const manifest = {
    manifest_version: "1.1.0",
    asset_contract_version: "1.0.0",
    corpus_version: corpus.corpus_version,
    assets: {
      corpus: {
        path: "releases/" + "a".repeat(64) + "/corpus.json",
        sha256: digest(corpusText),
        size_bytes: Buffer.byteLength(corpusText),
        corpus_version: corpus.corpus_version,
      },
      search_index: {
        path: "releases/" + "a".repeat(64) + "/search-index.json",
        sha256: digest(indexText),
        size_bytes: Buffer.byteLength(indexText),
        corpus_version: index.corpus_version,
      },
    },
  };
  const fakeFetch = async (url) => {
    const value = String(url);
    urls.push(value);
    if (value.endsWith("/manifest.json")) return { ok: true, json: async () => manifest };
    if (value.endsWith("/corpus.json")) return { ok: true, text: async () => corpusText };
    if (value.endsWith("/search-index.json")) return { ok: true, text: async () => indexText };
    return { ok: false };
  };
  const loaded = await loadSearchClient({ baseUrl: "https://example.test/legal/assets", fetchImpl: fakeFetch });
  const response = await loaded.search({ contract_version: "1.0.0", request_id: "load", query: "section 3A" });
  assert.equal(response.results[0].provision_id, "DVA-116-1998-s3A-v2023-04-14");
  assert.equal(urls.length, 3);
  assert.ok(urls.every((url) => url.startsWith("https://example.test/legal/assets/")));
  assert.ok(urls.some((url) => url.endsWith("/manifest.json")));
  assert.ok(urls.some((url) => url.includes("/releases/") && url.endsWith("/corpus.json")));
  assert.ok(!urls.some((url) => url.includes("section%203A")));
});

test("asset loader rejects corrupted immutable assets", async () => {
  const corpusText = JSON.stringify(corpus);
  const indexText = JSON.stringify(index);
  const manifest = {
    manifest_version: "1.1.0",
    asset_contract_version: "1.0.0",
    corpus_version: corpus.corpus_version,
    assets: {
      corpus: { path: "release/corpus.json", sha256: "0".repeat(64), size_bytes: Buffer.byteLength(corpusText), corpus_version: corpus.corpus_version },
      search_index: { path: "release/search-index.json", sha256: createHash("sha256").update(indexText).digest("hex"), size_bytes: Buffer.byteLength(indexText), corpus_version: index.corpus_version },
    },
  };
  const fakeFetch = async (url) => String(url).endsWith("/manifest.json")
    ? { ok: true, json: async () => manifest }
    : { ok: true, text: async () => String(url).endsWith("/corpus.json") ? corpusText : indexText };
  await assert.rejects(
    () => loadSearchClient({ baseUrl: "https://example.test/assets/", fetchImpl: fakeFetch }),
    /checksum does not match/,
  );
});

test("browser provision resolver returns exact text and linked provenance", () => {
  const detail = client.resolveProvision("DVA-116-1998-s2A-v2023-04-14");
  const sourceIds = new Set(detail.provision.source_ids);
  assert.equal(detail.provision.text, corpus.provisions.find((item) => item.id === detail.provision.id).text);
  assert.deepEqual(new Set(detail.sources.map((source) => source.id)), sourceIds);
  assert.ok(detail.legal_events.every((event) => event.provision_id === detail.provision.id));
  assert.equal(detail.corpus_version, corpus.corpus_version);
});

test("browser provision resolver rejects unknown IDs and dangling provenance", async () => {
  assert.throws(() => client.resolveProvision("missing-provision"), /unknown provision_id/);
  const broken = structuredClone(corpus);
  broken.provisions[0].source_ids = ["missing-source"];
  await assert.rejects(() => createSearchClient(broken, index), /missing provenance source/);
  const brokenEvent = structuredClone(corpus);
  brokenEvent.legal_events[0].authority_source_id = "missing-source";
  await assert.rejects(() => createSearchClient(brokenEvent, index), /dangling provision or source/);
});
