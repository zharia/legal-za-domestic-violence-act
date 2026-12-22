#!/usr/bin/env node
/**
 * Non-production MiniSearch experiment. The canonical corpus remains the
 * source of truth; this script builds a disposable in-memory search projection.
 */
import fs from "node:fs";
import path from "node:path";
import { performance } from "node:perf_hooks";
import MiniSearch from "minisearch";
import { createSearchClient } from "../browser/search-client.mjs";

const root = process.cwd();
const buildDir = process.env.CORPUS_BUILD_DIR || path.join(root, "assistant/corpus/build");
const corpusPath = path.join(buildDir, "corpus.json");
const indexPath = path.join(buildDir, "search-index.json");
const benchmarkPath = path.join(root, "assistant/search/minisearch-benchmark.json");
const corpus = JSON.parse(fs.readFileSync(corpusPath, "utf8"));
const lexicalIndex = JSON.parse(fs.readFileSync(indexPath, "utf8"));
const benchmark = JSON.parse(fs.readFileSync(benchmarkPath, "utf8"));

if (corpus.corpus_version !== benchmark.corpus_version) {
  throw new Error(`Benchmark corpus ${benchmark.corpus_version} does not match built corpus ${corpus.corpus_version}`);
}

const provisions = new Map(corpus.provisions.map((item) => [item.id, item]));
const documents = corpus.provisions.map((item) => ({
  id: item.id,
  heading: item.heading,
  path: item.provision_path.join(" "),
  text: item.text,
}));

function sectionReference(query) {
  const match = query.match(/(?:\b(?:sections?|ss?)\s*|§\s*)(\d+[a-z]?)(?:\(\d+[a-z]?\))*/i);
  if (match) return match[1].toLowerCase();
  const bare = query.trim().match(/^(\d+[a-z]?)$/i);
  return bare ? bare[1].toLowerCase() : null;
}

function exactReferenceMatch(provision, reference) {
  if (!reference) return false;
  const firstPath = provision.provision_path[0] || "";
  const section = firstPath.match(/^(?:section\s+)?(\d+[a-z]?)(?:\.|\s|$)/i);
  return section?.[1]?.toLowerCase() === reference;
}

function temporalInclude(provision, asOf) {
  if (!asOf) return true;
  const temporal = provision.temporal_status;
  if (!temporal.effective_from) return true;
  if (asOf < temporal.effective_from) return false;
  if (!temporal.effective_to) return true;
  return asOf < temporal.effective_to;
}

function makeIndex() {
  return new MiniSearch({
    fields: ["heading", "path", "text"],
    storeFields: ["id"],
    searchOptions: {
      boost: { heading: 3, path: 2.5, text: 1 },
      combineWith: "OR",
    },
    tokenize(value) {
      return value.match(/[\p{L}\p{N}]+/gu)?.map((token) => token.toLowerCase()) || [];
    },
    processTerm(term) {
      return term.toLowerCase();
    },
  });
}

async function evaluateBaseline() {
  const started = performance.now();
  const client = await createSearchClient(corpus, lexicalIndex);
  const initialisationMs = performance.now() - started;
  let positive = 0;
  let hitsAt1 = 0;
  let hitsAt5 = 0;
  let reciprocalRank = 0;
  let negative = 0;
  let falsePositives = 0;
  let temporalConstraints = 0;
  let temporalConstraintPasses = 0;
  const byClass = {};
  const rows = [];

  for (const item of benchmark.cases) {
    const queryStarted = performance.now();
    const request = {
      contract_version: "1.0.0",
      request_id: item.id,
      query: item.query,
      limit: 10,
    };
    if (item.as_of) request.as_of = item.as_of;
    const response = await client.search(request);
    const ids = response.results.map((hit) => hit.provision_id);
    const elapsedMs = performance.now() - queryStarted;
    let passed;
    let rank = null;

    if (item.expected_empty) {
      negative += 1;
      passed = ids.length === 0;
      falsePositives += Number(!passed);
    } else if (item.expected_excluded) {
      temporalConstraints += 1;
      passed = !ids.includes(item.expected_excluded);
      temporalConstraintPasses += Number(passed);
    } else {
      positive += 1;
      rank = ids.indexOf(item.expected_top) >= 0 ? ids.indexOf(item.expected_top) + 1 : null;
      passed = rank === 1;
      hitsAt1 += Number(rank === 1);
      hitsAt5 += Number(rank !== null && rank <= 5);
      reciprocalRank += rank ? 1 / rank : 0;
    }
    (byClass[item.class] ||= []).push(passed);
    rows.push({
      id: item.id,
      class: item.class,
      query: item.query,
      expected_top: item.expected_top ?? null,
      expected_excluded: item.expected_excluded ?? null,
      actual_top: ids[0] ?? null,
      expected_rank: rank,
      passed,
      elapsed_ms: Number(elapsedMs.toFixed(4)),
      top_candidates: ids.slice(0, 5),
    });
  }

  return {
    engine: "browser-bm25f-baseline",
    case_count: benchmark.cases.length,
    positive_case_count: positive,
    negative_case_count: negative,
    recall_at_1: positive ? Number((hitsAt1 / positive).toFixed(4)) : 0,
    recall_at_5: positive ? Number((hitsAt5 / positive).toFixed(4)) : 0,
    mrr: positive ? Number((reciprocalRank / positive).toFixed(4)) : 0,
    false_positive_rate: negative ? Number((falsePositives / negative).toFixed(4)) : 0,
    temporal_exclusion_pass_rate: temporalConstraints ? Number((temporalConstraintPasses / temporalConstraints).toFixed(4)) : null,
    by_class_pass_rate: Object.fromEntries(Object.entries(byClass).sort().map(([key, values]) => [
      key, Number((values.filter(Boolean).length / values.length).toFixed(4)),
    ])),
    client_initialisation_ms: Number(initialisationMs.toFixed(4)),
    cases: rows,
  };
}

