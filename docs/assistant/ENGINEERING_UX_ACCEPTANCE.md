# Engineering and UI/UX acceptance — pre-annotation phase

**Scope:** browser delivery, deterministic search interaction, provision navigation, provenance display, responsive behaviour, accessibility and local-model failure handling.  
**Not in scope:** legal correctness, statutory completeness, authoritative currentness or relevance gold labels. Those remain subject to the independent legal-review workstream.

## Automated real-browser gate

The GitHub Pages workflow builds the exact static artifact that it intends to publish, serves that artifact locally, and exercises it in headless Chromium before deployment. It uses pinned Playwright and axe-core versions.

The acceptance script is `assistant/site/tests/browser-acceptance.mjs`. It checks:

1. The app boots, validates and loads the corpus, and exposes all 37 provision units.
2. The desktop landing and provision-reader states have no axe-detected WCAG 2.1 A/AA violations.
3. An exact section-reference search finds section 2A and opens the canonical provision record with its text and source records.
4. An unmatchable query produces an intelligible empty state rather than a broken or stale result panel.
5. A historical date filters a provision whose known commencement is later, while retaining the historical-scope warning.
6. The 390px mobile layout has no horizontal overflow and the contents navigation works with keyboard activation.
7. The deterministic search and provision-reading path makes no third-party network requests.
8. The browser emits no console errors or uncaught exceptions.

It records startup and search timings, accessibility findings, screenshots and a JSON report. The Pages workflow uploads these as the `legal-assistant-ui-acceptance` Actions artifact, including on test failure. The artifact is retained for 14 days.

## Performance budgets

The initial acceptance run records actual timings before hard budgets are fixed. The first baseline should be gathered on GitHub's hosted Chromium runner and on a representative mid-range desktop/mobile device. Do not turn one hosted-runner measurement into a universal user-facing speed claim.

Proposed gates after the baseline is observed:

- Ready state after same-origin static assets load: p95 under 3 seconds on the reference device.
- Deterministic exact-reference search: p95 under 250 ms on the reference device.
- No blocking model download during initial page load or ordinary search.
- Search and provision reading must remain usable when the optional SLM is unavailable.
- No third-party request from the deterministic search/navigation path.

The SLM has a separate first-run cost: the browser downloads its runtime and model weights, then performs inference locally. Measure first download, cached startup, WebGPU inference and WASM fallback independently. Do not bundle those costs into deterministic-search performance.


## First automated acceptance result

The first complete Chromium acceptance run passed on 22 December 2026:

- [Pages workflow run 51157498389](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51157498389) completed successfully, including deployment.
- Eight end-to-end checks passed: boot/corpus integrity; desktop accessibility; exact section search and provision reader; offline deterministic search; graceful SLM runtime failure; no-results recovery; historical filtering; and mobile responsive/keyboard navigation.
- axe-core reported zero WCAG 2.1 A/AA violations in all three scanned states: desktop landing, desktop provision detail/search results, and mobile provision detail.
- No uncaught browser exceptions or unexpected console errors were recorded. The deterministic path made no third-party requests.
- Hosted Chromium baseline: 636 ms to ready after navigation and 63 ms for the exact section search. These are one-run CI observations, not universal device guarantees.
- The downloadable screenshots and JSON report are attached to the workflow as artifact `legal-assistant-ui-acceptance`, retained for 14 days: [download acceptance evidence](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51157498389/artifacts/17589083863).

The workflow pins its browser job to Ubuntu 24.04. GitHub's `ubuntu-latest` had moved to Ubuntu 26.04, which the pinned Playwright release did not support. The runner pin avoids a moving platform dependency.

The first two browser runs were useful failures, not product regressions: one exposed the collapsed date disclosure in the test itself; the next exposed an over-strong assertion that historical filtering must return no results at all. The corrected test verifies the actual invariant: the section 2A version with known 2023 commencement is excluded from a 2020 search, while related provisions with uncertain temporal boundaries may remain only with warnings.

