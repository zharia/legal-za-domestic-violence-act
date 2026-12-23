/** Extract statutory definitions, related defined terms and numbered clauses. */
import { queryTokens } from "./search-terms.mjs";
const WORD = /[\p{L}\p{N}]+/gu;
function normalise(value) { return String(value ?? "").normalize("NFKC").toLocaleLowerCase().trim(); }
function escapeRegExp(value) { return value.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"); }
function labelDepth(label) {
  const value = label.slice(1, -1);
  return /^(?:i|ii|iii|iv|v|vi|vii|viii|ix|x)$/i.test(value) ? 2 : 1;
}
function numberedClauses(text) {
  return [...text.matchAll(/^\s*(\([A-Za-z0-9]+\))\s+/gm)].map(match => ({
    label: match[1], start: match.index + match[0].search(/\(/), depth: labelDepth(match[1]),
  }));
}
function definitionPassages(text, query) {
  const term = normalise(query).replace(/[^\p{L}\p{N} ]/gu, "").trim();
  const tokens = queryTokens(term);
  if (!tokens.length) return [];
  const queryPattern = new RegExp(tokens.map(escapeRegExp).join("[^\\p{L}\\p{N}]+"), "iu");
  const matches = [...text.matchAll(/[“"]([^”"]+)[”"]\s+means(?:—|-)?/gu)];
  const output = [];
  for (let i = 0; i < matches.length; i += 1) {
    const match = matches[i];
    const start = match.index;
    const next = matches[i + 1]?.index ?? text.length;
    const rawEnd = next;
    const rawBody = text.slice(start, rawEnd);
    const subsectionEnd = rawBody.search(/\n\s*\(\d+\)\s*\n/);
    const end = subsectionEnd > 0 ? start + subsectionEnd : rawEnd;
    const body = text.slice(start, end);
    const name = match[1];
    const nameTokens = queryTokens(name).join(" ");
    const queryTerms = tokens.join(" ");
    const nameMatches = queryTerms.length > 0 && nameTokens.includes(queryTerms);
    const bodyMatches = queryPattern.test(body);
    if (!nameMatches && !bodyMatches) continue;
    const exactName = nameTokens === queryTerms;
    output.push({
      kind: nameMatches ? "definition" : "related-definition",
      label: (nameMatches ? "Statutory definition — " : "Related defined term — ") + name,
      term: name,
      text: body.trim(),
      start,
      spanEnd: end,
      priority: exactName ? 0 : nameMatches ? 1 : 2,
    });
  }
  return output;
}
function clausePassages(text, query, definitionSpans) {
  const tokens = queryTokens(query);
  if (!tokens.length) return [];
  const pattern = new RegExp(tokens.map(escapeRegExp).join("[^\\p{L}\\p{N}]+"), "giu");
  const clauses = numberedClauses(text);
  const clausesOutsideDefinitions = clauses.filter(clause =>
    !definitionSpans.some(span => clause.start >= span.start && clause.start < span.spanEnd)
  );
  const output = [];
  for (const match of text.matchAll(pattern)) {
    const pos = match.index;
    const containingDefinition = definitionSpans.find(span => pos >= span.start && pos < span.spanEnd);
    let candidateClauses = clausesOutsideDefinitions;
    let boundaryEnd = text.length;
    if (containingDefinition) {
      // A related definition can itself contain a numbered limb that
      // establishes the legal relationship (e.g. domestic violence (f)).
      // Do not mine the exact target definition this way; it is already
      // returned intact as a complete statutory definition.
      if (containingDefinition.kind !== "related-definition") continue;
      candidateClauses = clauses.filter(clause =>
        clause.start >= containingDefinition.start && clause.start < containingDefinition.spanEnd
      );
      boundaryEnd = containingDefinition.spanEnd;
    }
    let parent = null;
    for (const clause of candidateClauses) {
      if (clause.start > pos) break;
      parent = clause;
    }
    if (!parent) continue;
    const next = candidateClauses.find(item => item.start > parent.start && item.depth <= parent.depth);
    const end = Math.min(next?.start ?? boundaryEnd, boundaryEnd);
    if (!output.some(item => item.start === parent.start)) {
      output.push({
        kind: "clause",
        label: "Numbered statutory clause " + parent.label,
        clause: parent.label,
        text: text.slice(parent.start, end).trim(),
        start: parent.start,
        priority: 3,
      });
    }
  }
  return output;
}

/**
 * Select a short, source-faithful fallback excerpt around the first query-term
 * occurrence when no statutory definition or numbered clause can be isolated.
 * If the hit is only in a heading/path, return the provision opening without
 * pretending that the body contains the matched term.
 */
export function fallbackPassage(text, query, maxLength = 420) {
  const source = String(text ?? "");
  if (!Number.isSafeInteger(maxLength) || maxLength < 80) {
    throw new RangeError("maxLength must be an integer of at least 80 characters");
  }
  if (source.length <= maxLength) {
    const found = queryTokens(query).some((token) =>
      new RegExp("(?<![\\\\p{L}\\\\p{N}])" + escapeRegExp(token) + "(?![\\\\p{L}\\\\p{N}])", "iu").test(source)
    );
    return { text: source, matched: found };
  }
  const positions = queryTokens(query).flatMap((token) => {
    const match = new RegExp("(?<![\\\\p{L}\\\\p{N}])" + escapeRegExp(token) + "(?![\\\\p{L}\\\\p{N}])", "iu").exec(source);
    return match ? [match.index] : [];
  });
  if (!positions.length) {
    return { text: source.slice(0, maxLength).trimEnd() + "…", matched: false };
  }
  const position = Math.min(...positions);
  let start = Math.max(0, position - Math.floor(maxLength * 0.32));
  let end = Math.min(source.length, start + maxLength);
  if (start > 0) {
    const boundary = source.indexOf(" ", start);
    if (boundary >= 0 && boundary < position) start = boundary + 1;
  }
  if (end < source.length) {
    const boundary = source.lastIndexOf(" ", end);
    if (boundary > position) end = boundary;
  }
  return {
    text: (start > 0 ? "…" : "") + source.slice(start, end).trim() + (end < source.length ? "…" : ""),
    matched: true,
  };
}

export function extractLegalPassages(provision, query) {
  const definitions = definitionPassages(provision.text, query);
  const all = [...definitions, ...clausePassages(provision.text, query, definitions)];
  const unique = new Map();
  for (const item of all) unique.set(item.kind + ":" + item.start, item);
  return [...unique.values()].sort((a,b) => a.priority - b.priority || a.start - b.start);
}
export function appendHighlightedText(container, text, query) {
  const tokens = queryTokens(query);
  if (!tokens.length) { container.append(document.createTextNode(text)); return; }
  const pattern = new RegExp("(" + tokens.map(escapeRegExp).join("|") + ")", "giu");
  let cursor = 0;
  for (const match of text.matchAll(pattern)) {
    if (match.index > cursor) container.append(document.createTextNode(text.slice(cursor, match.index)));
    const mark = document.createElement("mark");
    mark.className = "search-highlight"; mark.textContent = match[0]; container.append(mark);
    cursor = match.index + match[0].length;
  }
  if (cursor < text.length) container.append(document.createTextNode(text.slice(cursor)));
}
