/** Extract statutory definitions and numbered clauses for pinpoint legal search. */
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
  if (!term) return [];
  const definitions = [...text.matchAll(/[“"]([^”"]+)[”"]\s+means(?:—|-)?/gu)];
  const output = [];
  for (let i = 0; i < definitions.length; i += 1) {
    const match = definitions[i];
    if (!normalise(match[1]).includes(term)) continue;
    const start = match.index;
    const next = definitions[i + 1]?.index ?? text.length;
    const body = text.slice(start, next);
    const subsectionEnd = body.search(/\n\s*\(\d+\)\s*\n/);
    const end = subsectionEnd > 0 ? start + subsectionEnd : next;
    output.push({ kind: "definition", label: "Statutory definition — " + match[1], term: match[1], text: text.slice(start, end).trim(), start });
  }
  return output;
}
function clausePassages(text, query, definitions) {
  const tokens = [...normalise(query).matchAll(WORD)].map(match => match[0]);
  if (!tokens.length) return [];
  const pattern = new RegExp(tokens.map(escapeRegExp).join("[^\\p{L}\\p{N}]+"), "giu");
  const clauses = numberedClauses(text);
  const output = [];
  for (const match of text.matchAll(pattern)) {
    const pos = match.index;
    if (definitions.some(item => pos >= item.start && pos < item.start + item.text.length)) continue;
    let parent = null;
    for (const clause of clauses) { if (clause.start > pos) break; parent = clause; }
    if (!parent) continue;
    const next = clauses.find(item => item.start > parent.start && item.depth <= parent.depth);
    const end = next?.start ?? text.length;
    if (!output.some(item => item.start === parent.start)) {
      output.push({ kind: "clause", label: "Numbered statutory clause " + parent.label, clause: parent.label, text: text.slice(parent.start, end).trim(), start: parent.start });
    }
  }
  return output;
}
export function extractLegalPassages(provision, query) {
  const definitions = definitionPassages(provision.text, query);
  const all = [...definitions, ...clausePassages(provision.text, query, definitions)];
  const unique = new Map();
  for (const item of all) unique.set(item.kind + ":" + item.start, item);
  return [...unique.values()].sort((a,b) => a.start - b.start);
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