## Manual product walkthrough

Run the published research edition at:

https://zharia.github.io/legal-za-domestic-violence-act/

Use the following sequence on desktop and mobile:

1. **Orientation:** Is the experimental-corpus warning immediately visible and understandable? Is the purpose of the tool clear without reading the documentation?
2. **Find:** Search for `section 2A`, then use the Protection order example. Are results intelligible and is the distinction between retrieval score and legal relevance clear?
3. **Navigate:** Open a result and then select another provision from the contents. Can the user tell which provision is active?
4. **Verify:** Inspect exact text, source instruments, source links, recorded legal events and limitations. Is it obvious what is and is not evidenced?
5. **Historical scope:** Search section 2A as at 2020-01-01. Verify that section 2A itself is excluded because its known commencement is later. Related provisions with uncertain effective dates may remain as candidates, but must carry uncertainty warnings. Confirm that the historical-scope notice makes clear this is not a legal opinion.
6. **No match:** Search for an invented term. Is recovery obvious?
7. **Keyboard:** Complete the search and open a provision without a mouse. Check visible focus and logical tab order.
8. **Mobile:** Repeat the find/open/close flow at a narrow viewport. Check whether the contents panel and result actions remain comfortable to use.
9. **Optional SLM:** Only if desired, invoke local refinement. Record first-load time, model download experience, device used, answer usefulness, citation navigation and behaviour when model loading fails. Verify that the UI continues to offer deterministic search if the SLM is unavailable.

For the deterministic search flow, the browser network panel should show same-origin application assets only. Invoking the optional SLM is different: it downloads the Transformers.js runtime and model weights from their configured hosts; inference then runs in the browser. The question and provision passages are not submitted to a remote inference endpoint by this implementation.

## Defect classification

Record each finding with: device/browser, viewport, steps to reproduce, expected result, actual result, severity, screenshot/console evidence and whether it blocks use.

- **P0:** application unavailable, wrong provision text displayed, cross-origin query submission, or a failure that could materially mislead a user about the research-only status.
- **P1:** core search/navigation unusable, source provenance inaccessible, serious accessibility barrier, or responsive layout blocks the task.
- **P2:** confusing status/warning, weak result comprehension, avoidable latency, or a non-blocking accessibility issue.
- **P3:** cosmetic inconsistency or minor refinement.

A successful automated run establishes only that the tested UI paths and technical controls work against the current experimental corpus. It does not establish legal correctness or user satisfaction. Human usability feedback remains a separate acceptance input.


## Search-result granularity correction — 22 December 2026

The first human product walkthrough identified a core UX defect: a query such as `Harassment` was presented as a ranked list of whole provisions, with no visible term highlighting. That is insufficient for legal research because the user must locate the relevant definition or nested paragraph manually.

The search-result renderer has now been changed to surface pinpoint statutory passages before offering the complete provision:

- Quoted statutory definitions whose defined term matches the query are extracted through the next defined-term boundary, preserving their internal paragraph and subparagraph text.
- Numbered clauses containing the query are extracted with their nested text, using the next same-level or higher-level marker as the boundary.
- Query terms are highlighted in the extracted passage using DOM text nodes and `<mark>`, not interpolated HTML.
- The full canonical provision remains available through a separate “Open full provision” action.
- For a harassment query, the result set separately surfaces provisions that refer to “domestic violence”, because section 1 includes harassment within that defined category. These are explicitly labelled as general framework provisions and are not represented as express harassment clauses. The UI explains that applicability depends on wording, facts and legal interpretation.

The new browser regression checks that the exact harassment definition is displayed, including representative internal limbs, that the term is highlighted, that section 1 clauses (f) and 1(2)(a) are surfaced, and that broader domestic-violence provisions are clearly distinguished from express harassment references.