const configurations = [
  { name: "minisearch-exact", options: { prefix: false, fuzzy: false } },
  { name: "minisearch-prefix", options: { prefix: true, fuzzy: false } },
  { name: "minisearch-fuzzy-only", options: { prefix: false, fuzzy: 0.2 } },
  { name: "minisearch-prefix-fuzzy", options: { prefix: true, fuzzy: 0.2 } },
];

function evaluate(name, mini, options) {
  let positive = 0;
  let hitsAt1 = 0;
  let hitsAt5 = 0;
  let reciprocalRank = 0;
  let negative = 0;
  let falsePositives = 0;
  let temporalConstraints = 0;
  let temporalConstraintPasses = 0;
  const byClass = {};
  const rows = [];

  for (const item of benchmark.cases) {
    const started = performance.now();
    const reference = sectionReference(item.query);
    const results = mini.search(item.query, options).map((hit) => {
      const provision = provisions.get(hit.id);
      return {
        id: hit.id,
        score: hit.score + (exactReferenceMatch(provision, reference) ? 100 : 0),
      };
    }).filter((hit) => temporalInclude(provisions.get(hit.id), item.as_of || null));
    results.sort((left, right) => right.score - left.score || left.id.localeCompare(right.id));
    const elapsedMs = performance.now() - started;
    const ids = results.map((hit) => hit.id);

    let passed;
    let rank = null;
    if (item.expected_empty) {
      negative += 1;
      passed = ids.length === 0;
      falsePositives += Number(!passed);
    } else if (item.expected_excluded) {
      temporalConstraints += 1;
      passed = !ids.includes(item.expected_excluded);
      temporalConstraintPasses += Number(passed);
    } else {
      positive += 1;
      rank = ids.indexOf(item.expected_top) >= 0 ? ids.indexOf(item.expected_top) + 1 : null;
      passed = rank === 1;
      hitsAt1 += Number(rank === 1);
      hitsAt5 += Number(rank !== null && rank <= 5);
      reciprocalRank += rank ? 1 / rank : 0;
    }
    (byClass[item.class] ||= []).push(passed);
    rows.push({
      id: item.id,
      class: item.class,
      query: item.query,
      expected_top: item.expected_top ?? null,
      expected_excluded: item.expected_excluded ?? null,
      actual_top: ids[0] ?? null,
      expected_rank: rank,
      passed,
      elapsed_ms: Number(elapsedMs.toFixed(4)),
      top_candidates: ids.slice(0, 5),
    });
  }

  return {
    engine: name,
    case_count: benchmark.cases.length,
    positive_case_count: positive,
    negative_case_count: negative,
    recall_at_1: positive ? Number((hitsAt1 / positive).toFixed(4)) : 0,
    recall_at_5: positive ? Number((hitsAt5 / positive).toFixed(4)) : 0,
    mrr: positive ? Number((reciprocalRank / positive).toFixed(4)) : 0,
    false_positive_rate: negative ? Number((falsePositives / negative).toFixed(4)) : 0,
    temporal_exclusion_pass_rate: temporalConstraints ? Number((temporalConstraintPasses / temporalConstraints).toFixed(4)) : null,
    by_class_pass_rate: Object.fromEntries(Object.entries(byClass).sort().map(([key, values]) => [
      key, Number((values.filter(Boolean).length / values.length).toFixed(4)),
    ])),
    cases: rows,
  };
}

const baseline = await evaluateBaseline();
const reports = [];
for (const configuration of configurations) {
  const index = makeIndex();
  const indexStarted = performance.now();
  index.addAll(documents);
  const buildMs = performance.now() - indexStarted;
  const serialisedBytes = Buffer.byteLength(JSON.stringify(index.toJSON()));
  reports.push({
    ...evaluate(configuration.name, index, configuration.options),
    index_build_ms: Number(buildMs.toFixed(4)),
    serialised_index_bytes: serialisedBytes,
    options: configuration.options,
  });
}

console.log(JSON.stringify({
  experiment: "minisearch-7.2.0",
  corpus_version: corpus.corpus_version,
  provision_count: corpus.provisions.length,
  benchmark_version: benchmark.benchmark_version,
  benchmark_purpose: benchmark.purpose,
  baseline,
  results: reports,
}, null, 2));
