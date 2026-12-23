import { loadSearchClient } from "./search-client.mjs";
import { createLocalSlm } from "./slm/browser-slm.mjs";
import { extractLegalPassages, fallbackPassage, appendHighlightedText } from "./legal-extracts.mjs";
import { buildLegalGuidance } from "./legal-guidance.mjs";

const byId = (id) => document.getElementById(id);
const form = byId("search-form");
const queryInput = byId("query");
const dateInput = byId("as-of");
const status = byId("status");
const warnings = byId("warnings");
const results = byId("results");
const detail = byId("detail");
const detailContent = byId("detail-content");
const contentsList = byId("contents-list");
let client;
let corpus;
let activeProvisionId = null;
let lastSearchResponse = null;
let lastSearchQuery = null;
let lastSearchAsOf = "";
let localSlm = null;
let slmBusy = false;

function element(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text !== undefined) node.textContent = text;
  return node;
}


function sourceBasisSummary(provision) {
  const sourceIds = Array.isArray(provision.source_ids) ? provision.source_ids : [];
  const sources = sourceIds.map(id => corpus.sources.find(source => source.id === id)).filter(Boolean);
  if (!sources.length) return "Linked source classification unavailable; inspect the provision record.";
  const classes = new Set(sources.map(source => source.source_authority).filter(Boolean));
  const labels = [];
  if (classes.has("primary_official_source")) labels.push("primary official");
  if (classes.has("secondary_comparison_source")) labels.push("secondary comparison");
  const classification = labels.length ? labels.join(" + ") : "classification unavailable";
  return "Linked source records (classification only): " + sources.length + " · " + classification + ". This does not establish legal correctness.";
}

function provisionTitle(provision) {
  const path = provision.provision_path.join(" · ");
  return path === provision.heading ? provision.heading : path + " — " + provision.heading;
}

function renderWarnings(messages = []) {
  warnings.replaceChildren();
  for (const message of [...new Set(messages)]) {
    warnings.append(element("p", "warning", message));
  }
}

function renderContents() {
  contentsList.replaceChildren();
  byId("contents-count").textContent = String(corpus.provisions.length).padStart(2, "0");
  for (const provision of corpus.provisions) {
    const button = element("button", "contents-item");
    button.type = "button";
    button.dataset.provisionId = provision.id;
    button.setAttribute("aria-current", provision.id === activeProvisionId ? "true" : "false");

    const path = provision.provision_path.join(" · ");
    const sectionMatch = path.match(/^(?:section\s*)?(\d+[a-z]?)\b/i);
    const marker = sectionMatch
      ? "§ " + sectionMatch[1].toUpperCase()
      : path.toLowerCase().includes("preamble") ? "PRE"
      : path.toLowerCase().includes("arrangement") ? "ARR"
      : path.toLowerCase().includes("schedule") ? "SCH"
      : path.toLowerCase().includes("title") ? "ACT"
      : "ACT";
    const number = element("span", "contents-number", marker);
    const label = element("span", "contents-label");
    const heading = (provision.heading || "Untitled provision").replace(/^\d+[a-z]?\.\s*/i, "");
    label.append(document.createTextNode(heading));
    button.append(number, label);
    button.addEventListener("click", () => showProvision(provision.id));
    contentsList.append(button);
  }
}

function setActiveProvision(provisionId) {
  activeProvisionId = provisionId;
  for (const button of contentsList.querySelectorAll(".contents-item")) {
    button.setAttribute("aria-current", button.dataset.provisionId === provisionId ? "true" : "false");
  }
}

function syncSlmButton() {
  const queryMatches = lastSearchQuery !== null && queryInput.value === lastSearchQuery;
  const dateMatches = dateInput.value === lastSearchAsOf;
  byId("ask-slm").disabled = slmBusy || !lastSearchResponse?.results.length || !queryMatches || !dateMatches;
}