**Important limitation:** this is a first structural extraction pass over the repository's current provision text. The source corpus stores sections as whole provision units rather than a separately adjudicated hierarchy of subsections and paragraphs. Clause boundaries are therefore inferred from the transcribed numbering. The extraction must be tested against irregular numbering, amendment notes, tables and other statutory layouts before being treated as a general-purpose clause parser. The framework expansion is retrieval assistance, not a legal relevance determination.

**Verification status:** implementation and browser regression are committed; the exact-head Pages workflow result is pending. Do not treat the new behaviour as deployed until the workflow passes and Pages deployment completes.


**First CI correction:** the first Pages run of the new UI failed at application startup because the static-site builder copied the entry-point module but omitted the newly imported `legal-extracts.mjs`. The browser evidence showed a same-origin 404 and the readiness timeout. The builder now copies the helper into the published artifact, and the workflow explicitly checks that the file exists. Definition-bearing results are also prioritised ahead of incidental textual matches, so the definition is the first result when present. The corrected exact-head run is pending.


## Pinpoint legal-search acceptance — 22 December 2026

The corrected search UI passed the exact-head Chromium suite in Pages workflow [51160633256](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51160633256):

- Nine end-to-end checks passed, including the dedicated “Harassment” concept-search regression.
- The regression verifies that the first direct result surfaces the statutory definition, that the extract includes representative definition limbs, that matching text is highlighted, that section 1 clause (f) and section 1(2)(a) are surfaced, and that broader domestic-violence framework provisions are separately labelled.
- All three axe-core WCAG 2.1 A/AA scans passed with zero violations.
- Desktop ready: 698 ms; exact-section search: 87 ms on this hosted runner.
- The browser evidence artefact is [available here](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51160633256/artifacts/17590319337).

The build, browser-acceptance job and Pages deployment all completed successfully. GitHub Pages reported deployment success for commit `d8fa875b3f77f0eeb7716af978fc6759667f7007`; the published URL is https://zharia.github.io/legal-za-domestic-violence-act/.

Manual walkthrough now includes the harassment concept-search case. Search for Harassment and check that the exact definition is the first direct result, its internal limbs remain intact, and broader framework material is visibly distinguished from express harassment clauses.


### Visual-review refinement after first deployment

A visual inspection of the full-page harassment screenshot identified an extraction-boundary defect: a match inside the quoted “communication” definition could inherit an unrelated preceding clause marker. The extraction now recognises all quoted defined-term spans, surfaces definitions that refer to the query as related definitions, and prevents matches inside those spans from being attached to unrelated numbered clauses. The exact term definition is ordered first. The wider framework is collapsed by default to avoid overwhelming the primary search result.

The expanded regression now checks the parent “domestic violence” definition, the “communication” cross-definition, the absence of the false clause association, and the collapsed framework disclosure. This refinement follows the first successful deployment and requires its own passing Pages run before it is considered live.


## Final visual-review and concept-search deployment — 22 December 2026

The post-deployment refinements passed and were deployed in [Pages workflow 51162299693](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51162299693), commit `cfe643e38098feddd0229eb8b41dac9c2eac6ec2`.

- Nine Chromium end-to-end checks passed, including exact harassment definition extraction, related defined terms, clause (f), section 1(2)(a), no false association to an unrelated preceding clause, collapsed framework results, and keyboard operation of the disclosure.
- All three axe-core WCAG 2.1 A/AA scans passed with zero violations.
- Desktop ready: 650 ms; exact-section search: 72 ms on the hosted runner.
- The final screenshots and JSON report are in [acceptance artefact 17590682313](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51162299693/artifacts/17590682313).
- GitHub Pages deployment reported success for the tested commit. Live URL: https://zharia.github.io/legal-za-domestic-violence-act/

The search result now puts the exact harassment definition first, then related definitions that mention it (including the domestic-violence and communication definitions), then the separately numbered limbs and cross-references. Broader domestic-violence framework provisions are grouped in a collapsed disclosure to preserve focus on the direct statutory treatment. The full provision remains available as a separate action.


## Natural-language legal-route synthesis — 22 December 2026

