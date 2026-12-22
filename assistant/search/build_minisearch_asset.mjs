#!/usr/bin/env node
/**
 * Build a deterministic, non-production MiniSearch index asset.
 * The asset is published for evaluation only; BM25F remains authoritative.
 */
import fs from "node:fs";
import path from "node:path";
import MiniSearch from "minisearch";

const root = process.cwd();
const buildDir = process.env.CORPUS_BUILD_DIR || path.join(root, "assistant/corpus/build");
const corpus = JSON.parse(fs.readFileSync(path.join(buildDir, "corpus.json"), "utf8"));
const documents = corpus.provisions.map((item) => ({
  id: item.id,
  heading: item.heading,
  path: item.provision_path.join(" "),
  text: item.text,
}));

const configuration = {
  fields: ["heading", "path", "text"],
  storeFields: ["id"],
  boost: { heading: 3, path: 2.5, text: 1 },
  prefix: true,
  fuzzy: 0.2,
  tokenizer: "unicode-word-lowercase",
  tokenizer_version: "1.0.0",
};

const index = new MiniSearch({
  fields: configuration.fields,
  storeFields: configuration.storeFields,
  searchOptions: {
    boost: configuration.boost,
    combineWith: "OR",
  },
  tokenize(value) {
    return value.match(/[\p{L}\p{N}]+/gu)?.map((token) => token.toLowerCase()) || [];
  },
  processTerm(term) {
    return term.toLowerCase();
  },
});
index.addAll(documents);
const serialisedIndex = index.toJSON();
const reloaded = MiniSearch.loadJSON(JSON.stringify(serialisedIndex), {
  fields: configuration.fields,
  storeFields: configuration.storeFields,
  searchOptions: { boost: configuration.boost, combineWith: "OR" },
  tokenize(value) {
    return value.match(/[\\p{L}\\p{N}]+/gu)?.map((token) => token.toLowerCase()) || [];
  },
  processTerm(term) {
    return term.toLowerCase();
  },
});
if (reloaded.documentCount !== documents.length || reloaded.search("private").length === 0) {
  throw new Error(`serialised MiniSearch round trip failed: documents=${reloaded.documentCount}, terms=${reloaded.termCount}, queryHits=${reloaded.search("private").length}`);
}

const asset = {
  asset_schema_version: "1.0.0",
  engine: "MiniSearch",
  engine_version: "7.2.0",
  status: "experimental_non_production",
  corpus_version: corpus.corpus_version,
  provision_count: documents.length,
  configuration,
  search_options: { prefix: true, fuzzy: 0.2 },
  index: serialisedIndex,
};
process.stdout.write(JSON.stringify(asset) + "\n");
