# Browser-based legal assistant — repository and source baseline

**Audit date:** 22 December 2026  
**Workstream:** Optional browser-local DVA assistant  
**Sprint:** 0 — repository and delivery reconnaissance  
**Status:** Reconnaissance complete on the evidence inspected; full recursive tree inspection remains a verification limitation.

## 1. Repository shape and integration finding

The inspected repository configuration identifies a Lean 4/Lake formalisation project, not an existing browser application:

- `lakefile.lean` declares the `DomesticViolence` Lean library and the `dvaFormalisation` executable. It declares no web application or JavaScript package.
- `lean-toolchain` pins `leanprover/lean4:v4.19.0`.
- `Makefile` exposes only `setup`, `build`, `run`, `verify` and `clean` Lake targets.
- `README.md` documents the Lean model, source corpus, Make targets and Lean verification. It does not identify a browser UI, frontend entry point or static-site deployment.
- The inspected `.github/workflows/lean.yml` installs the pinned Lean toolchain, checks whitespace/proof-hole tokens, runs `lake update`, `lake build` and `lake exe dvaFormalisation`. It is a Lean workflow, not a frontend build/deployment workflow. Documentation changes on pushes also trigger this workflow.
- Repository-scoped searches for common frontend entry/configuration files and dependencies (including `index.html`, `package.json`, Vite and Astro configuration) returned no matches.

**Integration decision:** do not assume an existing web application, add assistant UI code to Lean modules, or introduce a second framework before a complete local tree review. The assistant remains a separate static/browser application layer as specified. A future implementation must choose its integration/deployment location from an actual checkout and preserve the existing Lean project unchanged.

**Inspection limitation:** the GitHub connector exposed the repository metadata and the relevant named files/search results, but not a complete recursive tree listing in this audit. A direct clone from the execution environment was unavailable because outbound DNS/network access failed. Accordingly, the conclusion is that no frontend/deployment surface was found in the inspected configuration and indexed searches—not an assertion that every path in the repository was exhaustively enumerated. Reconfirm the tree before creating frontend build files.

## 2. Governing project boundaries

The repository's `AGENTS.md`, `docs/COMPLETION_SPECIFICATION.md` and `docs/OUTSTANDING_WORK_CHECKLIST.md` make the DVA formalisation the primary project and impose a strict source-first legal work order. The assistant is a separately user-directed optional application layer; it must not displace or be counted as progress on A1–A5 or the Lean formalisation.

Consequences for this workstream:

- Do not change Lean declarations, legal interpretations, the controlling legal checklist or the primary formalisation priority as part of assistant work.
- Do not treat the existence of a Lean predicate, source note or successful build as legal verification for assistant content.
- Use the statutory source records as provenance evidence; never treat the 3 April 2024 SAFLII consolidation Markdown as an authoritative current consolidation.
- Keep principal Act text, amending Acts and commencement proclamations as distinct source instruments.
- Keep delegated instruments out of the first corpus tranche unless a specific provision requires them and their source status is verified.
- Preserve unknown effective-end dates as unknown. A null end date must not be interpreted as proof that a provision remains in force indefinitely.
- Keep assistant release, corpus status and Lean completion status separate.

## 3. Existing source assets and suitability

| Asset | What it establishes | Assistant-corpus disposition |
|---|---|---|
| `source/domestic-violence-act-116-of-1998.md` | SAFLII comparison text updated to 3 April 2024; explicitly not the original promulgated Act or a certified consolidation. | Comparison aid only. Never ingest as a verified operative text source by itself. |
| `source/sections-2a-2b-exact-gazette-collation.md` | Act 14 of 2021 s 4 insertion; full enacted text for DVA ss 2A and 2B; GG 45824 printed pp. 18 and 20; source-image inspection and transcription comparison recorded; commencement 14 April 2023 under Proc R.117/2023. | Suitable source-collated candidate seed records. Not independently legally reviewed; later supersession/currentness is not comprehensively certified. |
| `source/section-3a-exact-gazette-collation.md` | Act 14 of 2021 s 6 insertion; full enacted text for DVA s 3A; GG 45824 printed p. 22; source-image inspection and transcription comparison recorded; commencement 14 April 2023 under Proc R.117/2023. | Suitable source-collated candidate seed record with the same legal-review/currentness limitation. |
| `source/sections-2a-2b-reporting.md` | Supporting source/model boundary record for the distinct functionary and adult reporting regimes. | Context for review; not a substitute for the enacted text or source record. |
| `source/section-1-functionary-definition.md` | Targeted definition and qualification-route audit linked to ss 2A and 18B. | Cross-reference only. Do not import unresolved section 18B directive content. |
| `source/SOURCE_CURRENCY_AUDIT_2026-12-19.md` | Targeted official-source refresh and dated amendment/commencement summary; explicitly not a complete Gazette-currency certificate or independent legal opinion. | Use to identify risks and dates, not as a blanket currentness certification. |
| `source/instruments/2023-2026-instruments.md` and delegated-instrument register | Selected delegated/operational instruments and evidence boundaries. | Excluded from initial DVA-only seed unless a specific legal dependency is approved and source-verified. |

### Candidate seed tranche

The first candidate tranche is **DVA sections 2A, 2B and 3A**, because each has a dedicated exact Gazette collation with full inserted wording, a primary Gazette locator and an identified commencement instrument. This is a bounded source-provenance choice, not a claim that the provisions or their later legal history have received independent legal review.

For each candidate provision:
- insertion authority: Domestic Violence Amendment Act 14 of 2021, GG 45824, 28 January 2022;
- commencement authority: Proclamation R.117 of 2023, GG 48419, 14 April 2023;
- effective-from date: 14 April 2023;
- effective-to date: **unknown/not established in this tranche**;
- legal review: not independently reviewed;
- currentness: not certified by a complete Gazette-currency audit.

The seed must not answer “is this provision currently in force?” affirmatively for a date beyond the evidence. It may explain the enacted text and verified commencement event while explicitly exposing the unresolved end/currentness boundary.

## 4. Build and CI constraints

The existing build remains `lake update`, `lake build` and `lake exe dvaFormalisation`. The existing workflow is not an assistant test workflow. Its push path filter includes `docs/**`, so documentation-only commits may trigger the Lean workflow; this does not validate assistant data or UI.

No JavaScript runtime, frontend package manager, static-site generator, test runner, deployment target or assistant build command has been established by the inspected files. Do not invent CI checks for tools that are not installed. Sprint 0 has not established whether the repository has GitHub Pages or another static deployment configured elsewhere.

## 5. Sprint 0 disposition

**Completed on bounded evidence:** project/toolchain identification; inspected build and workflow; absence of a surfaced frontend integration contract; legal scope and source-authority constraints; candidate first source tranche; known currentness/legal-review limitations.

**Remaining verification limitation:** confirm the complete repository tree and hosting/deployment settings from a local checkout or an exhaustive repository-tree API before creating or wiring frontend assets.

**Sprint 1 entry:** the source-collated candidate tranche can be used to define the corpus contract and fixture, but cannot be labelled legally reviewed or current. The schema and seed data must encode that limitation rather than erase it.


### Superseding corpus scope decision — 22 December 2026

The original three-provision candidate tranche remains useful as a record of exact source collation for ss 2A, 2B and 3A, but it is no longer the browser assistant's default corpus. The assistant now builds from `assistant/corpus/seed/dva-full-act-comparison.json`, which covers 38 searchable units across the full Act structure in the repository's SAFLII comparison transcription. This changes retrieval coverage only; it does not close A1 or convert the secondary transcription into an authoritative consolidation. The source review and legal-currentness limitations above continue to apply.