The user review identified that pinpoint search, even with better highlighting, still behaved like a keyword concordance. The interface therefore now distinguishes a natural-language help question from a keyword-only statutory search.

Implemented a first curated question route for questions such as **“What do I do if someone is harassing me?”**:

- Added `assistant/site/legal-guidance.mjs`, a deterministic question-intent and evidence-assembly layer. It resolves provisions by stable logical ID from the loaded corpus; it does not fabricate provision identifiers or statutory text.
- The harassment route assembles sections 1, 2, 4, 5, 6, 7 and 8 into four explanatory stages: identify the applicable route, consider a protection-order application, understand interim/final order stages, and prepare an evidentiary record.
- The answer distinguishes the DVA domestic-relationship route from the third-party Protection from Harassment Act route preserved by DVA s 1(2)(a)–(b). Practical record-keeping suggestions are explicitly labelled as suggestions rather than statutory filing requirements.
- Each stage links to its supporting provision. Exact provision text and source records remain available through the existing reader. The full evidence list is collapsed by default.
- The response carries explicit limits: the corpus is experimental, independent legal review is outstanding, currentness is uncertified, and the interface does not determine whether the facts satisfy a statutory test.
- Natural-language synthesis is now the primary result for the recognised question form. A keyword-only search for “Harassment” remains the existing statutory search, preserving the concept-search workflow.
- The static-site builder copies and verifies the new module. Browser acceptance covers the full question, the four-stage synthesis, all seven expected statutory citations, practical next steps, the qualification, evidence disclosure, provision navigation and accessibility. A dedicated Node test checks route assembly and missing-evidence handling.

**Architectural boundary:** this is a curated first route, not a general-purpose legal chatbot and not an LLM-generated answer. Unsupported question types continue to use deterministic statutory search. Further routes should be added only with explicit provision maps, source-backed wording, negative cases and tests; a language model must not be allowed to invent legal relationships.

**Verification:** code and documentation are committed to `main`. Exact-head CI and Pages deployment are required before calling this increment live; no passing result is claimed in this entry.


### Exact-head verification and deployment — 22 December 2026

The first browser run exposed a stale accessibility-label selector after the search field was renamed. The implementation itself passed the unit and static build checks; the browser test was corrected to use the new user-facing label and the exact-head workflow was rerun.

Pages workflow [51169102062](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169102062) passed on commit `1f974371c2d0bee71cebd9acec2e6c51cb836b60` and deployment completed successfully.

- Ten Chromium end-to-end checks passed, including the new ordinary-language harassment question and the existing concept-search, exact-section, offline, failure-recovery and mobile cases.
- Four axe-core WCAG 2.1 A/AA scans passed with zero violations.
- The new question-answer acceptance verifies four explanatory stages, citations to DVA ss 1, 2, 4, 5, 6, 7 and 8, practical next steps, the reliability qualification, collapsed evidence disclosure and navigation to exact section 4.
- Corpus, search, resolver, browser parity and benchmark checks passed; static build and asset checks include `legal-guidance.mjs`.
- Desktop ready: 708.51 ms; exact-section search: 84.54 ms.
- Screenshots and JSON report: [acceptance artefact 17594158158](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169102062/artifacts/17594158158).
- Published application: https://zharia.github.io/legal-za-domestic-violence-act/

This verifies the bounded harassment question route only. It does not establish that arbitrary natural-language legal questions are answered, nor does it close source collation, currentness or independent legal review.


### Post-deployment visual review — citation and provision-title cleanup

A review of the actual Chromium screenshot confirmed the answer reads as an explanation rather than a list of lexical hits. It also exposed repeated provision labels where the corpus path and heading are identical. The synthesis citations and full-provision reader now use one canonical title when those fields match.

This runtime refinement was built, exercised in Chromium and deployed successfully in [Pages workflow 51169623982](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169623982), commit `80603061cbb01f65d5a59ca727b5922c47946a70`. The screenshot artifact is [17592544306](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169623982/artifacts/17592544306). The later acceptance increment adds explicit assertions against duplicated citation and detail headings; its exact-head run is separate from this deployment.


