# GitHub Pages deployment decision

**Status:** Accepted architectural decision  
**Date:** 22 December 2026  
**Scope:** Browser-local DVA assistant only

## Decision

The browser-based legal assistant will be hosted as a static site on GitHub Pages. The repository's existing Lean formalisation remains an independent workstream and is not part of the assistant deployment.

The application will execute in the visitor's browser. The canonical corpus and generated search index will be published as static, versioned assets alongside the application. Search and provision-detail resolution will run locally using the existing framework-neutral JavaScript client. User queries and personal narratives must not be transmitted to a backend because this design has no backend.

## Hosting and URL constraints

This repository is a project site, not a user/organisation root site. The eventual Pages URL therefore has a repository path prefix (normally `/<repository-name>/`). The application must not assume it is hosted at `/`.

- Resolve application assets relative to the deployed application base URL, not the domain root.
- Do not hard-code the production hostname into browser modules or corpus records.
- Test both a root-mounted local preview and a project-path deployment.
- Use relative URLs or an explicit build-time base path consistently for scripts, styles, corpus, index and navigation.
- Preserve correct MIME types for JavaScript modules and JSON.
- Do not rely on server rewrites or dynamic routes; use static paths and in-page state unless a deliberate static routing strategy is tested.

## Build and deployment shape

The application entry point and dedicated GitHub Actions Pages workflow now exist. The workflow:

1. Runs on pushes to `main` affecting the assistant application, corpus, contracts, builder or deployment workflow, and supports manual dispatch.
2. Installs pinned build/test dependencies and runs the assistant corpus, Python, browser and cross-runtime parity gates.
3. Builds the canonical corpus and index from the same validated source revision used for the deployment.
4. Builds a static site into a clean output directory, copying only intended public application assets and generated corpus assets.
5. Verifies the deployment artifact contains the expected entry point, corpus, index and manifest; rejects missing or zero-length files.
6. Uploads the artifact with `actions/upload-pages-artifact` and deploys with `actions/deploy-pages`, using the least permissions required (`contents: read`, `pages: write`, `id-token: write`) and the Pages deployment environment.
7. Records the source commit, corpus version and manifest hash in the published build metadata.

The corpus validation workflow remains independently useful and must not be replaced by deployment. Deployment must not run merely because a documentation-only change was made.

## Data and trust boundaries

- The site and its published corpus assets are public. Do not put secrets, private case material, visitor submissions or personal narratives in the repository or deployment artifact.
- Search queries remain in browser memory and are not sent to a server. Do not add analytics, telemetry, remote logging, hosted inference, accounts or conversation storage without a separately reviewed decision.
- Static hosting does not make the corpus authoritative. Every result and provision view must preserve source, legal-review and temporal status from the canonical corpus.
- No browser UI may describe experimental, unreviewed material as verified or current law.
- The current seed remains experimental, not independently legally reviewed and not currentness-certified. Public deployment of a functioning assistant remains blocked until the legal review and source-readiness gates are satisfied. A technical preview, if later authorised, must make the limitations conspicuous and must not invite reliance.

## Explicitly deferred

This decision does not select a model/runtime, domain name, custom domain, branch-based publishing, or a user-facing release date. The initial application is intentionally framework-free. The first static entry point, build script, artifact tests and Pages workflow have now been added. Browser-level end-to-end testing under a project-path HTTP mount, repository Pages configuration and visual/accessibility review remain outstanding.

## Acceptance criteria for the eventual deployment

- Works at the GitHub Pages project-site path, not only at domain root.
- Browser assets and generated corpus/index load from the deployed origin and correct base path.
- Search and provision resolution operate without a server-side query endpoint.
- Deployment artifact is reproducible from a pinned toolchain and traceable to source revision and corpus manifest.
- CI fails closed on missing assets, integrity mismatch, unsupported contract versions or failed browser/parity tests.
- No release claim exceeds the corpus's legal-review and temporal evidence status.


## Implementation record — 22 December 2026

The initial static application is in `assistant/site/`:
- `index.html` and `styles.css` provide a responsive search and provision-detail interface.
- `app.mjs` calls the existing browser search client, renders search hits, exact canonical provision text, source links, legal events and known limitations. Text from the corpus is inserted as text, not interpreted as HTML.
- `build_site.py` regenerates the corpus, index and manifest from the same checkout, copies only the application/client assets and rejects missing or empty output files.
- `tests/test_build_site.py` checks the artifact and guards against root-absolute asset paths.
- `.github/workflows/assistant-pages.yml` runs corpus, search/resolver, static artifact, browser, parity and benchmark gates before deploying the artifact.

The first deployment additionally requires the repository's Pages publishing source to be set to **GitHub Actions**. A successful workflow run is required before claiming that the public site is deployed. The application remains a search-and-source interface; it is not a generative legal chatbot.


