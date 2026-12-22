import { loadSearchClient } from "./search-client.mjs";

const byId = (id) => document.getElementById(id);
const form = byId("search-form");
const queryInput = byId("query");
const dateInput = byId("as-of");
const status = byId("status");
const warnings = byId("warnings");
const results = byId("results");
const detail = byId("detail");
const detailContent = byId("detail-content");
let client;
let corpus;

function element(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text !== undefined) node.textContent = text;
  return node;
}

function corpusWarnings() {
  const sections = corpus.provisions.map((item) => item.provision_path.join(" "));
  return [
    "Research preview only: this corpus is not cleared for production legal use. This is a legal-status warning, not a search-system error; retrieval remains enabled.",
    "Coverage includes the complete Act structure represented in the repository transcription (" + sections.length + " searchable units, including the long title, preamble, sections, arrangement and Schedule). Most units use a secondary SAFLII comparison text updated 3 April 2024, not an authoritative or certified consolidation.",
    "The corpus has not received independent legal review and its currentness is not certified."
  ];
}

function renderWarnings(messages) {
  warnings.replaceChildren();
  for (const message of [...new Set(messages)]) warnings.append(element("p", "warning", message));
}

function renderResults(response) {
  results.replaceChildren();
  renderWarnings([...corpusWarnings(), ...response.warnings]);
  if (!response.results.length) {
    const sections = corpus.provisions.map((item) => item.provision_path.join(" "));
    results.append(element(
      "p",
      "no-results",
      "No match was found in the " + corpus.provisions.length +
      "-unit Act corpus. The complete Act structure is indexed, but this search is lexical rather than a legal interpretation. Try a section number, heading or phrase from the Act."
    ));
    return;
  }
  for (const hit of response.results) {
    const provision = corpus.provisions.find((item) => item.id === hit.provision_id);
    if (!provision) continue;
    const card = element("article", "result");
    card.append(element("span", "tag", hit.is_browse
      ? "Included provision"
      : provision.legal_review_status.replaceAll("_", " ")));
    card.append(element("h3", "", provision.provision_path.join(" · ") + " — " + provision.heading));
    card.append(element("p", "", provision.temporal_status.currentness_note));
    if (!hit.is_browse) {
      card.append(element("p", "metadata", "Matched: " + hit.matched_fields.join(", ") + " · Score: " + hit.score));
    }
    const open = element("button", "", "View exact provision and sources");
    open.type = "button";
    open.addEventListener("click", () => showProvision(hit.provision_id));
    card.append(open);
    results.append(card);
  }
}

function showProvision(provisionId) {
  const resolved = client.resolveProvision(provisionId);
  const provision = resolved.provision;
  detailContent.replaceChildren();
  detailContent.append(element("h2", "", provision.provision_path.join(" · ") + " — " + provision.heading));
  detailContent.append(element("p", "metadata", "Version: " + provision.id + " · Corpus: " + resolved.corpus_version));
  detailContent.append(element("p", "metadata", "Legal review: " + provision.legal_review_status.replaceAll("_", " ")));
  detailContent.append(element("p", "metadata", provision.temporal_status.currentness_note));
  detailContent.append(element("pre", "provision-text", provision.text));
  detailContent.append(element("h3", "", "Source instruments"));
  const sourceList = element("ul", "source-list");
  for (const source of resolved.sources) {
    const item = element("li");
    item.append(element("strong", "", source.instrument_title));
    item.append(element("p", "metadata", [source.gazette, source.locator, source.source_review_status.replaceAll("_", " ")].filter(Boolean).join(" · ")));
    const link = element("a", "", "Open official source");
    link.href = source.official_url;
    link.target = "_blank";
    link.rel = "noopener noreferrer";
    item.append(link);
    sourceList.append(item);
  }
  detailContent.append(sourceList);
  if (resolved.legal_events.length) {
    detailContent.append(element("h3", "", "Recorded legal events"));
    const eventList = element("ul", "source-list");
    for (const event of resolved.legal_events) {
      const item = element("li");
      item.append(element("strong", "", event.event_type.replaceAll("_", " ") + " · " + event.effective_on));
      item.append(element("p", "metadata", event.description));
      eventList.append(item);
    }
    detailContent.append(eventList);
  }
  if (provision.limitations?.length) {
    detailContent.append(element("h3", "", "Known limitations"));
    const list = element("ul", "source-list");
    for (const limitation of provision.limitations) list.append(element("li", "", limitation));
    detailContent.append(list);
  }
  detail.hidden = false;
  detail.scrollIntoView({ behavior: "smooth", block: "start" });
}

form.addEventListener("submit", async (event) => {
  event.preventDefault();
  if (!client) return;
  status.textContent = "Searching locally…";
  results.replaceChildren();
  detail.hidden = true;
  try {
    const request = {
      contract_version: "1.0.0",
      request_id: "browser-search",
      query: queryInput.value,
      limit: 20,
    };
    if (dateInput.value) request.as_of = dateInput.value;
    const response = await client.search(request);
    renderResults(response);
    status.textContent = response.results.length
      ? response.results.length + " matching unit(s) in the complete-Act comparison corpus (" + corpus.provisions.length + " units)."
      : "Search completed: no match in the complete-Act comparison corpus (" + corpus.provisions.length + " units).";
  } catch (error) {
    status.textContent = "Search could not be completed: " + error.message;
  }
});

byId("close-detail").addEventListener("click", () => { detail.hidden = true; });
try {
  const dataBase = new URL("./data/", import.meta.url);
  client = await loadSearchClient({ baseUrl: dataBase });
  const corpusResponse = await fetch(new URL("corpus.json", dataBase), { credentials: "same-origin" });
  if (!corpusResponse.ok) throw new Error("unable to load canonical corpus");
  corpus = await corpusResponse.json();
  byId("corpus-version").textContent = "Corpus " + corpus.corpus_version + " · " + corpus.provisions.length + " provisions";
  renderResults({
    results: corpus.provisions.map((provision) => ({
      provision_id: provision.id,
      is_browse: true,
      matched_fields: [],
      score: 0
    })),
    warnings: []
  });
  status.textContent = "Ready. Showing all " + corpus.provisions.length + " Act units. Search runs locally in this browser.";
} catch (error) {
  status.textContent = "The assistant is unavailable: " + error.message;
  form.querySelector("button").disabled = true;
}