function renderResults(response) {
  lastSearchResponse = response;
  syncSlmButton();
  results.replaceChildren();
  renderWarnings(response.warnings);
  // Curated routes are written against the corpus's present-day view. Until each
  // route has an independently validated temporal model, never show one for an
  // explicitly historical query; let date-filtered retrieval speak for itself.
  const guidance = dateInput.value ? null : buildLegalGuidance(queryInput.value, corpus);
  if (guidance) {
    renderLegalGuidance(guidance);
    byId("results-title").textContent = "Research answer";
    byId("result-count").textContent = "SYNTHESIS";
    return;
  }
  byId("results-title").textContent = "Search results";
  const count = response.results.length;
  byId("result-count").textContent = count ? count + (count === 1 ? " MATCH" : " MATCHES") : "";
  if (!count) {
    results.append(element("p", "no-results", "No match was found in the Act corpus. Try a section number, a phrase from the provision, or one of the suggested searches above."));
    return;
  }
  const orderedHits = [...response.results].sort((left, right) => {
    const leftProvision = corpus.provisions.find(item => item.id === left.provision_id);
    const rightProvision = corpus.provisions.find(item => item.id === right.provision_id);
    const leftHasDefinition = leftProvision && extractLegalPassages(leftProvision, queryInput.value).some(item => item.kind === "definition");
    const rightHasDefinition = rightProvision && extractLegalPassages(rightProvision, queryInput.value).some(item => item.kind === "definition");
    return Number(rightHasDefinition) - Number(leftHasDefinition) || right.score - left.score;
  });
  for (const hit of orderedHits) {
    const provision = corpus.provisions.find(item => item.id === hit.provision_id);
    if (!provision) continue;
    const card = element("article", "result result-expanded");
    const copy = element("div", "result-copy");
    copy.append(element("span", "tag", provision.legal_review_status.replaceAll("_", " ")));
    copy.append(element("h3", "", provisionTitle(provision)));
    copy.append(element("p", "metadata", provision.temporal_status.currentness_note));
    copy.append(element("p", "metadata source-basis", sourceBasisSummary(provision)));
    const passages = extractLegalPassages(provision, queryInput.value);
    const matchPanel = element("div", "match-passages");
    if (passages.length) {
      for (const passage of passages) {
        const passageNode = element("section", "match-passage " + passage.kind);
        passageNode.append(element("span", "passage-label", passage.label));
        const excerpt = element("p", "passage-text");
        appendHighlightedText(excerpt, passage.text, queryInput.value);
        passageNode.append(excerpt);
        matchPanel.append(passageNode);
      }
    } else {
      const fallback = fallbackPassage(provision.text, queryInput.value);
      matchPanel.append(element("span", "passage-label",
        fallback.matched ? "Relevant text excerpt" : "Provision opening"));
      const excerpt = element("p", "passage-text");
      appendHighlightedText(excerpt, fallback.text, queryInput.value);
      matchPanel.append(excerpt);
    }
    copy.append(matchPanel);
    const fieldLabels = { heading: "provision heading", path: "section path", text: "provision text" };
    const matchedLocations = hit.matched_fields.map(field => fieldLabels[field] || field);
    copy.append(element("p", "metadata",
      "Matched in " + matchedLocations.join(", ") + ". Results are ranked by text similarity, not legal relevance."));
    const open = element("button", "", "Open full provision →");
    open.type = "button";
    open.addEventListener("click", () => showProvision(hit.provision_id));
    card.append(copy, open);
    results.append(card);
  }

  // Harassment is expressly one form of domestic violence under section 1.
  // Surface the wider operative framework separately, without mislabelling
  // those general provisions as express harassment provisions.
  if (/\bharassment\b/i.test(queryInput.value)) {
    const directIds = new Set(response.results.map(hit => hit.provision_id));
    const frameworkProvisions = corpus.provisions.filter(provision =>
      provision.provision_kind === "section" &&
      !directIds.has(provision.id) &&
      /\bdomestic violence\b/i.test(provision.text)
    );
    if (frameworkProvisions.length) {
      const framework = element("details", "framework-results");
      const frameworkSummary = element("summary", "framework-summary", "Wider domestic-violence framework · " + frameworkProvisions.length + " provisions");
      framework.append(frameworkSummary);
      const frameworkContent = element("div", "framework-content");
      frameworkContent.append(element("p", "framework-note",
        "Harassment is included in the Act’s definition of domestic violence. The following extracts concern domestic violence generally; they are surfaced as potentially relevant framework provisions, not as clauses that expressly mention harassment. Their application depends on the particular wording, facts and legal interpretation."));
      for (const provision of frameworkProvisions) {
        const passages = extractLegalPassages(provision, "domestic violence");
        if (!passages.length) continue;
        const card = element("article", "framework-card");
        const heading = element("h4", "");
        heading.textContent = provisionTitle(provision);
        card.append(heading);
        for (const passage of passages.slice(0, 3)) {
          const excerpt = element("p", "passage-text framework-excerpt");
          appendHighlightedText(excerpt, passage.text, "domestic violence");
          card.append(excerpt);
        }
        const open = element("button", "quiet-button", "Open full provision →");
        open.type = "button";
        open.addEventListener("click", () => showProvision(provision.id));
        card.append(open);
        frameworkContent.append(card);
      }
      framework.append(frameworkContent);
      results.append(framework);
    }
  }
}

