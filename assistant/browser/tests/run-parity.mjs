#!/usr/bin/env node
import { readFile } from "node:fs/promises";
import { createSearchClient } from "../browser/search-client.mjs";

const directory = process.env.CORPUS_BUILD_DIR;
if (!directory) throw new Error("CORPUS_BUILD_DIR is required");
const [corpusText, indexText, fixtureText] = await Promise.all([
  readFile(`${directory}/corpus.json`, "utf8"),
  readFile(`${directory}/search-index.json`, "utf8"),
  readFile("assistant/search/parity-cases.json", "utf8"),
]);
const client = await createSearchClient(JSON.parse(corpusText), JSON.parse(indexText));
const fixture = JSON.parse(fixtureText);
const responses = [];
for (const request of fixture.requests) responses.push(await client.search(request));
process.stdout.write(JSON.stringify(responses));
