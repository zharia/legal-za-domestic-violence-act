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

## Evidence-complete guidance and exact breach-query acceptance — 23 December 2026

### Defect identified

A curated route could previously be rendered even when one or more of its declared supporting provisions were absent from the loaded corpus. The builder recorded the missing IDs, but removed the unsupported answer sections and continued rendering the remainder. That made a partial route look like a complete structured answer. The protection-order terms route exposed this clearly: it cites sections 7 and 9, but an older test fixture contained section 7 only.

### Change made

buildLegalGuidance now fails closed: if any declared supporting provision is missing, it returns null. The existing UI then falls back to ordinary corpus search instead of presenting a partial curated answer. No unsupported section is silently omitted, and no substitute provision is invented.

Regression coverage now:
- supplies both sections 7 and 9 when testing the complete protection-order-terms route;
- expects the harassment route to fall back when its required section 5 record is absent;
- exercises the exact ordinary-language query “What happens when a respondent breaches a protection order?” in route tests and Chromium acceptance;
- retains checks for the breach route's sections 8 and 17 citations, police arrest/notice distinction and criminal penalties.

### CI regression and final verification

The first two Pages runs after the fail-closed change exposed stale test expectations that explicitly expected incomplete guidance to be returned:
- [51282041866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282041866) failed the route tests because the old terms fixture omitted section 9 and the old missing-provision test expected a partial answer.
- [51282056900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282056900) confirmed those same expectations remained in the test suite.

The fixtures and assertions were corrected rather than weakening the fail-closed behaviour. Exact-head workflow [51282158505](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282158505), on code/test commit 8be590e4b5f99b12827900b77ff0ed7dbd6657e3, passed validation and deployed successfully.

A further browser-acceptance increment replaced the prior breach paraphrase in the multi-intent Chromium journey with the exact query above. Exact-head workflow [51282354746](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282354746), on commit 57a61ef07b3932f56071182386c31acca280265f, passed both validation/build and Pages deployment. The final CI log confirms:

- all 20 Chromium acceptance checks passed, with 12 accessibility states exercised;
- the exact respondent-breach query selected the intended structured answer and its supporting provisions;
- desktop-ready: 650.67 ms; exact search: 74.41 ms;
- all 14 Python/browser cross-runtime parity requests passed;
- the 10-case retrieval benchmark reported Recall@1 1.0, MRR 1.0 and zero false positives;
- corpus integrity, route tests, search/resolver tests, browser-native tests, optional-SLM contract tests, production artifact/provenance checks and reviewer-workbench acceptance all passed;
- the Pages deployment job completed successfully.

### Non-blocking CI maintenance warnings

The successful workflow still emits dependency/runtime warnings: the Actions runner warns that several pinned actions target deprecated Node.js 20, and Node emits url.parse() and punycode deprecation notices. These did not fail validation or deployment. They remain CI maintenance items; no action-version upgrade was attempted without first checking compatibility.

### Remaining public-site work

1. Continue improving the visitor journey from ordinary-language questions to complete, evidence-backed answers and exact provision/source navigation.
2. Add intent coverage only where real queries or observed retrieval behaviour demonstrate a gap; preserve negative tests against false-specific routing.
3. Keep curated guidance fail-closed and deterministic search available as the fallback.
4. Keep the optional browser-local SLM experimental and non-essential to the deterministic search path.
5. Keep the corpus limitations visible: experimental, not independently legally reviewed and not certified as current.

This increment changes only the public GitHub Pages site, its browser acceptance tests and site-progress documentation.


## First-person no-contact breach phrasing — 23 December 2026

### Finding
The existing section 8/17 breach route covered explicit formulations such as “the respondent breaches the order” and “my ex ignores the protection order”, but did not recognise a first-person description of repeated prohibited contact: “My ex keeps contacting me even though the order says no contact.” This is a meaningful query-intent gap because visitors commonly describe the conduct and the condition rather than use the legal term “breach”.

### Change
Extended the existing breach matcher to recognise first-person contact, messaging, calling or approaching by a partner/ex where the query also expressly identifies a no-contact condition or contact ban. The existing sections 8/17 answer is reused; no new answer route or statutory interpretation was added.

The boundary is deliberate: “My ex keeps contacting me.” alone does not trigger the breach answer. The query must identify the order's no-contact restriction, avoiding an inference that unwanted contact necessarily contravenes an order whose terms are unknown.

### Regression coverage and verification
- Unit positive case: “My ex keeps contacting me even though the order says no contact.”
- Unit negative case: “My ex keeps contacting me.” remains ordinary search.
- Chromium acceptance exercises the positive first-person query and checks that the existing breach answer, arrest explanation and statutory route render.
- Code commits: `5a8f612936f206627983ecb99199bb6e52023a2a` (matcher), `422dff3a2594ce9397a04ecb5219fb34d7c9b02d` (unit coverage), `04e29b0185d9d44ffcbbfba14bdd0cd50492cef4` (browser acceptance), `3ee8868bcf808e9f841caaecb0aa5456b3ccf6b0` (matcher escaping correction).
- Exact-head Pages workflow: [51283684496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51283684496), head `3ee8868bcf808e9f841caaecb0aa5456b3ccf6b0`. Status at documentation time: queued; final outcome must be checked before calling this increment verified or deployed.

This remains a query-recognition change, not a determination that a particular act breached an actual order. The visitor journey remains deterministic and evidence-bounded; the experimental corpus is not independently legally reviewed or certified as current.

## Negative boundary for first-person breach intent — 23 December 2026

### CI review

The first Pages workflow for the no-contact matcher, [51283684496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51283684496), was cancelled. The subsequent exact-head workflow, [51283909927](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51283909927), completed successfully: both validate-and-build and deploy passed. Its logs confirmed 20 Chromium checks, 12 accessibility states, 14 cross-runtime parity requests, Recall@1 1.0, MRR 1.0 and zero false positives. The no-contact first-person query selected the existing breach answer and exposed both section 8 and section 17 citations.

### Additional regression safeguard

Reviewing the test source against the progress note revealed that the stated negative boundary had not yet been encoded as a unit assertion. Added an explicit negative case: “My ex keeps contacting me.” must not trigger the curated breach route when the question does not state that the protection order prohibits contact. The positive no-contact query remains covered, and the existing answer still requires complete section 8/17 evidence.

The test block was also re-indented so each assertion is visibly inside its positive-case loop. No matcher or legal-answer content was changed in this increment.

### Exact-head verification status

The negative-boundary test is committed as `4104d84ed064b2b3a9e152e800c1737da0504ff9`. Exact-head Pages workflow [51284561981](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51284561981) completed successfully: both validation/build and deployment passed. All 20 Chromium acceptance checks passed, with 12 accessibility states exercised; desktop-ready was 696.85 ms and exact search 102.57 ms. All 14 cross-runtime parity requests passed; the 10-case retrieval benchmark reported Recall@1 1.0, MRR 1.0 and zero false positives. Reviewer-workbench acceptance passed across 400 cases, including its case contract, seven dimensions, weighted score and JSON export. The Pages deployment step completed successfully.

### Remaining work

1. Confirm the exact-head workflow completes, including Chromium acceptance and Pages deployment.
2. Continue adding negative query-boundary tests alongside every material expansion of curated intent matching.
3. Continue improving exact provision navigation and ordinary-language answer clarity only where observed queries expose a concrete defect.
4. Keep deterministic search as the fallback whenever a curated route is ambiguous or lacks any declared evidence.

This is public-site code/test work only; no legal formalisation artefacts were changed.

## Keyboard-accessible exact-provision navigation — 23 December 2026

### Defect identified
The public site already exposed exact statutory provisions through result and answer citations, but opening a provision did not move keyboard focus into the reader. Closing the reader also left focus on a control in the now-hidden reader, making keyboard navigation awkward and potentially disorienting. The reader had no Escape-key close path.

### Change
- Opening a provision now moves focus to its heading, which is programmatically focusable.
- Pressing Escape closes the provision reader.
- The existing Close control uses the same close routine.
- Both close paths restore focus to the control that opened the provision, provided that control remains available.
- The change applies to provision links from search results, the Act contents, structured-answer citations and the optional SLM evidence list; it does not alter legal content or retrieval behaviour.

### Regression coverage
Chromium acceptance now verifies that focus enters the provision heading, Escape hides the reader and returns focus to the invoking result, and the explicit Close control does the same. Existing provision text, source-link and accessibility checks remain in place.

**Commits:** app `7494bbaa2e962ed06a4786fa870d4c8f7bf02076`; browser acceptance `6cd33f011728bd944bd1fb97d33d9b0f2554dbf5`.

### Verification status
Workflow [51313082310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51313082310), for browser-test commit `6cd33f011728bd944bd1fb97d33d9b0f2554dbf5`, was cancelled before any job started. The follow-up exact-head Pages workflow [51313159198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51313159198), on documentation head `94320cb5c5b56d44c713c09d56d3e86256fceb3e`, subsequently completed successfully: validation/build and deployment both passed.

The change is confined to the public site and its browser acceptance. No Lean source, formalisation model, legal-source ledger or formalisation milestone was modified.
### Exact-head verification result — 23 December 2026