## Browser preview scope and empty-result behaviour — superseded 22 December 2026

The initial three-provision preview was an interim implementation and was not adequate for the intended assistant. It has been superseded by the full-Act comparison corpus described below. The production-clearance message remains a governance warning, not a retrieval-disable condition.


## Full-Act comparison corpus integration — 22 December 2026

The site build now defaults to `assistant/corpus/seed/dva-full-act-comparison.json`, containing 52 searchable provision-version units: enactment particulars/long title, preamble, arrangement of sections, all numbered sections in the 3 April 2024 SAFLII comparison (including inserted sections), and the Schedule. Sections 2A, 2B and 3A retain their separately source-collated enacted wording and commencement records; 14 units remain comparison-only records; 12 insertion records, 16 substitution records and 10 original-enactment provisions/subsections now carry separate source-linked version and commencement data where established.

The UI no longer describes the preview as a three-provision tranche. Initial load lists the Act units; a zero-hit message says that no lexical match was found in the indexed Act corpus. The production-clearance message remains visible but does not disable search.

**Critical source boundary:** the SAFLII transcription is a secondary comparison updated 3 April 2024, not an official promulgated instrument or certified consolidation. The A1 master collation ledger remains open. Amendment markup, page-image comparison and provision-specific effective intervals are not complete across the Act. Those comparison-derived records therefore carry unknown commencement/currentness and explicit limitations; the corpus remains experimental, unreviewed and uncertified. Full-Act search coverage is not a legal approval or currentness claim.


## Successful full-Act deployment — 22 December 2026

Pages workflow [51047112168](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51047112168) completed with both `validate-and-build` and `deploy` successful. The deployed artifact was built from source revision `7ffb5f93761cba897a3eb07e8a60a1298a0672fb`; corpus version `0.2.0`; 37 provisions; manifest SHA-256 `7b6887a3e6a895980b3edc480223aa479f29a554c4af9dda29e4257c18b3c030`. Public project URL: https://zharia.github.io/legal-za-domestic-violence-act/ . The workflow's artifact checks and deployment action passed. A separate live browser smoke test was not available in this execution environment; visual verification remains distinct from CI/deployment success.


## Current deployment — 23 December 2026

Exact-head Pages workflow [51349410962](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51349410962) completed successfully from `main`, source revision `715e988f5b7b22e9c8d80252b926cdf7343711f5`. Corpus validation passed; the browser suite passed all 26 Chromium acceptance checks; the Pages deployment job succeeded. The deployed corpus contains 38 provision-version units, 13 source records and 14 legal events. This deployment includes the section 15 and 16 whole-section substitution versions, the section 17 base/paragraph overlay split, and the corrected 18A/18B collation provenance. It does not certify the full Act, currentness, or independent legal review.


## Current deployment — 23 December 2026 (section 10 lineage)

Exact-head Pages workflow [51350657314](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51350657314) completed successfully from `main`, source revision `9430aeed3d54b241c1b282f3062189cb980cbf34`. Corpus validation passed; all 27 Chromium acceptance checks passed; the Pages deployment job succeeded. The deployed corpus contains 39 provision-version units, 16 source records and 16 legal events. This increment splits section 10(1)–(2), substituted by Act 14 of 2021 section 16 and commenced 14 April 2023, from retained section 10(3), text-checked against the original Act and effective from 15 December 1999 under Proclamation 97. It retains the separate section 17 base/paragraph overlay versions and prior source-provenance improvements. This is not a certification of the entire Act's currentness or independent legal review.


## Current deployment — 23 December 2026 (sections 12 and 13 lineage)

Exact-head Pages workflow [51352010118](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51352010118) completed successfully from `main`, source revision `5599c1b2ecaa0429dc473b43bae78ded9499ac1f`. Corpus validation passed; all 28 Chromium acceptance checks passed; the Pages deployment job succeeded. The deployed corpus contains 41 provision-version units, 20 source records and 20 legal events. Sections 12 and 13 are now split between the Act 14 of 2021 substituted subsections and their original retained subsections, with separate 2023 and 1999 commencement events. The section 13 operative version excludes the bracketed deletion “forthwith” and uses the enacted “must be effected immediately”. The deployment retains the section 10 and 17 lineage splits and previous source provenance improvements. This does not certify full Act currentness or independent legal review.


## Current deployment — 23 December 2026 (section 11 lineage)

Exact-head Pages workflow [51353399050](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51353399050) completed successfully from `main`, source revision `f9512103cfe134f02faebe4d8e3cd5bca022ef8`. Corpus validation passed; all 29 Chromium acceptance checks passed; the Pages deployment job succeeded. The deployed corpus contains 42 provision-version units, 22 source records and 22 legal events. Section 11 is now split between retained subsection (1), the original attendance rule, and substituted subsection (2), the publication prohibition. Their separate original-Act/Proclamation 97 and Act 14/Proclamation R.117 commencement histories are exposed. The deployment retains the section 10, 12 and 13 splits and the section 17 paragraph overlay. This is not a certification of full Act currentness or independent legal review.


