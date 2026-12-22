/** Extract statutory definitions, related defined terms and numbered clauses. */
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
  const tokens = [...term.matchAll(WORD)].map(match => match[0]);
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
    const nameMatches = normalise(name).includes(term);
    const bodyMatches = queryPattern.test(body);
    if (!nameMatches && !bodyMatches) continue;
    const exactName = normalise(name) === term;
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
  const tokens = [...normalise(query).matchAll(WORD)].map(match => match[0]);
  if (!tokens.length) return [];
  const pattern = new RegExp(tokens.map(escapeRegExp).join("[^\\p{L}\\p{N}]+"), "giu");
  const clauses = numberedClauses(text);
  const output = [];
  for (const match of text.matchAll(pattern)) {
    const pos = match.index;
    // Quoted defined terms are atomic legal units. Never attach a match inside
    // one definition to a preceding, unrelated numbered clause.
    if (definitionSpans.some(item => pos >= item.start && pos < item.spanEnd)) continue;
    let parent = null;
    for (const clause of clauses) { if (clause.start > pos) break; parent = clause; }
    if (!parent) continue;
    const next = clauses.find(item => item.start > parent.start && item.depth <= parent.depth);
    const end = next?.start ?? text.length;
    if (!output.some(item => item.start === parent.start)) {
      output.push({ kind: "clause", label: "Numbered statutory clause " + parent.label, clause: parent.label, text: text.slice(parent.start, end).trim(), start: parent.start, priority: 3 });
    }
  }
  return output;
}
export function extractLegalPassages(provision, query) {
  const definitions = definitionPassages(provision.text, query);
  const all = [...definitions, ...clausePassages(provision.text, query, definitions)];
  const unique = new Map();
  for (const item of all) unique.set(item.kind + ":" + item.start, item);
  return [...unique.values()].sort((a,b) => a.priority - b.priority || a.start - b.start);
}
export function appendHighlightedText(container, text, query) {
  const tokens = [...normalise(query).matchAll(WORD)].map(match => match[0]).filter(Boolean);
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
