// Shared query-term normalisation for retrieval, passage extraction and highlighting.
const STOP_WORDS = new Set((
  "a an and are as at be been being but by can could did do does doing for from had has have having " +
  "he her hers him his how i if in into is it its me my of on or our ours she should so than that " +
  "the their theirs them then there these they this those through to too under up us was we were " +
  "what when where which who whom why will with would you your yours"
).split(/\\s+/));

export function queryTokens(value) {
  return [...String(value ?? "").normalize("NFKC").matchAll(/[\\p{L}\\p{N}]+/gu)]
    .map(match => match[0].toLocaleLowerCase())
    .filter(token => !STOP_WORDS.has(token));
}