function renderLegalGuidance(guidance) {
  results.replaceChildren();
  const article = element("article", "legal-answer");
  article.append(element("p", "answer-eyebrow", "STRUCTURED LEGAL ROUTE · " + guidance.evidence.length + " SUPPORTING PROVISIONS"));
  article.append(element("h2", "answer-title", guidance.title));
  article.append(element("p", "answer-introduction", guidance.introduction));

  const route = element("div", "answer-route");
  for (const section of guidance.sections) {
    const block = element("section", "answer-step");
    block.append(element("h3", "", section.title));
    for (const paragraph of section.body) block.append(element("p", "", paragraph));
    const refs = element("div", "answer-citations");
    for (const logicalId of section.provisions) {
      const record = guidance.evidence.find((item) => item.logical_id === logicalId);
      if (!record) continue;
      const button = element("button", "citation-link", (record.provision_path.join(" · ") === record.heading ? record.heading : record.provision_path.join(" · ") + " — " + record.heading));
      button.type = "button";
      button.addEventListener("click", () => showProvision(record.id));
      refs.append(button);
    }
    block.append(refs);
    route.append(block);
  }
  article.append(route);

  const next = element("section", "answer-next");
  next.append(element("h3", "", "Practical next steps"));
  const list = element("ol", "");
  for (const item of guidance.nextSteps) list.append(element("li", "", item));
  next.append(list);
  article.append(next);

  const caveat = element("aside", "answer-qualification");
  caveat.append(element("strong", "", "Scope and reliability"));
  caveat.append(element("p", "", guidance.qualification));
  article.append(caveat);

  const evidence = element("details", "answer-evidence");
  evidence.append(element("summary", "", "Inspect the supporting statutory provisions · " + guidance.evidence.length));
  const evidenceList = element("div", "answer-evidence-list");
  for (const record of guidance.evidence) {
    const item = element("div", "answer-evidence-item");
    const open = element("button", "citation-link", record.provision_path.join(" · ") + " — " + record.heading);
    open.type = "button";
    open.addEventListener("click", () => showProvision(record.id));
    item.append(open);
    item.append(element("p", "metadata", "Legal review: " + record.legal_review_status.replaceAll("_", " ") + " · " + record.temporal_status.currentness_note));
    evidenceList.append(item);
  }
  evidence.append(evidenceList);
  article.append(evidence);
  results.append(article);
}

let detailReturnFocus = null;

function closeProvisionDetail() {
  if (detail.hidden) return;
  detail.hidden = true;
  setActiveProvision(null);
  const returnTarget = detailReturnFocus;
  detailReturnFocus = null;
  if (returnTarget?.isConnected && !returnTarget.disabled) returnTarget.focus();
}