## Search-and-answer product priority — 23 December 2026

The governing product objective is a polished public search-and-answer interface. Reviewer-management infrastructure is not on the critical path and must not displace this work.

### Primary user journey

1. A visitor immediately understands that this is a way to search and understand the South African Domestic Violence Act.
2. The visitor can type an ordinary-language question or a statutory section, topic or phrase without learning a query syntax.
3. The application presents a direct, readable answer where a grounded answer route exists; otherwise it presents useful ranked provisions with pinpoint extracts and highlighted matches.
4. Each answer or result makes its supporting statutory provisions obvious and opens the exact full provision and available source records.
5. The visitor can refine the query, recover from no results and use the experience comfortably on mobile and with a keyboard.

### Product constraints

- Search and answer content must dominate the landing page. The reviewer workbench must not appear in the main navigation.
- The optional experimental SLM is secondary and collapsed by default; ordinary search and curated grounded answers must work without it.
- Keep legal-source maturity and urgent-safety limitations accurate but concise and visually subordinate to the task.
- Do not add reviewer accounts, assignments, scoring, collaboration or sign-off infrastructure as part of this milestone.

### Acceptance

A milestone is not complete merely because the page builds. The Chromium walkthrough must demonstrate a natural-language question, exact-section search, concept search with pinpoint extracts, full-provision/source navigation, no-result recovery, keyboard use and mobile layout. Verify accessibility and absence of third-party requests on the deterministic path.


### Additional grounded answer route — protection-order application

Added a second deterministic natural-language answer route for questions such as **“How do I apply for a protection order?”**. The answer is organised around relationship eligibility, making the application, the interim-order stage and the final-order stage. Each step links to the relevant DVA provisions (ss 1, 2, 4, 5, 6 and 7), and practical next steps point the visitor towards the clerk of a court with jurisdiction.

The route is intentionally narrow and evidence-bounded. It does not decide whether a particular relationship qualifies, predict the court's decision or imply that every applicant will receive an interim order. A unit test verifies route selection, evidence mapping and key process statements; the Chromium acceptance suite now exercises the visible answer and citation-to-provision navigation. This is an engineering route specification, not independent legal approval.


## Query-centred fallback and plain-language result explanation — 23 December 2026

Search-result cards no longer expose the raw BM25 retrieval score. They explain, in ordinary language, whether the match was found in the provision heading, section path or provision text, and make clear that ranking is based on text similarity rather than legal relevance.

When the structural extractor cannot isolate a statutory definition or numbered clause, the fallback excerpt now centres on the first matching query term in the provision body instead of always showing the opening 420 characters. The excerpt is cut at word boundaries and uses omission markers. If the hit exists only in the heading/path and not in the body, the card labels the displayed text as the “Provision opening” rather than claiming it is a relevant text match.

Regression coverage:
- three Node tests cover a late body match, heading-only/no-body match and invalid excerpt-window configuration;
- Chromium acceptance asserts plain-language match-location metadata and rejects any reappearance of the raw “Retrieval score” label;
- existing concept-search, exact-section, answer-route, mobile, keyboard and accessibility scenarios remain in the same browser gate.

The source-tree test adapter at `assistant/site/search-terms.mjs` re-exports the canonical browser tokeniser for Node tests. The Pages builder continues to copy the canonical browser implementation into the published site root, so the development adapter is not shipped as a runtime dependency.

Exact-head Pages workflow [51270358148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51270358148) passed and deployed commit `3cab6448e5321dfdcfd24fda64db12761f448609`. The run reported 19 Chromium acceptance checks, 12 accessibility states, desktop-ready time 703.49 ms and exact-search time 99.41 ms. Cross-runtime parity passed all 14 shared requests. The 10-case retrieval benchmark reported recall@1 1.0, MRR 1.0 and zero false positives. The deterministic public search path remains local and does not expose the raw ranking score.