Pages workflow [51313159198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51313159198) completed successfully for head `94320cb5c5b56d44c713c09d56d3e86256fceb3e`. Both `validate-and-build` and `deploy` jobs passed. The browser acceptance run exercised the new provision-reader focus behaviour, Escape close and focus restoration, and the explicit Close path; the containing exact-section/provision-reader acceptance check passed.

Recorded results: 20 Chromium checks passed; 12 accessibility states exercised; desktop readiness 704.47 ms; exact section search 104.28 ms; all 14 cross-runtime parity requests passed; retrieval Recall@1 1.0 and MRR 1.0; reviewer-workbench acceptance passed across 400 cases. Browser-native, SLM-contract, production asset/provenance, artifact-upload and deployment steps all succeeded.

The keyboard-navigation increment is now verified and deployed. The browser test and app commits remain `6cd33f011728bd944bd1fb97d33d9b0f2554dbf5` and `7494bbaa2e962ed06a4786fa870d4c8f7bf02076`. No legal answer text, corpus data, retrieval ranking or Lean/formalisation artefacts were changed.
## Named statutory provision reader landmark — 23 December 2026

### Defect identified
The provision reader was a visually distinct section but did not expose an explicit accessible name. This made it less discoverable to users navigating by landmarks.

### Change
- The provision reader now exposes the `region` landmark role and references its dynamic heading through `aria-labelledby`.
- Each opened provision heading receives the stable `detail-heading` ID, so the landmark name follows the provision currently displayed.
- No modal semantics or focus trap were introduced: the reader remains an inline page section, not a modal dialog.
- Added Chromium acceptance asserting that the open provision reader is exposed as a region named by its current heading.

**Commits:** markup `c479d7ffb2c3342e7de764ec46c0c959a91ea441`; application `96ce366334fb30539825bebf16f991fd768840c9`; browser assertion `3a28386c7d1618740c1f6c44e6646067dd5041b7`.

### Verification status
The previous keyboard-navigation increment was verified and deployed by Pages workflow [51313159198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51313159198), which passed both jobs. The named-landmark increment was included in the later deployed source head `b792c51d2e42ffbac255b9d9028e7aabaec2f144`. Workflow [51318218878](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51318218878) passed the complete Chromium suite and Pages deployment, thereby verifying and publishing this landmark change as well.

This remains public-site accessibility work only. It changes neither statutory text, legal guidance, corpus content nor retrieval ranking, and does not touch formalisation artefacts.

## Missed court-date and return-date guidance — 23 December 2026

### User-reported defect
A direct test question — “I missed my court date to appear in court, what can I do?” — produced an unsatisfactory search result rather than useful immediate guidance. The existing site explained what a respondent should do before a protection-order return date, but it did not address absence after the date had already passed, did not distinguish the complainant/applicant from the respondent, and did not explain the amended section 6 outcomes when one or both parties fail to appear.

### Change
Added a dedicated deterministic route, missed-court-date, ahead of the more general routes. It recognises ordinary-language variants including missed/forgotten court dates, inability to attend, failure to appear and missed return dates.

The answer now:
- Leads with practical triage for any court matter: contact the court promptly using the case number; establish the recorded outcome, whether an order/warrant/judgment was made, and the next date; contact legal representation; preserve evidence explaining the absence.
- Flags criminal accused/bail/warrant situations as urgent without pretending that DVA rules govern criminal procedure.
- Clearly limits the statutory analysis to Domestic Violence Act protection-order proceedings.
- Distinguishes a complainant/applicant's absence from a respondent's absence, and explains the separate outcomes where an interim protection order existed or did not exist.
- Covers both parties' absence and the possible discharge of an interim order after a complainant misses the extended date.
- Links directly to sections 5 and 6 and retains the corpus's experimental/currentness qualification.