function showProvision(provisionId) {
  const resolved = client.resolveProvision(provisionId);
  const provision = resolved.provision;
  const active = document.activeElement;
  if (active instanceof HTMLElement && !detail.contains(active)) detailReturnFocus = active;
  setActiveProvision(provisionId);
  detailContent.replaceChildren();

  const heading = element("h2", "", provisionTitle(provision));
  heading.id = "detail-heading";
  heading.tabIndex = -1;
  detailContent.append(heading);
  detailContent.append(element("p", "metadata", "Version: " + provision.id + " · Corpus: " + resolved.corpus_version));
  detailContent.append(element("p", "metadata", "Legal review: " + provision.legal_review_status.replaceAll("_", " ")));
  const temporal = provision.temporal_status || {};
  detailContent.append(element("p", "metadata", temporal.currentness_note || "No currentness note is recorded."));
  detailContent.append(element("h3", "", "Recorded temporal boundaries"));
  const startBoundary = temporal.effective_from
    ? temporal.effective_from + " (status: " + (temporal.effective_from_status || "not recorded") + ")"
    : "Not established (status: " + (temporal.effective_from_status || "not recorded") + ")";
  const endBoundary = temporal.effective_to
    ? temporal.effective_to + " (status: " + (temporal.effective_to_status || "not recorded") + ")"
    : "Not established (status: " + (temporal.effective_to_status || "not recorded") + "); this does not establish continuing force.";
  detailContent.append(element("p", "metadata temporal-effective-from", "Effective from: " + startBoundary));
  detailContent.append(element("p", "metadata temporal-effective-to", "Effective to: " + endBoundary));
  detailContent.append(element("pre", "provision-text", provision.text));

  detailContent.append(element("h3", "", "Provision-specific source locator"));
  detailContent.append(element("p", "metadata provision-source-locator",
    provision.source_locator || "No provision-specific Gazette or instrument locator is recorded."));
  const provisionEvidencePaths = (provision.repository_evidence_path || "").split(";").map(path => path.trim()).filter(Boolean);
  if (provisionEvidencePaths.length) {
    const evidenceLinks = element("ul", "source-evidence-links");
    for (const path of provisionEvidencePaths) {
      const item = element("li");
      const link = element("a", "", "Open repository evidence: " + path);
      link.href = "https://github.com/zharia/legal-za-domestic-violence-act/blob/main/" + path.split("/").map(encodeURIComponent).join("/");
      link.target = "_blank";
      link.rel = "noopener noreferrer";
      item.append(link);
      evidenceLinks.append(item);
    }
    detailContent.append(evidenceLinks);
  } else {
    detailContent.append(element("p", "metadata", "No repository evidence path is recorded for this provision."));
  }

  detailContent.append(element("h3", "", "Source instruments"));
  const declaredSourceIds = Array.isArray(provision.source_ids) ? provision.source_ids : [];
  const unresolvedSourceIds = declaredSourceIds.length - resolved.sources.length;
  if (!resolved.sources.length) {
    detailContent.append(element("p", "metadata", "No linked source record is present for this provision in the current corpus."));
    if (declaredSourceIds.length > 0) {
      detailContent.append(element("p", "warning",
        declaredSourceIds.length + " declared source reference(s) could not be resolved in this corpus. Source evidence is incomplete."));
    }
  } else {
    if (unresolvedSourceIds > 0) {
      detailContent.append(element("p", "warning",
        unresolvedSourceIds + " declared source reference(s) could not be resolved in this corpus. Source evidence is incomplete."));
    }
    const sourceList = element("ul", "source-list");
    for (const source of resolved.sources) {
      const item = element("li");
      item.append(element("strong", "", source.instrument_title));
      const authorityLabels = {
        primary_official_source: "Primary official source",
        secondary_comparison_source: "Secondary comparison source"
      };
      item.append(element("p", "metadata source-authority",
        "Authority classification: " + (authorityLabels[source.source_authority] || "Not classified") +
        " · classification only; not a finding of legal correctness."));
      item.append(element("p", "metadata source-review",
        "Source review status: " + (source.source_review_status
          ? source.source_review_status.replaceAll("_", " ")
          : "not recorded")));
      item.append(element("p", "metadata source-locator",
        "Source locator: " + (source.locator || "No precise locator is recorded.")));
      item.append(element("p", "metadata", [
        source.gazette ? "Gazette: " + source.gazette : null,
        source.published_on ? "Published: " + source.published_on : null,
        source.reviewed_on ? "Source reviewed: " + source.reviewed_on : null
      ].filter(Boolean).join(" · ") || "Publication and review dates are not recorded."));
      if (source.repository_evidence_path) {
        const evidencePaths = source.repository_evidence_path.split(";").map(path => path.trim()).filter(Boolean);
        const evidenceLinks = element("ul", "source-evidence-links");
        for (const path of evidencePaths) {
          const evidenceItem = element("li");
          const evidenceLink = element("a", "source-evidence", "Open repository evidence: " + path);
          evidenceLink.href = "https://github.com/zharia/legal-za-domestic-violence-act/blob/main/" + path.split("/").map(encodeURIComponent).join("/");
          evidenceLink.target = "_blank";
          evidenceLink.rel = "noopener noreferrer";
          evidenceItem.append(evidenceLink);
          evidenceLinks.append(evidenceItem);
        }
        item.append(evidenceLinks);
      }
      if (source.official_url) {
        const link = element("a", "", "Open recorded source");
        link.href = source.official_url;
        link.target = "_blank";
        link.rel = "noopener noreferrer";
        item.append(link);
      } else {
        item.append(element("p", "metadata", "No source URL is recorded."));
      }
      sourceList.append(item);
    }
    detailContent.append(sourceList);
  }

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
  heading.focus({ preventScroll: true });
  detail.scrollIntoView({ behavior: "smooth", block: "start" });
}

