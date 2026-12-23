# GitHub Pages legal-agent site progress — 23 December 2026

## Scope

This workstream covers only the public-facing GitHub Pages legal-agent site: its browser interface, deterministic legal-guidance routes, search experience, browser acceptance, deployment and site documentation.

The Lean formalisation workstream is explicitly out of scope. No Lean source, formalisation model, source-ledger or formalisation milestone was changed as part of this site increment.

## CI review

The latest fully completed Pages deployment before this increment was workflow [51277743288](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51277743288), which passed both `validate-and-build` and `deploy`. Its acceptance log recorded:

- all 19 Chromium UI checks passing;
- 12 accessibility states exercised;
- deterministic offline search, stop-word filtering/highlighting, no-result recovery and optional-SLM failure fallback passing;
- the respondent-notice route, protection-order application route, variation route, breach route and child/third-party route passing;
- reviewer workbench browser acceptance passing for 400 cases, the case contract, seven scoring dimensions, weighted score and JSON export;
- production artifact provenance and deployment passing.

The immediately preceding Pages failures were traced to the legal-guidance route test, not the build, corpus, resolver or static artifact tests. In particular, the route-precedence change exposed a fixture/intent boundary: generic application wording must remain an application, while explicit change/cancellation/removal wording must resolve to the variation route. The failing assertion was retained as a regression signal and the matcher and fixtures were then corrected. Earlier failed runs were not represented as green.

## Site changes

### Ordinary-language variation intent

The existing section 10 variation answer route now recognises direct first-person formulations:

- “I want to cancel a protection order.”
- “I need to remove the protection order.”
- “How do I have a protection order set aside?”

The existing removal/cancellation and “can a protection order be removed?” forms remain supported. These phrases resolve to the existing variation answer; no new route or legal interpretation was introduced.

### Application-versus-variation boundary

The application fixtures continue to cover ordinary application requests, including “I need a protection order”, “I want a protection order”, “Can I get a protection order?” and the colloquial “restraining order” formulation.

The route guard continues to prevent variation intent from being captured by the generic application matcher. This is important because the same noun phrase (“protection order”) appears in both intents, but the user is asking about two materially different procedural tasks.

### Regression coverage

The site route test suite was expanded to exercise the additional variation and application phrasings. A first test-only run correctly failed on a newly introduced variation phrase before the matcher update was present on that commit. The matcher was then extended; the follow-up test run on the current head passed the complete legal-guidance route test step.

## Commits

- `bb87fdf032b80e0b021052aba930e273adf89399` — expanded ordinary-language order-intent regression fixtures.
- `6a1e790ecfc7bf79329f53a2c8bee0d5c0ee5b14` — recognised direct requests to cancel or set aside an order.
- `ee571b84b0f8a8f6db3b3235c6938623b677ce56` — kept application-intent fixtures within the supported application phrasing set.

All changes were committed directly to `main`; no branch or pull request was created.

## Current verification

The exact-head Pages workflow for `ee571b84b0f8a8f6db3b3235c6938623b677ce56` is [51278730540](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51278730540).

The exact-head validation/build job completed successfully. All steps passed, including:

- legal-guidance route tests and static Pages artifact tests;
- corpus integrity, search/resolver and browser-native tests;
- browser-local SLM contract tests;
- deterministic MiniSearch asset generation and byte-for-byte repeat comparison;
- all 14 cross-runtime parity requests;
- the 10-case retrieval benchmark: recall@1 1.0, MRR 1.0 and zero false positives;
- production artifact asset/provenance checks;
- Chromium site acceptance: 19 checks passed, 12 accessibility states exercised, desktop-ready 722.97 ms and exact-search 103.05 ms;
- reviewer workbench browser acceptance: 400 cases, case contract, seven dimensions, weighted score and JSON export.

Both exact-head jobs are now green: validation/build and Pages deployment. Workflow [51278730540](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51278730540) completed successfully and deployed the updated site.

## Remaining site work

1. Confirm exact-head Chromium acceptance and Pages deployment for workflow 51278730540.
2. Add the next intent-coverage increment only where real user phrasing or observed search behaviour demonstrates a gap; preserve negative tests against false-specific routing.
3. Continue improving the primary visitor journey: ordinary-language question → direct grounded answer where available → visible supporting provisions → exact provision/source navigation.
4. Keep deterministic search fully usable offline and when the optional SLM is unavailable.
5. Keep the public-site limitations concise and accurate: the corpus remains experimental, unreviewed and not certified as current.

The reviewer workbench remains secondary to the public search-and-answer experience. No formalisation task is included in this remaining-work list.

## Jurisdiction, order-terms and breach intent coverage — 23 December 2026

The next intent-coverage increment extended the existing deterministic routes without adding answer templates or expanding the FAQ corpus:

- **Territorial jurisdiction (section 12):** recognises applications where the complainant works or lives, where the incident occurred, and in another town/area/province; also recognises questions about whether the respondent's area is compulsory.
- **Order terms (sections 7 and 9):** recognises practical questions about available conditions, contact restrictions and court-imposed prohibitions. The answer continues to distinguish discretionary statutory powers from automatic terms and exposes the section 9 evidence when available.
- **Breach and police response (sections 8 and 17):** recognises an ex-partner ignoring an order, an order not being obeyed, and direct questions about the police response. The answer retains the statutory distinction between the arrest test and a notice to appear.

A route-precedence collision was identified: “Can I apply for a protection order where I work?” initially matched the generic application route before jurisdiction could be selected. The generic application matcher now yields to the explicit jurisdiction phrases. A court-prohibition formulation was also added after the first unit run showed it was not yet covered. Both defects were corrected before final verification.

**Regression record:** workflow [51279616383](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51279616383) exposed the missing court-prohibition wording and jurisdiction precedence issue. Workflow [51279666226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51279666226) confirmed the remaining precedence failure. The final exact-head workflow [51279735593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51279735593), on code commit 1a7af9c16ee307ccc39f485ed39da07a5eacbcb3, passed all validation/build and deployment jobs. It passed the legal-guidance route tests, static artifact checks, deterministic corpus/search/resolver tests, browser-native and SLM contract tests, all 14 cross-runtime parity requests, the labelled retrieval benchmark (recall@1 1.0), 20 Chromium checks, 12 accessibility states, reviewer-workbench browser acceptance, production artifact provenance and Pages deployment. Chromium timings: desktop ready 675.61 ms; exact search 80.88 ms.

The site now has explicit end-to-end browser coverage for the three query classes, including visible answer selection and citations to sections 7, 9, 8 and 17. The public interface remains experimental: the corpus is unreviewed and not certified as current. Passing CI confirms engineering behaviour, not legal correctness or source currentness.

## Remaining site work

1. Continue only where observed user wording or search behaviour demonstrates an intent-coverage gap; retain negative tests against falsely specific answers.
2. Improve the primary visitor journey from natural-language question to grounded answer, visible supporting provisions and exact source navigation.
3. Keep deterministic search fully usable offline and when the optional SLM is unavailable.
4. Keep the limitations notice concise and accurate; do not imply independent legal review or certified currentness.
