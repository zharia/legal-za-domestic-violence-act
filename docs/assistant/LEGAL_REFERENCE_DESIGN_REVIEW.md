# Legal reference interface — design review and implementation record

**Date:** 22 December 2026  
**Application:** [Domestic Violence Act 116 of 1998 reference](https://zharia.github.io/legal-za-domestic-violence-act/)  
**Source:** `assistant/site/`  
**Status:** Editorial redesign deployed; live visual smoke testing remains outstanding.

## 1. Design review

The first published interface was technically functional but visually underdeveloped for a public legal reference. Its principal shortcomings were:

- A single narrow column gave no useful statutory table of contents.
- Initialising the page by rendering all 37 provisions as result cards created a long, undifferentiated list.
- Search, navigation, provision text and provenance had no sufficiently distinct visual hierarchy.
- The statutory text was not given a dedicated reading surface with comfortable line length and typographic rhythm.
- The experimental-corpus warning competed with ordinary page content rather than being presented as a clear, persistent research-status notice.
- The page read as a prototype search form, not as a considered legal publication.

The correction is structural as well as cosmetic. The application remains a static, browser-local reference; it is not being presented as a generative chatbot.

## 2. Design direction

The redesign adopts an editorial legal-publication idiom:

- Deep blue-green masthead and footer, warm paper background, restrained forest-green interaction colour and muted brass accents.
- Serif display and statutory-reading typography, with a quiet sans-serif interface layer.
- A two-column desktop workspace: a persistent Act contents rail and a focused research/reader column.
- A compact, explicit search form with useful example queries and an optional historical-date control.
- Search results presented as ranked references, not as a duplicate copy of the whole Act.
- Exact provision text presented in a dedicated reading surface, followed by source instruments, legal events and known limitations.
- A compact responsive contents panel and stacked reader layout on narrow screens.
- Visible keyboard focus and reduced-motion support; no external font, script or analytics dependency has been introduced.

## 3. Interaction model

1. The page loads the canonical corpus and local search index from same-origin static assets.
2. The contents rail lists every provision unit in the corpus. Selecting an entry resolves the exact provision record.
3. Search runs locally in the browser. Search queries are not submitted to a server.
4. Search results resolve through the canonical corpus; displayed statutory text is not generated from the query or index.
5. Source links and legal-event details are shown only when present in the selected corpus record.
6. The historical-date control remains a retrieval constraint, not a legal opinion on applicability.

The complete 37-unit Act structure remains available through the contents rail, including the long title, preamble, arrangement, sections 1–22 (including inserted sections) and Schedule.

## 4. Files changed

- `assistant/site/index.html` — semantic page structure, editorial masthead, persistent research-status notice, Act contents rail, search workspace and provision reader.
- `assistant/site/styles.css` — responsive design tokens, typography, layout, controls, contents states, result hierarchy, provision reading surface, focus and reduced-motion rules.
- `assistant/site/app.mjs` — dynamic contents navigation, selected-provision state, compact search results, example-query controls and exact provision/source rendering.
- `assistant/site/tests/test_build_site.py` — tests for the 37-unit corpus artifact, relative Pages asset paths, new interface structure, contents navigation and canonical provision resolution.

The static build continues to copy the page assets and regenerate the corpus/index/manifest from the same repository revision.

## 5. Verification

**GitHub Pages workflow run [51135221145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51135221145) completed successfully.** Both `validate-and-build` and `deploy` jobs passed. This includes the static Pages artifact tests, corpus/search/resolver tests, browser-native tests, cross-runtime parity comparison, benchmark evaluation, corpus validation and production artifact/provenance checks. The final deployed artifact was built from source commit `ae99127a43c141c7c5526672c2c0f413d4308a75`. A final contents-label correction ensures inserted sections such as 2A and 5B have clear section markers, while the Preamble, Arrangement, Schedule and title records receive distinct compact labels.

The redesign is now published at the project Pages URL above. Automated checks establish structural and behavioural properties; they do not establish visual quality on every browser/device. I have not completed a live browser screenshot/smoke inspection, so I am not claiming final visual acceptance. A browser-level pass should still inspect desktop and mobile layouts, contents navigation, exact-reference search, lexical search, source links, keyboard operation and the project-path URL.

The current corpus remains experimental, not independently legally reviewed and not certified as current. The visual redesign does not alter those legal-status constraints.

## 6. Acceptance criteria for the next visual pass

- The contents rail makes all 37 units discoverable without presenting all units as search results.
- The user can move from a contents entry or search result to exact provision text and its linked sources.
- The hierarchy between statute identity, research-status notice, navigation, search, result and provision text is immediately apparent.
- The provision text remains legible at desktop and mobile widths without horizontal scrolling.
- Keyboard focus remains visible and interactive controls have meaningful labels.
- No remote font, analytics, model inference or query upload is introduced.
- The deployed site is inspected in a real browser before visual acceptance is claimed.