form.addEventListener("submit", async (event) => {
  event.preventDefault();
  if (!client) return;
  lastSearchResponse = null;
  lastSearchQuery = null;
  lastSearchAsOf = "";
  syncSlmButton();
  status.textContent = "Searching locally…";
  results.replaceChildren();
  detail.hidden = true;
  try {
    const request = {
      contract_version: "1.0.0",
      request_id: "browser-search",
      query: queryInput.value,
      limit: 20
    };
    if (dateInput.value) request.as_of = dateInput.value;
    const response = await client.search(request);
    lastSearchQuery = request.query;
    lastSearchAsOf = request.as_of ?? "";
    renderResults(response);
    byId("slm-answer").hidden = true;
    byId("slm-status").textContent = "Search complete. The SLM is optional and runs locally when invoked.";
    const structuredGuidance = !request.as_of && buildLegalGuidance(request.query, corpus);
    status.textContent = request.as_of
      ? "Historical search as at " + request.as_of + ". Present-day structured guidance is withheld; results are constrained by the effective dates recorded in this experimental corpus. Unknown dates remain uncertain."
      : structuredGuidance
        ? "A structured legal route has been assembled from linked statutory provisions. Open any citation to inspect its exact text and recorded sources."
        : response.results.length
          ? response.results.length + " matching unit(s) found in the " + corpus.provisions.length + "-unit Act corpus. Select a result to inspect its exact text and sources."
          : "Search complete. No matching unit was found in the " + corpus.provisions.length + "-unit Act corpus.";
  } catch (error) {
    status.textContent = "Search could not be completed: " + error.message;
  }
});

queryInput.addEventListener("input", syncSlmButton);
dateInput.addEventListener("change", syncSlmButton);

for (const button of document.querySelectorAll("[data-query]")) {
  button.addEventListener("click", () => {
    queryInput.value = button.dataset.query;
    form.requestSubmit();
  });
}
byId("close-detail").addEventListener("click", closeProvisionDetail);
document.addEventListener("keydown", (event) => {
  if (event.key === "Escape" && !detail.hidden) {
    event.preventDefault();
    closeProvisionDetail();
  }
});