## Current deployment — 23 December 2026 (section 14 original version)

Exact-head Pages workflow [51355203757](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51355203757) completed successfully from `main`, source revision `c163ec94d24493a08e5cb6551c2929ea334eddaa`. Corpus validation passed; all 30 Chromium acceptance checks passed; the Pages deployment job succeeded. The deployed corpus contains 42 provision-version units, 23 source records and 23 legal events. Section 14 is now a separately versioned original-enactment provision with a text-checked source record, original Gazette locator and Proclamation 97 commencement event (15 December 1999). The deployment retains the prior section 10–13 subsection splits, section 17 paragraph overlay and source-linked versions for sections 15, 16, 18A and 18B. This does not certify the entire Act's currentness or independent legal review.


## Current deployment — 23 December 2026 (section 9 substitution)

Exact-head Pages workflow [51356929851](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51356929851) completed successfully from `main`, source revision `effb22a7163464b840d730bbec03a524e74001d0`. Corpus validation passed; all 31 Chromium acceptance checks passed; the Pages deployment job succeeded. The deployed corpus contains 42 provision-version units, 24 source records and 24 legal events. Section 9 is now represented as the complete substitution under Act 14 of 2021 s 15, effective 14 April 2023. Its source record links the official Gazette and the section-specific collation; the targeted audit visually inspected amended page images and corrected s 9(1)(a)–(b) to preserve the distinct related-person category. The deployment retains the section 10–14 lineage records and earlier provision-version improvements. This does not certify the entire Act's currentness or independent legal review.


## Current deployment — 23 December 2026 (sections 7 and 8 version histories)

Exact-head Pages workflow [51369979734](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51369979734) completed successfully from `main`, code revision `8d403a5437de925e83514deaee2230103857d347`. Corpus validation passed; all 33 Chromium acceptance checks and 31 accessibility states passed; reviewer-workbench browser acceptance passed for 400 cases; the Pages deployment job succeeded. The deployed corpus contains 52 provision-version units, 31 source records and 36 legal events. Section 7 now has seven subsection-level version units; section 8 has five. Exact subsection references resolve to their relevant version records. Thirty-five units have known effective-from dates; 17 remain unknown/not-applicable, including the explicitly uncommenced s 6A. This is not independent legal review or a certification of currentness.


## Current deployment — 23 December 2026 (section 6 version)

Exact-head Pages workflow [51371326925](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371326925) completed successfully from `main`, code revision `f40caa5923e694cc6fb7f2360b2e3d79f5b68348`. Corpus validation passed; all 34 Chromium acceptance checks and 32 accessibility states passed; reviewer-workbench browser acceptance passed for 400 cases; the Pages deployment job succeeded. The published corpus contains 52 provision-version units, 32 source records and 37 legal events, of which 36 units have known effective-from dates. Section 6 is represented by the complete Act 14 of 2021 s 11 substitution, linked to its source-image-checked Gazette collation and Proclamation R.117 commencement. Sections 7 and 8 retain their separate amended/retained version histories. This is not independent legal review or a certification of currentness.


## Current deployment — 23 December 2026 (section 2 paragraph history)

Exact-head Pages workflow [51373498592](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51373498592) completed successfully from `main`, code revision `0b59027de2f36c5f7eadd16b7e09b75baaae3b91`. Corpus validation passed; all 35 Chromium acceptance checks and 33 accessibility states passed; reviewer-workbench browser acceptance passed for 400 cases; the Pages deployment job succeeded. The published corpus contains 54 provision-version units, 35 source records and 40 legal events, with 39 units carrying known effective-from dates. Section 2(a) and (b) are linked to the original Act and Proclamation 97; substituted paragraph 2(c) is linked to Act 14 of 2021 s 3 and Proclamation R.117. The browser and Python search engines now resolve explicit alphabetic paragraph references. This is not independent legal review or a certification of currentness.


## Current deployment — 23 December 2026 (section 4 version)

Exact-head Pages workflow [51377931497](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377931497) completed successfully from `main`, code revision `cc0fcf9ad2270183160c818213a1b6912a31ede9`. Corpus validation passed; all 37 Chromium acceptance checks and 35 accessibility states passed; reviewer-workbench browser acceptance passed for 400 cases; the Pages deployment job succeeded. The published corpus contains 54 provision-version units, 37 source records and 42 legal events, with 41 units carrying known effective-from dates. Section 4 is linked to the full Act 14 of 2021 s 7 substitution and Proclamation R.117 commencement. The deployment also includes source-linked section 2 and 3 histories and the prior section 6–8 version splits. This is not independent legal review or a certification of currentness.