The role-specific outcomes follow the substituted section 6 in the Domestic Violence Amendment Act 14 of 2021, including subsections 6(1), 6(1A), 6(2A) and 6(2B). Official source: [Domestic Violence Amendment Act 14 of 2021, section 11 (substitution of section 6)](https://www.justice.gov.za/legislation/acts/2021-014.pdf); see also the Department of Justice [Domestic Violence FAQ, questions 27–28](https://justice.gov.za/vg/dv-faq.html).

### Regression coverage
- Unit tests cover the exact reported question and paraphrases for missed/forgotten dates, inability to attend, complainant absence, respondent absence and both parties' absence.
- The existing respondent-notice route remains distinct and is explicitly regression-tested.
- Chromium acceptance checks the exact reported question, immediate practical steps, the criminal-proceeding scope boundary, each relevant section 6 branch, statutory citations and provision-reader navigation.

### Commits
- Route: 4ed15194cbc3112a0096e1ef237b8b31423d6b12
- Unit tests: 7362600150b918a9cd32ed1372037825d9a6742c
- Browser acceptance: e0f18521c69143ec87c86820ac187ed02ada7cd6
- Matcher escaping correction: 651117a9b6baca52f9315bd1911f854061c1f01a

### Verification status
The route and regression tests are committed to main. Exact-head Pages CI, including unit tests, Chromium acceptance, production artifact checks and deployment, is pending. Do not describe the change as deployed until that workflow passes.

This is public GitHub Pages site work only. No Lean code, formalisation ledgers, source-reconciliation records or formalisation milestone artefacts were changed. The route is a triage and statutory-procedure explanation, not an individual legal assessment; the corpus remains experimental, independently unreviewed and not certified as current.


### Exact-head browser verification and correction — 23 December 2026

The first exact-head workflow for the missed-court-date increment, [51315582809](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51315582809), completed with a Chromium acceptance failure. All preceding validation, corpus, deterministic guidance, search/resolver, production build and asset/provenance checks passed. The missed-court-date unit tests also passed, as did the browser scenarios preceding the new route.

The failure was isolated to an over-specific test assertion: it expected exactly two citation buttons, although the rendered answer correctly presents section-level citations (six buttons across the answer) while including the required sections 5 and 6. The assertion now checks for at least the two required citation-bearing sections instead of constraining the number of repeated section-level citation controls. Correction commit: 50341ac19c49efe344fa57bfe48bfdde85478140.

The final two test-wording correction commits omitted from the earlier commit list were: unit assertion 873195fa2d152cb987a597b50093f761276b69e2; browser assertion f580242a43bcf7dc11c00e9f74188d424a204f56.

**Verification status at the time of this entry:** the correction was committed directly to main; the exact-head Pages workflow was still pending. Its eventual result is recorded in the subsequent verification entry below.

Scope remains limited to the public GitHub Pages legal-assistant site. No Lean code, formalisation ledgers, source-reconciliation records or formalisation milestone artefacts were changed.


### Repeated citation locator correction — 23 December 2026

The documentation-head Pages workflow [51316307982](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316307982) reached the corrected missed-date browser test and failed at the provision-reader click. Playwright reported a strict-mode violation because the section 6 citation occurs three times in the answer, and the test clicked a locator matching all three. This confirms the answer renders repeated section-level citations; the failure was the test's failure to select one instance. The browser test now clicks the first matching section 6 citation explicitly. Correction commit: b792c51d2e42ffbac255b9d9028e7aabaec2f144.

All unit, deterministic route, search/resolver, corpus, parity and static artifact tests in that run passed. Chromium reached the missed-date interaction and stopped at this locator; reviewer-workbench acceptance, artifact upload and deployment were consequently not reached. The latest correction requires a fresh exact-head Pages run. Deployment remains unverified.


### Exact-head acceptance and Pages deployment — 23 December 2026

The corrected source head `b792c51d2e42ffbac255b9d9028e7aabaec2f144` was built, browser-tested and deployed successfully by Pages workflow [51318218878](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51318218878).

Both workflow jobs passed:
- `validate-and-build`: success.
- `deploy`: success.

The job logs were inspected. Chromium acceptance explicitly reported:
- `PASS missed court-date question gives immediate triage and distinguishes both DVA parties`;
- `PASS exact section search and source-backed provision reader`;
- `PASS respondent notice question explains what to do before the return date`.

The complete site browser suite passed 21 checks, including the missed-date route, source-backed provision reader, mobile responsive layout, keyboard navigation, offline deterministic search and graceful optional-SLM failure. Reviewer-workbench browser acceptance passed all 400 cases, including the case contract, seven evaluation dimensions, weighted score and JSON export. The UI acceptance report and screenshots were uploaded as workflow artifacts.

The deployment log confirms Pages created and successfully published the artifact for commit `b792c51d2e42ffbac255b9d9028e7aabaec2f144`. Published site: https://zharia.github.io/legal-za-domestic-violence-act/.

The two prior browser failures were test-selector/assertion defects, not failures in the legal answer. The final exact-head run now verifies the corrected selectors against the built site in Chromium and confirms the provision reader interaction. This closes the missed-court-date increment's implementation, regression, browser-acceptance and deployment gates.

This verification establishes that the implemented behaviour passed the documented engineering tests; it does not certify the legal corpus as independently reviewed or current, nor substitute for case-specific legal advice. Work remained confined to the public GitHub Pages site. No Lean code, formalisation ledgers, source-reconciliation records or formalisation milestone artefacts were changed.


### Deployment log inspection and closure — 23 December 2026

A second inspection of the completed workflow logs confirmed the detailed browser and deployment outcomes:
- The missed-court-date Chromium scenario passed with immediate triage and both DVA party roles distinguished.
- The source-backed provision-reader scenario passed; the exact section 6 citation interaction is included in the missed-date browser scenario.
- The complete site browser suite passed, including mobile responsiveness, keyboard navigation, offline deterministic search and optional-SLM failure recovery.
- Reviewer workbench acceptance passed for all 400 cases, including case contract, seven scoring dimensions, weighted score and JSON export.
- The UI acceptance report/screenshots and the production Pages artifact were uploaded successfully.
- The deploy job reported Pages deployment success and resolved the environment URL to https://zharia.github.io/legal-za-domestic-violence-act/.

The Pages deployment payload identifies `b792c51d2e42ffbac255b9d9028e7aabaec2f144` as the deployed build version. This closes the previously pending deployment gate. The artifact's successful engineering checks do not elevate the corpus to independently reviewed or certified-current legal content. Public-site scope only; no formalisation artefacts were changed.

## Prospective and hypothetical court-attendance intent boundary — 23 December 2026

### Defect found during route audit

The missed-date matcher recognised past absence, but its broad miss vocabulary could also capture a prospective question such as “I don't want to miss my court date. What should I bring?” That would present post-absence triage to someone preparing for a future hearing. The same audit found that hypothetical phrasing such as “What happens if I did not attend court?” was not consistently recognised, and an anchoring change briefly broke role-prefixed wording such as “I am the respondent and missed the protection order hearing.”

### Change

- Added whole-query negative guards for prospective/preventive wording and explicit negation, so future attendance concerns fall back to ordinary deterministic search rather than receiving post-absence guidance.
- Preserved embedded phrase matching, including role-prefixed descriptions; the matcher does not require the missed-attendance phrase to begin the query.
- Added coverage for hypothetical non-attendance with “do not”, “don't”, “did not”, “didn't”, “couldn't” and inability-to-attend wording.
- Preserved uncertainty wording (“I don't know if I missed my court date”) as a post-absence query rather than incorrectly treating it as an explicit denial.
- Added both unit and Chromium regression coverage for the negative future-intent boundary and positive hypothetical phrasing.

### Verification and deployment

Exact-head Pages workflow [51322823024](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51322823024) passed both jobs and deployed successfully. Its deployed build version is 1d13101a9a387f557d6508573da167f555de16e6.

- Legal-guidance route suite: 23 passed, 0 failed.
- Chromium site acceptance: 21 checks passed; 13 accessibility states exercised.
- The missed-court-date Chromium scenario passed, including the prospective-query fallback and hypothetical non-attendance phrasing.
- Reviewer workbench browser acceptance passed all 400 cases, including the case contract, seven dimensions, weighted score and JSON export.
- All 14 cross-runtime parity requests passed.
- Retrieval benchmark: Recall@1 1.0, MRR 1.0.
- Production artifact/provenance checks, artifact upload and Pages deployment passed.
- Browser timing: desktop ready 664.79 ms; exact search 91.19 ms.

The deployed site remains https://zharia.github.io/legal-za-domestic-violence-act/. This is an intent-matching refinement, not a change to statutory interpretation or the underlying missed-date answer. It does not certify the corpus as independently reviewed or current. Work remained confined to the public site; no Lean/formalisation artefacts were modified.

## Final-order variation versus pending applications and hearing changes — 23 December 2026

### Defect and boundary

The section 10 route concerns varying or setting aside a protection order issued under section 6. It must not be selected for a request to withdraw a pending application or to postpone, adjourn or reschedule a hearing/return date. Those are distinct procedural intents.

### Change and regression coverage

The variation matcher now yields when the query expressly concerns:
- a pending or interim protection-order application;
- withdrawal, cancellation or dismissal of an application; or
- postponing, adjourning, rescheduling, moving or changing a hearing, court date or return date.

Positive section 10 phrasings remain supported. Unit tests cover seven negative examples, and Chromium acceptance checks that a hearing-postponement query does not render the final-order variation answer.

### Verification and deployment

Exact-head workflow [51323738957](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51323738957) completed successfully on code/test commit `7b2ea62acc7bfe194434f3764578bc764c26b473`. Both validation/build and deployment passed. The preceding run [51323697449](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51323697449) also passed its validation/build and deployment jobs. The variation boundary is therefore deployed.

## Criminal bail conditions excluded from DVA protection-order breach guidance — 23 December 2026

### Defect found during route audit

The first-person breach matcher recognised a former partner continuing contact despite a no-contact condition. Its wording did not distinguish a Domestic Violence Act protection-order condition from an explicit criminal bail or release condition. Those are distinct legal processes; a query expressly about bail must not receive the DVA section 8/17 curated answer.

### Change and tests

The breach matcher now has a whole-query negative guard for explicit bail, release-condition and criminal-proceeding context. The ordinary DVA breach query and the established first-person “the order says no contact” query remain positive. Regression tests cover bail conditions and a criminal-case no-contact condition:
- unit tests require these queries to fall back rather than receive the DVA breach route;
- Chromium acceptance checks that an explicit bail-condition query renders no curated DVA breach answer.

The matcher was syntax-checked and exercised directly against positive and negative examples after the grouping correction. An intermediate CI run on commit `f66484f5eeb23f125f033be2217a3870aaf0e4c3` exposed an unmatched-group syntax error. The matcher grouping was corrected in commit `1cc3bf67b440f71b6cafa5a719fa075201e54e85`; the direct check then confirmed both established DVA positives still match and both explicit criminal-context examples are excluded.

### Verification and deployment

Exact-head Pages workflow [51324896023](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51324896023), on code commit `1cc3bf67b440f71b6cafa5a719fa075201e54e85`, completed successfully. Both `validate-and-build` and `deploy` passed.

The completed validation log confirms:
- 24 legal-guidance route tests passed, with zero failures;
- the positive DVA breach and existing first-person no-contact routes remained covered;
- Chromium site acceptance passed all 21 checks and exercised 13 accessibility states, including the bail-context negative assertion within the breach scenario;
- all 14 cross-runtime parity requests passed;
- retrieval benchmark Recall@1 1.0 and MRR 1.0;
- the 400-case reviewer workbench acceptance passed, including the case contract, seven dimensions, weighted score and JSON export;
- production artifact/provenance checks, Pages artifact upload and deployment passed.

The deployed build identifies source revision `1cc3bf67b440f71b6cafa5a719fa075201e54e85`. The later documentation-only commits do not change the tested application code; a fresh exact-head Pages run is triggered by the documentation updates.

This remains a conservative query-routing boundary, not a determination of whether any conduct constitutes an offence or breach. The public corpus remains experimental, not independently legally reviewed and not certified as current. All work described here is confined to the public GitHub Pages site; no Lean code, formalisation ledgers, source-reconciliation records or formalisation milestone artefacts were changed.

## Respondent-notice route requires DVA context — 23 December 2026

### Defect found during route audit

The respondent-notice matcher accepted a bare “notice to show cause” and an unqualified “respondent … return date”. Those phrases can describe employment, civil and other proceedings. Routing them to DVA-specific section 5/6 guidance would be falsely specific.

### Change and regression coverage

The matcher now requires a Domestic Violence Act context term somewhere in the full query (protection order, domestic violence or DVA), and applies that requirement across every route alternative. The full-query guard is anchored so it still works when the DVA context appears before the notice/return-date wording.

The route also recognises the ordinary phrasing “I have been served with papers for a protection order. What must I do?” Positive unit coverage includes:
- a notice to respond to a protection order;
- a notice to show cause about a protection order;
- DVA context appearing before the notice phrase; and
- service of papers for a protection order.

Negative unit coverage includes an employment notice, a civil-claim notice, an unqualified respondent return date and a contract-dispute return date. Chromium acceptance additionally checks that an employment notice does not render the curated DVA respondent answer.

An intermediate CI run exposed an overly narrow positive test case: “served with papers for a protection order” was not yet recognised. The matcher was extended to cover that real-world wording while retaining the DVA-context requirement. Direct matcher checks then confirmed all positive examples matched and all non-DVA examples fell back.

### Verification and deployment

Exact-head Pages workflow [51326249316](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51326249316) completed successfully. Both `validate-and-build` and `deploy` passed. The built artifact records application source revision `99694441dc5f714182a1e86aec550f2e54e31536`.

The completed validation log confirms:
- 25 legal-guidance route tests passed, with zero failures;
- 16 browser-native tests passed and 5 browser-local SLM contract tests passed;
- all 14 cross-runtime parity requests passed;
- retrieval benchmark Recall@1 1.0 and MRR 1.0;
- Chromium site acceptance passed all 21 checks and exercised 13 accessibility states, including the respondent-notice scenario and its unrelated-employment negative case;
- the 400-case reviewer workbench acceptance passed, including its case contract, seven dimensions, weighted score and JSON export;
- production artifact/provenance checks, Pages artifact upload and deployment passed.

The public site is live at https://zharia.github.io/legal-za-domestic-violence-act/. This is a query-routing refinement only; it does not decide whether a particular notice is legally valid or what a court should do. The public corpus remains experimental, not independently legally reviewed and not certified as current. This increment was confined to the public GitHub Pages site; no Lean code, formalisation ledgers, source-reconciliation records or formalisation milestone artefacts were changed.


### Application and harassment route scope — 23 December 2026

The application, harassment and child/third-party routes have been reviewed for a recurring scope risk: a question about a protection order, harassment, or an application for a child does not by itself establish that the Domestic Violence Act applies. The application answer now says expressly that it describes the DVA process only and does not decide the section 1 relationship/conduct requirements. The harassment answer now cautions against deciding from relationship labels alone (including neighbour, colleague, landlord or stranger), explains that the full facts must be assessed against section 1, and preserves the possible Protection from Harassment Act route where the DVA relationship requirement is not met. The section 4 third-party/child answer now distinguishes who may apply from the separate question whether the underlying matter falls within the DVA.

Regression coverage was extended for neighbour and colleague harassment queries, DVA-scope qualifications on ordinary application wording, and the child/third-party section 4 route. These are routing and explanatory-boundary improvements only; they do not decide statutory eligibility or certify legal content. The exact-head application-code and documentation workflows are recorded below once CI and deployment complete.


### First CI regression and correction — application scope assertion

The first exact-head application-code Pages workflow [51327349331](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51327349331) passed the route/unit, corpus, search/resolver, parity and build stages. Chromium passed the harassment route and preceding scenarios, then failed because an older browser assertion still expected the former phrase “court application process”. The application introduction had intentionally been strengthened to say that a DVA process explanation does not establish that the Act applies. The browser assertion is being updated to require that new scope qualification and the qualifying-relationship explanation. This was a stale test expectation, not a runtime or route-selection failure. The increment remains undeployed until a fresh exact-head Pages workflow passes both validation and deployment.


### First CI regression and correction — application scope assertion

The first exact-head application-code Pages workflow [51327349331](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51327349331) passed the route/unit, corpus, search/resolver, parity and build stages. Chromium passed the harassment route and preceding scenarios, then failed because an older browser assertion still expected the former phrase “court application process”. The application introduction had intentionally been strengthened to say that a DVA process explanation does not establish that the Act applies. The browser assertion is being updated to require that new scope qualification and the qualifying-relationship explanation. This was a stale test expectation, not a runtime or route-selection failure. The increment remains undeployed until a fresh exact-head Pages workflow passes both validation and deployment.


### Harassment relationship-wording regression — 23 December 2026

The next exact-head workflow [51327585218](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51327585218) passed the initial repository and corpus checks but failed the legal-guidance unit suite: the new positive example “My neighbour is stalking me; what can I do?” did not match the existing harassment matcher, which only recognised a limited set of generic sentence openings. This exposed a genuine phrasing-coverage gap rather than a failure in the legal-route explanation. The matcher is being extended for explicit relationship-subject formulations (neighbour, colleague, co-worker, landlord, tenant, friend, family member, ex-partner, partner and relative), including “keeps harassing/stalking” wording. This does not classify those relationships as inside or outside the DVA; the answer continues to explain both possible legal routes and leaves the section 1 assessment open.


### Historical-date versus curated-answer boundary — 23 December 2026

The ordinary-language journey audit found that the UI's “Search as at a historical date” filter was applied to deterministic retrieval, but not to the separate curated legal-guidance renderer. Consequently, a query such as “How do I apply for a protection order?” could still display a present-day structured answer while the visitor had explicitly requested an earlier legal position. The curated route builder has no per-route temporal model and cannot establish that every cited provision and explanation was applicable on the selected date.

The site now suppresses present-day curated routes whenever an as_of date is selected. It retains the date-filtered deterministic corpus results and displays a status explaining that the historical result is constrained by dates recorded in the experimental corpus and that unknown dates remain uncertain. Chromium acceptance now verifies both that section 2A is excluded before its known commencement and that a historical application query does not display the present-day structured answer while preserving ordinary search results. This is a conservative presentation boundary; it does not certify the corpus as a complete historical consolidation.


### Search-result source classification — 23 December 2026

The latest Pages build (workflow [51331777540](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51331777540)) completed both validation/build and deployment successfully. The historical-date safeguard is live.

The next provenance audit found that source authority was already represented in the corpus schema and linked to each provision through `source_ids`. The 0.2.0 seed contains 4 source records (3 classified as primary official and 1 as secondary comparison) and 37 provisions. Three provisions link only primary-official records; the remaining 34 link both primary-official and secondary-comparison records. The primary Act record is classified as `source_located`, while the SAFLII comparison is `source_text_checked`; the classification must not be mistaken for equivalent verification of every provision's text.

Search result cards now expose the recorded source-class mix and number of linked records before the visitor opens the provision. The wording expressly says this is classification only and does not establish legal correctness. Missing/unrecognised provenance fails to a neutral “classification unavailable” message. The full provision reader remains the place to inspect individual source instruments, review statuses, locators and links.

Chromium regression coverage checks a primary-only provision (section 2A) and a mixed primary/secondary provision (section 1). It also verifies that a secondary comparison is not described as an official source. This is a user-interface provenance improvement, not a source-reconciliation exercise or legal verification. The corpus remains experimental, not independently reviewed and not certified current.

## Provision-reader source evidence presentation — 23 December 2026

### Verification of preceding provenance increment

The Pages workflow [51333654542](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51333654542), triggered by the search-card provenance change, completed successfully. Both `validate-and-build` and `deploy` passed. This confirms deployment of the search-card classification indicator at its triggering commit.

The later README-triggered workflow [51333679206](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51333679206) was still running when this entry was prepared. The exact-head gate for the subsequent provision-reader changes is therefore tracked separately below.

### Reader audit and changes

The provision reader previously combined Gazette, locator and source-review status into one metadata line. That obscured a material distinction: source authority classification describes the type of record, whereas review status describes what has actually been done with that record.

The reader now displays these separately for each linked source:
- authority classification (primary official, secondary comparison, or not classified), expressly described as classification rather than legal correctness;
- source review status, with a neutral “not recorded” fallback;
- the source locator, with an explicit missing-locator fallback;
- Gazette, publication date and source-review date where recorded;
- repository evidence reference where recorded;
- the recorded source URL, or an explicit notice where no URL exists.

If a provision declares source IDs that cannot be resolved in the corpus, the reader now displays a warning that the source evidence is incomplete. A provision with no linked source records continues to display the existing no-source notice.

Browser acceptance now checks the section 2A source record's primary-official classification, image-review status, printed-page locator, exact official source URL and repository evidence reference. This specifically tests that authority and review are not conflated.

### Commits and exact-head verification

- `a22bd4a1250cd83d6a9526e6ed68caea5a205be3` — reader source evidence presentation.
- `3cda1927ef64433628b750886593d02f6fc59c96` — Chromium assertions for distinct authority, review status and locator visibility.

The exact-head Pages workflow for these commits must pass validation/build, Chromium acceptance and Pages deployment before this increment is called deployed. The corpus remains experimental, not independently legally reviewed and not certified as current. No Lean formalisation or legal source-reconciliation artefacts were changed.

### Follow-up edge-case correction

A final branch review found that a provision with declared source IDs but zero resolvable source records entered the existing “no linked source” branch before the unresolved-reference count was shown. The reader now reports both facts: no source record is available, and the declared references could not be resolved. The mixed case (some resolved, some unresolved) continues to show the unresolved count alongside the available records.

- `2c5b563780752681dbc3989b5319abb6e78aa469` — cover the zero-resolved-source edge case.

This correction is included in the exact-head CI gate; no deployment claim is made until that gate succeeds.


## Provision-level source navigation — 23 December 2026

### Finding
The source reader already separated source authority from source review status and displayed instrument-level locators. The corpus also carries a distinct provision-level source locator and repository evidence path, but the reader did not surface those fields. Visitors therefore had to infer the provision-to-Gazette relationship from the broader instrument record.

### Change
The provision reader now displays its own Gazette/instrument locator in a dedicated section and turns its recorded repository evidence path into a direct GitHub link. Instrument-level repository evidence paths are also navigable links; semicolon-separated paths are rendered individually. Missing locators and evidence paths are stated neutrally rather than silently omitted. Links are constructed only from repository paths already recorded in the corpus and open in a separate tab with noopener/noreferrer protection.

### Regression coverage
The Chromium source-backed provision-reader test now asserts the distinct provision locator, its exact repository evidence destination, and the continued visibility of the instrument-level locator. Existing assertions continue to distinguish authority classification, source review status and the official instrument URL.

This is a navigation improvement, not additional source verification. A repository evidence link proves only that a recorded repository artefact can be opened; it does not establish that the artefact is complete, correct or legally authoritative. The corpus remains experimental, not independently legally reviewed and not certified as current.


### Acceptance-test correction — 23 December 2026
The first exact-head browser run for this increment failed on an incorrect test expectation, not on rendering or navigation. The instrument-level record correctly says “printed pages 18 and 20” because it covers multiple inserted provisions; the assertion incorrectly expected the singular phrase “printed page 18”. The test now checks the complete recorded page range. No application behaviour was changed in this correction. The corrected exact-head workflow must still pass Chromium and Pages deployment before this increment is considered deployed.


## Temporal-boundary visibility audit — 23 December 2026

### Corpus findings
The source-record audit found no unresolved source IDs across 37 provisions and four source records. All four source records have an authority classification, review status and recorded URL. All 37 provisions have a provision-specific locator and repository evidence path. This is a completeness check of recorded fields, not an assessment of the quality or correctness of their contents.

The more consequential gap is temporal: only 3 of 37 provisions have a known effective-from date; 34 are marked unknown. All 37 have an effective-to status of not_established. The 3 dated units are sections 2A, 2B and 3A, with commencement recorded as 14 April 2023. The remaining 34 units derive from the 2024 secondary comparison and do not carry certified commencement intervals. The corpus itself remains experimental and not independently legally reviewed.

### Interface change
The provision reader now presents effective-from and effective-to boundaries as separate fields, including their recorded statuses. Where no effective-to date is established, the interface expressly says that this does not establish continuing force. Existing currentness notes remain visible.

### Regression coverage
Chromium acceptance now checks that section 1 exposes its unknown effective-from status and that an unestablished effective-to boundary is not presented as proof of continuing force. Existing section 2A checks continue to cover the known commencement date and Gazette locator.

This is a transparency improvement, not a historical consolidation or legal-currentness certification.


### Linked-evidence assertion correction — 23 December 2026
The subsequent Chromium run exposed one further stale assertion: the test still searched for the former plain-text phrase “Repository evidence reference:”, while the source record now renders a navigable “Open repository evidence:” link. The acceptance test was updated to match the actual link label. This was a test-only correction; the evidence link itself was present and rendered. The temporal-boundary UI and its new browser assertions are in the later exact-head run, which remains the deployment gate.


## Public-site temporal-boundary audit — 23 December 2026

The 34 undated records were classified rather than mechanically assigned dates. One record is descriptive enactment/long-title metadata; section 6A remains uncommenced/unknown because Proclamation R.117 expressly excluded it and no later commencement is verified in the bounded source review; the remaining 32 substantive/structural records have candidate version anchors in the documentary interval register but require site-level primary-source and event links. Several records combine text units with different historical amendment lineages, so the secondary consolidation's 3 April 2024 update date is not a valid commencement date.

Added a corpus-validator rule rejecting any dated `effective_from` for a `consolidated_comparison` operation, plus a regression test attempting the invalid assignment. This is a deliberate provenance guard, not a legal-currentness certification. The seed remains experimental and the 34 records remain undated until their source/event graph and provision-version granularity are improved.

Detailed classification and next implementation increment: `docs/assistant/PUBLIC_SITE_TEMPORAL_BOUNDARY_AUDIT_2026-12-23.md`.


## Publication-based commencement support — 23 December 2026

Extended the public-site corpus schema with a distinct `publication_commencement` legal-event type. The validator now treats both proclamation and publication events as commencement boundaries, while enforcing different authority rules: a proclamation event must be supported by a commencement proclamation; a publication event must be supported by an amending Act, must use that same Act as the enacted instrument, and its effective date must equal the Act's recorded publication date. Added positive and negative regression tests using the documented Act 14/2021 s 28(2) publication commencement for s 19A (28 January 2022).

The seed corpus has deliberately **not** been assigned a new s 19A commencement date in this increment. Its current provision text remains sourced from a secondary consolidated comparison; promoting it to an Act 14 enacted-text record without a corresponding source collation would overstate the evidence. The new test demonstrates the supported representation once that primary-text collation and event linkage are ready.



## Section 19A primary-source version added — 23 December 2026

The site corpus now represents DVA s 19A as a versioned insertion, `DVA-116-1998-s19A-v2022-01-28`, rather than as an undated 2024 secondary-consolidation snapshot. Its authority is a provision-specific source record for Act 14 of 2021 s 26 (printed folio 62, GG 45824); the linked `publication_commencement` event records Act s 28(2) and the effective date 28 January 2022. The separate source record is deliberately classified `source_text_checked`, not `source_image_checked`: the bounded repository collation says the Gazette text layer was checked and that the inserted wording matches the working transcription, but expressly says the folio image was not freshly inspected in that tranche. The secondary consolidation remains linked as comparison evidence, not as legal authority.

The 19A browser acceptance test now opens the provision and checks the version identifier, known effective-from date, folio locator, publication event, source review status and explicit page-image limitation. The corpus remains experimental and not independently legally reviewed; this one provision's commencement is now source-linked, but its continuing force is not certified.


## Section 6A enacted-but-uncommenced representation — 23 December 2026

The site corpus now models DVA s 6A as an insertion under Act 14 of 2021 s 12, with no effective-from date and no commencement event. Its source record separates the identified enactment operation from the 2024 secondary transcription. The provision reader explicitly shows that Proclamation R.117/2023 excluded s 6A, and that the bounded later official-source search did not locate a commencement proclamation; the negative search is not represented as proof none exists. The consolidated transcription remains the text basis and is explicitly identified as not yet subject to provision-specific exact Gazette collation. Repository development or administrator recruitment is not treated as commencement.

Added corpus and Chromium acceptance tests requiring the s 6A record to remain enacted-but-not-commenced, with an unknown effective-from boundary and no commencement event. This is a status/provenance safeguard, not a legal opinion or certification of the absence of a later proclamation.


### Section 6A benchmark alignment

The first corpus validation after replacing the s 6A comparison record exposed a stale exact-reference benchmark expectation that still named the former comparison-record ID. Updated `assistant/search/benchmark.json` to expect the new enacted-but-not-commenced version ID. The corpus-integrity and section 6A-specific validation tests had passed in that run; the failure was isolated to the benchmark's expected identifier. The corrected benchmark is awaiting the next CI run.


## Section 4A primary-source version added — 23 December 2026

DVA s 4A is now represented as `DVA-116-1998-s4A-v2023-04-14`, an insertion under Act 14 of 2021 s 8, with commencement on 14 April 2023 under Proclamation R.117 of 2023. The provision-specific source record points to the exact Gazette collation for printed pp. 24 and 26, whose review records visual inspection of both page images and no textual discrepancy. The site links the amending Act as insertion authority and the proclamation as commencement authority; the secondary consolidation remains comparison evidence. Added corpus and Chromium acceptance coverage for the version, source review, locator and commencement event.

This is a bounded, fully source-collated inserted section. It does not certify later amendment history or independent legal review.


## Updated temporal coverage — after sections 4A, 19A and 6A

The 37-unit corpus now has five provision-specific commencement records: ss 2A, 2B, 3A and 4A (14 April 2023), and s 19A (28 January 2022). Thirty-two units retain unknown/not-applicable effective-from metadata: one descriptive enactment/long-title record, s 6A (enacted but not commenced in the evidence reviewed), and 30 remaining substantive/structural records. The 4A and 19A provision records have separate insertion authorities and commencement events; s 6A has an insertion authority but deliberately no commencement event. The detailed temporal audit has been reconciled to these counts.

Next target: source-link other insertion-only provisions where a bounded Gazette collation already exists, then model amended sections at subsection/paragraph granularity where the section contains mixed historical lineage. No single date will be assigned to a mixed section snapshot.


## Sections 5A–5C source-linked versions added — 23 December 2026

DVA ss 5A, 5B and 5C are now represented as distinct Act 14 of 2021 s 10 insertions, each effective 14 April 2023 under Proclamation R.117 of 2023. Their shared provision-specific source record links the page-image collation for printed pages 32, 34, 36 and 38. That collation records that the inserted text was checked against the official Gazette page images and the working transcription, with no new discrepancy; it also confirms the s 5B(10)(b)(ii) transcription correction. Each section has its own commencement event and browser-visible source locator. The 2024 consolidated comparison remains linked only as comparison evidence.

Added corpus tests and Chromium acceptance checks for the three version IDs, the separate insertion/commencement authorities, Gazette locators and source-review status. The corpus now has eight provision-specific commencement records (ss 2A, 2B, 3A, 4A, 5A, 5B, 5C and 19A); 29 of 37 units remain unknown/not-applicable (one descriptive record, s 6A, and 27 other substantive/structural units).


### Provision-source display ordering correction

The first Chromium run for section 4A exposed a reader-ordering issue: the resolver returned linked source records in corpus insertion order rather than the explicit priority declared in each provision's `source_ids`. This placed the general commencement proclamation or comparison source ahead of the provision-specific amending-Act record. The resolver now preserves the provision's declared source order, and its regression test asserts exact ordering. This improves provenance presentation and makes the primary insertion record appear before commencement/comparison records. The underlying source evidence and legal-event data were not changed by this correction.

The first source-order fix covered the Python resolver used by corpus/search tooling but did not affect the browser's independent JavaScript resolver. Chromium therefore continued to expose the same ordering issue. The browser resolver has now also been changed to follow each provision's declared `source_ids`, and a browser-client regression test checks the exact order for sections 4A, 5A–5C and 19A. The current exact-head Pages workflow includes both resolver fixes and the browser acceptance checks.


## Sections 18A and 18B source-linked commencement records added — 23 December 2026

DVA ss 18A and 18B are now represented as separate insertions under Act 14 of 2021 s 24, each effective 14 April 2023 under Proclamation R.117 of 2023. Their dedicated source record is intentionally `source_text_checked`, not `source_image_checked`, and points to the Act 14 sections 19–28 amendment audit. The site still displays the 3 April 2024 secondary consolidated wording; the provision reader explicitly states that a provision-specific exact Gazette text collation remains outstanding. This preserves the distinction between primary insertion/commencement authority and the current secondary text basis.

Added corpus and Chromium acceptance coverage for both versions, their commencement events, source review status and exact-collation limitation. The corpus now has ten provision-specific commencement records (ss 2A, 2B, 3A, 4A, 5A–5C, 18A, 18B and 19A); 27 of 37 units remain unknown/not-applicable (one descriptive record, s 6A, and 25 other substantive/structural units).


### Section 18A/18B regression alignment

The first corpus test run caught a mismatch between the test's expected limitation phrase and the actual corpus wording (`secondary consolidation`); the assertion has been aligned to the recorded limitation. The search benchmark also retained the former comparison-record ID for its `ref-18b` case; updated it to the new version ID. The subsequent exact-head corpus validation passed, including the 18A/18B source and commencement checks.


### Correction: sections 18A and 18B collation status

A review of the existing A1 master collation ledger and `source/sections-18a-18b-exact-gazette-collation.md` showed that the bounded provision-specific Gazette text-layer collation had already been completed before the public-site versioning increment. The previous progress entry overstated the gap by saying exact collation was outstanding. The record checks the inserted text against the official Gazette text layer and current transcription, and records the s 18B(2)(e) correction from “South African Police Services” to “South African Police Service”. It relies on existing page-image coverage but does not claim fresh page-image inspection. The corpus source record, provision locators, limitations, README, temporal audit, and browser/corpus assertions have now been corrected to link and describe that existing evidence accurately. The source remains `source_text_checked`, not `source_image_checked`.


## Section 15 source-linked version added — 23 December 2026

DVA s 15 is now represented as a whole-section substitution under Act 14 of 2021 s 20, with a provision-specific version ID, primary insertion authority, separate Proclamation R.117 commencement event (14 April 2023), and source locator to printed folio 54. The corpus links the existing `source/section-15-exact-gazette-collation.md`, which checks the complete replacement wording against the official Gazette text and current transcription and finds no operative-wording discrepancy. That collation relies on existing page-image coverage and does not claim fresh page-image inspection. Added corpus and browser acceptance tests for source, temporal and reader presentation. The corpus now has eleven provision-specific commencement records; 26 of 37 units remain unknown/not-applicable (one descriptive unit, s 6A, and 24 other substantive/structural units).


### Section 15 test assertion correction

The first corpus validation run for the section 15 version failed only because the new test expected the phrase “no fresh page-image inspection”, while the actual limitation correctly states “does not claim fresh page-image inspection”. The corpus wording was retained; the corpus and browser assertions were aligned to the explicit wording. No source or legal-event data changed.


### Section 15/18A/18B assertion wording reconciliation

A subsequent validation run showed that the section 15 assertion had not been changed by the first wording correction, and the 18A/18B assertion used “does not claim” while the corpus states “no fresh page-image inspection is claimed”. The underlying corpus limitations are consistent and accurate; all three corpus assertions and the browser assertion now use the exact recorded phrase. No source or version data changed.


### Final wording normalization for image-inspection boundary

The section 15 and 18A/18B limitation records used two semantically equivalent but textually different formulations. Standardized the 18A/18B corpus wording to “relies on existing page-image coverage and does not claim fresh page-image inspection”, matching section 15. Corpus and browser assertions now use that single phrase. This removes avoidable assertion drift without changing the evidential status.


### Section 15 assertion now aligned

The last failed corpus run isolated one remaining stale assertion in the section 15 test: it still searched for “no fresh page-image inspection”, while the section 15 limitation deliberately says “does not claim fresh page-image inspection”. The assertion and matching browser check are now aligned with the actual record. The 18A/18B tests passed in that run; no source or corpus validation errors were reported.


## Section 16 source-linked version added — 23 December 2026

DVA s 16 is now represented as a whole-section substitution under Act 14 of 2021 s 21, effective 14 April 2023 under Proclamation R.117. The corpus links the existing `source/section-16-exact-gazette-collation.md`, which records two corrected statutory citation omissions and a discrepancy in the Department of Justice consolidated PDF: the enacted amendment includes “(Act 32 of 1944)” after the Magistrates’ Courts Act reference, whereas the consolidated PDF omits it. The versioned corpus follows the enacted amending text. The collation relies on existing page-image coverage and does not claim fresh image inspection. Added corpus and browser acceptance coverage. The corpus now has twelve provision-specific commencement records; 25 of 37 units remain unknown/not-applicable (one descriptive unit, s 6A, and 23 other substantive/structural units).


### Section 15 browser assertion correction

The first Chromium run reached the new section 15 detail successfully but failed on an overly specific test phrase: the UI accurately says “bounded Gazette text collation” and displays the evidence path, rather than repeating the audit filename as a heading. The browser test now asserts the actual rendered collation description and the linked `source/section-15-exact-gazette-collation.md` path. The failure was in the assertion, not in the rendered provenance or provision content.


## Section 17 historical version split added — 23 December 2026

Section 17 is now represented as a base whole-section substitution under Act 14 of 2021 s 22, effective 14 April 2023 through 2 April 2024, plus a separate paragraph 17(1)(d) overlay under Act 15 of 2023 s 19, effective on publication on 3 April 2024. The base record restores the 2023 affidavit-only wording; the overlay separately carries the added declaration route. The Act 15 source record is `source/section-17-1d-act15-exact-gazette-collation.md`, with fresh printed-page-22 image inspection. The publication commencement event is linked to Act 15 itself, not Proclamation R.117. Added corpus tests, Chromium acceptance and exact-reference benchmark cases for both versions. The corpus now has 38 units; fourteen have known effective-from dates and 24 remain unknown/not-applicable (one descriptive unit, s 6A, and 22 other substantive/structural units).


### Corpus-size guard update after section 17 version split

The section 17 temporal split added a separate paragraph 17(1)(d) version record, increasing the corpus from 37 to 38 provision-version units. Updated the MiniSearch asset-count workflow assertion, site-build manifest fixtures, browser contents-count acceptance, repository README and deployment/implementation documentation to the new count. The asset builder remains data-driven; the failure was a stale hard-coded test expectation, not a build or retrieval defect.


## Section 17 split and 38-unit Pages deployment — 23 December 2026

The section 17 temporal model now separates the Act 14 of 2021 s 22 whole-section replacement (14 April 2023 to 2 April 2024) from the Act 15 of 2023 s 19 paragraph 17(1)(d) overlay (publication commencement, 3 April 2024). The latter links its exact Gazette collation and fresh printed-page-22 image inspection. Corpus validation passed with 38 provision-version units, 13 sources and 14 legal events. The MiniSearch and site-build/browser count guards were updated from 37 to 38 after the added paragraph record. Exact-head Pages workflow [51349410962](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51349410962), source revision `715e988f5b7b22e9c8d80252b926cdf7343711f5`, passed all 26 Chromium acceptance checks and deployed successfully. No branch or PR was created; changes were made directly on `main`.


## Section 10 subsection-level version split — 23 December 2026

Section 10 is now represented by two version units: subsections (1) and (2), substituted by Act 14 of 2021 section 16 and commenced 14 April 2023 under Proclamation R.117; and subsection (3), retained from the original Act, text-checked against GG 19537 printed folio 16 and effective from 15 December 1999 under Proclamation 97. The separate retained record preserves the clerk's notice duty without assigning the 2023 substitution date to it. Added primary source records, commencement event, corpus tests, browser acceptance and exact-reference benchmark cases. The corpus now has 39 units; sixteen have known effective-from dates and 23 remain unknown/not-applicable (one descriptive unit, s 6A, and 21 other substantive/structural units).


### Section 10 commencement-event correction

The first section 10 corpus run correctly rejected the new 10(1)–(2) version because its known 14 April 2023 effective-from date lacked its own commencement event. The retained 10(3) event was already present. Added the missing separate event linking Act 14 of 2021 s 16 as the enacted source and Proclamation R.117 as the commencement authority. This keeps the two temporal lineages distinct and satisfies the validator's one-event-per-known-start invariant.


## Section 10 lineage deployment — 23 December 2026

The section 10 split is now deployed. Exact-head Pages workflow [51350657314](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51350657314), source revision `9430aeed3d54b241c1b282f3062189cb980cbf34`, passed corpus validation and all 27 Chromium acceptance checks, then deployed successfully. The final corpus has 39 provision-version units, 16 source records and 16 legal events. The new records distinguish the Act 14 of 2021 section 16 substitution of subsections 10(1)–(2), effective 14 April 2023, from retained subsection 10(3), whose original Act wording was text-checked against GG 19537 and whose effective date is 15 December 1999 under Proclamation 97. The deployment also carries the separate section 17 base and paragraph overlay versions. No branch or PR was created; changes remain directly on `main`.


## Sections 12 and 13 subsection-level version splits — 23 December 2026

Section 12 is now split between Act 14 of 2021 s 18's substitution of subsections (1)–(2), effective 14 April 2023 under Proclamation R.117, and retained subsection (3), text-checked against the original Gazette and effective from 15 December 1999 under Proclamation 97. Section 13 is split between Act 14 of 2021 s 19's substitution of subsection (1), effective 14 April 2023, and retained subsection (2), the State financial-assistance regulation requirement, effective from 15 December 1999. Added four source records, four commencement events, corpus tests, browser acceptance and exact-reference benchmark cases. The section 13 operative version removes the bracketed “forthwith” deletion markup, retaining the enacted “must be effected immediately” wording. The corpus now has 41 units; twenty have known effective-from dates and 21 remain unknown/not-applicable (one descriptive unit, s 6A, and 19 other substantive/structural units).


### Section 13 retained-text assertion correction

The first section 12/13 corpus run passed all new version, source and commencement checks except a test that expected “financial assistance by the State” on one physical line. The Gazette transcription wraps “State” onto the next line; the corpus wording is correct. The corpus and browser assertions now allow that source line break rather than normalizing or altering the statutory text.


## Sections 12 and 13 lineage deployed — 23 December 2026

The section 12 and 13 subsection splits are now live. Exact-head Pages workflow [51352010118](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51352010118), source revision `5599c1b2ecaa0429dc473b43bae78ded9499ac1f`, passed corpus validation and all 28 Chromium acceptance checks, then deployed successfully. The final corpus has 41 provision-version units, 20 source records and 20 legal events. Section 12 now separates substituted subsections (1)–(2) from retained subsection (3); section 13 separates substituted subsection (1) from retained subsection (2). The retained text is linked to the original Act and Proclamation 97 commencement; substituted text links Act 14 of 2021 and Proclamation R.117. The bracketed “forthwith” deletion markup was removed from the operative section 13 version. No branch or PR was created; changes remain directly on `main`.


## Section 11 subsection-level lineage — 23 December 2026

Section 11 is now split between retained subsection (1), the original attendance rule effective 15 December 1999 under Proclamation 97, and substituted subsection (2), the publication prohibition introduced by Act 14 of 2021 section 17 and effective 14 April 2023 under Proclamation R.117. Added two source records, two commencement events, corpus tests, browser acceptance and exact-reference benchmark cases. The corpus now has 42 units; twenty-two have known effective-from dates and 20 remain unknown/not-applicable (one descriptive unit, s 6A, and 18 other substantive/structural units).


### Section 11 wording assertion correction

The section 11 corpus test failed only because its assertion paraphrased the enacted publication prohibition as identifying “the complainant or respondent”. The actual subsection says “any party to the proceedings”. The corpus text was correct; the corpus and browser assertions now use the exact enacted phrase.


### Section 11 reference-ranking correction

The section 11 benchmark showed that an unqualified “section 11” query correctly ranks the retained subsection 11(1) first, rather than the amended 11(2) record. Updated the benchmark to reflect that observed exact-reference ranking and made the browser test use the explicit “section 11(2)” reference when testing the publication prohibition. Added a dedicated benchmark case for 11(2); no retrieval algorithm change was needed.


## Section 11 lineage deployed — 23 December 2026

The section 11 split is now live. Exact-head Pages workflow [51353399050](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51353399050), source revision `f9512103cfe134f02faebe4d8e3cd5bca022ef8`, passed corpus validation and all 29 Chromium acceptance checks, then deployed successfully. The final corpus has 42 provision-version units, 22 source records and 22 legal events. Section 11(1), the retained attendance rule, is linked to the original Act and Proclamation 97; section 11(2), the amended publication prohibition, is linked to Act 14 of 2021 s 17 and Proclamation R.117. The unqualified section 11 reference intentionally ranks the retained subsection 11(1) first; explicit 11(2) queries resolve to the amended version. No branch or PR was created; changes remain directly on `main`.


## Section 14 original-enactment version — 23 December 2026

DVA s 14, legal representation, is now represented as a separate original-enactment version with a known 15 December 1999 commencement under Proclamation 97. The retained-text collation in `source/sections-10-to-14-retained-text-collation.md` checks the complete sentence against the original Act and records no discrepancy in the bounded five-Act amendment corpus. Added a section-specific source record, commencement event, corpus test, browser acceptance and exact-reference benchmark case. The corpus remains at 42 units; 23 have known effective-from dates and 19 remain unknown/not-applicable (one descriptive unit, s 6A, and 17 other substantive/structural units).


## Section 14 original version deployed — 23 December 2026

Section 14 is now live as a separately versioned original-enactment provision. Exact-head Pages workflow [51355203757](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51355203757), source revision `c163ec94d24493a08e5cb6551c2929ea334eddaa`, passed corpus validation and all 30 Chromium acceptance checks, then deployed successfully. The final corpus has 42 provision-version units, 23 source records and 23 legal events. Section 14's complete legal-representation sentence is linked to the original Act, checked in the bounded five-Act retained-text collation, and dated from 15 December 1999 under Proclamation 97. The provision is not certified against later or unindexed amendments. No branch or PR was created; changes remain directly on `main`.


## Section 9 whole-section substitution version — 23 December 2026

DVA s 9 is now represented as the complete substitution made by Act 14 of 2021 s 15, effective 14 April 2023 under Proclamation R.117. The section-specific source record is `source/section-9-exact-gazette-collation.md`; the targeted sections 7–9 transcription audit records visual inspection of the amended Gazette page images and correction of s 9(1)(a)–(b), preserving the distinct related-person category and the coordinated alternative application route. Added a source-image-checked authority record, commencement event, corpus test, browser acceptance and exact-reference benchmark case. The corpus remains at 42 provision-version units; 24 now have known effective-from dates and 18 remain unknown/not-applicable (one descriptive unit, s 6A, and 16 other substantive/structural units).


### Section 9 related-person assertion correction

The first section 9 corpus test failed because the Gazette transcription wraps “any person” across a line boundary. The underlying operative text was correct and the source collation records the visually inspected page image. Updated corpus and browser assertions to allow that printed line wrap while retaining the full phrase check.


## Section 9 source-linked substitution deployed — 23 December 2026

Section 9 is now live as the complete substitution made by Act 14 of 2021 s 15, effective 14 April 2023 under Proclamation R.117. Exact-head Pages workflow [51356929851](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51356929851), source revision `effb22a7163464b840d730bbec03a524e74001d0`, passed corpus validation and all 31 Chromium acceptance checks, then deployed successfully. The final corpus has 42 provision-version units, 24 source records and 24 legal events. The amended Gazette page images were visually checked in the bounded sections 7–9 audit; section 9(1)(a)–(b) now correctly retains the distinct related-person category. No branch or PR was created; changes remain directly on `main`.


## Section 8 subsection-level version history — 23 December 2026

Section 8 is now represented by five provision-version records: amended subsection (1); retained original subsections (2) and (3); the joint Act 14 of 2021 s 14(b) substitution of subsections (4) and (5); and amended subsection (6). The amended operations commenced 14 April 2023 under Proclamation R.117; the retained original subsections commenced 15 December 1999 under Proclamation 97. The retained-text collation for ss 8(2) and 8(3) checks the original Act and records no discrepancy. The amendment collation and targeted page-image audit cover s 8(1), (4)–(5) and (6), including the corrected prescribed-form wording in s 8(4)(c) and “lay a charge” in s 8(6). Added three source records, five commencement events, corpus tests, browser acceptance and exact-reference benchmark cases. The corpus now has 46 units; 29 have known effective-from dates and 17 remain unknown/not-applicable (one descriptive unit, s 6A, and 15 other substantive/structural units).


### Section 8 retained subsection line-wrap assertion correction

The first section 8 corpus run failed only because the original Gazette transcription wraps “set aside” across a printed line. The retained subsection text is correct. The corpus and browser assertions now accept the source line break without altering the statutory text.


### Section 8 arrest-wording line-wrap assertion correction

The next section 8 corpus run reached the arrest provision and found another printed line wrap: “must immediately” and “arrest” are separated by a line boundary in the source transcription. The test now allows that line break; the operative wording is unchanged.


### Section 8 charge-information line-wrap assertion correction

The next section 8 corpus run confirmed that the final remaining assertion issue was another printed line wrap: “lay” and “a charge” are split across lines in the Gazette transcription. The test now permits that line boundary while preserving the exact enacted wording and rejecting the spurious word “criminal”.


### Section 8(6) browser assertion scope correction

The first Chromium run exposed a test-scope error, not a corpus wording defect: the full detail panel includes a metadata note explaining that the Gazette says “lay a charge”, not “lay a criminal charge”. The negative assertion had searched that explanatory note as well as the enacted provision. It now inspects the dedicated `.provision-text` element only, so it tests the enacted wording rather than rejecting its own accurate metadata explanation.


## Section 7 subsection-level version history — 23 December 2026

Section 7 is now split into seven version units: the joint 2023 substitution of subsections (1)–(2); retained original subsections (3) and (4); the new 2023 subsection (4A); the 2023 substitution of subsection (5); retained original subsection (6); and the 2023 substitution of subsection (7). The amended operations commenced 14 April 2023 under Proclamation R.117; the retained units commenced 15 December 1999 under Proclamation 97. Source linkage uses the section-specific Act 14 s 13 Gazette collation and the bounded original-text collation for retained subsections. Added four provision-specific source records, seven commencement events, corpus tests, Chromium acceptance and exact-reference benchmark cases. The corpus now has 52 units; 35 have known effective-from dates and 17 remain unknown/not-applicable (one descriptive unit, s 6A, and 15 other substantive/structural units). The existing consolidated-comparison section 7 record has been replaced by these seven version records; no change was made to the legal source collation or formalisation workstreams.


### Section 7 Gazette line-wrap assertion correction

The first section 7 corpus run passed the version, source and commencement checks but exposed a test assumption that “criminal prosecution against the respondent” appeared on one physical line. The Gazette transcription wraps “respondent” onto the next line. The corpus text is unchanged; corpus and browser assertions now allow the printed line boundary.


## Section 7 version history deployed — 23 December 2026

The section 7 version split is live. Exact-head Pages workflow [51369979734](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51369979734), on code head `8d403a5437de925e83514deaee2230103857d347`, passed corpus validation, all search/resolver and benchmark regressions, all 33 Chromium acceptance checks, 31 accessibility states, the 400-case reviewer-workbench browser acceptance, artifact provenance and Pages deployment. The published corpus contains 52 provision-version units, 31 source records and 36 legal events. Section 7 is represented by seven distinct version records, preserving the original and 2023 amendment lineages. The deployment also includes the previously completed section 8 version split and exact subsection-reference search. The corpus remains experimental, not independently reviewed and not currentness-certified.


## Section 6 whole-section version history — 23 December 2026

Section 6 is now represented by its complete Act 14 of 2021 s 11 substitution, effective 14 April 2023 under Proclamation R.117. The section-specific Gazette collation covers printed pages 40 and 42, including the non-appearance return-date tracks, final-order hearing and service/capture rules. The provision text preserves the duplicate paragraph labels published in s 6(3)(b), but excludes the explanatory numbering note from the statutory text. Added one provision-specific source record, one commencement event, corpus and browser tests, and an exact-reference benchmark case. The corpus remains at 52 units; 36 have known effective-from dates and 16 remain unknown/not-applicable (one descriptive unit, s 6A, and 14 other substantive/structural units).


## Section 6 version deployed — 23 December 2026

The section 6 whole-section substitution is now live. Exact-head Pages workflow [51371326925](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371326925), on code head `f40caa5923e694cc6fb7f2360b2e3d79f5b68348`, passed corpus validation, search/resolver and benchmark regressions, all 34 Chromium acceptance checks, 32 accessibility states, 400-case reviewer-workbench acceptance, artifact provenance and Pages deployment. The deployed corpus contains 52 provision-version units, 32 source records and 37 legal events; 36 units have known effective-from dates. Section 6's full substitution links Act 14 of 2021 s 11 and Proclamation R.117. The section 7 and 8 subsection histories and exact subsection-reference retrieval remain deployed. The corpus remains experimental, unreviewed and not currentness-certified.


## Section 2 paragraph-level version history — 23 December 2026

Section 2 is now represented by three separate paragraph-version records: retained original paragraphs (a) and (b), and substituted paragraph (c). The retained paragraphs are linked to the original Act and Proclamation 97, effective 15 December 1999. Paragraph (c) is linked to Act 14 of 2021 s 3 and Proclamation R.117, effective 14 April 2023. The exact collation records that only paragraph (c) changed and that “his or her” was replaced by “their”. Added three provision-specific source records, three commencement events, corpus and browser tests, and exact paragraph-reference retrieval. The corpus now has 54 units; 39 have known effective-from dates and 15 remain unknown/not-applicable (one descriptive unit, s 6A, and 13 other substantive/structural units).


## Section 2 paragraph versions deployed — 23 December 2026

The section 2 paragraph split and alphabetic paragraph-reference search are now live. Exact-head Pages workflow [51373498592](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51373498592), on code head `0b59027de2f36c5f7eadd16b7e09b75baaae3b91`, passed corpus validation, Python/browser search and resolver tests, the labelled retrieval benchmark, all 35 Chromium acceptance checks, 33 accessibility states, 400-case reviewer-workbench acceptance, artifact provenance and Pages deployment. The deployed corpus contains 54 provision-version units, 35 source records and 40 legal events; 39 units have known effective-from dates. Section 2(a) and (b) retain the original Act wording from 15 December 1999; section 2(c) is linked to Act 14 of 2021 s 3 and commenced 14 April 2023. The corpus remains experimental, unreviewed and not currentness-certified.


## Section 3 whole-section version history — 23 December 2026

Section 3 is now represented by the complete Act 14 of 2021 s 5 substitution, effective 14 April 2023 under Proclamation R.117. The section-specific Gazette collation records the replacement heading, amendment markup, current operative wording and page-image evidence at printed pages 20–22. The corpus preserves the discretionary arrest power in subsection (1), mandatory arrest duty in subsection (2), and distinct non-SAPS assistance obligations in subsection (3). Added one provision-specific source record, one commencement event, corpus and browser tests, and an exact-reference benchmark case. The corpus remains at 54 units; 40 have known effective-from dates and 14 remain unknown/not-applicable (one descriptive unit, s 6A, and 12 other substantive/structural units).


### Section 3 enacted-pronoun assertion correction

The first section 3 corpus test failed on an assertion that paraphrased the enacted phrase as “who they”. The current working transcription, consistent with the collation's quoted wording, says “whom they”. The corpus was correct; the corpus and browser assertions now test the exact enacted pronoun rather than imposing a grammatical rewrite.


### Section 3 non-SAPS qualification line-wrap correction

The next section 3 corpus run reached the subsection (3) actor qualification and exposed another Gazette transcription line break: “South African” and “Police Service” are separated by a printed line boundary. The text remains unchanged; the corpus and browser assertions now allow that line break.


## Section 4 whole-section version history — 23 December 2026

Section 4 is now represented by the complete Act 14 of 2021 s 7 substitution, effective 14 April 2023 under Proclamation R.117. The section-specific collation records the original and replacement text and Gazette page-image inspection at printed pages 22–24. The corpus preserves the ex parte/electronic filing route, revised representative-application consent exceptions, independent child application, urgent-consideration threshold and clerk repository duties. Added one provision-specific source record, one commencement event, corpus and browser tests, and an exact-reference benchmark case. The corpus remains at 54 units; 41 have known effective-from dates and 13 remain unknown/not-applicable (one descriptive unit, s 6A, and 11 other substantive/structural units).


### Section 4 repository phrase line-wrap assertion correction

The first section 4 corpus run passed the source and commencement checks but found that the consolidated transcription wraps “integrated electronic repository” across a line boundary. The statutory text remains unchanged; the corpus and browser assertions now allow the transcription's line break.


## Section 4 version deployed — 23 December 2026

The section 4 whole-section substitution is live. Exact-head Pages workflow [51377931497](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377931497), on code head `cc0fcf9ad2270183160c818213a1b6912a31ede9`, passed corpus validation, search/resolver and benchmark regressions, all 37 Chromium acceptance checks, 35 accessibility states, 400-case reviewer-workbench acceptance, artifact provenance and Pages deployment. The deployed corpus contains 54 provision-version units, 37 source records and 42 legal events; 41 units have known effective-from dates. Section 4 is linked to Act 14 of 2021 s 7 and Proclamation R.117, effective 14 April 2023. The provision reader exposes its ex parte/electronic filing route, representative/child application rules, urgent-consideration threshold and repository duties. Whole-section provision paths for sections 3, 4 and 6 were also corrected to avoid duplicate section labels in citation headings. The corpus remains experimental, unreviewed and not currentness-certified.


## Section 5 whole-section version history — 23 December 2026

Section 5 is now represented by the complete Act 14 of 2021 s 9 substitution, effective 14 April 2023 under Proclamation R.117. The source linkage covers the replacement text at printed page 28, the continuation at page 30 and the separate subsection (1A) lineage. The temporal note distinguishes the 2003 intermediate subsection from its 2023 replacement. Added one provision-specific source record, one commencement event, corpus and browser tests, and an exact-reference benchmark case. The corpus remains at 54 units; 42 have known effective-from dates and 12 remain unknown/not-applicable (one descriptive unit, s 6A, and 10 other substantive/structural units).


### Section 8(6) browser assertion tightened

The browser acceptance assertion used a broad negative phrase search over the rendered text, which proved brittle despite the corpus text being correct. It now checks the complete normalized subsection wording against the audited transcription, directly proving the phrase is “lay a charge” and not an expanded paraphrase. The corpus validation run passed; Pages browser acceptance is being rerun against this exact wording check.


### Exact provision-reference resolution — 23 December 2026

The Python and browser-native search clients now parse full subsection references (including nested paragraph references) rather than truncating them to the parent section. Exact subsection matches are resolved against provision-path labels; whole-section references resolve through the logical provision identifier. Regression coverage exercises section 8 and subsections 8(2), 8(4), 8(5), 10(3), 11, 11(2), and 17(1)(d) in both runtimes. The benchmark corpus includes exact-reference cases for the new section 8 version records. These changes preserve deterministic ranking and avoid treating a subsection citation as a broad lexical query.


The exact-text browser assertion received one final escaping correction: its whitespace normalizer now uses the JavaScript whitespace expression itself, so Gazette line breaks are collapsed before comparing the full enacted subsection. The latest Pages workflow must pass before deployment is reported.