byId("ask-slm").addEventListener("click", async () => {
  if (!client || !lastSearchResponse?.results.length) return;
  const button = byId("ask-slm");
  const statusNode = byId("slm-status");
  const answerNode = byId("slm-answer");
  const searchButton = form.querySelector('button[type="submit"]');
  slmBusy = true;
  button.disabled = true;
  queryInput.disabled = true;
  dateInput.disabled = true;
  searchButton.disabled = true;
  answerNode.hidden = true;
  statusNode.textContent = localSlm
    ? "Preparing the evidence-grounded answer locally…"
    : "Loading the local SLM and its model weights. The first load may take some time…";
  try {
    if (!localSlm) {
      localSlm = await createLocalSlm({
        onProgress: (progress) => {
          const label = progress?.status || progress?.file || "Loading model";
          const percent = Number.isFinite(progress?.progress) ? " " + Math.round(progress.progress) + "%" : "";
          statusNode.textContent = "Preparing local model: " + label + percent;
        },
      });
    }
    const candidates = lastSearchResponse.results.slice(0, 20)
      .map((hit) => client.resolveProvision(hit.provision_id));
    const reranked = await localSlm.rerank(queryInput.value, candidates);
    const hitsById = new Map(lastSearchResponse.results.map((hit) => [hit.provision_id, hit]));
    const refinedResponse = {
      ...lastSearchResponse,
      results: reranked.ranked_provision_ids.map((provisionId) => hitsById.get(provisionId)),
    };
    renderResults(refinedResponse);
    statusNode.textContent = "Local SLM re-ranked " + candidates.length + " lexical candidates. Preparing a sourced draft…";
    const evidence = lastSearchResponse.results.slice(0, 4)
      .map((hit) => client.resolveProvision(hit.provision_id));
    const generated = await localSlm.answer(queryInput.value, evidence, dateInput.value || null);
    answerNode.replaceChildren();
    answerNode.append(element("h3", "", "Research draft"));
    answerNode.append(element("p", "slm-draft", generated.answer));
    if (generated.insufficient_evidence) {
      answerNode.append(element("p", "metadata", "The model reports that the retrieved passages are insufficient to answer this question."));
    }
    answerNode.append(element("h4", "", "Evidence supplied to the model"));
    const citations = element("ul", "source-list");
    for (const provisionId of generated.citations) {
      const resolved = client.resolveProvision(provisionId);
      const item = element("li");
      const open = element("button", "quiet-button", resolved.provision.provision_path.join(" · ") + " — " + resolved.provision.heading);
      open.type = "button";
      open.addEventListener("click", () => showProvision(provisionId));
      item.append(open);
      citations.append(item);
    }
    if (generated.citations.length) answerNode.append(citations);
    answerNode.append(element("p", "metadata", "Generated locally by " + generated.model_id + ". This is an unreviewed research draft, not legal advice. Verify every proposition against the exact provision and its source records."));
    answerNode.hidden = false;
    statusNode.textContent = "Local SLM draft generated. Verify its claims against the cited statutory text.";
  } catch (error) {
    statusNode.textContent = "Local SLM unavailable: " + error.message + " Deterministic search remains available.";
  } finally {
    slmBusy = false;
    queryInput.disabled = false;
    dateInput.disabled = false;
    searchButton.disabled = false;
    syncSlmButton();
  }
});

try {
  const dataBase = new URL("./data/", import.meta.url);
  client = await loadSearchClient({ baseUrl: dataBase });
  const corpusResponse = await fetch(new URL("corpus.json", dataBase), { credentials: "same-origin" });
  if (!corpusResponse.ok) throw new Error("unable to load canonical corpus");
  corpus = await corpusResponse.json();
  byId("corpus-version").textContent = "Corpus " + corpus.corpus_version + " · " + corpus.provisions.length + " provisions";
  renderContents();
  results.replaceChildren();
  results.append(element("div", "empty-state"));
  const empty = results.firstElementChild;
  empty.append(element("span", "empty-mark", "§"));
  empty.append(element("h3", "", "Begin with the Act"));
  empty.append(element("p", "", "Select a provision from the contents, or search for a section number, phrase or subject. The exact text and available source records will appear here."));
  status.textContent = "Ready. All " + corpus.provisions.length + " Act units are available in the contents. Searches run locally in this browser.";
} catch (error) {
  status.textContent = "The reference could not be loaded: " + error.message;
  form.querySelector("button[type=submit]").disabled = true;
  contentsList.replaceChildren(element("p", "loading-note", "The Act contents are currently unavailable."));
}