These are engineering and usability controls over the experimental corpus; they do not establish legal correctness, source currentness or legal relevance.


## Ordinary-language application-query aliases — 23 December 2026

The existing protection-order application route now recognises common formulations including “I need a protection order”, “Can I get a protection order?” and “How do I get a restraining order?”. The answer keeps the South African statutory term explicit: the DVA route is a protection order; “restraining order” is treated only as a colloquial search phrase, not as a separate remedy or a finding that the DVA applies.

This is an intent-matching improvement to an existing route, not an additional FAQ or answer route. Unit tests cover the four application phrasings; Chromium repeats the restraining-order query and checks that it produces the existing DVA application answer with the terminology clarification. Unsupported queries still fall back to deterministic statutory search.

Exact-head Pages workflow [51270984375](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51270984375) passed and deployed commit `1ddc4dca95eeb725a4025f30ed7d23c6d9e8f29f`. The run passed 19 Chromium checks and 12 accessibility states; desktop-ready time was 650.11 ms and exact search 78.08 ms. Fourteen cross-runtime parity requests passed; the 10-case benchmark reported recall@1 1.0, MRR 1.0 and zero false positives.


## Child-beneficiary query intent and false-positive boundaries — 23 December 2026

The existing section 4 third-party/child answer route now recognises direct applicant wording such as “Can I apply for a protection order for my child?” and “Can I get a protection order for the child?”. The route order ensures these questions select the specific section 4(3)–(4) answer rather than the generic protection-order application route.

Acceptance requirements added:
- both child-beneficiary phrasings resolve to the existing third-party/child route;
- the answer exposes the independent child application route and its parental-consent rule;
- vague or unrelated queries do not receive a falsely specific answer (including keyword-only “Protection order”, “Can I get an order?”, and unrelated breach/date/police questions);
- Chromium checks the visible answer title and its child-route explanation.

The matcher and tests are committed on `main`. Exact-head workflow [51272849051](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51272849051) passed unit and static validation, all 19 Chromium acceptance checks, 12 accessibility states, reviewer-workbench browser acceptance, production asset provenance and deployment. Desktop readiness was 648.36 ms; exact search was 72.79 ms. The 10-case benchmark reported recall@1 1.0, MRR 1.0 and zero false positives.


## Respondent notice and variation intent boundary — 23 December 2026

The existing respondent-notice route now accepts direct formulations such as “I have received an interim protection order”, “I was served with an interim protection order”, and “I am the respondent in the protection order application”. The existing section 10 variation route now recognises “remove/removed” formulations, including “How do I get a protection order removed?”.

A route-precedence regression was found and corrected: generic application wording (“get a protection order”) must not swallow a query whose operative intent is to remove or vary an existing order. Conversely, the guard must not suppress ordinary prefixed application wording such as “I need a protection order”. Both sides are covered by unit regressions.

Exact-head Pages workflow [51277329365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51277329365) passed legal-guidance route tests, corpus/resolver/benchmark checks, static artifact tests, Chromium acceptance, reviewer-workbench browser acceptance, and deployment. No new route, FAQ corpus, or legal interpretation was added.


## Jurisdiction, order-terms and breach query coverage — 23 December 2026

Added real-world question variants to the existing section 12 territorial-jurisdiction route, section 7/9 order-terms route, and section 8/17 breach/police-response route. The tests verify that questions about where the complainant works or where the incident occurred do not fall through to the generic application route; that conditions and contact restrictions resolve to the order-terms answer; and that an ex-partner ignoring an order resolves to the statutory breach/police explanation.

The first CI runs caught two genuine matcher gaps, which were corrected before the successful exact-head run. Workflow [51279735593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51279735593) passed all route tests and Chromium acceptance (20 checks, 12 accessibility states), parity (14 shared requests), retrieval benchmark (recall@1 1.0), reviewer-workbench acceptance and Pages deployment. No new answer route or FAQ was created.
