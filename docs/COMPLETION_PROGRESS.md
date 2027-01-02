## U-372 — multiline proof-shortcut scan gap closed — 2 January 2027

**Status:** ACCEPTED — exact-head full CI [53345609531](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53345609531) passed at `d9df91cb69210f5ffc414fe16f8aef5e58716d1a`, including proof-shortcut rejection, pinned toolchain/Lake resolution, full Lean build and executable model inventory.

### Finding

The workflow's prior expression detected `by trivial` and `by assumption` only when the tactic followed `by` on the same line. It missed tactic invocations on subsequent tactic lines and after semicolon sequencing. The active source contained 26 such `trivial` invocations: three in `DVAActOnly/Section18BDirectives.lean`, one in `DVAActOnly/Section18BPublicEducationComplaintSubjects.lean`, and 22 in `DVAActOnly/Section5BProviderRegisterAndCosts.lean`.

### Correction

- Replaced all 26 `trivial` tactic invocations with explicit `True.intro` constructions or explicit elimination from `False`.
- Preserved the existing predicates, fixtures, statutory conditions and negative regressions; this is proof-script hygiene, not a change in legal semantics.
- Strengthened `.github/workflows/lean.yml` to detect shortcut tactics at the beginning of tactic lines and after sequencing/branch separators, in addition to same-line `by` forms.
- Verified the three affected Lean modules contain zero remaining `trivial` or `assumption` tokens at the accepted code head.

### Acceptance boundary

U-372 closes the identified CI scanner blind spot and the 26 proof-script occurrences. It does not close Batch 16E globally: the whole-core semantic-vacuity, unused-fact, disconnected-metadata, duplicate-declaration and reachability audit remains open. Batch 16A–16F remains **0/6 globally accepted**. No A5 or statutory interpretation count changes.

# Current execution checkpoint — 2 January 2027

**Last verified baseline before this documentation reconciliation:** `main` at `3b548c42af78be6c43ce15c3bad11f009f43b465`; exact-head CI [53344923330](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53344923330) passed. The run executed the DVA-only import boundary, pinned Lean/Lake setup, whitespace and proof-hole checks, full Lean build and executable model inventory. This documentation/source-record batch requires its own exact-head CI before acceptance.

## Source-gate position

| Gate | Current disposition | Remaining work |
|---|---|---|
| A1 — current Act source evidence | **Technical source-evidence closure recorded 1 January 2027** | Independent legal review remains external; do not reopen completed collations absent a specific discrepancy. |
| A2 — amendment chronology/version index | **Complete within the identified five-amending-Act corpus** | Intervals not established by permitted enacted text remain explicitly unresolved. |
| A3 — commencement/currency | **Blocked where permitted Act text supplies no commencement date** | U-055 / s 6A and other proclamation-dependent intervals remain unresolved. No proclamation may be imported as proof. |
| A5 — section 1 definitions | **50/52 per-occurrence dispositions accepted** | U-083 close relationship and U-078 harassment remain qualified legal-interpretation holds. |
| Section 1 detailed semantic tranche | **184/184 accepted** | This is not the whole-Act U-157 acceptance gate. |

A1's technical closure is supported by the 35-component / 49-operation provision-version register, targeted Gazette page-image coverage, consolidated discrepancy register and 720/720 B1 source-path map. A2's source chronology and provision-version indexing are complete within the identified corpus. A3 is not an invitation to search excluded proclamations: commencement dates absent from the permitted Act/amending-Act text remain unresolved. The only commencement date established by that corpus is s 19A's publication commencement on 28 January 2022.

## Quantified position

| Workstream | Accepted / inventoried | Outstanding | Acceptance meaning |
|---|---:|---:|---|
| A5 definition candidates | 52/52 inventoried | 0 inventory gaps | Candidate inventory only. |
| A5 per-occurrence dispositions | **50/52 (96.15%)** | **2/52** | U-083 and U-078 remain legally unresolved. |
| Section 1 detailed semantic tranche | 184/184 | 0 | Bounded semantic/proof/test tranche accepted. |
| Section 1 structural mapping | 185/185 | 0 | Structural mapping, not legal approval. |
| Whole-Act source-path mapping | 720/720 | 0 mapping gaps | U-157 substantive predicate/proof/test and reverse assurance remains open. |
| ActRule inventory | 93/93 | 0 inventory gaps | Inventory, not whole-Act semantic acceptance. |
| Prescribed-use inventory | 72/72 | 0 inventory gaps | Per-use consumer/proof/reverse assurance remains open. |
| Batch 16A–16F global assurance | 0/6 | 6 packages | No global sweep has been accepted. |

These denominators overlap and measure different deliverables. **No aggregate completion percentage is claimed.**

## Remaining work — ordered execution queue

1. **U-157 / whole-Act semantic acceptance:** substantiate each operative nested source unit's forward and reverse route to an active DVA predicate, positive/negative/boundary proof and regression test, or record a reasoned non-formalisation. Structural IDs and 720/720 source paths are not semantic acceptance.
2. **Batch 16A–16F:** complete all six global sweeps: actor/protected-person continuity; order/court/proceeding continuity; incident/communication/document chronology; statutory alternatives and conditionality; semantic vacuity/unused facts/reachability; correction and reverse traceability. Bounded U-158–U-246 fixes do not close these global packages.
3. **A5 legal holds:** obtain qualified interpretations for U-078 (harassment belief-scope) and U-083 (close-relationship criteria). Preserve represented alternatives until determination.
4. **Other interpretation holds:** U-056 transitional applicability; U-076 s 15(2)(c)–(d) cross-reference anomaly; U-096 s 18(1) authorisation proviso; U-177 s 6(5) common-actor question; U-299 s 6(3)(b) witness scope.
5. **Commencement/effective intervals:** retain U-055 / s 6A and other Act 14/2021 s 28(1) boundaries as unresolved where the permitted enacted text does not supply the date. Do not import proclamations or infer commencement.
6. **Independent legal review:** obtain qualified independent South African legal review. This external gate cannot be self-certified by engineering or CI.
7. **Final reconciliation:** synchronise controlling documents, inspect remaining issues, run exact-HEAD CI and verify no contradictory current-status claims.

## Scope and execution controls

The sole legal subject is the current operative Domestic Violence Act 116 of 1998 and only those provisions of amending Acts that amend it. Regulations, forms, directives, other statutes, case law and operational instruments remain excluded; external references stay uninterpreted where necessary. Preserve historical execution records but do not treat stale checkpoints as current. Work directly on `main`; no branch or PR is authorised or required.

**Project status: IN PROGRESS — NOT COMPLETE.** A successful build proves compilation and configured CI gates, not complete legal fidelity or independent legal acceptance.

**Controlling records:** [execution status](EXECUTION_STATUS_2027-01-02.md) · [current Act checklist](CURRENT_ACT_COMPLETION_CHECKLIST.md) · [quantified ledger](QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md) · [whole-Act aggregate plan](WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md) · [active handoff](ACTIVE_EXECUTION_HANDOFF.md).

---

## U-371 — section 6(3)(b) witness-scope alternatives formalised — 2 January 2027

U-299 now has two explicit candidate interpretations: the section 1 defined-term reading and an ordinary-relational reading. The latter uses typed witness evidence with separate witness and respondent identities, binds the request to the same witness, and binds the evidence to the respondent in the proceeding. It does not require the witness to be the proceeding complainant. The relationship conclusion remains opaque; no external relational test is imported.

Positive/negative regressions cover a distinct witness, requester-identity mismatch, respondent-identity mismatch, absent relationship evidence, and rejection of the ordinary constructor under the defined-term interpretation. The section 1 reading remains the provisional compatibility default. Active-core theorems and Main inventory output expose both alternatives.

Exact-head full CI [53342301075](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53342301075) passed all stages, including the 408-target Lean build and executable model inventory, at code head `4d76ebea67c5bc45f10c687f9040456a27f1bfb1`.

**U-299 remains OPEN** for qualified South African legal interpretation. A5 remains 50/52; U-083 and U-078 remain open. Batch 16A–16F global acceptance remains 0/6.

## U-365 — clerk paragraph/role reconciliation — 2 January 2027

U-365 maps all 31 U-342 occurrences to exact DVA subsection/paragraph families and distinguishes office definition, actor, recipient, service-agent alternative and directive-subject roles. Existing B1 source collations are reused. The external Magistrates' Courts Act s 13 appointment qualification and Act 14/2021 s 2 effective interval remain open; A5 remains **50/52 accepted; 2/52 open**.



## U-364 — child paragraph-level source reconciliation — 2 January 2027

U-364 maps the U-341 locator groups to exact statutory paragraphs and existing B1 Gazette collation records, preserving the distinction between the singular-substring and plural-form search classes. The Preamble, s 1 definition parents, ss 2A–2B, ss 4–5, s 7(5)(c)/7(6), s 18B(2) and s 19(1)(c) are explicitly classified. It does not claim new Gazette image review or establish the Act 14/2021 s 2 effective interval. A5 remains **50/52 accepted; 2/52 open**.

# Current checkpoint — 2 January 2027, 19:05 SAST

**Controlling status:** `docs/EXECUTION_STATUS_2027-01-02.md`. Repository HEAD `aa26272d8843361c6124fa6745c2504a67fd2f72`; exact-head full CI [53327152110](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53327152110) passed all gates, including full Lean build and executable model inventory.

**Current A5:** 50/52 accepted (96.15%); 2/52 remain open (U-083 close relationship; U-078 harassment). The residual secondary index records 16 raw locator hits, not a legal denominator. Prescribed-use inventory 72/72; section 1 detailed semantic tranche 184/184; structural mapping 185/185; whole-Act source-path mapping 720/720; ActRule inventory 93/93. Batch 16A–16F global acceptance 0/6. U-157 substantive reverse acceptance, remaining interpretation/commencement holds and independent qualified South African legal review remain open.

> This checkpoint supersedes older progress headers below. Historical entries are retained for audit chronology and must not be read as current status.

---

# Execution update — 2 January 2027, 18:08 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **43/52 (82.69%)**.
- Remaining term dispositions: **9/52 (17.31%)**.
- Raw singular exact-string discovery hits across the remaining terms: **185** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open at the whole-Act level.

## U-359 — prescribed 67-occurrence / 72-use-site A5 closure — ACCEPTED

U-359 reconciles all 67 literal hits on 64 lines to the 72 distinct operative use-site inventory, including event/matter identity bindings, exact-length/no-duplicate/completeness proofs and the explicit s 19 non-consumer dispositions. External regulation contents and forms remain opaque.

Source: `source/a5-u359-prescribed-67-occurrence-72-use-site-a5-closure-2027-01-02.md`. A5 advances to **43/52 accepted; 9/52 open**.

# Execution update — 2 January 2027, 18:06 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **41/52 (78.85%)**.
- Remaining term dispositions: **11/52 (21.15%)**.
- Raw singular exact-string discovery hits across the remaining terms: **326** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-357 — protection order 88-occurrence A5 closure — ACCEPTED

U-357 accepts the U-338 occurrence disposition: all 88 hits are accounted for (8 TOC, 79 operative DVA sections and 1 Schedule/Laws Amended). The s 5 interim-order versus s 6 final-order distinction and same-order identity are preserved. The s 6A occurrences are classified as text without inferring commencement or repository operation.

Source: `source/a5-u357-protection-order-88-occurrence-a5-closure-2027-01-02.md`. A5 advances to **41/52 accepted; 11/52 open**.

# Execution update — 2 January 2027, 18:04 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **40/52 (76.92%)**.
- Remaining term dispositions: **12/52 (23.08%)**.
- Raw singular exact-string discovery hits across the remaining terms: **414** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-356 — respondent 108-occurrence A5 closure — ACCEPTED

U-356 classifies all 108 operative respondent hits across 17 sections. Every section is cross-reconciled to its admitted B1 primary-source collation and a DVA-only consumer/role disposition. The mapping preserves the distinctions between respondent, complainant, applicant, support person and third-party actor, including order, warrant, weapon, custody, service, fee and territorial identities.

Source: `source/a5-u356-respondent-108-occurrence-a5-closure-2027-01-02.md`. A5 advances to **40/52 accepted; 12/52 open**. Protection-order per-occurrence closure remains staged.

# Execution update — 2 January 2027, 18:02 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **39/52 (75.00%)**.
- Remaining term dispositions: **13/52 (25.00%)**.
- Raw singular exact-string discovery hits across the remaining terms: **522** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-355 — complainant 210-occurrence A5 closure — ACCEPTED

U-355 accounts for all 210 hits: two TOC headings, 94 s 1 definition hits, 112 operative DVA-section hits and two Schedule/Laws Amended hits. The 112 operative uses are classified by section and consumer type, distinguishing identity-bound individual complainants from attendee, directive-subject and recipient-category uses.

Source: `source/a5-u355-complainant-210-occurrence-a5-closure-2027-01-02.md`. A5 advances to **39/52 accepted; 13/52 open**. Respondent and protection-order per-occurrence closure remain staged.

# Execution update — 2 January 2027, 18:00 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **38/52 (73.08%)**.
- Remaining term dispositions: **14/52 (26.92%)**.
- Raw singular exact-string discovery hits across the remaining terms: **732** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-354 — member of the South African Police Service eleven-occurrence A5 closure — ACCEPTED

U-354 maps all eleven exact occurrences across s 1, s 2, s 2A, s 3A, s 4A, s 8, s 9, s 18 and s 18B. It preserves same-member identity through the s 4A and s 8 consumers and keeps SAPS membership, peace-officer and functionary roles distinct. The external SAPS Act membership test remains opaque.

Source: `source/a5-u354-saps-member-eleven-occurrence-a5-closure-2027-01-02.md`. A5 advances to **38/52 accepted; 14/52 open**.

# Execution update — 2 January 2027, 17:59 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **37/52 (71.15%)**.
- Remaining term dispositions: **15/52 (28.85%)**.
- Raw singular exact-string discovery hits across the remaining terms: **743** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-353 — residence 29-occurrence A5 closure — ACCEPTED

U-353 maps all 29 literal occurrences across s 1, s 3A, s 4A, s 7 and s 13. It preserves the natural-person-use requirement, private/shared/general residence distinctions, and each section's property identity. The separate U-083 close-relationship interpretation hold remains open.

Source: `source/a5-u353-residence-29-occurrence-a5-closure-2027-01-02.md`. A5 advances to **37/52 accepted; 15/52 open**.

# Execution update — 2 January 2027, 17:57 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **36/52 (69.23%)**.
- Remaining term dispositions: **16/52 (30.77%)**.
- Raw singular exact-string discovery hits across the remaining terms: **772** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-352 — third-party actor five-occurrence A5 closure — ACCEPTED

U-352 maps all five s 1 literal hits to the six canonical parent/child source units. The outsider, respondent-nexus and actor-conduct limbs remain cumulative; their internal OR alternatives are preserved. Six relationship routes are identity-bound to the same complainant/actor pair, and downstream attribution preserves complainant, respondent and actor identity.

Source: `source/a5-u352-third-party-actor-five-occurrence-a5-closure-2027-01-02.md`. A5 advances to **36/52 accepted; 16/52 open**. The separate U-083 close-relationship interpretation hold remains open.

# Execution update — 2 January 2027, 17:55 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **35/52 (67.31%)**.
- Remaining term dispositions: **17/52 (32.69%)**.
- Raw singular exact-string discovery hits across the remaining terms: **777** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-351 — “this Act” 39-occurrence referent closure — ACCEPTED

U-351 classifies all 39 literal hits: 36 references to the DVA itself, two references to the Protection from Harassment Act within the Laws Amended material, and one non-operative repository-header metadata hit. It preserves the s 1 inclusion of regulations and does not invent a domain predicate for a generic cross-reference.

Source: `source/a5-u351-this-act-39-occurrence-referent-closure-2027-01-02.md`. A5 advances to **35/52 accepted; 17/52 open**.

# Execution update — 2 January 2027, 17:53 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **34/52 (65.38%)**.
- Remaining term dispositions: **18/52 (34.62%)**.
- Raw singular exact-string discovery hits across the remaining terms: **816** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-350 — functionary ten-occurrence A5 closure — ACCEPTED

U-350 classifies all ten literal occurrences: the seven-route s 1 definition, two public-health-official cross-definition references, s 2A designation/reporting/immunity, s 4 on-behalf applications, and s 18B directive/compliance topics. It keeps external professional definitions opaque and distinguishes individual functionary qualification from class-level directive requirements.

Source: `source/a5-u350-functionary-ten-occurrence-a5-closure-2027-01-02.md`. A5 advances to **34/52 accepted; 18/52 open**.

# Execution update — 2 January 2027, 17:51 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **33/52 (63.46%)**.
- Remaining term dispositions: **19/52 (36.54%)**.
- Raw singular exact-string discovery hits across the remaining terms: **826** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-349 — emergency monetary relief two-occurrence A5 closure — ACCEPTED

U-349 maps the s 1 compensation/maintenance definition and the s 7(4) court-order use. It preserves the compensation loss/timing/causation conjunction, seven named categories and open residual scope, together with the maintenance beneficiary/care/duty/pending-proceedings conjunction. The s 7(4) consumer binds the same court and parties and keeps the court's discretion separate from the conditions under which an order may be made.

Source: `source/a5-u349-emergency-monetary-relief-two-occurrence-a5-closure-2027-01-02.md`. A5 advances to **33/52 accepted; 19/52 open**.

# Execution update — 2 January 2027, 17:49 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **32/52 (61.54%)**.
- Remaining term dispositions: **20/52 (38.46%)**.
- Raw singular exact-string discovery hits across the remaining terms: **828** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-348 — electronic communications identity number five-occurrence A5 closure — ACCEPTED

U-348 reconciles the single s 1 definition occurrence and four s 5B occurrences: origin number, assigned-person particulars, and origin-to-complainant-destination transmission indication. It preserves the origin OR destination definition, requires a non-empty technical label, binds the origin label to the assigned person, and binds the destination label to the complainant and the same communication event.

Source: `source/a5-u348-electronic-identity-number-five-occurrence-a5-closure-2027-01-02.md`. A5 advances to **32/52 accepted; 20/52 open**. No external numbering scheme is imported.

# Execution update — 2 January 2027, 17:48 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **31/52 (59.62%)**.
- Remaining term dispositions: **21/52 (40.38%)**.
- Raw singular exact-string discovery hits across the remaining terms: **833** (overlapping term hits; not a unique statutory denominator).
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-347 — electronic communications network four-occurrence A5 closure — ACCEPTED

U-347 classifies all four literal occurrences: two disclosure-route uses (store and link) and the two appearances within the s 1 network definition parent. It preserves the opaque external ECA reference OR the DVA's express computer-system inclusion. The disclosure routes and s 5B host/disclosure consumer retain their network/access and identity requirements.

Source: `source/a5-u347-electronic-network-four-occurrence-a5-closure-2027-01-02.md`. A5 advances to **31/52 accepted; 21/52 open**. External ECA source currency and independent legal review remain separate.

# Execution update — 2 January 2027, 17:43 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **30/52 (57.69%)**.
- Remaining term dispositions: **22/52 (42.31%)**.
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-346 — disability eight-occurrence A5 closure — ACCEPTED

U-346 maps all eight literal occurrences to the DVA disability definition, the care-giver definition, s 2A, s 2B, s 7(4), s 18B(2)(a)–(b) and s 19(1)(c). It makes explicit that the s 2B generic protected-person evidence union covers the disability variant through the DVA protected-person predicate. It distinguishes individual evidence consumers from the s 18B aggregate directive topics.

Source: `source/a5-u346-disability-eight-occurrence-a5-closure-2027-01-02.md`. The moderate/severe threshold, functional limitation and impairment causation remain cumulative; the six impairment domains are alternatives. A5 advances to **30/52 accepted; 22/52 open**.

# Execution update — 2 January 2027, 17:39 SAST

**Current main:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including full Lean build and executable model inventory.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **29/52 (55.77%)**.
- Remaining term dispositions: **23/52 (44.23%)**.
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-345 — communication 105-occurrence audit and A5 closure — ACCEPTED

U-345 closes the 40 singular exact-string “communication” hits and joins them to the broader 105/105 singular/plural line-level audit. It preserves the definition's express harassment-only scope, typed non-electronic/electronic distinctions in harassment paragraphs (c), (d), (h) and (i), and the separate generic s 7 and s 18B contexts. The underlying model and exact-head CI evidence are recorded in `source/a5-u345-communication-105-occurrence-audit-closure-2027-01-02.md`.

A5 advances to **29/52 accepted; 23/52 open**. U-078's separate paragraph (a) interpretation hold remains open and is not resolved by this communication-term closure.

## U-344 — electronic-disclosure parent and three-route A5 closure — ACCEPTED

U-344 closes the single literal s 1 parent occurrence by joining the accepted U-278 parent source mapping, U-318's three child route mappings, U-334's semantic tranche and U-319's electronic-communication consumer. All three routes require a qualifying DVA electronic communications service; store/link additionally require a qualifying DVA network and access capability; the direct consumer binds the same communication identity.

Source: `source/a5-u344-electronic-disclosure-parent-three-route-a5-closure-2027-01-02.md`. Documentation-synchronised exact-head full CI passed for U-318 [53306468780](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306468780), U-334 [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250), and U-319 [53306874492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306874492). A5 advances to **28/52 accepted; 24/52 open**. Global A1 source/effective-interval and independent Act-wide legal-review gates remain open.

# Execution update — 2 January 2027, 17:36 SAST

**Latest verified code head:** `8267d73ea2cd34ee5b16f5d2f5e53c2660635edf`  
**Exact-head full CI:** [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) — passed, including the DVA-only import boundary, whitespace/proof-hole checks, full Lean build and executable model inventory. Subsequent commits in this continuation are documentation-only; no Lean source changed after this verified code head.

## A5 quantified position

- Candidate terms: **52/52 inventoried**.
- Accepted per-occurrence term dispositions: **28/52 (53.85%)**.
- Remaining term dispositions: **24/52 (46.15%)**.
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.

## U-344 — electronic-disclosure parent and three-route A5 closure — ACCEPTED

U-344 closes the single literal occurrence of “disclose by means of an electronic communications service” at s 1(1), line 168, by joining the accepted parent source-unit mapping (U-278), the three child route mappings (U-318), and the parent semantic tranche (U-334).

The exact source parent is `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service`. Its three routes are: (a) send to the intended recipient or another person; (b) store on a qualifying DVA electronic communications network with at least one view/copy/download capability; and (c) send or otherwise make available a link to a stored communication on a qualifying network with at least one such capability. All routes require a qualifying DVA electronic communications service. The active predicate is `DVASection1DisclosureQualifies` in `DVAActOnly/DiscloseByMeansOfElectronicCommunicationsService.lean`; the electronic-communication parent consumes it and binds the same communication identity.

The parent and child source-unit mappings prove the exact three-route image; positive and negative regressions cover send, store, link, qualifying service/network, access capability and stored-communication identity. The source-unit/semantic records report documentation-synchronised exact-head full CI: U-318 [53306468780](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306468780), U-334 [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250), and the electronic-definition consumer tranche U-319 [53306874492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306874492).

- [x] One literal parent occurrence located and reconciled to the current s 1 source unit.
- [x] Three child routes mapped distinctly and exhaustively.
- [x] Common DVA service requirement and route-specific network/access conditions retained.
- [x] Electronic-communication consumer requires the disclosure predicate and same communication identity.
- [x] Positive/negative regressions and exact-head CI evidence recorded.
- [x] External telecommunications-law content remains opaque; no outside definition imported.

**Accounting:** U-344 closes this bounded A5 term. It advances the accepted-term count from **27/52 to 28/52** and the remaining queue from **25/52 to 24/52**. It does not close global A1 source/effective-interval questions or independent Act-wide legal review.

# Execution update — 2 January 2027, 17:34 SAST

**Current main:** `625776455b4a4b613f1d21807af0c1e74e942c9e`  
**Exact-head full CI:** [53317850781](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53317850781) — running; previous code and documentation heads passed full Lean build and executable model inventory.

## Quantified position

- Section 1 detailed semantic units: **184/184 accepted**.
- Whole-Act source-path mapping: **720/720**; ActRule inventory: **93/93**.
- A5 candidate terms: **52/52 inventoried; 38/52 accepted; 14/52 open**.
- Prescribed-use inventory: **72/72**; consumer/proof/reverse-traceability assurance remains open.
- Batch 16A–16F: **0/6 global sweeps accepted**.
- No open GitHub issues or pull requests were found.

## Completed increments in this continuation

### U-340 — capture

Nine literal occurrences mapped to the s 1 definition and 17 DVA-only consumer kinds. The 17-kind inventory now has duplicate-free and exhaustive proofs, active-core projections and executable Main output. Exact-head CI [53317223441](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53317223441) passed. A5 term closure remains blocked by U-082 document-universe/provenance and s 6A repository/directive evidence.

### U-341 — child

Twenty-five singular “child” hits plus four plural-form “children” matches classified across the preamble, s 1 and ss 2A, 2B, 4, 5, 7, 18B and 19. The strict under-18 predicate and distinct consumer roles are preserved. Primary-source paragraph/effective-interval and per-use reverse-traceability gates remain open.

### U-342 — clerk of the court

Thirty-one occurrences mapped across s 1 and ss 4, 4A, 5, 6, 7, 8, 9, 10, 13 and 18A. The two-role clerk/assistant-clerk inventory now has duplicate-free and exhaustive proofs, active-core projections and executable Main output. Exact-head CI [53317295972](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53317295972) passed. Source/version and independent legal review remain open.

### U-343 — close relationship

All four occurrences mapped to the definition parent/conclusion, domestic-relationship paragraph (f), and related-person definition. The shared-residence condition remains specific to domestic-relationship route (f). U-083's interpretation of “with regard to the following criteria” and the terminal “or” remains open.

## Controlling blockers and next work

- U-082: exhaustive capture document-universe/provenance and s 6A repository/directive establishment/availability.
- U-083: qualified legal construction of close-relationship criteria.
- U-078: harassment paragraph (a) scope.
- Other open source/legal holds: U-056, U-076, U-096, U-177 and U-299.
- Complete the remaining A5 25-term per-occurrence queue, the 72 prescribed-use consumer proofs and Batch 16A–16F.
- Resolve source/effective-interval questions using only the permitted Act/amending-Act source corpus.
- Obtain independent qualified South African legal review.

The bounded mappings above do not increase the A5 accepted-term numerator. No legal hold is closed by compilation alone. See the historical execution record below for prior milestones and the controlling task ledger.

---

# Previous recorded execution history

# Execution update — 2 January 2027, 17:30 SAST

## U-343 — close relationship four-occurrence disposition — bounded map recorded; U-083 remains open

U-343 classifies all four literal “close relationship” hits in s 1: the definition parent, its concluding phrase, domestic-relationship paragraph (f), and the related-person definition. It preserves the distinction between the shared-residence condition specific to domestic-relationship route (f) and the related-person alternative, which has no such residence condition. The five criterion source units and their mapping to the active DVA-only model are already recorded.

Source: `source/a5-u343-close-relationship-four-occurrence-disposition-2027-01-02.md`. U-083 remains open for qualified interpretation of “with regard to the following criteria” and the terminal “or”; no legal construction is inferred from the compiling model. A5 remains **27/52 accepted; 25/52 open**.

# Previous execution update — 2 January 2027, 17:27 SAST

## U-342 — clerk 31-occurrence consumer map and role inventory — implementation committed; CI pending

U-342 maps all 31 located “clerk of the court” occurrences across s 1 and ss 4, 4A, 5, 6, 7, 8, 9, 10, 13 and 18A to the existing DVA-only consumer modules. The two statutory roles (clerk and assistant clerk) now have duplicate-free and exhaustive inventory proofs, active-core projections and executable Main output. The external Magistrates' Courts Act s 13 appointment condition remains opaque.

Source: `source/a5-u342-clerk-of-court-31-occurrence-disposition-2027-01-02.md`. Implementation commit: `0eadc9bcf530c9fc1e272ed8ada1635cca6a4cc7`. Exact-head full CI is pending. The A5 term remains open for current-source/version/effective-interval reconciliation and independent legal review; no A5 numerator change is claimed.

# Previous execution update — 2 January 2027, 17:24 SAST

**Current main:** `f9c2fd0a40619caf16b13536d1894f684825f0c2`  
**Exact-head full CI:** [53316869836](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53316869836) — Lean build passed; executable model inventory is running.

## U-340 — capture nine-occurrence disposition — bounded mapping recorded; U-082 remains open

U-340 maps all nine located occurrences to the s 1 definition and the 17 named DVA-only consumer kinds in ss 4, 4A, 5 and 6. Active implementation is in `DVAActOnly/Capture.lean`, `CaptureSourceUnits.lean`, `CaptureConsumers.lean` and the section-specific capture lifecycle modules. The definition binds the stored document to the same qualified repository and requires both directive-provided manner and format; each consumer binds document and clerk identity. Source: `source/a5-u340-capture-nine-occurrence-disposition-2027-01-02.md`.

The bounded occurrence map is accepted, but “capture” is not counted as a closed A5 term: U-082 remains open for exhaustive document-universe/omission-duplication assurance, provenance and s 6A repository/directive establishment/availability evidence. No s 6A commencement or operational fact is inferred.

## U-341 — child 25-occurrence classification — bounded map recorded; source/effective-interval gates remain open

U-341 assigns 25 singular “child” hits plus four “children” inflection matches to the preamble, s 1 definitions and ss 2A, 2B, 4, 5, 7, 18B and 19. The plural forms include one additional operative s 18B(2)(d) child-class use, a preamble occurrence and two opaque external-institution/statute references. The existing DVA-only consumers preserve the under-18 boundary and distinguish child-in-care complainant status, independent s 4(4) application capacity, conditional s 5 investigation and s 7 protection routes, the s 18B class-level obligation and the s 19 child-recipient branch. Source: `source/a5-u341-child-25-occurrence-disposition-2027-01-02.md`.

This is a bounded occurrence classification, not term closure. Exact paragraph-by-paragraph primary-source reconciliation, per-use reverse-traceability acceptance and the Act 14/2021 s 2 effective interval remain open. No external child-law definition is imported.


**Current main:** `c0e9d5a11f4757dbfcca07af5aec01f1af93df97`  
**Exact-head full CI:** pending; preceding exact-head documentation CI [53316869836](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53316869836) passed.

## U-340 — capture nine-occurrence disposition — bounded mapping accepted; U-082 remains open

U-340 assigns all nine located “capture” occurrences to the s 1 definition and the operative s 4, s 4A, s 5 and s 6 consumer families. The existing typed model uses `CaptureQualification`, `IsDvaCapture` and document-specific `DvaCaptureEventEvidence`; section-specific wrappers preserve the statutory event, responsible clerk, document identity and conditional trigger. The definition's manner and format requirements remain cumulative. No universal capture duty or s 6A commencement/operability fact is inferred.

Source record: `source/a5-u340-capture-nine-occurrence-disposition-2027-01-02.md`. The current main head `54b7ca35bf31a6980b8e2a65d80adec315ac442d` passed exact-head full CI [53314133997](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53314133997), including the executable model inventory. This accepts the bounded occurrence map only; the A5 “capture” term remains open under U-082 for complete document-universe/omission-duplication assurance, provenance and s 6A repository/directive establishment/availability evidence. A5 remains **27/52 accepted; 25/52 open**.

# Previous execution update — 2 January 2027, 16:57 SAST

**Latest verified code head:** `161507c27fd289a2d46d2dc7d98b732e8e03bae7`  
**Exact-head full CI:** [53313680974](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53313680974) — **passed**, including DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, full Lean build and executable model inventory.  
**Subsequent documentation heads:** U-339 acceptance and corrected U-336 counts are being verified by their own exact-head CI runs.

## U-339 — accepted

s 5B(8)(a) now requires each provider-register entry to be able to furnish the s 5B(1)(b) information to every court qualifying under the DVA s 1 definition. Section 5B(8)(d) requires register/list availability to every such court, in the prescribed manner and without undue delay. Active-core projections, executable inventory reporting, positive fixtures and negative regressions are present. Source record: `source/u339-s5b8-plural-court-recipient-formalisation-2027-01-02.md`.

The earlier failed runs were caused by incomplete fixture updates and an incorrect projection proof. Those defects were corrected; the successful exact-head run above verifies the final implementation and inventory.

## Quantified outstanding work

| Workstream | Accepted / inventoried | Remaining |
|---|---:|---:|
| Section 1 detailed semantic units | 184/184 | 0 |
| Section 1 structural source/model matrix | 185/185 | 0 mapping gaps; semantic assurance is separate |
| Whole-Act source-path mapping | 720/720 | 0 mapping gaps; stage-1 semantic/proof/test acceptance remains |
| ActRule inventory | 93/93 | 0 mapping gaps; global semantic assurance remains |
| A5 definition candidates | 52/52 inventoried; 38/52 term dispositions accepted | 14 term dispositions open |
| Prescribed-use inventory | 72/72 | 0 inventory gaps; per-use semantic/proof/reverse-traceability acceptance remains |
| Batch 16A–16F | 6/6 packages defined | 6/6 still require whole-Act cross-section acceptance |
| Source/legal holds | 7 named holds | U-056, U-076, U-078, U-083, U-096, U-177 and commencement/source-effective-date questions remain |
| Independent legal review | Not obtained | Qualified South African legal review outstanding |

U-336's 612 raw locator hits are discovery evidence, not a statutory denominator: complainant 210, respondent 108, court 206, protection order 88. Court is closed under the bounded court-definition audit; complainant remains staged; respondent and protection order remain open. U-338 remains staged for protection order: its 88 hits are line-indexed and assigned to section-level consumer families, but per-occurrence primary-source/effective-interval reconciliation and acceptance remain outstanding. U-339 is a bounded consumer-model repair and does not change the A5 numerator.

**Overall project completion is not claimed.** Inventory and structural mapping are not semantic closure. The outstanding counts above are the current quantified work ledger, not a forecast of legal-review effort.


---

# Execution update — 2 January 2027, 16:55 SAST

**Current main:** `161507c27fd289a2d46d2dc7d98b732e8e03bae7`  
**Current exact-head CI:** [53313680974](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53313680974) — in progress at the time of this update.  
**Last fully successful implementation CI:** [53313415045](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53313415045) on `d3fb359cf499e6d24b5fb6bde7315829efca1b3e`; import boundary, whitespace, proof-hole scan, full Lean build and executable model inventory all passed.

## U-339 status and implementation

U-339 closes a previously under-typed defined-term consumer path:
- s 5B(8)(a): provider-register entries now require provider capability to furnish s 5B(1)(b) information to every court satisfying the DVA's current s 1 definition.
- s 5B(8)(d): the register list and amendments are modelled as available to every DVA-qualified court; prescribed manner and no undue delay remain required.
- Active-core projections and executable inventory reporting are present.
- Negative examples reject a provider entry that lacks the universal court capability.

The successful run 53313415045 verified the implementation before the latest additional negative-example-only test commit. The exact current head run 53313680974 must pass before U-339 is marked accepted. Earlier failed runs are superseded by the successful run; they remain in CI history and are not hidden.

## Quantified outstanding work — current ledger

| Workstream | Current accepted/inventoried | Remaining |
|---|---:|---:|
| Section 1 detailed semantic units | 184/184 | 0 |
| Section 1 structural source/model matrix | 185/185 | 0 mapping gaps; semantic assurance is separate |
| Whole-Act source-path mapping | 720/720 | 0 mapping gaps; stage-1 semantic/proof/test acceptance remains |
| ActRule inventory | 93/93 | 0 mapping gaps; global semantic assurance remains |
| A5 definition candidates | 52/52 inventoried; 38/52 term dispositions accepted | 14 term dispositions open |
| Prescribed-use inventory | 72/72 | 0 inventory gaps; per-use semantic/proof/reverse-traceability acceptance remains |
| Batch 16A–16F | 6/6 packages defined | 6/6 still require whole-Act cross-section acceptance |
| Source/legal holds | 7 named holds | U-056, U-076, U-078, U-083, U-096, U-177 and commencement/source-effective-date questions remain |
| Independent legal review | Not obtained | Qualified South African legal review outstanding |

The 612 U-336 raw locator hits are a discovery index only: complainant 210, respondent 108, court 206, protection order 88. They are not a statutory denominator. Court is closed under the bounded court-definition audit; complainant remains staged; respondent and protection order remain open. U-338 remains staged for protection order: 88 raw singular/plural hits, with its per-occurrence disposition and primary-source reconciliation still to be accepted. U-339 is a bounded consumer-model repair and does not change the A5 numerator.

**No overall completion claim is made.** Structural mapping, inventory completion and successful compilation do not establish whole-Act semantic closure or independent legal approval.


---

## U-339 — IMPLEMENTATION REPAIRED; exact-head verification pending

U-336's singular/plural court locator exposed the s 5B(8)(a) and s 5B(8)(d) “courts” consumers. The prior model treated provider capability and list availability as untyped propositions. U-339 now binds:
- each listed provider's s 5B(1)(b) information capability to every DVA-qualified court; and
- provider-register list/amendment availability to every DVA-qualified court.

Implementation: DVAActOnly/Section5BProviderRegisterAndCosts.lean; active-core projections in DomesticViolenceActCore.lean; executable inventory declarations in Main.lean. Source record: source/u339-s5b8-plural-court-recipient-formalisation-2027-01-02.md.

The first exact-head CI [53312713285](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53312713285) built the full Lean project but failed the executable inventory because the new fields were not yet supplied in existing fixtures and the availability projection was incorrectly conjoined as a proposition. These defects were repaired in commits 123be01 and c24dd51. The latest exact-head run [53313077365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53313077365) has passed the full Lean build; executable model inventory is still running. Do not mark U-339 accepted until that run succeeds.

This is a bounded consumer repair, not a new A5 term. Current A5 disposition remains **27/52 accepted; 25/52 open**. U-338's protection-order term remains staged: 88 singular/plural hits, 79 operative section hits, 8 TOC hits and 1 Schedule hit.

## U-337 — STAGED; related-person 20-hit disposition

U-337 enumerates 20 located hits and maps them to the existing s 1, s 7(5), s 8(5), s 9(1) and s 18(1) consumer models. The remaining primary Gazette line-by-line collation and exact-head documentation CI gates are open. U-083 remains unresolved. Source: source/a5-u337-related-person-20-hit-occurrence-disposition-2027-01-02.md. No A5 term count increment: **27/52 accepted; 25/52 open**.

## U-336 — STAGED; four high-volume A5 occurrence locators

U-336 line-indexed complainant (210), respondent (108), court (206) and protection order (88) occurrences in the repository consolidated transcription, with section-level counts and every hit line. Front-matter/TOC and Schedule/Laws Amended hits are separated as non-operative DVA text. The 612 raw hits are not an authoritative or unique denominator. The section-level consumer classification and primary-source reconciliation queue are recorded in `source/a5-u336-high-volume-definition-consumer-classification-2027-01-02.md` and `source/a5-u336-high-volume-occurrence-locator-index-2027-01-02.md`.

U-336 closes court under the existing bounded court-definition consumer closure. Complainant per-occurrence disposition is staged pending exact-head CI; respondent and protection order remain open. The 612 raw hits are discovery locators, not a legal denominator.

## U-336 — STAGED; four high-volume A5 terms

U-336 consolidates the existing DVA-only definition and consumer evidence for complainant, respondent, court and protection order. Source record: `source/a5-u336-high-volume-definition-consumer-classification-2027-01-02.md`. Secondary-index raw hits (210/108/196/83) are discovery locators only, not accepted denominators. U-336's high-volume term family is now closed: complainant U-355 (210/210), respondent U-356 (108/108) and protection order U-357 (88/88); the court term was already closed separately. Full code-head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed. Current A5 term disposition is **41/52 accepted; 11/52 outstanding**.
## A5 per-occurrence closure — U-335 inventory

The 184-node section 1 semantic audit is complete, and the distinct A5 per-occurrence audit remains active. The 52-term candidate inventory is complete; **41/52 terms have accepted bounded per-occurrence dispositions and 11/52 remain open**. The remaining 11 are enumerated with existing evidence and required closure in `source/a5-remaining-11-term-occurrence-closure-register-2027-01-02.md`.

The secondary consolidated-text index records 777 raw singular exact-string hits across the 17 remaining terms This is a discovery locator only, not an authoritative or unique occurrence denominator. Every hit must be reconciled to current primary-source text and classified before closure. The prescribed-use inventory remains **72/72**; that does not mean all 72 use sites have completed consumer/proof/reverse-traceability closure.

## U-330–U-334 — ACCEPTED; final 23 detailed section 1 nodes

- **U-330 (1):** elder-abuse parent; Older Persons Act reference remains opaque.
- **U-331 (1):** electronic communications identity number; corrected vacuous predicate to reject empty technical labels while retaining origin OR destination.
- **U-332 (10):** emergency monetary relief parent, compensation/maintenance routes and seven numbered compensation categories. Added the open residual “other monetary loss” positive case, no-loss negative and non-pending maintenance negative.
- **U-333 (10):** eight institutional/professional definition parents and the two cumulative public-health-official children.
- **U-334 (1):** electronic-disclosure parent; common DVA-service condition and three route alternatives, with U-318 child mapping retained.

Documentation-synchronised exact-head full CI [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250) passed all gates, including the complete Lean build and executable model inventory, at `f8c2cff8ab67bf2c83e1b59b7ae9d3690e886adc`.

<badge color="success">184/184 detailed semantic nodes accepted</badge>

The 184-node section 1 semantic/proof/test/consumer audit is now closed. Whole-Act unit-level evidence is **720/720**. The source-path mapping is also 720/720. These are formalisation and evidence-completeness results, not a certification of legal correctness or whole-project completion.

**Remaining work is no longer the 184-node section 1 semantic tranche.** Global A5 per-occurrence consumer closure, whole-Act Batch 16A–16F assurance, source/effective-interval reconciliation, the eight legal/source interpretation holds, and independent qualified South African legal review remain open.

## Historical accounting reconciliation — 2 January 2027 (superseded by U-330–U-334)

A denominator audit found that three later semantic revalidation batches had been added to the numerator a second time: U-313/U-314 re-audit nodes already counted under U-254/U-255; U-316/U-317 re-audit nodes already counted under U-252/U-253; and U-324 re-audits the seven domestic-relationship nodes already counted under U-256. Their proof/test improvements remain accepted, but they add zero new source nodes. The corrected interim totals were 161/184 and 697/720. U-330–U-334 subsequently closed the final 23 unique nodes. Current totals are 184/184 and 720/720; see the current execution snapshot at the top of the quantified ledger.

## U-329 — ACCEPTED; 11 contextual/definition source units

U-329 covers the section 1(1) contextual qualifier; prescribed; protection order and s 6 interim-order exclusion; related person; residence, inclusive examples and natural-person-use condition; sheriff; social worker; and “this Act”. Documentation-synchronised exact-head full CI [53307727796](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307727796) passed all gates, including executable model inventory, at `9dc88b46a6593272cafc3f3f5c29e06870604353`. Source record: `source/stage1-section1-remaining-contextual-definitions-eleven-unit-semantic-tranche-2027-01-02.md`.

**Quantified update:** U-329 adds eleven new nodes; section 1 detailed semantic evidence advances from 150/184 to **161/184 (87.50%)**, leaving **23/184**. Whole-Act unit-level evidence advances from 686/720 to **697/720**, leaving **23/720**. Structural source-path mapping remains 720/720. These are evidence-accounting counts, not legal-completeness percentages.

## U-325–U-328 — ACCEPTED; 16 detailed section 1 nodes

- **U-325 (6 nodes):** third-party actor definition and nested participation units. Corrected paragraph (c)(i) source ID from L573:i to L572:i against B1/B2; exact-ID theorem, active-core projection and Main inventory updated. Documentation-synchronised full CI [53307508754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307508754) passed.
- **U-326 (4 nodes):** respondent parent, direct-act/third-party-use alternatives and shared common-object continuation. Full CI [53307508754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307508754) passed.
- **U-327 (3 nodes):** weapon parent, six opaque FCA classes and residual-object alternative with grievous-bodily-harm OR dangerous-wound threshold. Full CI [53307508754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307508754) passed.
- **U-328 (3 nodes):** capture parent and conjunctive manner/format children; 17 named consumer kinds and same-clerk/document identity links. Full CI [53307538778](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307538778) passed.

**Quantified update:** U-325–U-328 add sixteen new nodes; section 1 detailed semantic evidence advances from 134/184 to **150/184 (81.52%)**, leaving **34/184**. Whole-Act unit-level evidence advances from 670/720 to **686/720**, leaving **34/720**. These are evidence-accounting measures, not legal-completeness percentages. Structural source-path mapping remains 720/720.


## U-319–U-324 — ACCEPTED; eight new nodes plus seven supplemental revalidations

- **U-319:** four electronic definition parents (electronic communication, network, service and service provider), accepted at documentation-synchronised full CI [53306874492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306874492).
- **U-320–U-323:** complainant, court, Director-General and disability parent nodes (four), accepted at documentation-synchronised full CI [53306979680](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306979680).
- **U-324:** domestic relationship parent and six route nodes (seven), supplemental revalidation of U-256 nodes already counted; accepted at documentation-synchronised full CI [53307041335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307041335). U-083 remains open; the formalisation is explicitly provisional on the judicial “with regard to” scope.

**Quantified update:** U-319–U-323 add eight new nodes; U-324 revalidates seven nodes already counted under U-256. The corrected count is **134/184** and **670/720**. These are evidence-accounting counts, not legal-completeness percentages. Structural source-path mapping remains 720/720.


## U-318 — ACCEPTED; three electronic-disclosure paragraph source units

U-318 maps s 1 definition “disclose by means of an electronic communications service” paragraphs (a), (b) and (c) to send, store and link routes. The implementation adds canonical child IDs, forward/reverse bijection, round-trip proofs, exact-image theorem, active-core exports and executable inventory. Documentation-synchronised exact-head full CI [53306468780](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306468780) passed all gates, including executable model inventory, at `4dc4e5d54406b9437ef84b4697145e7192a82e02`. Source: `source/stage1-section1-electronic-disclosure-paragraph-semantic-tranche-2027-01-02.md`.

**Quantified update:** U-318 adds three numbered paragraph nodes; detailed semantic evidence advances from 123/184 to **126/184 (68.48%)**, leaving **58/184**. Whole-Act unit-level evidence advances from 659/720 to **662/720**, leaving **58/720**. The parent disclosure node remains separately mapped under U-278; U-318 counts only the three child nodes.

## U-316/U-317 — ACCEPTED; two definition-parent nodes

U-316 coercive behaviour and U-317 communication are accepted. Documentation-synchronised exact-head full CI [53306270670](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306270670) passed all gates, including executable model inventory, at `632d9aa6fa0c86d638431c30933f237a7d89b09c`. The source/model/consumer evidence is in `source/stage1-section1-coercive-behaviour-and-communication-semantic-tranche-2027-01-02.md`.

**Accounting:** U-316/U-317 are supplemental audits of U-252/U-253 already counted in the baseline; they add no new nodes. Current count at this point in the sequence remains 123/184 and 659/720.


## U-315 — ACCEPTED; five related-person abuse source units

U-315 is accepted after strengthened regression coverage for all four routes. Documentation-synchronised exact-head full CI [53305993210](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305993210) passed the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain, complete Lean build and executable model inventory at `f31d32472b53757e587595275f35c4218c815b4e`. The model now tests complementary violence/property-damage alternatives in every route, missing-threat negatives for each threat route, absence of both completed-act alternatives and a related-person identity mismatch.

**Quantified update:** U-315 adds five new nodes; detailed semantic evidence advances from 118/184 to **123/184**, leaving **61/184**. Whole-Act unit-level evidence advances from 654/720 to **659/720**, leaving **61/720**. See `source/stage1-section1-related-person-abuse-semantic-tranche-2027-01-02.md`.


## U-313/U-314 — ACCEPTED; eight detailed section 1 nodes

U-313 controlling behaviour (five source nodes) and U-314 damage to property (three source nodes) are accepted. Documentation-synchronised exact-head full CI [53305869624](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305869624) passed the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain, complete Lean build and executable model inventory at `91396ab1f016512ce7fe303e9f03a8026d456823`. Source/proof/test record: `source/stage1-section1-controlling-and-property-damage-semantic-tranche-2027-01-02.md`.

**Quantified update:** U-313/U-314 are supplemental audits of U-254/U-255 already counted in the baseline; the accepted count remains 118/184 and 654/720. The 720/720 locator mapping remains a separate structural result. These are evidence-accounting counts, not legal-completeness percentages.



## U-311/U-312 — ACCEPTED; current section 1 semantic count 118/184

U-311 emotional/verbal/psychological abuse (9 units) and U-312 spiritual abuse (4 units) are accepted. Documentation-synchronised exact-head full CI [53305333571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305333571) passed all gates, including executable model inventory. Together with accepted U-307–U-310, the 35-node tranche batch raises detailed section 1 semantic coverage from 83/184 to **118/184 (64.13%)**, leaving **66/184**.

## U-307–U-310 — ACCEPTED; U-311/U-312 — DOCUMENTATION CI PENDING

U-307 sexual harassment (7 units), U-308 sexual abuse (2), U-309 physical abuse (8), and U-310 intimidation (5) are accepted. Documentation-synchronised exact-head full CI [53304941455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304941455) passed all stages, including executable model inventory. These 22 units raise detailed section 1 semantic tranches from 83/184 to **105/184 (57.07%)**, leaving **79/184**.

U-311 emotional/verbal/psychological abuse (9 units) and U-312 spiritual abuse (4 units) have source/model/test reconciliation complete; final documentation-synchronised CI is pending. If accepted, they add 13 units, moving the tranche count to 118/184 and leaving 66/184.

## U-307–U-312 — six section 1 semantic tranches — ACCEPTED

- U-307 sexual harassment: 7 units; four routes, six paragraph-(b) conduct kinds and three content-nature alternatives.
- U-308 sexual abuse: 2 units; four disjunctive effects and external-offence non-limitation.
- U-309 physical abuse: 8 units; nine enumerated mechanisms plus separate open “includes” residual.
- U-310 intimidation: 5 units; eight route kinds and shared intent-to-compel/lawful-right conditions.
- U-311 emotional/verbal/psychological abuse: 9 units; six general conduct descriptors, mental/psychological harm and eight optional illustrations with their own qualifiers.
- U-312 spiritual abuse: 4 units; three disjunctive routes, six paragraph-(b) freedom interests, actor/respondent continuity and route-specific cumulative conditions.

Source records: `source/stage1-section1-sexual-harassment-7-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-sexual-abuse-2-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-physical-abuse-8-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-intimidation-5-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-emotional-abuse-9-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-spiritual-abuse-4-unit-semantic-tranche-2027-01-02.md`. Existing mapping CIs and current full code CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454) passed. The combined 35 nodes are accepted at documentation-synchronised exact-head full CI [53305333571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305333571). Detailed semantic coverage advances from 83/184 to 118/184, leaving 66/184.

## U-307–U-311 — five section 1 semantic tranches — DOCUMENTATION CI PENDING

- U-307 sexual harassment: 7 units; four routes and nested paragraph-(b) content distinctions.
- U-308 sexual abuse: 2 units; four disjunctive effects and external-offence non-limitation.
- U-309 physical abuse: 8 units; nine enumerated mechanisms plus separate open “includes” residual.
- U-310 intimidation: 5 units; eight route kinds and shared compulsion-intent/lawful-right gates.
- U-311 emotional, verbal or psychological abuse: 9 units; six general conduct descriptors, mental/psychological harm, and eight optional illustrations with route-specific qualifiers.

Source records: `source/stage1-section1-sexual-harassment-7-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-sexual-abuse-2-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-physical-abuse-8-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-intimidation-5-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-emotional-abuse-9-unit-semantic-tranche-2027-01-02.md`. Existing source mapping CIs and current full code CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454) passed. The 31 nodes in U-307–U-311 are accepted at documentation-synchronised exact-head full CI [53305333571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305333571). U-312 adds four further accepted nodes. Detailed semantic coverage is 118/184, leaving 66/184.

## U-307–U-310 — four section 1 semantic tranches — ACCEPTED

- U-307 sexual harassment: 7 units, four routes, six paragraph-(b) conduct kinds, explicit/implicit modes, three content-nature alternatives and actor/target identity.
- U-308 sexual abuse: 2 units, four disjunctive effects and external-offence non-limitation theorem.
- U-309 physical abuse: 8 units, nine enumerated mechanisms plus separate open “includes” residual, substance-class distinctions and paragraph-specific non-consent.
- U-310 intimidation: 5 units, eight route kinds, shared intent-to-compel and lawful-right gates, with electronic/fear conditions confined to paragraph (d).

Source records: `source/stage1-section1-sexual-harassment-7-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-sexual-abuse-2-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-physical-abuse-8-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-intimidation-5-unit-semantic-tranche-2027-01-02.md`. Existing mapping CIs and current full code CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454) passed. The combined 22 nodes are not counted as accepted until documentation-synchronised full CI passes. If accepted, detailed semantic coverage advances from 83/184 to 105/184, leaving 79/184.

## U-307–U-309 — three section 1 semantic tranches — DOCUMENTATION CI PENDING

- U-307 sexual harassment: 7 units (definition parent, four paragraphs, two nested paragraph-(b) units); four routes, six conduct kinds, explicit/implicit expression, three content natures, actor/target identity, request/refusal and disclosure joins.
- U-308 sexual abuse: 2 units (definition parent and trailing non-limitation qualifier); four disjunctive effects and a theorem that external sexual-offence classification does not alter DVA qualification.
- U-309 physical abuse: 8 units (definition parent, four paragraphs, three nested substance classes); nine enumerated mechanisms plus a separately supported open “includes” route; paragraph-(c) non-consent remains local and does not leak into paragraph (d).

Source records: `source/stage1-section1-sexual-harassment-7-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-sexual-abuse-2-unit-semantic-tranche-2027-01-02.md`, `source/stage1-section1-physical-abuse-8-unit-semantic-tranche-2027-01-02.md`. Existing source mapping CIs and current full code CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454) passed. The combined 17-node tranche is not counted as accepted until the documentation-synchronised full CI passes. If accepted, detailed semantic coverage advances from 83/184 to 100/184, leaving 84/184.

## U-307/U-308 — sexual harassment and sexual abuse semantic tranches — FINAL DOCUMENTATION CI PENDING

U-307 covers seven source units (sexual-harassment parent, four paragraphs, two nested paragraph-(b) units). U-308 covers two source units (sexual-abuse parent and non-limitation qualifier). Existing active DVA-only predicates, typed identity/effect conditions, positive/negative regressions, source-unit image proofs and executable inventory are reconciled in `source/stage1-section1-sexual-harassment-7-unit-semantic-tranche-2027-01-02.md` and `source/stage1-section1-sexual-abuse-2-unit-semantic-tranche-2027-01-02.md`. U-267/U-268 prior source-unit exact-head CIs and current full code CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454) passed. These nine nodes are not yet added to the accepted numerator; if documentation-synchronised CI passes, section 1 detailed semantic tranches rise from 83/184 to 92/184, leaving 92/184.

## U-307 — sexual harassment seven-unit semantic tranche — IMPLEMENTATION ACCEPTED; documentation CI pending

The section 1 sexual-harassment parent, four statutory paragraphs and two nested paragraph-(b) source units are reconciled to the four-route model, six paragraph-(b) conduct kinds, explicit/implicit modes, three content-nature alternatives, same actor/respondent and target/complainant identities, request/refusal links and electronic disclosure qualification. Positive/negative regression evidence and exact-image source-unit mappings are recorded in `source/stage1-section1-sexual-harassment-7-unit-semantic-tranche-2027-01-02.md`. Source-unit CI [53273657580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273657580) and current full code CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454) passed. Documentation-synchronised full CI is pending. The proposed tranche increment is seven nodes: 90/184 if accepted, 94 remaining; do not add it to the accepted numerator until documentation CI passes.

## Updated quantified completion position — 2 January 2027

- Unit-level evidence accounting: **619/720 accepted; 101/720 remain**. This is not a legal-completeness percentage.
- ActRule semantic review: **93/93 accepted**; Batch 10 exact-head full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454) passed.
- Section 1 detailed semantic tranches: **83/184 accepted; 101/184 remain**. U-306 contributes the 21-unit harassment semantic tranche and is accepted by documentation-synchronised exact-head full CI [53304206928](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304206928).
- Section 1 detailed mapping 184/184; structural mapping 185/185; A5 candidate inventory 52/52; prescribed-use inventory 72/72; whole-Act source-path mapping 720/720.
- A5 global per-occurrence acceptance still has no consolidated numerator; Batch 16 global cross-section assurance and seven named legal interpretation holds plus s 6A/commencement and independent legal review remain open.

Controlling source: `docs/QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md`.

## U-306 — harassment 21-unit semantic tranche — ACCEPTED

The section 1 harassment definition's parent, nine paragraphs and eleven nested Roman units are now accepted as one 21-unit detailed semantic tranche. The review reconciles the nine statutory paragraphs/ten operative mechanisms, communication class and event identity, repetition, consent, permission, property nexus, disclosure-effect alternatives, same complainant/target identity, and the paragraph (a) belief-scope parameter. Positive/negative regressions, exact-image source-unit proofs and active-core/Main inventory are recorded in `source/stage1-section1-harassment-21-unit-semantic-tranche-2027-01-02.md`. U-265 source mapping CI [53273554055](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273554055) and current full code CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454) passed. U-078 remains open; both paragraph (a) readings remain represented, not adjudicated. Documentation-synchronised acceptance is pending.

**Updated section 1 detailed semantic tranche count:** 83/184 (45.11%); 101/184 remain. This is distinct from 184/184 detailed mapping and 185/185 structural mapping.

## U-305 — weapon 15/15 occurrence disposition — ACCEPTED

U-305 classifies all 15 literal “weapon” occurrences: s 1 (1), s 7(2) (1), ss 9(1)–(3) (12), and s 18(1) (1). The direct consumers preserve the DVA definition, same-weapon identity through seizure/custody/forfeiture, respondent possession/control and the optional s 18 weapon-threat evidence route. Source: `source/a5-weapon-fifteen-occurrence-disposition-2027-01-02.md`. Documentation-synchronised exact-head full CI [53303402543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53303402543) passed all gates, including executable model inventory. U-305 is accepted as a bounded term-specific occurrence disposition.

## Batch 10 — AR-091–AR-093 and Schedule source units — ACCEPTED

The final 22-unit Batch 10 worklist is now accepted: 13 nested IDs covering s 20, Schedule, s 21 and s 22, plus nine supplemental Schedule parent/operative IDs. The unit-by-unit source/model/test matrix and reverse module mapping were already recorded; the current code head `c534b48efbb14d326c8d583cdf1bbb9c27b4ea41` passed exact-head full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including the executable model inventory. The documentation-synchronised head must pass full CI before this status update is finalised.

**Updated denominator:** AR-001–AR-093 **93/93 accepted**; unique AR nested source IDs **507/507** accepted; the nine supplemental Schedule units are accepted. Detailed section 1 semantic tranches remain **62/184**, with **122/184** still outstanding. Whole-Act source-path mapping remains 720/720. See `docs/QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md`.

## Quantified remaining-work checkpoint — 2 January 2027

Controlling ledger: `docs/QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md`.

- Whole-Act source-path mapping: **720/720 accepted**.
- Unit-level evidence ledger: **576/720 accounted as accepted; 144/720 remain** under the stated batch/unit acceptance rules. This is not a legal-completeness percentage.
- ActRule review: **90/93 accepted; AR-091–AR-093 (3/93) remain** for final Batch 10 acceptance.
- Section 1 detailed semantic tranches: **62/184 accepted; 122/184 remain**. The separate 184/184 mapping and 185/185 structural matrix are complete.
- A5 candidate inventory: **52/52**; prescribed-use sites **72/72**. Exhaustive global per-occurrence consumer/proof/test/reverse-declaration acceptance still has no defensible consolidated numerator.
- Batch 16A–16F global cross-section assurance remains open despite many accepted bounded increments.
- Seven named legal interpretation holds (U-056/U-076/U-078/U-083/U-096/U-177/U-299), s 6A/other commencement holds, and independent qualified South African legal review remain outstanding.

## 2 January 2027 — U-301–U-304 A5 occurrence checkpoint — ACCEPTED

U-301 Minister: 10/10 literal occurrences classified, 9/9 operative uses linked. U-302 nested functionary roles: 19/19 occurrences classified across six terms, with seven functionary routes represented and tested. U-303 peace officer: 14/14 literal occurrences classified and 10/10 operative uses typed. U-304 sheriff: 6/6 literal occurrences classified; three operative section groups consume identity-bound sheriff evidence. Exact-head full CI [53302920232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53302920232) passed all gates, including executable model inventory, at documentation head `cbbba4a76336ef7f6b2f0b2fe5796d0639d826ac`. Source records: `source/a5-minister-ten-occurrence-disposition-2027-01-02.md`, `source/a5-functionary-nested-role-occurrence-disposition-2027-01-02.md`, `source/a5-peace-officer-fourteen-occurrence-disposition-2027-01-02.md`, `source/a5-sheriff-six-occurrence-disposition-2027-01-02.md`.

## U-303 — 2 January 2027 — peace-officer 14-occurrence audit and s 18B(2)(e) consumer repair

**Status:** ACCEPTED — exact-head full CI [53300234866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53300234866) passed.  
**Implementation head:** `b3dda585e5d91694cad278891fe0281f1d7db1e7`.

The current consolidated Act transcription contains 14 literal “peace officer” occurrences: 4 non-operative/definition/heading occurrences (Arrangement line 74, s 1 definition line 466 twice, s 3 heading line 696) and 10 operative occurrences (s 3(1) lines 698–699; s 3(2) line 702; s 3(3) line 707; s 5(3)(a) line 956; s 6(5) line 1390; s 7(2)(a)(ii) line 1514; s 13(1) line 1835; s 18B(2)(d) line 2045; s 18B(2)(e) line 2052).

The audit found a missing typed link for s 18B(2)(e): the public-education topic names institutions where complaints may be lodged against a peace officer, but the directive topic inventory previously treated that matter as an opaque Boolean. Added `DVASection18BPublicEducationPeaceOfficerComplaintFacts`, a predicate requiring the public-education topic and an institution-availability proposition for every DVA-qualified peace-officer subject. Added positive and negative regressions, an extraction theorem, active-core projection and executable inventory entry. Institution identity/procedure and the Criminal Procedure Act qualification remain opaque. Existing s 18B(2)(d) scene-assistance actor linking remains separate.

Source record: `source/a5-peace-officer-fourteen-occurrence-disposition-2027-01-02.md`. U-303 accepted: exact-head full CI [53300234866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53300234866) passed all gates, including executable model inventory.

## U-302 — 2 January 2027 — nested functionary-role occurrence audit

**Status:** implementation accepted; documentation-synchronised CI pending.  
**Source record:** `source/a5-functionary-nested-role-occurrence-disposition-2027-01-02.md`.

A direct exact-string scan of the current consolidated Act transcription classifies six nested functionary-role terms: care giver 2/2; educator 2/2; health care personnel 4/4; medical practitioner 3/3; official in the employ of a public health establishment 1/1; social worker 7/7. Total: **19/19 literal occurrences across 6/52 A5 terms**. Every occurrence is classified by provision and role: definition, functionary route, recipient duty or designated-worker provision. The active DVA-only functionary model contains all seven routes and identity-bound nested evidence; U-297 supplies positive end-to-end s 18B(3) coverage for all seven routes. Social-worker recipient and designated-worker stages remain distinct and are not collapsed into one individual where the DVA does not require that.

External professional registration, referenced statutory definitions and designation instruments remain opaque. No external statute is imported. Exact-head full CI [53298290000](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53298290000) passed the active model build and executable inventory at code head `3f2dc781afb837beecd9dca10f8b78e79c11e4f8`; the documentation-synchronised head must pass full CI before U-302 is accepted.

## U-301 — 2 January 2027 — Minister ten-occurrence A5 disposition

**Status:** source-first occurrence classification complete; documentation-synchronised CI pending.  
**Source record:** `source/a5-minister-ten-occurrence-disposition-2027-01-02.md`.

The current consolidated Act transcription contains exactly ten literal occurrences of “Minister” at lines 456, 629, 1206, 1715, 1956, 2008, 2070, 2087, 2122 and 2127. The first is the s 1 definition; the other nine are operative occurrences across ss 2A(1), 5B(9), 9(3)(b)(i), 18(2), 18A(2), 19(1) opening and paragraph (e), and 19A(2)(a)–(b). Each occurrence is classified against the current consolidated text and linked to its DVA-only model consumer. The second s 19(1) occurrence is a separate subject-matter limb, not a second Minister or a separate regulation-making power. The two s 19A(2) occurrences retain distinct submission and failure-reporting duties; failure reporting does not cure late submission.

**Quantification:** Minister 10/10 literal occurrences classified; 9/9 operative occurrences linked. This is one bounded term-specific result, not a global A5 acceptance numerator. Existing model code is covered by exact-head full CI [53298290000](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53298290000), which passed the DVA-only boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory at code head `3f2dc781afb837beecd9dca10f8b78e79c11e4f8`. Implementation head `3f2dc781afb837beecd9dca10f8b78e79c11e4f8` passed exact-head full CI [53298290000](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53298290000), including executable model inventory. U-301 implementation is accepted; documentation-synchronised CI remains pending.

## U-300 — 2 January 2027 — stale acceptance-status reconciliation

Reconciled active increment headings against exact Actions evidence for U-271, U-282–U-285, U-293–U-295 and U-297–U-298. Initial failure/repair history remains intact; current acceptance labels no longer claim pending verification after successful later runs. The source record is `source/documentation-status-reconciliation-2027-01-02.md`.

The reconciled tree `f2f530f2a65bf8478de9f505446e946c02f22310` passed exact-head full CI [53298712663](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53298712663). The current documentation commit has the identical tree SHA.

## 2 January 2027 — U-292 to U-298 technical closures; U-299 legal hold

U-292 Director-General: 13/13 literal occurrences classified; exact-head CI [53294934071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53294934071) passed.

U-293/U-297 functionary consumer: all seven section 1 functionary routes now have positive end-to-end s 18B(3) coverage; U-293 educator-specific and U-297 five remaining route regressions passed exact-head CI [53295161006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295161006) and [53296897363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296897363).

U-294/U-295 domestic relationship: s 9(2)(a)–(b) and s 8(5)(d) now bind same-party typed DVA relationship evidence; combined full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed.

U-298 s 18(1)(b): offence-victim identity is bound to one of the DVA relationship parties; child-in-care cases use the primary complainant/respondent pair. Exact-head CI [53297161329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297161329) passed.

U-299 remains OPEN: the statutory scope of “a witness who is in a domestic relationship with the respondent” in s 6(3)(b) requires qualified legal interpretation. Current formalisation is not treated as a final legal determination.

**Quantified boundary:** Director-General 13/13 and domestic relationship 10/10 literal hits classified; functionary consumer 7/7 routes exercised through s 18B(3). The global A5 per-use acceptance numerator is not asserted. 52/52 candidate inventory, 72/72 prescribed-use inventory, 184/184 detailed section 1 source-unit mapping, 185/185 structural section 1 hierarchy, 720/720 whole-Act source-path mappings and 93/93 ActRule batch acceptance remain the accepted bounded inventories.

**Still open:** exhaustive A5/U-157 per-occurrence consumer/proof/test/reverse-declaration closure; Stage 1 semantic/version/proof/test acceptance across 720 units; global Batch 16A–16F semantic-vacuity, identity, chronology and reverse traceability; U-056/U-076/U-078/U-083/U-096/U-177, U-299 and s 6A source/commencement holds; independent qualified South African legal review. Project remains **IN PROGRESS — NOT COMPLETE**.

## 2 January 2027 — U-298 section 18(1)(b) offence-victim relationship identity — ACCEPTED; exact-head full CI [53297161329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297161329) passed.

The s 18(1)(b) other-offence class previously carried only an uncorrelated proposition that the offence was against a person in a domestic relationship. U-298 adds an offence-victim identity and requires it to be one of the parties in the DVA relationship carried by complainant evidence. For child-in-care complainants, the primary complainant/respondent pair is used, not the child's identity. Positive tests cover both relationship parties and child-in-care evidence; a negative test rejects an unrelated third-party victim. U-096's authorisation-scope question remains untouched.

Source: `source/dva-section1-domestic-relationship-section18-offence-victim-link-2027-01-02.md`. Exact-head full CI [53297161329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297161329) passed, including executable model inventory. U-298 is accepted for this bounded identity link.

## 2 January 2027 — U-297 all seven functionary routes through s 18B(3) — ACCEPTED; exact-head full CI [53296897363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296897363) passed.

Added positive end-to-end s 18B(3) consumer regressions for the five remaining DVA functionary routes: medical practitioner, social worker, public-health-establishment official, care giver and s 2A(1)-designated person. Existing health-care-personnel and U-293 educator consumer tests complete the seven-route positive matrix. The “any other person” route remains separate; external qualifications/directive designations remain opaque.

Source: `source/dva-section1-functionary-seven-route-s18b-consumer-2027-01-02.md`. Exact-head full CI [53296897363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296897363) passed, including executable model inventory. U-297 is accepted for the seven-route consumer matrix.

## 2 January 2027 — historical accepted-state snapshot after U-292 to U-295 (superseded by the U-292 to U-298 checkpoint above)

**Historical implementation/repair head at that snapshot:** `ad3a661665543c206e50ba93875432bdb2239330`. Exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed all stages, including DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, full 406-target Lean build and executable model inventory.

**Accepted increments:** U-292 Director-General 13/13 literal hits classified (CI [53294934071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53294934071)); U-293 educator route functionary/s 18B(3) regressions (CI [53295161006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295161006)); U-294 s 9(2)(a)–(b) same-party domestic-relationship evidence; U-295 s 8(5)(d) same-pair prior-harm context and respondent continuity. All four bounded increments are accepted.

**A5 quantified boundary:** Director-General 13/13 and domestic relationship 10/10 literal hits have bounded per-use dispositions. U-293 adds five route/consumer regression examples. The global 52-term per-use acceptance numerator is deliberately not asserted. The 52-term candidate inventory is 52/52; prescribed-use inventory 72/72; detailed section 1 definition-unit mapping 184/184; structural section 1 hierarchy 185/185; whole-Act source-path mappings 720/720; ActRule batch acceptance 93/93.

**Still open:** exhaustive A5/U-157 per-occurrence consumer/proof/test/reverse-declaration closure across the 52 candidates and 184 definition units; Stage 1 semantic/version/proof/test acceptance across all 720 source units; global Batch 16A–16F semantic-vacuity, actor/protected-person, order/court/proceeding, chronology and reverse-traceability assurance; U-056/U-076/U-078/U-083/U-096/U-177 and s 6A source/commencement holds; independent qualified South African legal review.

**Project status: IN PROGRESS — NOT COMPLETE.** Green CI proves the encoded model and acceptance gates, not the correctness of unresolved statutory interpretations or external facts.

## U-295 proof repair — ACCEPTED; exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed.

Exact-head run 53295806078 exposed tuple projections that needed updating after the response gained a respondent-identity conjunct, plus missing unfolding of the relationship fixture in three positive regression proofs. Updated the extraction theorem projections and simp sets; no statutory predicate was weakened. The corrected combined U-294/U-295 head passed exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462), including executable model inventory.

## U-294 proof repair — ACCEPTED; exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed.

Exact-head run 53295586128 passed the 406-target formalisation build but failed executable model inventory at two positive section 9 examples because their simp sets did not unfold the new relationship evidence fixture. Both proof scripts now explicitly unfold DVASection1DomesticRelationshipEstablished and s9DomesticRelationshipEvidence. No qualification condition was relaxed. The corrected combined U-294/U-295 head passed exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462), including executable model inventory.

## 2 January 2027 — U-295 section 8(5)(d) prior-harm relationship context — ACCEPTED; exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed.

The s 8(5)(d) prior-harm assessment previously had no respondent identity or section 1 domestic-relationship evidence, and the breach-response wrapper could not bind its context to the respondent in the warrant handover. U-295 adds same-pair typed relationship evidence to the harm-assessment record, requires the DVA six-route relationship predicate, and binds its respondent to the handover respondent. Negative regressions reject a substituted respondent and a detached assessment. All four s 8(5) factors remain required.

Source: `source/dva-section1-domestic-relationship-section8-prior-harm-link-2027-01-02.md`. Exact-head full CI pending; do not accept before executable model inventory passes.

## 2 January 2027 — U-294 section 9 domestic-relationship target binding — ACCEPTED; exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed.

The s 9(2)(a) threat-target and s 9(2)(b) best-interests-subject branches for a “person in the domestic relationship” previously accepted complainant identity alone, with no DVA-defined relationship evidence. U-294 now requires typed relationship evidence matching the same complainant/respondent pair and satisfying the six-route DVA relationship predicate. Positive fixtures were migrated; negative regressions reject absent evidence and respondent substitution. Respondent-self, related-person and other-person alternatives remain distinct.

Source: `source/dva-section1-domestic-relationship-section9-target-link-2027-01-02.md`. Exact-head full CI pending; do not accept before executable model inventory passes.

## 2 January 2027 — U-293 educator route through functionary and s 18B(3) — ACCEPTED; exact-head full CI [53295161006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295161006) passed.

The DVA educator definition is a constituent route of the seven-route functionary definition. The existing generic functionary and s 18B(3) consumer bridges did not have an educator-specific end-to-end regression. Added positive functionary educator evidence, wrong-person rejection, positive s 18B(3) educator-failure evidence, and negative s 18B(3) regressions for nested identity substitution and failed school qualification. No external education enactment content is imported.

Source: `source/dva-section1-educator-functionary-consumer-2027-01-02.md`. Exact-head full CI is pending; do not accept until the executable model inventory passes.

## 2 January 2027 — U-292 Director-General per-occurrence disposition — ACCEPTED

Reconciled all thirteen literal “Director-General” hits in the secondary comparison transcription. The s 1-defined Justice and Constitutional Development office is used by s 6A repository governance, s 18A directive issuance, s 18B(1)(b) consultation and s 19A(1)(b) failure reporting. The s 5B(8) Communications and Digital Technologies office, s 1 Director-General: Health, and the s 18B departmental offices remain distinct. Exact module and occurrence dispositions: `source/a5-director-general-per-use-disposition-2027-01-02.md`.

**Quantification:** 13/13 literal hits classified for this term (100% bounded occurrence disposition); one of the 52 A5 candidate terms receives this U-292 disposition. The global 52-term per-use acceptance numerator is not asserted. Source/effective-interval reconciliation and independent legal review remain separate.
## 2 January 2027 — U-290 remaining contextual and unnumbered definition source units — ACCEPTED

The remaining eleven nodes are mapped: the s 1(1) interpretive lead-in; prescribed; protection order and its s 6-specific interim exclusion; related person; residence, its inclusive examples and natural-person-use condition; sheriff; social worker; and “this Act”. External appointment/registration qualifications and regulation content remain opaque.

Source record: `source/stage1-section1-remaining-contextual-definition-source-units-2027-01-02.md`. Implementation head: `65a2425b3d1b5397468516cca487d5b54c877b5d`; implementation exact-head full CI [53283612137](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283612137) and documentation-synchronised exact-head full CI [53284042983](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53284042983) passed, including executable model inventory. U-290 is accepted.

**Quantification:** U-290 maps eleven candidate source nodes. U-290 is accepted. Detailed section 1 source-unit coverage is now 184/184 (100%). This closes the 184-node detailed source-unit tranche, not the global A5 per-use consumer audit. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-289 institutional and professional definition source-unit batch — ACCEPTED

Eight unnumbered definition parents and the two cumulative children of the public-health-establishment-official definition are mapped: educator, health care personnel, integrated electronic repository, medical practitioner, SAPS member, Minister, public-health-establishment official (parent plus employment and designation children), and peace officer. Existing external qualification predicates remain opaque.

Source record: `source/stage1-section1-institutional-professional-definition-source-units-2027-01-02.md`. Implementation commit: `a36777c5e2e22fb2c318b09fcd21e260424854d2`; exact-head full CI [53283156031](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283156031) and documentation-synchronised exact-head full CI [53283422903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283422903) passed, including executable model inventory. U-289 is accepted.

**Quantification:** U-289 maps ten candidate source-unit nodes. Accepted detailed section 1 source-unit coverage is 163/184 (88.59%) after U-287 and U-288; if U-289 passes both acceptance gates, it will become 173/184 (94.02%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-288 capture parent and two conjunctive children — ACCEPTED

The canonical parent `DVA:s1-def:L103:capture` maps to the two cumulative enacted children: directive-provided manner (a) AND format (b). The shared integrated-repository/directive qualifier applies to both and is not a third sibling. Directive contents remain opaque; s 6A's commencement exception remains open.

Source record: `source/stage1-section1-capture-source-units-2027-01-02.md`. Implementation commit: `4eec8124129aa82b5f0d0e33b26e8b791efe8a68`; implementation exact-head full CI [53282611492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282611492) and documentation-synchronised exact-head full CI [53282951136](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282951136) passed, including executable model inventory. U-288 is accepted.

**Quantification:** U-288 maps three source-unit nodes. U-287 is now accepted, bringing accepted detailed section 1 source-unit coverage to 160/184 (86.96%). U-288's three nodes remain pending; if U-288 passes, coverage will become 163/184 (88.59%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-287 emergency-monetary-relief parent and nested children — ACCEPTED

The canonical parent `DVA:s1-def:L301:emergency-monetary-relief` is mapped to two alternative top-level limbs (compensation and maintenance), with seven named compensation subparagraphs nested beneath paragraph (a). Ten source nodes are represented: one parent, two paragraph children and seven subparagraph children. The model's open `otherMonetaryLoss` route is not counted as an enacted eighth child.

Source record: `source/stage1-section1-emergency-monetary-relief-source-units-2027-01-02.md`. Implementation commit: `9d160414bcc415633276e3604bc445f9268d8a79`; documentation/source-record commit: `433d2e669f6fbfb7bdf65f8f00e4b2561043c816`. Implementation exact-head full CI [53282141034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282141034) and documentation-synchronised exact-head full CI [53282428082](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282428082) passed, including executable model inventory. U-287 is accepted.

**Quantification:** U-287 maps ten candidate source-unit nodes. U-287's ten source nodes are accepted; detailed section 1 source-unit coverage is 160/184 (86.96%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-286 electronic-service-provider parent and four combinations — ACCEPTED

The single unnumbered parent `DVA:s1-def:L297:electronic-communications-service-provider` maps to entity OR person crossed with licensed OR exempted Chapter 3 authorisation, yielding four combinations. External Chapter 3 status remains opaque; the provided service must independently satisfy the DVA s 1 electronic-service predicate.

Source record: `source/stage1-section1-electronic-service-provider-source-unit-2027-01-02.md`. Implementation commit: `b18b71dd18325a21c5e93358b65e01922033abd6`. Exact-head full CI [53280559041](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280559041) is running.

**Quantification:** U-286 adds one accepted parent node. Accepted detailed section 1 source-unit coverage is 150/184 (81.52%) after U-271–U-286. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-285 electronic-service parent and five cumulative conditions — ACCEPTED

The single unnumbered parent `DVA:s1-def:L293:electronic-communications-service` maps to five conditions: wholly OR mainly conveyance; conveyance by any means; conveys electronic communication; over an electronic communication network; and exclusion of a broadcasting service under the opaque referenced definition. The singular network wording is preserved; no unsupported equivalence is imposed.

Source record: `source/stage1-section1-electronic-service-source-unit-2027-01-02.md`. Implementation exact-head full CI [53280077239](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280077239) and documentation-synchronised exact-head CI [53280021455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280021455) passed. U-285 is accepted.

## 2 January 2027 — U-285 electronic-service parent and five cumulative conditions — ACCEPTED; latest exact-head documentation CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed.

The single unnumbered parent `DVA:s1-def:L293:electronic-communications-service` maps to five conditions: wholly OR mainly conveyance; conveyance by any means; conveys electronic communication; over an electronic communication network; and exclusion of a broadcasting service under the opaque referenced definition. The singular network wording is preserved; no unsupported equivalence is imposed.

Source record: `source/stage1-section1-electronic-service-source-unit-2027-01-02.md`. Implementation exact-head full CI [53280077239](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280077239) passed all stages, including executable model inventory. Documentation-synchronised CI pending.

**Quantification:** U-285 adds one parent node under verification. Accepted detailed section 1 coverage remains 148/184 (80.43%) after U-271–U-284; if U-285 passes documentation acceptance, it will become 149/184 (80.98%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-284 electronic-network parent and two alternative routes — ACCEPTED

The single unnumbered parent `DVA:s1-def:L289:electronic-communications-network` maps to the opaque referenced ECA s 1 network definition OR the DVA's express computer-system inclusion. The external ECA predicate remains opaque and the computer-system route is independently accepted by the DVA model.

Source record: `source/stage1-section1-electronic-network-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279749467](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279749467) and documentation-synchronised exact-head CI [53279897061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279897061) passed. U-284 is accepted.

## 2 January 2027 — U-283 electronic identity-number parent and two alternative roles — ACCEPTED

The single unnumbered parent `DVA:s1-def:L286:electronic-communications-identity-number` maps to the two existing technical label roles: origin OR destination. The label remains unrestricted and is not narrowed to a telephone number or natural-person identifier. No external identity or numbering scheme is imported.

Source record: `source/stage1-section1-electronic-identity-number-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) and documentation-synchronised exact-head CI [53279616900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279616900) passed. U-283 is accepted.

## 2 January 2027 — U-284 electronic-network parent and two alternative routes — ACCEPTED; documentation-synchronised CI [53279897061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279897061) passed.

The single unnumbered parent `DVA:s1-def:L289:electronic-communications-network` maps to the opaque referenced ECA s 1 network definition OR the DVA's express computer-system inclusion. The external ECA predicate remains opaque and the computer-system route is independently accepted by the DVA model.

Source record: `source/stage1-section1-electronic-network-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279749467](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279749467) passed all stages, including executable model inventory. Documentation-synchronised CI pending.

**Quantification:** U-284 adds one parent node under verification. Accepted detailed section 1 coverage is 148/184 (80.43%) after U-271–U-283; U-284 will bring it to 149/184 (80.98%) after documentation acceptance. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-283 electronic identity-number parent and two alternative roles — ACCEPTED

The single unnumbered parent `DVA:s1-def:L286:electronic-communications-identity-number` maps to the two existing technical label roles: origin OR destination. The label remains unrestricted and is not narrowed to a telephone number or natural-person identifier. No external identity or numbering scheme is imported.

Source record: `source/stage1-section1-electronic-identity-number-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) and documentation-synchronised exact-head CI [53279616900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279616900) passed. U-283 is accepted.

**Quantification:** U-283 adds one accepted parent node. Accepted detailed section 1 coverage is 148/184 (80.43%) after U-271–U-283. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-284 electronic-network parent and two alternative routes — ACCEPTED; documentation-synchronised CI [53279897061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279897061) passed.

The single unnumbered parent `DVA:s1-def:L289:electronic-communications-network` maps to the opaque referenced ECA s 1 network definition OR the DVA's express computer-system inclusion. The external ECA predicate remains opaque and the computer-system route is independently accepted by the DVA model.

Source record: `source/stage1-section1-electronic-network-source-unit-2027-01-02.md`. Implementation commit: `50802a9780fd4e6b972dcafe0bd4b797c053d532`. Exact-head full CI [53279749467](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279749467) is running.

**Quantification:** U-284 adds one parent node under verification. Accepted detailed section 1 coverage remains 147/184 (79.89%) after U-271–U-283; if U-284 passes both acceptance gates, it will become 148/184 (80.43%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-283 electronic identity-number parent and two alternative roles — ACCEPTED; latest exact-head documentation CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed.

The single unnumbered parent `DVA:s1-def:L286:electronic-communications-identity-number` maps to the two existing technical label roles: origin OR destination. The label remains unrestricted and is not narrowed to a telephone number or natural-person identifier. No external identity or numbering scheme is imported.

Source record: `source/stage1-section1-electronic-identity-number-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) passed all stages, including executable model inventory. Documentation-synchronised CI pending.

**Quantification:** U-283 adds one parent node under verification. Accepted detailed section 1 coverage remains 147/184 (79.89%) after U-271–U-282; if U-283 passes documentation acceptance, it will become 148/184 (80.43%).

## 2 January 2027 — U-283 electronic identity-number parent and two alternative roles — ACCEPTED; latest exact-head documentation CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed.

The single unnumbered parent `DVA:s1-def:L286:electronic-communications-identity-number` maps to the two existing technical label roles: origin OR destination. The label remains unrestricted and is not narrowed to a telephone number or natural-person identifier. No external identity or numbering scheme is imported.

Source record: `source/stage1-section1-electronic-identity-number-source-unit-2027-01-02.md`. Implementation commit: `0e4f192dfa2f56d598f72ff3aee46cb975946fbd`. Exact-head full CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) is running.

**Quantification:** U-283 adds one parent node under verification. Accepted detailed section 1 coverage remains 147/184 (79.89%) after U-271–U-282; if U-283 passes both acceptance gates, it will become 148/184 (80.43%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-282 electronic-communication parent and open representation inventory — ACCEPTED

The single unnumbered parent `DVA:s1-def:L281:electronic-communication` maps to the existing 13-entry explicit/open representation inventory. The “in any form” and “includes without limitation” wording remains open-textured; the list is not treated as exhaustive. The information-representation condition and same disclosed-communication identity are preserved.

Source record: `source/stage1-section1-electronic-communication-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279355795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279355795) and documentation-synchronised exact-head CI [53279400676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279400676) passed. U-282 is accepted.

**Quantification:** U-282 adds one accepted parent node. Accepted detailed section 1 coverage is 147/184 (79.89%) after U-271–U-282. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-282 electronic-communication parent and open representation inventory — ACCEPTED; latest exact-head documentation CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed.

The single unnumbered parent `DVA:s1-def:L281:electronic-communication` maps to the existing 13-entry explicit/open representation inventory. The “in any form” and “includes without limitation” wording remains open-textured; the list is not treated as exhaustive. The information-representation condition and same disclosed-communication identity are preserved.

Source record: `source/stage1-section1-electronic-communication-source-unit-2027-01-02.md`. Implementation commit: `97b21b4b6a3b3a4c5d3efec5a74bb22b9530a50d`. Exact-head full CI pending.

**Quantification:** U-282 adds one parent node under verification. Accepted detailed section 1 coverage remains 146/184 (79.35%) after U-271–U-281; if U-282 passes both acceptance gates, it will become 147/184 (79.89%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-281 elder-abuse parent and opaque cross-reference — ACCEPTED

The single unnumbered parent `DVA:s1-def:L278:elder-abuse` maps to the existing one-route opaque Older Persons Act cross-reference. The DVA's same respondent/actor, older-person-subject/complainant and domestic-relationship identity conditions are preserved. No external Older Persons Act definition is imported.

Source record: `source/stage1-section1-elder-abuse-source-unit-2027-01-02.md`. Implementation exact-head full CI [53278940742](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278940742) and documentation-synchronised exact-head CI [53279033268](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279033268) passed, including executable model inventory. U-281 is accepted.

**Quantification:** U-281 adds one accepted parent node. Accepted detailed section 1 coverage is 146/184 (79.35%) after U-271–U-281. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-280 disability parent and six impairment domains — ACCEPTED

The single unnumbered parent `DVA:s1-def:L182:disability` maps to six impairment domains (physical, sensory, communication, intellectual, mental and psychological). These are internal alternatives, not enacted paragraph children. The existing qualification retains moderate OR severe limitation, actual functional/daily-activity limitation, and impairment causation as cumulative limbs. Added exact parent-to-six-domain image and extraction of all three qualification limbs.

Source record: `source/stage1-section1-disability-source-unit-2027-01-02.md`. Corrected implementation exact-head CI [53278748639](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278748639) and documentation-synchronised CI [53278796779](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278796779) passed. U-280 is accepted.

## 2 January 2027 — U-279 Director-General parent source-unit mapping — ACCEPTED

The single unnumbered parent `DVA:s1-def:L180:director-general` maps to the existing `.justiceAndConstitutionalDevelopment` office constructor. The mapping does not identify an incumbent or import appointment/public-service law, and it keeps the defined title distinct from the separately named health and communications Director-General offices.

Source record: `source/stage1-section1-director-general-source-unit-2027-01-02.md`. Implementation exact-head full CI [53278313593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278313593) and documentation-synchronised exact-head CI [53278596089](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278596089) passed. U-279 is accepted.

## 2 January 2027 — U-279 Director-General parent source-unit mapping — ACCEPTED

The single unnumbered parent `DVA:s1-def:L180:director-general` maps to the existing `.justiceAndConstitutionalDevelopment` office constructor. The mapping does not identify an incumbent or import appointment/public-service law, and it keeps the defined title distinct from the separately named health and communications Director-General offices.

Source record: `source/stage1-section1-director-general-source-unit-2027-01-02.md`. Implementation exact-head full CI [53278313593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278313593) and documentation-synchronised exact-head CI [53278596089](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278596089) passed. U-279 is accepted.

## 2 January 2027 — U-280 disability parent and six impairment domains — IMPLEMENTED; VERIFICATION PENDING

The single unnumbered parent `DVA:s1-def:L182:disability` maps to six impairment domains (physical, sensory, communication, intellectual, mental and psychological). These are internal alternatives, not enacted paragraph children. The existing qualification retains moderate OR severe limitation, actual functional/daily-activity limitation, and impairment causation as cumulative limbs. Added exact parent-to-six-domain image and extraction of all three qualification limbs.

Source record: `source/stage1-section1-disability-source-unit-2027-01-02.md`. Implementation commit `5d45cea7432139f94f2ed46e1fc7486dc83209dd`; Main inventory repair `10c2481ba3ad695c5e0c36130fa4539aca4e3564` adds the missing executable output. Exact-head full CI pending after repair.

**Quantification:** U-280 adds one parent node under verification. Accepted detailed section 1 coverage is 143/184 (77.72%) after U-271–U-278; U-279 and U-280 would bring it to 145/184 (78.80%) after both documentation-synchronised acceptance gates. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-279 Director-General parent source-unit mapping — IMPLEMENTATION ACCEPTED; DOCUMENTATION CI PENDING

The single unnumbered parent `DVA:s1-def:L180:director-general` maps to the existing `.justiceAndConstitutionalDevelopment` office constructor. The mapping does not identify an incumbent or import appointment/public-service law, and it keeps the defined title distinct from the separately named health and communications Director-General offices.

Source record: `source/stage1-section1-director-general-source-unit-2027-01-02.md`. Implementation commit: `6879e60ab16b6b55018ef189926792fe6beba1c3`. Exact-head full CI [53278313593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278313593) passed all stages, including executable model inventory. Documentation-synchronised CI pending.

**Quantification:** U-279 adds one parent node under verification. Accepted detailed section 1 coverage is 143/184 (77.72%) after U-271–U-278; U-279 will bring it to 144/184 (78.26%) after its documentation-synchronised acceptance. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-278 electronic-disclosure parent and three statutory routes — ACCEPTED

The single unnumbered parent `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service` maps to the three existing send, store and link route kinds. The shared qualifying-service condition is preserved; store/link routes retain their qualifying-network and view/copy/download capability requirements. The model does not invent a same-network identity condition between the service's singular “electronic communication network” wording and the separately defined storage network.

Source record: `source/stage1-section1-electronic-disclosure-source-unit-2027-01-02.md`. Implementation exact-head full CI [53278148369](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278148369) and documentation-synchronised exact-head CI [53278261359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278261359) passed all stages, including executable model inventory. U-278 is accepted.

**Quantification:** U-278 adds one accepted parent node. Accepted detailed section 1 coverage is 143/184 (77.72%) after U-271–U-278. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-277 current-court parent source-unit mapping — ACCEPTED

The current unnumbered parent `DVA:s1-def:L157:court` maps to the existing DVA-only district magistrates-court qualification predicate. The superseded family-court alternative is not reintroduced. Added a one-entry source-unit inventory, canonical ID, exact predicate theorem, active-core import and executable Main inventory output. The three-state source lineage is recorded separately; no commencement interval is assigned and no proclamation content is imported.

Source record: `source/stage1-section1-court-source-unit-2027-01-02.md`. Implementation exact-head full CI [53277592573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277592573) and documentation-synchronised exact-head CI [53277800825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277800825) passed all stages, including executable model inventory. U-277 is accepted.

## 2 January 2027 — U-276 close-relationship parent source-unit mapping — ACCEPTED

The single unnumbered parent `DVA:s1-def:L120:close-relationship` maps to the five criterion constructors already linked to the five nested statutory units in U-251. Added a one-entry parent inventory, exact parent-to-five-criteria image, equality with the nested-unit image, and extraction of the existing provisional assessment contract. No U-083 interpretation was resolved and no numeric, cumulative or weighting threshold was introduced.

Source record: `source/stage1-section1-close-relationship-parent-source-unit-2027-01-02.md`. Corrected exact-head full CI [53277430545](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277430545) and documentation-synchronised exact-head CI [53277483370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277483370) passed. U-276 is accepted.

## 2 January 2027 — U-275 clerk-of-the-court parent and included-role mapping — ACCEPTED

The single unnumbered parent `DVA:s1-def:L117:clerk-of-the-court` maps to the existing clerk and assistant-clerk role constructors. Both retain the same opaque appointment condition under the referenced Magistrates' Courts Act s 13. Added one-entry source-unit inventory, exact role image, appointment-condition projection, active-core import and executable Main output.

Source record: `source/stage1-section1-clerk-of-the-court-source-unit-2027-01-02.md`. Initial exact-head CI exposed a Main rendering defect; corrected exact-head full CI [53277430545](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277430545) and documentation-synchronised CI [53277483370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277483370) passed. U-275 is accepted.

## 2 January 2027 — U-274 care-giver parent and two alternative routes — ACCEPTED

The single unnumbered parent `DVA:s1-def:L111:care-giver` maps to daily-needs responsibility OR substantial contact. Both alternatives retain the shared age-over-18, DVA protected-recipient-class and same-recipient identity gateway. The recipient's nested child/disability/older-person status evidence is bound to the same person.

Source record: `source/stage1-section1-care-giver-source-unit-2027-01-02.md`. Repaired implementation CI [53275372955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53275372955) and documentation-synchronised exact-head CI [53277483370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277483370) passed. U-274 is accepted.

## 2 January 2027 — U-273 complainant parent — ACCEPTED

The single unnumbered parent `DVA:s1-def:L142:complainant` maps to the direct complainant and child-in-care model routes without inventing enacted paragraph children. The child-in-care route retains the under-18, care and qualifying-primary-complainant conditions; no separate domestic-relationship or domestic-violence requirement is added for the child.

Source record: `source/stage1-section1-complainant-source-unit-2027-01-02.md`. Documentation-synchronised exact-head full CI [53274942005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274942005) passed. U-273 is accepted.

## 2 January 2027 — U-272 child parent — ACCEPTED

The single unnumbered parent `DVA:s1-def:L115:child` maps to the strict DVA predicate age less than 18. Age 17 is accepted and age 18 rejected. No external child-law category is imported.

Source record: `source/stage1-section1-child-source-unit-2027-01-02.md`. Implementation CI [53274639105](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274639105) and documentation-synchronised exact-head CI [53274707667](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274707667) passed. U-272 is accepted.

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The weapon parent maps paragraph (a) to six opaque Firearms Control Act classes and paragraph (b) to one residual-object route excluding paragraph (a), with the enacted grievous-bodily-harm OR dangerous-wound threshold retained.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

---

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The weapon parent maps paragraph (a) to six opaque Firearms Control Act classes and paragraph (b) to one residual-object route excluding paragraph (a), with the enacted grievous-bodily-harm OR dangerous-wound threshold retained.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

---

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The weapon parent maps paragraph (a) to six opaque Firearms Control Act classes and paragraph (b) to one residual-object route excluding paragraph (a), with the enacted grievous-bodily-harm OR dangerous-wound threshold retained.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

---

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The weapon parent maps paragraph (a) to six opaque Firearms Control Act classes and paragraph (b) to one residual-object route excluding paragraph (a), with the enacted grievous-bodily-harm OR dangerous-wound threshold retained.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

---

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The weapon parent maps paragraph (a) to six opaque Firearms Control Act classes and paragraph (b) to one residual-object route excluding paragraph (a), with the enacted grievous-bodily-harm OR dangerous-wound threshold retained.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

---

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The parent `DVA:s1-def:L580:weapon` maps two alternatives to seven weapon classes. Paragraph (a) contains six opaque Firearms Control Act classes; paragraph (b) is the residual-object route, expressly excludes paragraph (a), and retains the grievous-bodily-harm OR dangerous-wound threshold.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) passed, including executable model inventory. Documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

**Quantification:** U-271 maps three nodes. Accepted detailed source-unit coverage after U-271 is 136/184 (73.91%); this is not the global A5 consumer acceptance numerator. This is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-270 third-party-actor parent, three cumulative limbs and two nested routes — ACCEPTED

The parent maps three cumulative limbs: outsider status, respondent nexus and participation/aiding. Paragraph (c) has two nested alternatives. The outsider test requires absence across all six DVA domestic-relationship routes; the three respondent-nexus verbs remain alternatives.

Source record: `source/stage1-section1-third-party-actor-source-units-2027-01-02.md`. Implementation CI [53274057827](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274057827) and documentation/source CI [53274147965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274147965) passed. U-270 is accepted.

**Quantification:** 133/184 nodes (72.28%) in accepted detailed tranches; 51/184 remain outside them. This is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-269 respondent parent, two alternative routes and common-object continuation — ACCEPTED

The respondent parent maps to direct commission/alleged commission and use/alleged use of a third-party actor. The unnumbered common-object continuation applies to both routes and is not a third route; both share the domestic-relationship gateway.

Source record: `source/stage1-section1-respondent-source-units-2027-01-02.md`. Corrected implementation CI [53273883200](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273883200) and documentation/source CI [53273957156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273957156) passed. U-269 is accepted.

**Quantification:** 127/184 nodes (69.02%) after U-269; this is not the global A5 acceptance numerator.

## 2 January 2027 — U-268 sexual-abuse parent and non-limitation clause — ACCEPTED

The parent maps to four disjunctive effect routes; the trailing non-limitation clause separately proves that DVA qualification does not depend on whether conduct constitutes an offence under the referenced external Act.

Source record: `source/stage1-section1-sexual-abuse-source-units-2027-01-02.md`. Implementation CI [53273726237](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273726237) and documentation/source CI [53273957156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273957156) passed. U-268 is accepted.

**Quantification:** 123/184 nodes (66.85%) after U-268; this is not the global A5 acceptance numerator.

## 2 January 2027 — U-260 economic-abuse parent, four routes and two nested coercion targets — ACCEPTED

The section 1 parent `DVA:s1-def:L250:economic-abuse` maps to four numbered paragraph routes (a)–(d). Paragraph (d) remains the parent of two nested coercion targets. The open-ended `otherIncluded` constructor is preserved as non-exhaustive “includes” evidence, not a fifth numbered paragraph.

Added typed route tags, forward/reverse source mappings, round-trip proofs, exact-image proof, explicit evidence-route projection, nested coercion-target mapping and active-core/Main inventory projections. Existing entitlement, necessity, permission, complainant-interest and coercion predicates remain unchanged.

Source record: `source/stage1-section1-economic-abuse-source-units-2027-01-02.md`. Implementation commit: `255ce697047f6f41ce209af655edcb3ea55aab15`. Exact-head full CI [53271702259](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271702259) passed at implementation head, including executable model inventory. Documentation/source synchronised head [53271793139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271793139) also passed. U-260 is accepted.

**Quantification:** accepted detailed section 1 source-unit coverage is 62/184 nodes (33.70%); 122/184 (66.30%) remain outside the accepted detailed tranches. This is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-259 functionary parent and two paragraph source units — ACCEPTED

The functionary parent maps to two paragraph units. Paragraph (a) maps to six direct occupational/care routes; paragraph (b) maps to the separate s 2A(1) designation route. Added source IDs, exact-image proof, route-count proofs, active-core projection and executable inventory. Existing external qualification and identity conditions remain unchanged.

Source record: `source/stage1-section1-functionary-source-units-2027-01-02.md`. Implementation CI [53271484060](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271484060) and documentation/source synchronisation CI [53271564378](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271564378) passed. U-259 is accepted.

**Quantification:** 55/184 nodes (29.89%) were covered before U-260; this is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-258 child-exposure parent and two paragraph source units — ACCEPTED

The parent maps two sibling paragraph units: (a) seeing OR hearing domestic violence; (b) experiencing its effects. The three existing exposure modes are grouped without flattening the two-paragraph hierarchy. Shared intentionality, under-18 qualification and same-child/event identity remain unchanged.

Source record: `source/stage1-section1-child-exposure-source-units-2027-01-02.md`. Implementation CI [53271279969](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271279969) and documentation-synchronised CI [53271372350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271372350) passed. U-258 is accepted.

**Quantification:** 52/184 nodes (28.26%) after U-258; this is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-257 domestic-violence parent and sixteen top-level forms — ACCEPTED

The parent maps sixteen top-level paragraph units bijectively to the sixteen DVA-only form constructors. Paragraph (i) remains the parent of two nested residence and workplace/study entry units, mapped separately to their premises groups. The residual harm/reasonable-belief condition remains confined to paragraph (j).

Source record: `source/stage1-section1-domestic-violence-source-units-2027-01-02.md`. Implementation CI [53270858825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53270858825) and documentation-synchronised CI [53271179394](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271179394) passed. U-257 is accepted.

**Quantification:** 49/184 nodes (26.63%) after U-257; this is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-256 domestic-relationship parent and six route source units — ACCEPTED

The parent maps six numbered alternatives bijectively to the six domestic-relationship routes. Close-relationship assessment and shared/formerly shared residence remain confined to route (f).

Source record: `source/stage1-section1-domestic-relationship-source-units-2027-01-02.md`. Implementation CI [53254109991](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53254109991) passed. U-256 is accepted.

**Quantification:** 30/184 nodes (16.30%) after U-256; this is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-255 damage-to-property parent and two mechanism source units — ACCEPTED

The section 1 parent `DVA:s1-def:L159:damage-to-property` and numbered children (a) and (b) are now mapped explicitly: (a) wilful damaging/destruction; (b) threats to damage/destroy. Both share the four unnumbered property-nexus alternatives, retained as a separate typed inventory. Added forward/reverse source-unit mappings, round-trip proofs, exact-image proof, active-core projection `act_only_core_s1_damage_to_property_source_units_map_bijectively_to_mechanisms`, and Main inventory output listing the parent and child IDs. Existing same-actor, same-property, same-complainant, nexus and event regressions remain unchanged.

Source record: `source/stage1-section1-damage-to-property-source-units-2027-01-02.md`. Implementation commits: `a3d74ecb`, `fba7395a`, `2adef914`. Exact-head full CI [53253620066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253620066) passed at source/matrix head `190ccc87b426110467b3e1d0a92ef62a1a0ae2ae`; documentation-synchronised head `8665879d76864864617c1792b3e58b77cc881322` passed [53253918104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253918104), including executable model inventory. U-255 is accepted.

**Quantification:** six accepted detailed semantic tranches cover 20/184 definition-unit nodes (10.87%). U-255 adds three parent/child nodes under verification; if accepted, the explicit tranche count will be 23/184 (12.5%). This is not the global A5 accepted numerator.

## 2 January 2027 — U-254 controlling-behaviour parent and four illustration source units — ACCEPTED

The section 1 controlling-behaviour parent `DVA:s1-def:L146:controlling-behaviour` and its four nested units (a)–(d) are now mapped explicitly. The parent retains the dependence OR subservience effect gateway; the four child source units map bijectively to the four enacted “includes” illustrations. Added forward/reverse mappings, round-trip proofs, exact-image proof, active-core projection `act_only_core_s1_controlling_behaviour_source_units_map_bijectively_to_illustrations`, and Main inventory output listing all four canonical IDs. The examples remain illustrative, not mandatory; the existing predicate and positive/negative semantic tests are unchanged.

Source record: `source/stage1-section1-controlling-behaviour-source-units-2027-01-02.md`. Implementation commits: `fff9f8ec`, `f9ef2b81`, `f2e23648`. Exact-head full CI [53253202644](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253202644) passed at implementation head `8c6237d8a479bdeda07939c680fc154981af535d`; documentation-synchronised head `36fbe9d98e918d6629d1f5b2be03143eb32ff50b` passed [53253425897](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253425897), including executable model inventory. U-254 is accepted.

**Quantification:** five accepted detailed semantic tranches cover 15/184 definition-unit nodes (8.15%). U-254 adds five parent/child nodes under verification; if accepted, the explicit tranche count will be 20/184 (10.87%). This is not the global A5 accepted numerator.

## 2 January 2027 — U-253 communication definition parent source-unit reconciliation — ACCEPTED

The section 1 source unit `DVA:s1-def:L138:communication` is now explicitly identified in `DVAActOnly/Harassment.lean` and `Main.lean`. The existing model distinguishes the DVA's non-electronic “communication” class from the separately defined electronic-communication class and preserves the typed harassment event alternatives in paragraphs (c), (d), (h) and (i). Cross-class substitution is rejected and event identity is preserved. The residual “other means” medium is explicitly typed as `otherNonElectronicMeansOfImpartingInformationOrIdeas`, with positive and negative regressions.

The definition expressly applies to harassment; it is not extended to s 7(1)(gA), whose “communication” order term remains opaque. Source record: `source/stage1-section1-communication-source-unit-2027-01-02.md`. Implementation commits: `7d779a3c`, `3eb55d64`. Existing model CI [52283035544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52283035544) passed the typed-class regressions; exact-head full CI [53252134519](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53252134519) passed at source head `4da37cacc0866cb1ab883dfe6623c930cd36dc98`, including executable model inventory. Documentation-synchronised exact-head CI remains required before U-253 is accepted.

**Quantification:** the four accepted detailed semantic tranches cover 14/184 definition-unit nodes (7.61%). U-253 adds one definition parent and U-254 adds five parent/child nodes under verification; if both are accepted, the explicit tranche count will be 20/184 (10.87%). This is not the global A5 accepted numerator.

## 2 January 2027 — U-252 coercive-behaviour parent source-unit reconciliation — ACCEPTED

The section 1 source unit `DVA:s1-def:L135:coercive-behaviour` is now explicitly identified in the active module and executable inventory. The existing DVA-only model preserves the two direction-specific routes, common compulsion/force condition and route-matched lawful-right condition. The active core exposes the two-route inventory and the no-invented-actor boundary. The form is consumed through the domestic-violence umbrella and typed complainant/respondent links in the s 4 allegation, s 5 interim-order and s 6 capture/final-order routes; a textual search miss outside s 1 is not treated as absence of typed use.

The definition itself does not identify an actor; no actor field is added. Respondent/third-party attribution remains at the separate respondent-evidence-link layer. The lawful-right condition and Act 14/2021 commencement remain opaque/unresolved. Source record: `source/stage1-section1-coercive-behaviour-source-unit-2027-01-02.md`. Implementation commits: `a4411a7a`, `5b78068b`. Exact-head full CI [53251707125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251707125) passed at implementation/source head `f4197725643684ea169bcf3c6432729e39e6bc81`; documentation-synchronised head `792a77af8a21df2226070f5fdadd8069d2bd841f` passed [53251998295](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251998295), including executable model inventory. U-252 is accepted.

## 2 January 2027 — U-251 five close-relationship child source-unit mappings — ACCEPTED

The five nested source units under the section 1 “close relationship” definition are now mapped separately and bijectively to the five criterion constructors in `DVAActOnly/Relationships.lean`: paragraph (a) trust, (b) dependence/commitment, (c) length, (d) frequency and (e) intimacy. Paragraph (b) remains one criterion/source unit; no cumulative or alternative legal threshold is inferred.

Added forward and reverse source-unit mappings, two round-trip theorems, an exact five-unit inventory proof, active-core projection `act_only_core_s1_close_relationship_source_units_map_bijectively_to_criteria`, and executable Main inventory output listing all five canonical IDs. The existing assessment semantics remain unchanged; U-083's interpretation of “with regard to” and the terminal “or” remains open.

Source record: `source/stage1-section1-close-relationship-child-units-2027-01-02.md`. Implementation commits: `d53903da`, `7cd40aaf`, `5fb8bf14`. Exact-head full CI [53251314523](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251314523) passed at implementation/source head `a059d3f25b5825f5c00a2f715dbce318ef288a26`; documentation-synchronised head `e1dc7118696c24d7da702d18f16be3c21a46806c` passed [53251585249](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251585249), including executable model inventory. U-251 is accepted.

**Quantification:** the two earlier semantic tranches cover 8/184 definition-unit nodes (4.35%). U-251 adds five child units; the three accepted detailed semantic tranches now cover 13/184 (7.07%), with 171/184 nodes outside these tranches. This is not the global A5 accepted numerator.

## 2 January 2027 — U-250 section 5(1A)(a) Family Advocate identity and territorial-context integrity — ACCEPTED

The s 5(1A)(a) model previously represented the Family Advocate's external qualification and the proposition that the application court lies within that advocate's area as uncorrelated propositions. It now carries identity-bearing qualification facts and area facts. The qualification identity must equal the Family Advocate identity; the area record must identify both that advocate and the exact application court; and the court-within-area proposition must hold.

Added extraction theorems for the actor identity, court identity and area condition. Positive fixture updated. Negative regressions reject a different qualification person, false external qualification, different area advocate, different court, and false area condition. The referenced Mediation in Certain Divorce Matters Act remains opaque.

Source record: `source/dva-section5-family-advocate-identity-and-area-2027-01-02.md`. Implementation commits: `bf92ee43`, `56fc08b8`, `6fa2d306`. Exact-head full CI [53249985648](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249985648) passed every gate, including executable model inventory, at implementation head `6fa2d30698efa452c3ca4d270657bd2a0d489dcf`. Documentation-synchronised exact-head CI remains required before U-250 is accepted.

**Boundary:** U-250 is a bounded section 5(1A)(a) correction; it does not close A5/U-157, whole-Act Stage 1, Batch 16A–16F, legal/source/commencement holds or independent South African legal review.

## 2 January 2027 — U-249 section 5(1A)(b) designated social-worker identity continuity — ACCEPTED

The s 5(1A)(b) designated-social-worker investigation route previously carried a worker identity and an uncorrelated qualification proposition under Children's Act s 47. The route now carries both the canonical DVA s 17 social-worker registration evidence and identity-bearing opaque s 47 designation evidence. Both evidence identities must equal the same designatedSocialWorkerIdentity. This preserves the existing cumulative s 17 + s 47 treatment recorded in the section 1 coverage matrix; neither external Act is formalised.

Added extraction theorems for both identity joins. Positive fixture updated; negative regressions reject a mismatched s 17 identity, a mismatched s 47 identity, and failed s 47 qualification. The source record is `source/dva-section5-designated-social-worker-identity-2027-01-02.md`.

Implementation commits: `d30d67ba`, `418b545b`, `885165d2`. The first implementation run exposed a proof projection mismatch; it is retained as repair history. Corrected exact-head full CI [53249692654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249692654) is the verification gate for code head `885165d276c7d343f91ebce43dd588d74e1bd519`; final acceptance requires executable model inventory and a passing documentation-synchronised exact-head run.

**Boundary:** this closes neither the 52-term/184-node A5 audit nor whole-Act Stage 1, Batch 16A–16F, source/commencement holds or independent qualified South African legal review.

## 2 January 2027 — four-node section 1 functionary/social-worker mapping tranche

Mapped four additional canonical source units: DVA:s1-def:L354:functionary; DVA:s-1:L356:a; DVA:s-1:L359:b; and DVA:s1-def:L548:social-worker. Each now has an explicit active DVA-only predicate, source/version reference, proof/test anchor and reverse source-unit reference. The social-worker route now binds its opaque s 17 registration qualification to the same identified functionary. Source record: source/stage1-section1-functionary-social-worker-semantic-tranche-2027-01-02.md; nested audit addendum: source/whole-act-nested-unit-audit-2026-12-29.md.

**Quantification:** 4 additional nodes mapped out of the 184-node section 1 definition-unit denominator (2.17% for this tranche). This is not the global accepted numerator and does not imply that only four nodes had prior model coverage. The remaining 180 nodes are not covered by this tranche. Full A5/U-157 and Stage 1 remain OPEN; exact-head full CI [53244045092](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53244045092) passed, including executable model inventory.

---
## 2 January 2027 — U-248 protected-person identity continuity — ACCEPTED

The DVA-only model now binds protected-person status evidence to the identity of the person who is the subject of the relevant reporting, care or maintenance facts. Added DVASection1ProtectedPersonFacts and the canonical disability-evidence constructor. The identity equality is enforced in the section 2A and section 2B reporting predicates, the section 2B procedure and recipient links, care-recipient qualification, and section 7(4)(b) emergency-maintenance qualification. Section 2A protection/recipient links inherit the identity check through DVASection2AReportingTrigger. Section 4 on-behalf and functionary care-giver consumers were migrated. Main.lean's executable inventory now reports the identity-bound protected-person and social-worker paths.

Regression coverage includes positive child, disability and older-person status cases plus four mismatched-identity negative cases (s 2A, s 2B, care recipient and emergency maintenance). Identity-extraction theorems expose the joins. The external Older Persons Act qualification remains opaque.

Source/proof/test record: source/dva-section1-protected-person-identity-bound-consumer-2027-01-02.md. Implementation head 9274c502 passed exact-head full CI [53247920356](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53247920356); documentation-synchronised head 1d57b13c passed exact-head full CI [53248355700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53248355700), including all 336 Lean modules and executable model inventory. Earlier proof/fixture/projection failures were corrected before the accepted head. U-248 is accepted.

**Boundary:** U-248 is a bounded consumer correction, not global A5/U-157 acceptance. The 184-node section 1 audit, whole-Act Stage 1, Batch 16A–16F, legal/source/commencement holds and independent South African legal review remain open.

## 2 January 2027 — U-247 social-worker functionary identity continuity — ACCEPTED

The active DVA-only social-worker functionary route no longer relies on an uncorrelated Prop. The canonical DVASection1SocialWorkerFacts lives in DVAActOnly/Definitions.lean and carries person identity plus an opaque external-registration qualification. DVASection1FunctionaryDetailedQualifies requires the nested evidence identity to equal the functionary identity. The simple section 1 functionary evidence constructor also consumes the typed record. Updated ss 2A, 2B, 4(3) and 18B(3) fixtures/consumers. Positive, wrong-person negative and failed-qualification regressions plus an extraction theorem are present.

Source: source/dva-section1-social-worker-identity-bound-functionary-2027-01-02.md. Exact-head full CI [53244045092](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53244045092) passed at implementation/source/docs head de984411b396a613777d1129b1257d84a247e251. Import-boundary, whitespace, proof-hole, pinned-toolchain, complete Lean build and executable model inventory all succeeded. Earlier runs 53243340133 and 53243704379 exposed missing simplification steps in positive regression fixtures; those proof-script defects were corrected in commits 564716b6, d2f3720c and de984411. The failures remain visible as repair history. The documentation-synchronised U-247 head 7d5c58ae1b5314b1df499b0e76556a8ab46489ed passed exact-head full CI [53244562174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53244562174).

**Boundary:** U-247 closes only the identified social-worker identity-continuity defect and the four-node tranche recorded below. A5/U-157 globally, the remaining section 1 definition-unit audit, whole-Act Stage 1, Batch 16A–16F, source/commencement holds and independent legal review remain open.

---

## 2 January 2027 — continuation verification checkpoint

Live `main` head at pre-update inspection: `69a6f9a926183a8087e79ff0055026c1feab9d21`. Exact-head GitHub Actions run [53242137080](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53242137080) completed successfully; its `build` job passed. This verifies the repository tree at that head, including the import-boundary, whitespace, proof-hole, pinned-toolchain, full-build and executable-model-inventory workflow. The next documentation commit must receive its own exact-head run before it is described as verified.

**Bounded status:** U-242–U-246 are ACCEPTED. The 52-term A5 inventory and 72/72 prescribed-use inventory are accepted as bounded inventories, not exhaustive definition-consumer closure. The 184 section 1 definition-unit consumer/proof/test audit, all-unit Stage 1 semantic acceptance, global Batch 16A–16F assurance, statutory/source holds and independent qualified South African legal review remain OPEN. Whole project: **IN PROGRESS — NOT COMPLETE**.

---

## 2 January 2027 — documentation and verification checkpoint

U-242–U-246 are accepted at code head `e442ec32c7f88d80d2c121bfab09726fc48be143`; exact-head full CI [53239381599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53239381599) passed. The A5 source record was corrected to distinguish the accepted 52-term candidate inventory/72-site prescribed-use slice from the still-open exhaustive 184-definition-unit per-occurrence consumer/proof/test audit. Stale U-242–U-246 verification-pending headings were corrected. Documentation head `e1f0752009339a6e75d0e45da5a672f530cddd6a` passed full exact-head CI [53241874023](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53241874023), including executable model inventory. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.

---

## 2 January 2027 — U-239 s 10(3) outcome notice / s 13(1)(a) ordinary-service composition — ACCEPTED

Added `DVASection10Section13OutcomeNoticeServiceCompliant`. When a s 10(3) varied/set-aside outcome triggers the clerk's notice to both parties, each s 13(1)(a) ordinary-service record must use that exact notice and the correct complainant/respondent recipient. Each service record independently satisfies the s 13 actor qualification and prescribed-manner requirements. The s 10(3) prescribed-notice evidence is bound to the same notice facts. The clerk's s 10(3) responsibility to cause service is not misread as requiring the clerk personally to perform both s 13 services; the statutory clerk, sheriff or peace-officer service routes remain available. Separate service event identities are retained without imposing an unsupported same-event or distinct-event rule. No s 13 service requirement is imposed when the s 10(3) trigger is absent.

Source record: `source/b2-s10-3-outcome-notice-s13-ordinary-service-lifecycle-join-2027-01-02.md`. Code commits: `c1e84fcf` initial composition; `a46af392` source-accurate actor correction; `efc796b8` corrected active-core projection. Corrected exact-head full CI [53234234828](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234234828) passed every gate, including executable model inventory. The initial stale-projection failure [53234222897](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234222897) is retained as repair history, not acceptance evidence. The s 1 clerk consumer matrix and A5 service-actor reconciliation record now include the s 10(3) consumer.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. Batch 16A–16F global assurance, U-157 nested-unit reverse traceability, statutory interpretation/commencement holds and independent qualified South African legal review remain open.


The quantified controlling completion ledger is `docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md` (2 January 2027). It distinguishes the 52 definition candidates, 184 section 1 definition-unit nodes, 72 prescribed-use sites, 720/720 accepted source-path mappings, and 693 total nested-register units (structurally mapped with reverse-ID traceability; 483 AR-attached, 210 unattached, 22 multiply attached, zero unknown). The open gate is Stage 1 semantic/version/proof/test acceptance, not missing source-path IDs.

## 2 January 2027 — U-240 s 4A(8) notice / s 13(1)(a) ordinary-service composition — ACCEPTED

Added `DVASection4ASection13NoticeServiceCompliant`. The s 4A(8) notice's station-commander and respondent service records are joined to the corresponding s 13(1)(a) ordinary-service records by exact notice document, recipient and event identity. Both s 13 service records independently retain immediate-service, prescribed-manner and permitted-actor qualification. The s 4A(8) two-recipient and confidential-annexure requirements remain intact. No same-actor or same-event/distinct-event rule is inferred.

Source record: `source/b2-s4a-8-notice-s13-ordinary-service-lifecycle-join-2027-01-02.md`. Code commits: `5409b1fa` (composition), `a2b8ac48` (active-core projection), `b3807683` (corrected tuple projection). Corrected exact-head full CI [53234898809](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234898809) passed every gate, including executable model inventory. The initial tuple-projection failure [53234750549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234750549) is retained as repair history, not acceptance evidence. The section 1 clerk, sheriff and peace-officer consumer matrix and A5 service-actor reconciliation record now include this s 4A(8) consumer.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. The quantified remaining-work ledger is in `docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md`; global Batch 16A–16F, A5/U-157, source/version and commencement holds, and independent qualified South African legal review remain open.


## 2 January 2027 — U-241 s 5(7)(c) complainant-side order/warrant / s 13(1)(a) ordinary-service composition — ACCEPTED

Added `DVASection5ComplainantOrdinaryServiceLifecycleCompliant`. The s 5(7)(c) certified interim-order copy and original warrant are represented as separate s 13(1)(a) ordinary-service documents. Both are bound to the complainant from the same s 5 application and to the same s 5(7)(c) service event. Each s 13 service independently requires a qualified permitted actor and typed prescribed-manner evidence. The s 5 clerk's responsibility to cause service is retained without imposing an unsupported same-actor requirement. The s 13(1)(b)(ii) shared-residence and s 13(1)(c) alternative-service routes remain separate.

Source record: `source/b2-s5-7-c-complainant-order-warrant-s13-ordinary-service-join-2027-01-02.md`. Code commits: `47cb7bf3` initial composition; `6a4d5685` typed prescribed-use evidence; `b12f72c2` projection repair; `9fe160ce` initial positive-fixture and extraction repair; `54fe6903` expanded definition reductions; `1c3f2d8f` complete positive fixture; `68e5384c` active-core projection. Corrected exact-head full CI [53236428227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53236428227) passed every gate, including executable model inventory. **U-241 is accepted.** The section 1 clerk, sheriff and peace-officer consumer matrix and A5 reconciliation now include this consumer.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. The quantified remaining-work ledger is in `docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md`; global Batch 16A–16F, A5/U-157, source/version and commencement holds, and independent qualified South African legal review remain open.


---
---

---

---

---

## U-238 — s 11 publication trigger-independence regressions — ACCEPTED

Added three named theorems to `DVAActOnly/Section11AttendancePublication.lean`: `dva_s11_no_direction_does_not_require_qualified_court`, `dva_s11_no_publication_does_not_trigger_identity_prohibition`, and `dva_s11_identity_prohibition_applies_without_court_direction`. They exercise the independent s 11(2)(a) identity-publication rule and conditional s 11(2)(b) direction rule without changing either compliance predicate.

Source record: `source/b2-s11-publication-independent-trigger-regressions-2027-01-02.md`. Code head `062db1bac9e3a677be8f24094820c10054ea4cb9`; exact-head full CI [53226953447](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53226953447) completed successfully; all gates passed, including the executable model inventory. U-238 is accepted for this bounded regression. The s 11(2) commencement interval remains separately unresolved; U-096 is a distinct s 18(1) interpretation hold.

## U-237 — ACCEPTED

Exact-head full CI [53223416421](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53223416421) passed at code head `d16df4827da428a7dbefd2bdd2fe81fa9c2492d5`. The 16-form s 1 domestic-violence inventory now has duplicate-free and exhaustive-membership proofs, supplementing its existing length theorem. Source record: `source/b2-s1-domestic-violence-form-inventory-exhaustiveness-2027-01-02.md`; matrix update: `source/section-1-definitions-coverage-matrix.md`. This is accepted internal enumeration assurance only.

**Still open:** A5/U-157 exhaustive definition-consumer and reverse traceability; global Batch 16A–16F semantic-vacuity/identity/chronology audit; U-056/U-076/U-078/U-083/U-096/U-177 and s 6A source/commencement holds; independent qualified South African legal review; final exact-head CI after documentation synchronization. Project remains **IN PROGRESS — NOT COMPLETE**.

## U-237 verification detail — ACCEPTED

Added `dva_s1_domestic_violence_forms_are_nodup` and `dva_s1_every_domestic_violence_form_is_in_inventory` in `DVAActOnly/DomesticViolenceForms.lean`. Together with the existing length theorem, these prove the inventory is a duplicate-free enumeration of every constructor in the declared 16-form type. The matrix now describes the typed umbrella and its same-complainant/constituent-predicate composition.

Implementation: `d16df4827da428a7dbefd2bdd2fe81fa9c2492d5`; source record: `source/b2-s1-domestic-violence-form-inventory-exhaustiveness-2027-01-02.md`; matrix update: `fe43d676c266ef66ca01767381e75403bb3cc68f`. Exact-head full CI [53223416421](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53223416421) passed all gates, including executable model inventory. U-237 is accepted for internal enumeration assurance only, not proof of legal completeness or closure of U-157.

## Latest verification checkpoint — 2 January 2027: positive service-lifecycle witnesses accepted

**Latest accepted code head:** `076c7c7936317800a516a4b41d1ad6264e2bfb5f`; exact-head full CI [53221500353](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53221500353) passed the DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory.

Additional positive satisfiability witnesses now complement the U-233/U-234 extraction and negative regressions:
- U-233 `u233PositiveFixture` proves the s 5(2) interim-order lifecycle and s 13(1)(a) ordinary-service record can be satisfied with the same sheriff identity/route, respondent, order document and event. Exact-head CI [53221398693](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53221398693) passed.
- U-234 `u234PositiveFixture` proves the triggered s 5(4)(a) clerk-service and s 13(1)(a) record can be satisfied with the same notice, respondent, event and DVA clerk facts. Exact-head CI [53221500353](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53221500353) passed.

U-231–U-234 remain accepted. The A5/U-157 clarification also stands: the 52-term candidate inventory, source-first dispositions, 185-node section 1 source map and 72/72 prescribed-use slice are accepted bounded outputs; exhaustive per-use definition-consumer, proof/test, source-version and reverse declaration mapping remains open. See `source/a5-section1-service-actor-definition-consumer-reconciliation-2027-01-02.md`.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. Global Batch 16A–16F, U-157, statutory interpretation/commencement holds and independent qualified South African legal review remain open.

---

## U-157 / A5 status clarification — 2 January 2027

The 52 section 1 definition candidates have been inventoried and given source-first, candidate-level dispositions; the 185-node section 1 source hierarchy is mapped; and the 72/72 prescribed-use slice is operationally joined. These are accepted bounded outputs, **not proof that every definition has every active consumer linked**. The section 1 coverage matrix correctly remains marked **A5 PARTIAL**. The remaining U-002/U-157 work is exhaustive per-use consumer reconciliation for the definition units, active DVA-only predicate/proof/test mapping, source/version disposition and reverse declaration-to-source coverage, together with global cross-section semantic-vacuity/identity assurance.

A new bounded service-actor consumer tranche is recorded in `source/a5-section1-service-actor-definition-consumer-reconciliation-2027-01-02.md`: the clerk, sheriff and peace-officer service routes are reconciled across ss 5, 6 and 13 (U-232–U-234). This does **not** close A5 or U-157 globally.

---

## Superseding continuation — 2 January 2027: U-231–U-234 accepted; Section 13 ordinary/shared/alternative service lifecycle integrity

**Latest accepted code head:** `30c2caa18b7ec101d3779429d951faeffcc8a7c2`; exact-head full CI [53220304543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53220304543) passed all gates, including the executable model inventory. U-231 [53218995490](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218995490), U-232 [53219431882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219431882), and U-233 [53219806612](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219806612) also passed exact-head CI. U-231–U-234 are accepted bounded corrections.

**U-231 — s 13(1)(a)–(b) shared-residence prescribed service:** prescribed-manner evidence is tied to the exact affected-recipient facts consumed by the complete shared-residence route; extraction binds use-site, service event and document; detached-recipient rejection and active-core projection included. Source: `source/b2-s13-shared-residence-prescribed-service-end-to-end-2027-01-02.md`.

**U-232 — s 13(1)(a) service of the s 6(5)(a) original order:** ordinary service is joined to the same s 6 final-order lifecycle, respondent, document, event and actor identity/route. Negative regressions reject substituted document, recipient, event and actor. Source: `source/b2-s13-ordinary-s6-original-order-service-lifecycle-join-2027-01-02.md`.

**U-233 — s 13(1)(a) service of the s 5(2) interim order:** ordinary service is joined to the full s 5 interim-order lifecycle, respondent, order, event and actor. Negative regressions reject substituted order, respondent, event and actor. Source: `source/b2-s13-ordinary-s5-interim-order-service-lifecycle-join-2027-01-02.md`.

**U-234 — s 13(1)(a) service of the s 5(4)(a) show-cause notice:** when the court-directed clerk-service trigger is present, ordinary service is tied to the same show-cause notice, respondent, event and clerk facts. The no-service branch remains conditional; court-authorised alternative service remains separate under U-230. First CI exposed a projection error; corrected without weakening the predicate. Source: `source/b2-s13-ordinary-s5-no-order-show-cause-service-lifecycle-join-2027-01-02.md`.

**Accepted bounded work:** U-219–U-234. This is not whole-Act completion.

**Remaining project gates:** Batch 16A–16F global assurance; U-157 substantive reverse assurance of every operative source unit to an active predicate/test or reasoned non-formalisation, plus cross-section semantic-vacuity/identity/source-version audit; statutory interpretation/commencement holds U-056/U-076/U-078/U-083/U-096/U-177 and s 6A; independent qualified South African legal review; and exact-head CI after this documentation synchronization. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Superseding continuation — 2 January 2027: U-231–U-232 accepted; s 13/s 6 service lifecycle integrity

**Latest accepted code head:** `db96693d98a139183ff09aabf9a87f8dfc3480cd`; exact-head full CI [53219431882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219431882) passed all gates, including executable model inventory. U-231’s supporting implementation and active-core projection passed [53218378387](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218378387) and [53218995490](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218995490), respectively. U-231 and U-232 are accepted bounded corrections.

**U-231 — s 13(1)(a)–(b) shared-residence prescribed service:** the prescribed-manner evidence now uses the exact affected-recipient facts consumed by the complete shared-residence service route. The extraction theorem binds use-site, service event and document identity; a detached-recipient rejection and active-core projection are included. Source record: `source/b2-s13-shared-residence-prescribed-service-end-to-end-2027-01-02.md`.

**U-232 — s 13(1)(a) ordinary service of the s 6(5)(a) original order:** a separate composition now binds the ordinary immediate-service record to the s 6 final-order lifecycle's respondent-side original order, affected/served respondent, service event and actor identity/route. Negative regressions reject a substituted document, recipient, event or actor. It does not conflate ordinary service with shared-residence hand service, alternative service, or complainant-side copy/warrant service. Source record: `source/b2-s13-ordinary-s6-original-order-service-lifecycle-join-2027-01-02.md`.

**Accepted bounded work:** U-219–U-232. This is not whole-Act completion.

**Remaining project gates:** global Batch 16A–16F assurance; U-157 substantive reverse traceability; statutory interpretation/commencement holds U-056/U-076/U-078/U-083/U-096/U-177 and s 6A; independent qualified South African legal review; and exact-head CI after this documentation synchronization. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Superseding continuation — 2 January 2027: U-231 accepted; s 13 prescribed/shared-residence service continuity

**Latest accepted code head:** `dc9ddea6728588f984a21ce120071e47fdc4ff33`; exact-head full CI [53218995490](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218995490) passed all gates, including the executable model inventory. The supporting U-231 implementation at `e9955630e17290e1f2ff2b286e189c2bea778e78` also passed full CI [53218378387](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218378387). Source record: `source/b2-s13-shared-residence-prescribed-service-end-to-end-2027-01-02.md` (commit `1e498caf4e5a178db7cbe4f66aa605bc9f972dbc`).

**U-231 — s 13(1)(a)–(b) shared-residence prescribed service:** added `DVASection13SharedResidencePrescribedEndToEndFacts` and its compliance predicate. The typed prescribed-manner evidence must now refer to the exact affected-recipient facts consumed by the complete shared-residence service route. Extraction binds prescribed use-site, service event and document identity; a detached-recipient regression rejects a second service record. Added active-core projection `act_only_core_s13_shared_residence_prescribed_service_uses_same_event_and_document`. Statutory triggers and the distinction between ordinary service and shared-residence hand service are preserved.

**Accepted bounded work:** U-219–U-231. This is not whole-Act completion.

**Remaining project gates:** global Batch 16A–16F assurance; U-157 substantive reverse traceability; statutory interpretation/commencement holds U-056/U-076/U-078/U-083/U-096/U-177 and s 6A; independent qualified South African legal review; and exact-head CI after this documentation synchronization. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Historical checkpoint — 2 January 2027: U-225–U-230 cross-section lifecycle compositions accepted

Historical U-219–U-230 checkpoint: code head `1230ea51de431a3ddfaefebd7f5971d0a7d2cd45`; exact-head full CI [53217904181](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53217904181) passed every gate, including executable model inventory. Subsequent accepted U-239–U-241 are recorded in the current checkpoints above.

**U-225 — s 10(1)(a) prescribed application evidence:** wrappers for variation-application, court-decision and clerk-notice routes require the typed prescribed-use record to contain the exact application facts used by the corresponding s 10/s 6 lifecycle. Extraction binds use-site, application-notice event and protection-order matter to the same s 6 final order; detached-application rejection and active-core projections are included. Exact-head CI [53215006925](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215006925) passed at `87ab7d632111c304f2e38a7ecfd94b40915b7ec4`.

**U-226 — s 10(3) prescribed outcome notice:** the s 10/s 6 clerk-notice composition requires prescribed notice evidence to use the exact notice facts in the same clerk-notice lifecycle. Extraction binds use-site, notice event and protection-order matter to the same s 6 final order. Negative theorems reject detached notice facts, wrong notice event and wrong order. The trigger remains conditional on variation or setting aside. Exact-head CI [53215427012](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215427012) passed at `70974cbf74df3dcf524d0c1c95dc2e3cde0733e5`.

**U-227 — s 9(4)(a) prescribed final-order notification:** the typed prescribed-notification record is joined to the same notification facts used by the s 9(4)(b) station-commander lifecycle and the s 6 final-order lifecycle. Extraction binds use-site, notification event and order identity to the same s 6 final order. Negative theorems reject detached notification facts, wrong event and wrong order. The s 9(4)(a) trigger remains conditional. Exact-head CI [53215967654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215967654) passed at `c2aadf80b40254fb995b57cc1e00332e715bb5e1`.

**U-228 — s 13(1)(c) alternative service of a s 6 document:** added a cross-section composition requiring effected alternative-service execution and prescribed evidence to concern the same s 6 document, affected party and service event. The document route distinguishes the respondent-side original order from the complainant-side certified copy/warrant. No unsupported same-court condition is added. Negative theorems reject detached prescribed facts, wrong s 6 service event and wrong document/party. The prescribed-use evidence trigger remains tied to the court making the alternative-service order; actual execution is separately required. Exact-head CI [53216919709](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53216919709) passed at `d3d3766162381894de5832479eef10261e0b905a`.

**U-229 — s 13(1)(c) alternative service of a s 5 interim order:** added a composition requiring the effected alternative-service execution and prescribed evidence to concern the exact s 5 interim-order document and one of its application parties. The s 5 capture/notification record has no service-event field, so no false event equality is asserted; the alternative-service execution retains its own positive event identity. Exact-head CI [53217353391](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53217353391) passed at `e130df7fbb0a5a94199a54769057c59642bb012f`.

**U-230 — s 13(1)(c) alternative service of the s 5(4)(a) show-cause notice:** added an explicit alternative-service branch for the no-interim-order route. It preserves the prescribed notice-form requirement and service of the application/supporting affidavits, but does not incorrectly require ordinary `serviceEffectedInPrescribedManner` alongside a court-ordered alternative. It binds the alternative execution to the same show-cause notice, respondent and s 5 service event, with detached-execution, wrong-document, wrong-event and wrong-respondent rejections. Exact-head CI [53217904181](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53217904181) passed at `1230ea51de431a3ddfaefebd7f5971d0a7d2cd45`.

Source records:
- `source/b2-s10-prescribed-application-s6-lifecycle-composition-2027-01-02.md`
- `source/b2-s10-outcome-notice-s6-lifecycle-composition-2027-01-02.md`
- `source/b2-s9-final-order-prescribed-notification-s6-lifecycle-2027-01-02.md`
- `source/b2-s13-alternative-service-section6-document-lifecycle-join-2027-01-02.md`
- `source/b2-s13-alternative-service-section5-interim-order-lifecycle-join-2027-01-02.md`
- `source/b2-s13-alternative-service-section5-no-order-show-cause-lifecycle-join-2027-01-02.md`

**Remaining project gates:** global Batch 16A–16F assurance; U-157 substantive reverse traceability; statutory interpretation/commencement holds U-056/U-076/U-078/U-083/U-096/U-177 and s 6A; independent qualified South African legal review; and exact-head CI after this documentation synchronization. Project status remains **IN PROGRESS — NOT COMPLETE**.


## Current continuation — 1 January 2027

Latest accepted code head remains `0a83facab60f747f29cef3760020866ceabccbfe`, exact-head full CI [53206570859](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206570859) passed all gates. U-213, U-214, U-215 and U-216 are accepted bounded Section 8 closures.

**U-217 — implemented; CI pending:** further-warrant processing under s 8(3) is now composed separately with the source-specific s 5(2) interim-order and s 6 final-order lifecycles. When the s 8(3) trigger is present, the prior warrant, protection order, issuing court, complainant and respondent must match the selected lifecycle and s 1 order-source/use-context. The existing conditional trigger is preserved. Source: `source/b2-s8-3-source-order-lifecycle-join-2027-01-01.md`. Working code head `111f9139cceb9583a02dddbbeb57fcb803ee83a3`; exact-head CI [53206997115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206997115) has passed the boundary, proof-hole, whitespace, toolchain and full Lean build gates; executable model inventory is still running.

The whole project remains **IN PROGRESS — NOT COMPLETE**. Global Batch 16A–16F, U-157 substantive reverse traceability, retained statutory interpretation/commencement holds and independent qualified South African legal review remain open.

---

## Superseding accepted checkpoint — 1 January 2027

**Latest accepted code head:** `0a83facab60f747f29cef3760020866ceabccbfe`; exact-head full CI [53206570859](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206570859) passed every gate: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory.

**Accepted Section 8 Batch 16 closures:**
- **U-213:** s 8(1)(a) prescribed warrant form is composed with both the s 5(2) interim-order and s 6 final-order lifecycles, using the same authorisation facts.
- **U-214:** s 8(4)(a) prescribed breach affidavit and s 8(4)(c) prescribed notice are bound to the same breach-response records and both order lifecycles.
- **U-215:** triggered s 8(3) further-warrant processing is bound to the same previously issued s 8(1)/(2) warrant, protection order and court.
- **U-216:** the s 8(3) prescribed affidavit is bound to the exact further-warrant facts used by the prior-warrant lifecycle.

All four are bounded technical closures, not global Batch 16 acceptance. The verification repair history for U-215 is retained in its source record.

**Still open:** source-sensitive s 5(2)/s 6 party/order joins for the further-warrant branch; global Batch 16A–16F assurance and U-157 substantive reverse traceability; unresolved statutory interpretation/commencement holds (including U-056/U-076/U-078/U-083/U-096/U-177 and s 6A); independent qualified South African legal review; exact-head CI on the fully synchronised final tree. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Superseding accepted checkpoint — 1 January 2027

**Latest accepted code head:** `13ad19a97a450d6ead01b244fe57fd93eb9e952d`; exact-head full CI [53205718026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205718026) passed all gates, including executable model inventory. U-214 is accepted. U-213 is also accepted at `3f10d87e5f8ede4758c5b6d2812502005e99bec7`, exact-head CI [53205327583](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205327583).

**U-213:** composed the s 8(1)(a) prescribed-form evidence with both s 5(2) and s 6 warrant lifecycles, binding it to the same authorisation facts.

**U-214:** composed the s 8(4)(a) prescribed breach affidavit and s 8(4)(c) written notice with the exact breach-response handover/notice records and then with both s 5(2) and s 6 lifecycles. All statutory triggers remain conditional. Source: `source/b2-s8-breach-response-prescribed-lifecycle-join-2027-01-01.md`.

**Still open:** global Batch 16A–16F assurance and U-157 substantive reverse traceability; unresolved statutory interpretation/commencement holds (including U-056/U-076/U-078/U-083/U-096/U-177 and s 6A); independent qualified South African legal review; final exact-head CI on the fully synchronised tree. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Current execution checkpoint — 1 January 2027

**Latest accepted code head:** `3f10d87e5f8ede4758c5b6d2812502005e99bec7`; exact-head full CI [53205327583](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205327583) passed all gates, including executable model inventory. U-213 is accepted.

**Current working code head:** `13ad19a97a450d6ead01b244fe57fd93eb9e952d`. Exact-head full CI [53205718026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205718026) has passed the DVA-only boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution and complete Lean build; executable model inventory is in progress. U-214 remains unaccepted pending that final gate. Source: `source/b2-s8-breach-response-prescribed-lifecycle-join-2027-01-01.md`.

**U-213 finding and correction:** s 8(1)(a) prescribed-form evidence existed separately from the s 5(2) and s 6 warrant lifecycles. Added both lifecycle compositions and active-core projections, requiring exact authorisation-facts identity while preserving conditionality. U-213 exact-head CI passed.

**Recently verified:** U-210 regression hardening [53203335480](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203335480) passed; U-212 [53203421097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203421097) passed; U-209's integrated s 7 lifecycle [53203950384](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203950384) passed. The latest documentation head before this checkpoint also passed [53204848550](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53204848550).

**Remaining work is not discharged:** global Batch 16A–16F audit and final reverse traceability; U-157 substantive assurance; all retained statutory interpretation and commencement holds (including U-056/U-076/U-078/U-083/U-096/U-177 and s 6A); independent qualified South African legal review; exact-head CI on the final synchronised tree. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Current authoritative implementation checkpoint — 1 January 2027

**Latest accepted code head:** `c8b5b5208c852fa2bf0925219923770a036ab1c4`; exact-head full CI passed [53203950384](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203950384). **Current documentation/main head:** `89f7b827cad0d42dad11513adb62e5ff090b98b9`; exact-head full CI passed [53204519055](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53204519055).

**Focused Batch 16 closures:** U-209 (section 7 order/court/party lifecycle integration and conditionality); U-210 (section 2B reporting/protection/procedure continuity); U-211 (section 2A reporting/protection active-core projection); U-212 (section 4A(11) expiry-report prescribed-information/manner active-core projection). Each is a bounded technical acceptance, not global Batch 16 completion.

**Still open:** Batch 16A–16F global actor/protected-person, order/court/proceeding, incident/document chronology, statutory alternatives/conditionality, semantic-vacuity/unused-fact and reverse-traceability assurance; U-157 substantive assurance; U-177 legal interpretation; retained statutory interpretation and commencement holds; independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**. A green Lean build is not a legal-completeness certificate.

---

## Current authoritative status — 1 January 2027

**Latest accepted code head:** `fbadbbc2e1d2caa314cd404f8d1ce908e1259260` on `main`. Exact-head full CI [53198545882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882) passed every gate: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. No Lean warnings were emitted in the accepted build.

**Batch 16 focused closures:** U-180–U-201 focused structural, actor/order, service-event, metadata and cross-section lifecycle corrections. U-188 removes disconnected s 9(3) metadata; U-189 binds s 9(4)(a) notification to the s 6 final-order lifecycle; U-190 binds the s 6(6)(a) forwarding record to that same final-order lifecycle. These are bounded technical closures; the global 16A–16F audit remains open.

**Accepted foundation:** AR-001–AR-093; A5's 52 definition candidates and 72 prescribed-use joins; AR-011–AR-030; 18 Preamble/Arrangement units; 185 section 1 source units; and 720/720 source-path mappings.

**Still open:** Batch 16A–16F global actor/protected-person, order/court/proceeding, event/document chronology, statutory alternatives/conditionality, semantic-vacuity and reverse-traceability review; U-157 assurance; retained legal/commencement holds; and independent qualified South African legal review. The project remains **IN PROGRESS — NOT COMPLETE**.
---
## 31 December 2026 — current implementation checkpoint (supersedes earlier counts below)

**Latest accepted code head:** f16444dfcf8a8bac001ea86560e98d95026770ac on main. Exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The later documentation/crosswalk updates also passed exact-head full CI [53034081534](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53034081534).

**Prescribed-use status:** 72/72 distinct operative use-sites are joined across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The s 19(1)(a)/(d) references are regulation-authority scope descriptions, not additional consumer sites; s 19(1)(e) uses the verb “prescribe”. U-107's prescribed-use audit is closed. Fifteen negative Lean theorems protect the five latest s 9/10/13 joins.

**Semantic batch 1:** AR-001–AR-010 is accepted at the exact-head CI above. The batch corrected s 2A discretionary further-service semantics, designation identity/route evidence, s 2A/s 2B report and recipient identity links, s 2A(3) report-linked immunity, s 3 arrest/assistance separation, and s 3A suspicion identity continuity. The s 13 shared-residence end-to-end model now binds immediate service and personal hand-service to one service-event identity. The full review is recorded in source/b2-ar001-ar010-semantic-review-2026-12-31.md.

**U-124 — CLOSED:** the s 3(3)(b) prescribed-list recipient, notice recipient and explanation recipient are bound to the same DVA-defined complainant, and the explanation is bound to the same notice. Four negative regressions reject wrong list recipient, notice recipient, explained notice and explanation recipient. Exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed every stage, including executable model inventory. The earlier open-issue wording below is superseded; the wider AR/Stage 1 semantic and reverse-traceability gates remain separate.

**Historical worklist (superseded):** at this checkpoint the next step was AR-011–AR-020. Subsequent AR-001–AR-093 batch-level source/model/test acceptance is now complete. Current remaining work is the Stage 1 semantic/version/proof/test gate across 720 source units (structural path/reverse-ID mapping accepted), exhaustive A5 per-use definition-consumer closure across 52 terms/184 definition nodes, global Batch 16A–16F assurance, A1 source-currency/effective-interval review, statutory interpretation/commencement holds and independent South African legal review. A successful Lean build is not legal completeness.

# Current-Act completion progress

**Status date:** 31 December 2026  
**Target:** current operative Domestic Violence Act 116 of 1998, as amended and updated. Historical versions are not deliverables.  
**Status:** IN PROGRESS — NOT COMPLETE.  
**Working branch:** `main`; no branches or pull requests without express authorisation.

## Verified implementation checkpoint

- **Latest accepted code head:** `f16444dfcf8a8bac001ea86560e98d95026770ac`.
- **Exact-head full CI:** [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed at `f16444dfcf8a8bac001ea86560e98d95026770ac`.
- **Gates passed:** DVA-only import/scope boundary, whitespace validation, proof-hole/admitted-proof scan, Lake resolution, full Lean build and executable model inventory.
- **Previous CI defects:** the s 5B prescribed-consumer negative proofs failed because the updated fixture records were not unfolded in the contradiction proofs. The proofs were corrected; the exact-head run above passed. A subsequent inventory-hardening increment added explicit no-duplicates and constructor-completeness proofs and also passed.

A green build verifies formal consistency and the executable inventory at the tested head. It is not a legal opinion, proof of real-world facts, or evidence that the whole Act is complete.

## Accepted current-Act increments

### Section 1 — “prescribed” definition: 72-site master inventory

The canonical inventory now contains 72 distinct use-sites across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13, all joined to operational consumers with event/matter identity bindings and the s 1/s 19 regulation predicate. The ten s 4A sites cover route-conditional application form/manner, issued-notice form, two separate service events, clerk notification/forwarding events, other prescribed repository information, execution and expiry-report information/manner. Source: `source/dva-section1-prescribed-s4a-consumer-closure-2026-12-31.md`. Exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at `5c0fa0ed3e6eece01dbb3481331be1b52f13ab9b`.

### Section 1 — “prescribed” definition: section 8 consumer closure

Four s 8 prescribed-form use-sites now join the warrant-authorisation, further-warrant affidavit, breach-affidavit and written-notice consumers. Evidence binds to warrant, affidavit, protection-order or notice identity and preserves the statutory issue/handover triggers. Source: `source/dva-section1-prescribed-s8-consumer-closure-2026-12-31.md`. Exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at `5c0fa0ed3e6eece01dbb3481331be1b52f13ab9b`.

### Section 1 — “prescribed” definition: section 6 consumer closure

Nine s 6 prescribed-use sites now join three final-order form routes, two return-date notification routes, final-order service and police-station forwarding. Evidence binds to order, notification, service and forwarding identities. Source: `source/dva-section1-prescribed-s6-consumer-closure-2026-12-31.md`. Exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at `5c0fa0ed3e6eece01dbb3481331be1b52f13ab9b`.

### Section 1 — “prescribed” definition: section 5 consumer closure

Twelve s 5 use-sites are joined to interim-order form, respondent service, immediate/no-order/post-service clerk notifications, prescribed show-cause notice, complainant service and police-station forwarding. The evidence is bound to the corresponding order, notice, service, notification or forwarding identity; statutory triggers remain conditional. Source: `source/dva-section1-prescribed-s5-consumer-closure-2026-12-31.md`. Exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at `5c0fa0ed3e6eece01dbb3481331be1b52f13ab9b`.

### Section 1 — “prescribed” definition: section 5A subpoena consumer

Section 5A(1)'s prescribed subpoena-issuance manner is joined to the same subpoena event/matter identity through `DVASection5ASubpoenaPrescribedLinked`. Wrong-event and wrong-use-site regressions pass. Prescribed manner remains opaque. Source: `source/dva-section1-prescribed-s5a-consumer-closure-2026-12-31.md`. Exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at `5c0fa0ed3e6eece01dbb3481331be1b52f13ab9b`.

### Whole-Act semantic review — AR-001–AR-010

The first ten-rule semantic batch is accepted at code head `f16444dfcf8a8bac001ea86560e98d95026770ac`, exact-head CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564). It corrected s 2A discretionary service/referral semantics, designation/person identity, s 2A/s 2B report/recipient links, report-linked immunity, s 3 arrest/assistance separation, and s 3A information-holder/residence suspicion identity. The detailed rule-by-rule review is in `source/b2-ar001-ar010-semantic-review-2026-12-31.md`. U-124 is closed for s 3(3)(b) recipient and same-notice identity continuity by exact-head CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114).

### Section 1 — “prescribed” definition and section 5B source-use inventory

### Section 1 — third-party actor outsider evidence

The current DVA-only model requires six distinct identity-bound relationship-route records for the same complainant/actor pair and rejects outsider status where any corresponding domestic relationship is established. Respondent nexus and actor conduct remain separate statutory disjunctions. Identified consumers were migrated across child exposure, unauthorised entry, residual conduct, third-party harassment relief, third-party deeming and respondent domestic-violence evidence linkage. Source: `source/dva-section1-third-party-actor-six-route-outsider-evidence-2026-12-31.md`. Exact-head full CI [52997096618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52997096618) passed.

### Section 1 — “prescribed” definition and section 5B source-use inventory

The active DVA-only definition now records that a matter is prescribed only where it is provided for by a regulation made under DVA s 19. The s 5B bridge enumerates 19 form/manner use-sites, binds each occurred use to its event and matter identities, and requires the s 1 definition predicate. Inventory proofs establish exact length, no duplicates and coverage of every constructor. Positive and negative regressions cover qualification, wrong event, wrong matter and unprovided matter. Regulations and forms remain opaque and outside scope. Source: `source/dva-section1-prescribed-s5b-current-consumer-2026-12-31.md`. Exact-head CI [53006786138](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53006786138) passed.

### Other accepted current-Act corrections

- s 7: current-text refinements U-108–U-123 include cumulative s 7(2)(a) terms, base-order dependency, target and destination identity, relevant-station recommendation, child-address/order continuity and refusal/contact branch consistency. Each bounded increment has exact-head CI evidence in the unresolved register and checklist.
- s 17: current-only offence and penalty mapping; superseded version selectors and unsupported declaration-identity requirements are excluded from the active core.
- s 18(2): AR-083 corrected to the Minister/DPP consultation model; s 18(1) authorisation remains separately tracked under AR-082/U-096.
- ss 21–22: active mapping corrected to `DVAActOnly/ClosingProvisions.lean`; no proclamation-derived commencement date is assigned.
- Current-source records for ss 17–18B distinguish enacted wording from commencement intervals not established by the permitted Act corpus.

## Remaining work — authoritative controlling gates (2 January 2027)

Accepted work is no longer pending: AR-001–AR-093 were accepted across Batches 1–10; A5's 52-term candidate inventory and source-first dispositions were accepted in Batch 11; exhaustive per-use consumer closure remains open; AR-011–AR-030 were accepted in Batches 12–13; Preamble/Arrangement's 18 units were accepted in Batch 14; Section 1's 185 nested units were mapped in Batch 15. The 72 prescribed-use sites and 720/720 locator paths are also closed structural inventories.

| Gate | Current position | Remaining acceptance evidence |
|---|---|---|
| Batch 16A actor/protected-person continuity | Active. U-172/U-174/U-175/U-176/U-178/U-179 focused technical sub-gates closed. U-177 supports both possible s 6(5) actor arrangements pending legal interpretation. | Complete consumer-by-consumer party/actor/recipient qualification and identity review across all relevant sections. |
| Batch 16B order/court/proceeding continuity | Active. | Same-order, issuing/service-court, case/application and party identity joins across cross-section compositions; positive/negative regressions. |
| Batch 16C event/document chronology | Active. | Incident, communication, notice, affidavit, service, forwarding, notification and capture identity/timing consistency, preserving conditional triggers. |
| Batch 16D alternatives/conditions/discretion | Active. | Source-led audit of every OR/AND alternative, proviso, exception, time limit, mandatory duty and discretionary power. |
| Batch 16E semantic-vacuity and unused facts | Active. U-160/U-161/U-162/U-173/U-180 are focused closed sub-gates. | Whole-core unused-field/fact scan, tautology/vacuity audit, disconnected metadata and duplicate/unreachable declaration review; focused s 9 and s 10 unused-fact corrections U-219–U-223 accepted. |
| Batch 16F source/reverse traceability | Active. U-157 partial structural reconciliation. | Finish 693-unit source-to-predicate/test and reverse mapping; reconcile A1 current-text/amendment/effective-interval evidence; exact-head full CI. |
| Interpretation/commencement | Open holds: U-056, U-076, U-078, U-083, U-096 and U-177; Act 14/2021 s 28(1) commencement interval unresolved at permitted source boundary. | Reasoned independent South African legal interpretation; no inferred commencement or correction of enacted wording. |
| Independent review/release | Open. | Qualified reviewer, dated reasoned report, comment dispositions, limitations statement and reproducible final CI. |

The 693-to-AR relation's 210 non-AR-attached nodes are not automatically orphaned: 26 structural roots and 184 section 1 definition nodes have dedicated mappings in Batches 14–15 and A5. U-157 nevertheless remains partly open because mapping does not prove global semantics, source currency or legal completeness.

## Explicitly excluded

No work is required on regulations, prescribed forms, directives, National Instructions, tariffs, other statutes' substantive rules, case law, policies, operational records or historical Act versions. DVA references to those matters remain opaque where required by the current Act. Their exclusion is not an unresolved task.

## Immediate execution order

1. Continue Batch 1 in the current B1/B2 order, not by expanding architecture or historical reconstruction.
2. In parallel where independent, finish A5 definition-consumer closure and the section 5B–5C source/semantic audit.
3. Generate and reconcile the deterministic bidirectional traceability report.
4. Run the semantic-vacuity and cross-section identity audit against the active DVA-only core.
5. Maintain the interpretation and commencement blockers as explicit, bounded issues; do not invent legal answers or external evidence.
6. Synchronise all controlling documents and run exact-head full CI after the final documentation commit.

**Completion rule:** The project must not be labelled complete while any operative current-Act unit lacks an accepted disposition, any active predicate lacks source provenance, any unexplained traceability gap remains, or independent legal review is absent. A technically green Lean build alone is insufficient.


## Prescribed-use integration correction — 31 December 2026

The finite s 5B prescribed-use inventory is not counted as closure of the operational consumers. Its abstract `eventOccurs`, `eventIdentity` and `matterIdentity` inputs are not yet derived from the active direction, service, application, court-decision, removal-order, challenge and provider-register records. The current s 5B operation modules still contain independent `Prop` flags for prescribed form/manner compliance. This is a concrete next implementation batch, not a legal-review blocker. See `source/dva-section1-prescribed-s5b-current-consumer-2026-12-31.md`.


## s 5B(2) prescribed-service operational join — accepted

`DVASection5BDirectionServicePrescribedLinked` now composes the actual direction-service record with section 1 evidence for the prescribed manner. It binds the evidence event to the direction identity, rejects a wrong-direction evidence item, and preserves the court-authorised alternative-service route without requiring prescribed-service evidence when that route is used. Exact-head full CI [53006786138](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53006786138) passed at code head `54695fd3f42dc2ad5cd9051715f53682f73d6ab5`.

**Remaining:** the other no unjoined s 5B prescribed-use sites and the prescribed uses in ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 6, 8, 9, 10, 13 and 19 still require actual consumer joins or reasoned dispositions. Full occurrence inventory: `source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md`.


## s 5B provider application/decision prescribed-use batch — accepted

The initial application/decision increment temporarily added a separate prescribed-form affidavit use-site for s 5B(4)(b). Source verification subsequently showed that the provider's additional evidence must be by affidavit but its form is not prescribed; the unsupported use-site was removed and the finite inventory returned to 19. The application manner, application affidavit form, conditional additional-evidence request manner and outcome-notice form/manner remain joined to the application identity. See the corrected source note `source/dva-section1-prescribed-s5b-application-decision-join-2026-12-31.md`.


## s 5B(6)(a) removal-order prescribed-use batch — accepted

The prescribed removal-order form and manner were joined to the actual `DVASection5BRemovalOrderTargetFacts` record, with both evidence items bound to the removal-order identity. At that intermediate checkpoint, 8 of 19 use-sites had operational joins; the subsequent challenge, provider-register and direction/information batches closed the remaining uses. Exact-head full CI [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) passed at code head `03ff4a33dac5378552c4d80f66e44beea1ac2047`. The final 19/19 disposition is recorded in `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md`.


## 31 December 2026 — s 5B(6)(a) prescribed removal-order join — ACCEPTED

Added `DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` and imported it into `DomesticViolenceActCore.lean`. The wrapper composes the existing `DVASection5BRemovalOrderTargetQualifies` operational record with section 1 prescribed evidence for both the removal-order form and manner. Both evidence event and matter identities are bound to the actual `removalOrderIdentity`. Four negative theorems reject a substituted form event, form matter, manner event or manner matter. Regulation and form contents remain opaque.

Exact-head full CI [53026803279](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53026803279) passed at `74a753c9516ed52c60f145fd9c8753e0cc7cd681`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Updated s 5B position:** all 19 of 19 prescribed-use constructors are operationally joined. The wider Act-wide prescribed-use audit, 93-rule semantic review and per-unit 720-source-unit Lean proof/test and reverse-traceability work remain open.


## 31 December 2026 — s 5B prescribed-use closure

<badge color="success">72/72 currently inventoried use-sites operationally joined</badge>

All 19 distinct s 5B prescribed-use constructors are composed with active operational facts and identity anchors. The s 4, s 4A, s 5A, s 5, s 6 and s 8 batches add 29 further use-sites; ss 9, 10 and 13 add five. The master inventory is 72/72 across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. Exact-head full CI [53029936199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53029936199) passed at `6481d69111daa08489f6c879740169e65b72f68b`, including the executable model inventory. The prescribed-use slice of U-107 is closed; the broader section 1 definition-consumer audit remains open. See the dated section-specific closure notes.

**Source correction:** s 5B(4)(b) does not prescribe the form of the provider's additional-evidence affidavit; s 5B(6)(c) prescribes the form of the court's request affidavit, while the provider's evidence is by affidavit. The model preserves that distinction.


## 31 December 2026 — cross-section prescribed-use expansion

**72/72 currently inventoried use-sites are now operationally joined** across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The master finite inventory in `DVAActOnly/Definitions.lean` has exact-length, duplicate-free and completeness proofs. Each generic prescribed-use evidence record is tagged with a canonical use-site and bound to the operational event/matter identity and the s 1/s 19 definition. The s 5B-specific 19-site inventory maps into this master list.

Exact-head full CI [53026803279](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53026803279) passed at code head `74a753c9516ed52c60f145fd9c8753e0cc7cd681`. Details: source closure notes for ss 2–5B.

**Still open at this checkpoint:** the broader 52-term section 1 definition-consumer audit beyond “prescribed”; the 93-rule semantic review; per-unit 720-source-unit / 693 nested-unit semantic, proof/test and reverse-traceability closure; semantic-vacuity and cross-section integrity; bounded interpretation/commencement; independent South African legal review.


## 31 December 2026 — continuation batch: s 2A, ss 2B–3A and s 13

The continuation review corrected several semantic and proof-level defects:

- s 2A: preserved the optional character of further services/referral and corrected theorem projections to expose only mandatory reporting and risk-assessment duties.
- s 2B: repaired recipient-definition projections and a nested record fixture; exposed report-identity links in the core recipient theorems.
- s 3(3): removed an unsupported scene-attendance threshold and an erroneous arrest-route dependency; restored the assisting SAPS-member condition, bound further assistance to the responsible non-SAPS peace officer, and added negative regressions.
- s 3A: linked suspicion to the same information-holder, private residence and SAPS member; added wrong-person/wrong-residence regressions and an identity-continuity theorem. Actual presence remains observational rather than a statutory gateway condition.
- s 13(1)(a)–(b): linked ordinary immediate service and shared-residence personal service to one service-event identity; added a mismatched-event negative regression.

At head `7f2a37b228bd5d385c6fb1bca7bb3d321b1d1775`, exact-head CI [53033567064](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033567064) had passed the import-boundary, whitespace, proof-hole, Lake-resolution and full Lean-build steps. The executable model-inventory step remained in progress at the time of recording. Do not mark this run fully green until its final conclusion is successful.

The accepted 72/72 prescribed-use operational joins and 720/720 source-path/canonical-ID mappings remain accepted. They do not close the broader section 1 definition-consumer audit, 93-rule semantic review, per-unit 720-row proof/test and reverse-traceability acceptance, commencement/interpretation dispositions, or independent legal review. See the updated whole-Act aggregate completion plan for the dependency-ordered remaining work.


## 31 December 2026 — AR-001–010 accepted; AR-011–020 corrections underway

Exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed at `f16444dfcf8a8bac001ea86560e98d95026770ac`, including executable model inventory. This accepts the integrated s 2A, s 2B proof, s 3(3) and s 3A identity correction batch (AR-001–010 source review).

The next source review found two additional s 4A defects:
- U-125: s 4A(7) allowed an empty selected-action list. The predicate now requires at least one monitoring action while retaining the statutory freedom to select any subset of the three classes.
- U-126: s 4A(8) required distinct service-event identities. That unsupported condition has been removed; both recipients must still be served in the prescribed manner, and a same-event case is explicitly not excluded.

Historical pre-acceptance checkpoint: U-124/U-125 were awaiting exact-head full CI at this point. They and U-126 were subsequently accepted in [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114). AR-011–020 was subsequently accepted in Batches 2/3; the remaining source-review scope is Stage 1 semantic/version/proof/test acceptance, not the earlier AR batch worklist.


## 31 December 2026 — U-124 regression completion and proof repair

The s 3(3)(b) recipient-identity review has now been carried through to four negative regression cases: wrong prescribed-list recipient, wrong notice recipient, wrong explained-notice identity and wrong explanation recipient. The active predicate already binds each of these to the DVA-defined complainant and same notice where the corresponding statutory possibility condition applies. The final regression proof projections were corrected in commit `f68bd7321967`.

Historical verification checkpoint: U-124, U-125 and U-126 were subsequently accepted at exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114), including executable model inventory. The earlier pending status is superseded.


## 31 December 2026 — U-127 s 4A(8) Annexure confidentiality

The s 4A(8) model previously prohibited disclosure only when an Annexure identity was present. That left a vacuous path where an absent identity allowed the disclosure flag to be true. The predicate now makes non-disclosure unconditional, while separately requiring an identified Annexure to be attached. Added a negative theorem for disclosure even when no Annexure identity is supplied. U-127 is implemented; exact-head full CI is pending.


## 31 December 2026 — U-128 s 4A(7) command identity

The s 4A(7) monitoring direction now binds the member's commanding-officer identity to the station commander named in the direction. Added a theorem exposing the equality and a negative regression rejecting a different commander. U-128 is implemented; exact-head full CI remains pending.


## 31 December 2026 — U-129 s 4A(5)–(6) optional additional evidence

The s 4A(6) issuance predicate no longer requires additional evidence to have been considered. The sworn application and both statutory reasonable-grounds findings remain mandatory; s 4A(5) evidence remains discretionary, with any evidence actually considered required to form part of the record. Added a no-additional-evidence issuance theorem. U-129 is implemented; exact-head full CI remains pending.


## 31 December 2026 — U-130 active DVA-only s 5A identity correction

The active s 5A warning route no longer treats absence of a warning as permission; it requires an actual court warning. Subpoena and warning routes now require a qualified DVA court and bind the same person, proceeding and process event to the s 5A(3) failure. The material-production limb is bound to the specified subpoena material and cannot be established on a warning-only route. Earlier U-100–U-102 records are legacy-only and do not close the active DVA-only core. Added positive/negative/boundary regressions; exact-head full CI remains pending.


## 31 December 2026 — U-131 s 4A(9)(a) common-event notification correction

Removed the unsupported requirement that the three clerk duties (outcome notification, service/return notification and certified-copy forwarding) occur in distinct events. Each duty retains its own prescribed-use evidence; a common event identity is permitted. U-131 is implemented; exact-head full CI remains pending.


## 31 December 2026 — U-132/U-133 Section 4A execution and expiry-report identity

U-131 replaces the s 4A(11) delegate Boolean with identity-bound delegation to the station commander named in the s 4A(7) direction; it also requires a positive report identity. U-132 requires a positive execution-event identity only when s 4A(10) execution actually occurs, retaining prescribed manner as a conditional requirement. Both corrections are implemented; exact-head full CI is pending.


## 31 December 2026 — U-134 s 5(2) prescribed-form consequence

The s 5(2) compliance predicate now requires an issued interim order to use the prescribed form and have a positive order identity. The form field defaults to false rather than silently asserting compliance when omitted. Positive and negative compliance regressions have been added, and the s 5 court wrapper projects the strengthened order result. Exact-head full CI remains pending.


## 31 December 2026 — AR-021–030 semantic continuation

Added the dedicated AR-021–030 semantic review and reconciled the crosswalk. Active s 5A subpoena/warning process identity (U-130), s 4A(9) common notification event (U-131), s 4A(11) delegate identity (U-132), s 4A(10) execution identity (U-133), current DVA court qualification for s 5(1)/(1A)/(2) (U-134), and s 5(2) prescribed form/order identity (U-135) are implemented or in final integration.

The s 5(2) court and prescribed-form changes affect dependent capture/effect consumers. CI runs identified proof and fixture issues, which were repaired. Exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed all stages including executable model inventory. Batch 3 remains open only for complete nested-unit source/semantic and reverse-traceability review.


## 31 December 2026 — Batch 4 AR-031–040 commenced; U-136–U-138

Added `source/b2-ar031-ar040-semantic-review-2026-12-31.md` and updated the crosswalk. U-136 corrects s 5B(1)(b)(iv)–(v) availability/data consistency and passed exact-head full CI [53040324169](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53040324169). U-137 strengthens s 5B(6)(a) by binding the removal order to the same protection order, requiring immediate removal/disablement and composing prescribed form/manner into the end-to-end path. U-138 binds s 5B(10) cost inquiries and State-refund decisions to a qualifying DVA court and the same payment-order identity. The U-137/U-138 full Lean build passes; executable model inventory and exact-head CI remain pending.


## 31 December 2026 — Batch 4 verification and U-139 source correction

U-137 (s 5B(6)(a)) and U-138 (s 5B(10)(b)–(d)) passed exact-head full CI [53043008108](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53043008108) at code head `9dd67b7f4809280dd1221c6c94066c91f6fd9031`, including the DVA-only import boundary, whitespace validation, prohibited-proof scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory. U-137 now binds the removal order to the same positive protection-order identity and qualifying DVA court, requires immediate removal/disablement, and propagates prescribed form/manner into the end-to-end path. U-138 binds held cost inquiries and State-refund decisions to the same qualified court and payment-order identity.

U-139 remains open. Its earlier description incorrectly asserted an express “unless the court orders otherwise” exception in s 5B(10)(a). The current consolidated source says the complainant is liable for the specified costs; the court's separate discretion to make a payment order appears in s 5B(10)(c). The issue register and AR-037 crosswalk now reflect that distinction. Remaining U-139 work is to bind actual incurred cost categories to the relevant complainant, direction, provider, communication and statutory lifecycle events without inventing an exception to paragraph (a).

Batch 4 is not accepted as a whole: U-139 and the complete s 5B/s 5C nested-unit source/semantic and reverse-traceability review remain open. Next batch remains AR-041–050, beginning with s 5C(3), then s 6 and s 6A.


## 31 December 2026 — U-140 s 5C(2) conditional other-application validation

The s 5C(2) pending-application predicate previously required a qualifying second complainant record even when no other s 5(1) application was pending. It now validates the current application unconditionally and validates the second complainant/respondent record and same-party comparison only when another application is pending. When the other application is pending and the parties match (including role reversal), joint handling, adjournment for a s 6 hearing and notification/service directions remain mandatory. Added a theorem proving that a no-pending case does not depend on the second-application record and a projection theorem for the pending branch. Exact-head full CI is running; AR-040 nested-unit source/semantic and reverse-traceability review remains open.


## 31 December 2026 — U-139 partial cost-event identity implementation

The s 5B(10)(a) cost-liability predicate now consumes a qualifying s 5B(1) direction gateway, binds the same complainant, directed provider, direction and communication identities, and requires that costs were actually incurred. Positive and negative regressions cover wrong complainant/provider/direction/communication and no-cost cases. The active core exposes the identity continuity. The source interpretation was corrected: s 5B(10)(a) has no express court-otherwise exception; the discretionary payment order is in s 5B(10)(c).

U-139 remains open pending exact-head full CI and a category-specific review of s 5B(7) notification and s 5B(6)(a) removal costs, which may involve a provider distinct from the s 5B(1) directed provider. Do not close AR-037 until that provider/event continuity is resolved.

## 31 December 2026 — exact-head failure analysis and U-139 proof repair

The stated head `9dca7e6d5058fe39367fab923b78af10d0e12362` was not accepted: exact-head run [53044215978](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53044215978) completed with failure at **Execute model inventory**. The full Lean formalisation build had passed; the executable inventory exposed six proof failures in `DVAActOnly/Section5BProviderRegisterAndCosts.lean` (the positive cost-liability fixture and five negative variants). The underlying cause was that the fixture's direction-gateway qualification was no longer simplified through the updated shared fixture projection.

Commit `ccbdb9e2362049c279fc5c2ad9cd603753dcd702` adds an explicit simp theorem connecting the cost-liability fixture to the shared, independently proved s 5B(1) direction gateway. This is a proof/fixture repair; it does not weaken the cost-liability predicate or alter statutory semantics. Exact-head CI [53044538631](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53044538631) was queued at the time of this update and must pass every gate, including executable model inventory, before U-139/U-140 can be marked verified.

U-139 remains semantically open: the category-specific event/provider identity question for s 5B(7) notification costs and s 5B(6)(a) removal costs is not resolved by the fixture repair. Batch 4 remains open.


## 31 December 2026 — Section 5C integration and s 5B cost-category continuation

- The supplied-head inventory failure was traced to the whole-core theorem for s 5C(2): it attempted to prove facts about the second application without assuming that a second s 5(1) application was pending. The core theorem now takes that statutory condition explicitly. Exact-head full CI [53045018152](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53045018152) passed at `8ab34e787b530465820b00e45eded0376befad6d`.
- U-139's first single-provider/single-event representation has been replaced by category-specific cost-event fields. The s 5B(1)(b) furnishing event, s 5B(7) respondent-notification event and s 5B(6)(a) removal-order event now have separate incurred-cost flags and event identities. Notification costs consume the typed notification record and bind its information provider to the directed provider; removal costs consume the typed removal-order target and bind provider/order/communication to that order. The tariff-category list is constrained to match the categories actually incurred rather than requiring every category in every case.
- The cost-category implementation is not yet accepted. The latest full workflow [53045931519](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53045931519) is still running at the time of this update; its exact conclusion must be checked. Positive and negative category-specific notification/removal fixtures, independent removal-only applicability and complainant/order identity continuity remain to be completed before U-139 closes.
- Batch 4 (AR-031–040) remains IN PROGRESS. Do not advance Batch 5 until U-139, the U-140 core composition, nested-unit review and reverse traceability for this batch are accepted.


## 31 December 2026 — U-139 category-event regression expansion

The s 5B(10)(a) implementation now separates the three incurred-cost events and their statutory provider/event sources. It no longer imposes the s 5B(1)(b) direction gateway on removal-only costs: the gateway is conditional on furnishing/notification costs, while removal costs are linked to the s 5B(6)(a) target, the protection-order complainant identity, removal-order identity, provider and communication. Regression coverage now includes furnishing-only, notification-only, removal-only (including a distinct hosting provider), combined furnishing/notification with distinct event identities, duplicate event identity, phantom categories, no-cost, wrong notification provider/direction, and wrong removal complainant/provider/order/communication.

The current exact-head full workflow is queued at [53047132390](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047132390), head `bf5a7136f95cc6ed08b51aacedbd93262c0122dd`. The build/inventory result is not yet accepted. U-139 and Batch 4 remain open pending exact-head full CI and source/nested-unit/reverse-traceability review.


## 31 December 2026 — latest U-139 proof-integration checkpoint

The current implementation factors the s 5B(1)(b)/s 5B(7) direction context into a separate predicate so it is required only when those cost categories are incurred. The s 5B(6)(a) removal-only branch instead binds the complainant identity carried by the protection-order target, the removal order, provider and communication. Positive/negative regressions cover furnishing-only, notification-only, removal-only with a distinct hosting provider, combined furnishing/notification with separate event identities, duplicate event identity, category exactness, and mismatched provider/direction/complainant/order/communication.

Latest code head: `64cf91cf60b0aee615b0849e524b8179b1965d6b`. Exact-head workflow [53047435029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047435029) is still in progress at the time of this update; do not treat the model as verified until the full inventory completes successfully. The next acceptance gate is full CI, followed by the outstanding source/semantic review, nested-unit reconciliation and reverse traceability. Batch 4 AR-031–040 remains open; Batch 5 AR-041–050 remains unstarted.


## 31 December 2026 — latest U-139 verification state

The category-specific cost implementation now uses a factored direction-context predicate. The s 5B(1)(b) direction gateway applies conditionally to furnishing and respondent-notification costs; removal-only costs are tied instead to the s 5B(6)(a) target and its protection-order complainant, removal-order, provider and communication identities. Separate incurred flags and event identities remain in force, and the tariff-category list must match the events actually incurred. Regressions cover the three individual categories, combined furnishing/notification, duplicate event identity, category exactness and provider/direction/complainant/order/communication mismatches.

Latest code head: `6f8e389c203053b78d67155487f6f8e270f46725`. Exact-head full CI [53047953665](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047953665) has completed the Lean build and is still executing the model inventory at the time of this note. U-139 is not verification-accepted until the inventory and full workflow pass. Batch 4 AR-031–040 remains open; Batch 5 AR-041–050 remains unstarted. Source/nested-unit/reverse-traceability review remains an acceptance gate.


## 1 January 2027 — U-139 implementation and executable verification complete

The s 5B(10)(a) cost model now distinguishes the three statutory cost categories and their incurred events. Furnishing and respondent-notification costs bind to the s 5B(1)(b) directed provider/direction but have distinct event identities. Removal/disablement costs bind to the s 5B(6)(a) order target, provider, complainant and communication and may involve a distinct hosting provider. Removal-only costs do not require a furnishing direction. Exact tariff-category membership follows actual incurrence. Regressions cover each category, the combined furnishing/notification case, distinct hosting provider, event collisions, no-cost/phantom-category and provider/direction/order/communication/complainant mismatches.

Exact-head full CI [53053096003] passed at `b252b8082901753f5733cf41b9065a567cf21f23`, including DVA-only import boundary, whitespace validation, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. U-139 is closed for implementation and executable verification. AR-037 source/nested-unit and reverse-traceability review remains part of Batch 4 acceptance.

**Current programme state:** Batch 4 AR-031–040 remains in progress pending the full ss 5B–5C(2) nested-unit source/semantic/reverse-traceability audit. Batch 5 AR-041–050 (s 5C(3), s 6 and s 6A) remains gated and unstarted. Beyond those batches: complete the 93-rule review through AR-093; reconcile 693 nested units and 720 source rows; complete the 52-term section 1 definition-consumer audit, semantic-vacuity/cross-section integrity, commencement/interpretation holds and independent South African legal review.


## 1 January 2027 — Batch 4 accepted

Completed the 69-unit nested-source semantic mapping for AR-031–AR-040 (64 s 5B rows plus s 5C(1)–(2)), including per-unit model/test evidence, reverse module-to-source mapping and active-core import reachability. Audit: `source/b2-ar031-ar040-nested-unit-review-2027-01-01.md`. U-139's three-category s 5B(10)(a) cost model and regressions are exact-head CI verified. **Batch 4 is accepted.**

Batch 5 AR-041–AR-050 is now active: s 5C(3), s 6 and s 6A continuation. Whole-Act semantic/reverse-traceability acceptance for all 720 source rows and remaining nested units, the 52-term section 1 definition-consumer audit, semantic-vacuity/cross-section integrity, commencement/interpretation holds, independent South African legal review, and AR-051–AR-093 remain open.


## 1 January 2027 — Batch 5 started; scope corrected

Batch 5 AR-041–AR-050 covers s 5C(3), s 6, s 6A and s 7(1)–(2), not merely s 5C(3), s 6 and s 6A. The nested-source denominator is 82 units. Program increment and nested-unit mapping are now recorded in `docs/PROGRAM_INCREMENT_BATCH_5_AR041_AR050.md` and `source/b2-ar041-ar050-nested-unit-review-2027-01-01.md`. Semantic/source review, regression completion and exact-head full CI remain in progress.


## Batch 5 — s 6A directive coverage refinement

The nested-unit audit identified a substantive model gap: s 6A(3) directive issuance had been represented by one opaque proposition, despite the statutory ten-subject list. Replaced that with a typed ten-subject inventory and completeness/no-duplicates requirement, preserving capture (i) as distinct from secure retention and subsequent production (h). Added complete, missing-capture, missing-retention and duplicate regressions. Latest code commits: `e1b19eb106d51a59c019f995d532c3583c29d646`, `a2f1277ca4ad56bbb8645dc8a6ca8698a1bda240`, `3def07ce5222cbbae0a3abf828208577ed8ac97a`. Exact-head CI pending; AR-048–049 remains open.


## U-141 — s 6A(3) directive coverage verified

The former opaque directive-issuance proposition is now accompanied by an explicit ten-subject statutory inventory and complete/no-duplicate coverage requirement. The model separately represents secure retention/subsequent production (h) and document capture (i), and keeps actual issuance plus both consultation requirements. Complete, missing-capture, missing-retention and duplicate regressions pass. Exact-head full CI succeeded at `544cd69e126b3f653aa3c720dcae4b5a746c1982` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055025068)). U-141 is closed for implementation and executable verification; s 6A commencement remains unresolved.


## 1 January 2027 — Batch 5 accepted; Batch 6 started

Accepted AR-041–AR-050 across 82 nested source units. The per-unit matrix, source/version review, semantic findings and reverse module-to-source map are in `source/b2-ar041-ar050-nested-unit-review-2027-01-01.md`. U-141's ten-subject s 6A(3) directive coverage correction passed exact-head full CI at `ffe3859e213b823b08725728320383af0891ca01` ([workflow [53055456150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055456150)]).

Batch 6 AR-051–AR-060 is active: s 7(3)–(7), s 8(1)–(6), s 9(1)–(3), initially counted as 49 nested-source rows; final reconciled denominator is 56. The remaining programme includes AR-061–AR-093, 720-row semantic/reverse-traceability acceptance, 52-term section 1 consumer audit, semantic-vacuity/cross-section integrity, commencement/interpretation holds and independent South African legal review.


## 1 January 2027 — Batch 5 accepted

Batch 5 AR-041–AR-050 is accepted for its 82 nested source units, semantic model coverage and reverse traceability. The tranche covers s 5C(3), s 6, s 6A and s 7(1)–(2). U-141 closed the s 6A(3) directive coverage gap: all ten statutory subjects are explicit and required, duplicate-free; capture (i) is separate from secure retention/subsequent production (h). Full exact-head CI passed at `ffe3859e213b823b08725728320383af0891ca01` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055456150)).

Batch 6 AR-051–AR-060 is now active: s 7(1)(c), s 7(3)–(7), s 8(1)–(6), s 9(1)–(3), with 55 nested source units. Whole-Act semantic/reverse-traceability, 52-term definition-consumer, semantic-vacuity/cross-section integrity, commencement/interpretation and independent South African legal-review gates remain open.


## 1 January 2027 — Batch 6 mapping established

Created the 55-unit source-to-model/reverse-traceability matrix for AR-051–AR-060: s 7(1)(c), s 7(3)–(7), s 8(1)–(6), s 9(1)–(3). Audit: `source/b2-ar051-ar060-nested-unit-review-2027-01-01.md`. All 55 IDs are assigned to active modules and semantic evidence; detailed source/version/semantic review, any needed regressions and exact-head full CI remain in progress.


## U-142 identified and corrected in code — verification pending

The s 7(6) child-contact model did not bind the respondent to the same protection-order respondent or link the condition to a typed protection-order identity. Added section 1 protection-order definition facts, same-order and same-respondent constraints, a theorem, and negative regressions for order mismatch, respondent mismatch and invalid s 6-only context. Code commit `2c059317e620668a8b2de32b67f673c117852b89`; exact-head full CI pending. AR-050 is reopened pending successful verification; do not treat the previous Batch 5 acceptance as final until this correction passes.


## Batch 6 inventory correction

Intermediate correction: the first reconciliation moved the denominator from 49 to 50 by including the s 9 component heading and one s 7 unit; this was later superseded by the inclusion of s 7(4A) and its five nested units. Detailed matrix: `source/b2-ar051-ar060-nested-unit-review-2027-01-01.md`.


## U-143 identified and corrected in code — verification pending

The s 9(1)(a)/(b) "person in the domestic relationship" categories previously used opaque boolean facts and did not bind the person to the complainant identity in the section 1 relationship. Replaced both booleans with explicit identity equality; updated positive cases and added positive/negative target and subject regressions. Code commit `b69ddcca64507598df7409255f1b02159cb3a0e4`; exact-head full CI pending. AR-059 remains open until verification passes.


## U-142 — core theorem composition corrected

The local s 7(6) module and regressions built; exact-head full CI then found the existing core theorem still projected the old seven-field result. Updated `DomesticViolenceActCore.lean` to include the typed order identity, section 1 qualification/context and respondent identity. Code commit `0c8fab25f2a73052eeecb82feaf00c6e41fbf165`; replacement exact-head full CI pending.


## U-142 and U-143 — exact-head verification passed

U-142's s 7(6) protection-order/respondent identity link and U-143's s 9(1) complainant-bound domestic-relationship target/subject model both pass the full DVA-only workflow at code head `0c8fab25f2a73052eeecb82feaf00c6e41fbf165` ([53056942230](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53056942230)). This includes import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete formalisation build and executable model inventory. Both issues are closed for implementation and executable verification. Batch 5 AR-041–AR-050 is re-accepted; Batch 6 AR-051–AR-060 remains active.


## U-144 identified and corrected in code — verification pending

The s 9(3) model allowed a weapon to be both already returned and subject to a forfeiture order. Added the invariant that forfeiture requires the weapon not to have been returned; updated three positive forfeiture fixtures and added a negative regression for the conflicting state. Code commit `e6029f08987ee5509ae728d74ef838c542167b9f`; exact-head full CI pending. AR-060 remains open.


## U-144 — exact-head verification passed

The s 9(3) return/forfeiture state conflict is closed. Forfeiture requires the weapon not to have been returned; positive forfeiture fixtures were corrected and the negative conflict regression passes. Exact-head full CI passed at `e6029f08987ee5509ae728d74ef838c542167b9f` ([53057417927](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53057417927)). U-144 closed for implementation and executable verification; AR-060 remains within Batch 6's broader acceptance.


## Batch 6 scope correction

A further source-register reconciliation found that the earlier 50-row denominator omitted s 7(4A) and its five nested units, which are explicitly included in AR-052. Corrected Batch 6 denominator: **56 rows** (20 s 7, 22 s 8, 14 s 9). The detailed matrix now includes all 56 source-unit IDs and maps s 7(4A) to `Section7SubstanceAbuseEnquiry`.


## Batch 7 scope and U-145

Released Batch 7 AR-061–AR-070 with 47 candidate statutory paths (s 9(4): 6; s 10–13: 41). U-145 records the apparent mismatch between detailed locator-crosswalk paths and the 693-row nested-source register for s 10–13, plus the 42-versus-43 count in the crosswalk's s 10–14 section. The batch must reconcile source snapshot, canonical ID, nested register, locator ledger and ActRule attachments before acceptance.


## 1 January 2027 — Batch 6 accepted

Accepted Batch 6 AR-051–AR-060 across 56 nested source units (s 7(3)–(7), including s 7(4A), s 8(1)–(6), s 9(1)–(3)). The source-to-model/test matrix and reverse map are in `source/b2-ar051-ar060-nested-unit-review-2027-01-01.md`. U-142, U-143 and U-144 are closed. Exact-head full CI passed at `65ea40cbb9c324a7a7bb36af7b6fe43a0b62a1f5` ([53058619786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53058619786)).

Batch 7 AR-061–AR-070 is active. U-145 tracks the per-unit reconciliation between locator paths, nested-register rows and B1–B2 ActRule attachments for s 10–13; the 42/43 crosswalk count is also open.


## U-145 closed — schema-aware reconciliation

The apparent nested-register gap was caused by reading only the hierarchy-schema table. Both register schemas were compared: all 47 Batch 7 destination IDs are unique and present in the 693-row nested register, and all 47 source IDs are present in the 720-row locator ledger. The 42/43 count is reconciled by excluding the s 14 component heading from the 43-row table. U-145 is closed. The separate 676-row B1–B2 processing provenance remains open.


## U-146 identified and corrected in code — verification pending

The s 13(2) model previously treated "appropriate cases" as a means test and did not bind the court duty to a DVA-qualified court. It now uses an explicit court appropriateness determination, same court identity and section 1 court qualification; the scheme covers both beneficiary classes without inventing means criteria. Added court mismatch/unqualified-court negatives and a non-appropriate-case boundary. Code commits are recorded in `docs/UNRESOLVED_ISSUES.md`; exact-head CI pending. AR-070 remains open.


## U-146 source correction — 1 January 2027

The earlier U-146 court-appropriateness interpretation was wrong. Retained s 13(2) expressly requires State assistance for a complainant or respondent who does not have the means to pay service fees. Removed the invented court trigger and restored the explicit means condition. Scheme coverage applies to both party classes; the fee route requires Act service, payable fee, lack of means and correct party identity. Added positive/negative party-class, identity and no-means boundary regressions. Implementation commits: `cf2b363d78a2d86c85e515973f20027af410ff6b`, `f552a142d2d93271302d35fee54f83665ac4c186`, `9f50c73d6c65b335856c7bf6306b823556a8a1c7`. Exact-head CI pending.


## 1 January 2027 — Batch 7 accepted; Batch 8 active

Batch 7 AR-061–AR-070 is accepted for its 47 source paths, per-unit source/version mapping, active module/predicate/test mapping, semantic boundaries, reverse module-to-source mapping and exact-head full CI. U-145 is closed; U-146 is closed after the source correction restoring s 13(2)'s express means test and removing the invented court trigger. Full CI passed at `e490629da79882bdfac6d668d0650d6b7c83ae5c` ([53102778196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53102778196)).

Batch 8 AR-071–AR-080 is active: s 14, s 15(1)–(2), s 16 and s 17(1)–(3), covering 29 nested source units. Program increment: `docs/PROGRAM_INCREMENT_BATCH_8_AR071_AR080.md`.

Separate open programme gates remain: the 676-row B1–B2 historical processing-subset generator/input provenance; AR-081–AR-093; whole-Act 720-row semantic/reverse-traceability acceptance; 52-term section 1 definition-consumer audit; semantic-vacuity/cross-section integrity; commencement/interpretation holds; A1 source-currency/visual verification; and independent South African legal review.


## Batch 8 — U-147/U-148/U-149 corrections in progress (1 January 2027)

The first Batch 8 review identified three identity/provenance gaps and corrected the active models: U-147 binds mandatory s 15(2) costs to the same final s 6 order and court; U-148 replaces the s 17(1)(a) bare contravention flag with typed same-order/term/respondent/current-validity breach facts; U-149 binds s 17(1)(d) affidavit/declaration statements to the same document, declarant and (for declarations) Act application. Positive and negative regressions and active-core projections are added. Exact-head full CI remains pending.


## 1 January 2027 — Batch 8 accepted; Batch 9 active

Batch 8 AR-071–AR-080 is accepted for 29 nested source units, source/version mapping, active-core predicate/regression mapping, reverse traceability and exact-head full CI. U-147 binds s 15(2) costs to the same final s 6 order/court; U-148 binds s 17(1)(a) to the same current s 7 order/term/respondent breach; U-149 binds s 17(1)(d) to the same s 8(4)(a) affidavit or Act declaration/document/application/declarant. CI passed at `18f37e9f8b9835324a815ba667d73be8e3d69380` ([53104451043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53104451043)).

Batch 9 AR-081–AR-090 is active: s 17(4), s 18(1)–(5), s 18A(1)–(4), s 18B, s 19(1)–(2) and s 19A; 62 nested source units. Program increment: `docs/PROGRAM_INCREMENT_BATCH_9_AR081_AR090.md`.

Separate open gates: 676-row B1–B2 historical processing-subset provenance; AR-091–AR-093; whole-Act 720-row semantic/reverse-traceability acceptance; 52-term definition-consumer audit; semantic-vacuity/cross-section integrity; commencement/interpretation holds; A1 source-currency/visual verification; independent South African legal review.


## 1 January 2027 — Batch 9 U-150 correction verified

The s 19 audit found that one boolean did not distinguish complainant/respondent means-based financial assistance, and that legal-aid scheme compliance accepted a single recipient rather than all five statutory classes. U-150 is now closed: both party classes are separately required under s 19(1)(b)(i); s 19(1)(c) requires coverage of complainant, respondent, person with disability, older person and child, with identity-bound DVA definition evidence where applicable and an opaque external older-person qualification. Exact-head full CI passed at `582ddd4c2592e860bfd93714a8d23f3f6e0dbf90` ([53105810499](https://github.com/zharia/legal-za-domestic-violence-act)). Batch 9 remains active for the other 60 units and source/reverse-traceability acceptance.


## 1 January 2027 — Batch 9 U-151/U-152 corrections verified

U-151 closes the narrow s 18(1) authorisation identity gap: both broad and narrow readings now require identity-linked authorisation by the DPP or a senior member designated in writing by that DPP. U-152 corrects s 19A's assent-based 12-month deadline to 25 January 2023 and models the failure report as due before the end of February 2023, with a separate month-end proof. s 19A commenced on publication 28 January 2022 under Act 14 s 28(2). Exact-head full CI passed at `08a704e2b9db985e949d18f26385493cdf276be4` ([53107011196](https://github.com/zharia/legal-za-domestic-violence-act)). Batch 9 remains active for the remaining semantic and reverse-traceability work.


## 1 January 2027 — Batch 9 accepted; Batch 10 released

Batch 9 AR-081–AR-090 is accepted for all 62 nested-source units. The unit matrix contains 62 unique canonical IDs (no duplicates), maps each to active DVA-only modules and semantic proof/test evidence, and supplies the reverse module-to-source map. U-150, U-151 and U-152 are closed. Exact-head full CI passed at `08a704e2b9db985e949d18f26385493cdf276be4` ([workflow https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53107011196]). The s 18(1) broad/narrow reading, external qualification inputs and Act 14/2021 s 28(1) commencement holds remain explicit and unresolved where required.

The 676-row B1–B2 historical input provenance is also reconstructed and documented in `source/b1-b2-676-row-generator-input-manifest-2026-12-29.md`: the 676 input IDs are enumerated against the 686-row source snapshot and extraction-category rule; the separate 693-row output attachment relation is reproduced in its own manifest. This closes the historical-input membership/provenance task, not the semantic meaning of the 93 AR anchors or all 693 nested nodes.

**Batch 10 AR-091–AR-093 is now active:** s 20 and the Schedule, s 21 savings/repeal, and s 22 short title/commencement. Its combined source slice is 22 units: 13 in the 693-row nested register plus nine supplemental Schedule parent/operation IDs in the separate Preamble/Schedule register. Program increment: `docs/PROGRAM_INCREMENT_BATCH_10_AR091_AR093.md`.

Remaining whole-programme gates: complete Batch 10 semantic/source/reverse-traceability acceptance; whole-Act 720-row semantic and 693-row reverse-traceability closure; 52-term s 1 definition-consumer audit; semantic-vacuity and cross-section identity integrity; bounded interpretation questions (including U-096, U-076 and s 5C timing); source-currency/visual A1 review; commencement intervals excluded by the source mandate; and independent South African legal review.


## 1 January 2027 — Batch 9 final correction and Batch 10 accepted

U-153 corrected s 18(5)(c)/(d): “at least once every six months” means a positive interval no greater than six months, not exactly six months. Three- and six-month positive regressions and zero/seven-month negative regressions pass. The Batch 9 matrix was tightened to map s 18(2), s 18A and all four s 18B subsections to their actual active predicates. Batch 9 AR-081–AR-090 is accepted for 62/62 unique nested units, source/version, model/test mapping, reverse traceability and executable verification.

Batch 10 AR-091–AR-093 is accepted for 22 combined source units: 13 from the 693-row nested register and nine supplemental Schedule parent/operation IDs. The s 20/Schedule, s 21 and s 22 source-to-model/test matrix and reverse map are recorded in `source/b2-ar091-ar093-source-semantic-review-2027-01-01.md`. U-154 corrected s 22 by binding presidential fixing and Gazette publication to the same proclamation identity; a mismatched-proclamation negative regression passes. Full exact-head CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703]).

The historical 676-row B1–B2 generator input membership/provenance is reconstructed in `source/b1-b2-676-row-generator-input-manifest-2026-12-29.md`; this closes that provenance task only. Remaining programme work is whole-Act semantic/reverse traceability, the 52-term definition-consumer audit, semantic-vacuity/cross-section identity assurance, unresolved interpretation/source questions, A1 source-currency/visual verification, commencement holds and independent South African legal review.


## 1 January 2027 — Batch 9 accepted after U-153 correction

U-153 corrected s 18(5)(c)/(d): “at least once every six months” now means any positive reporting interval up to six months, not exactly six. Three- and six-month intervals pass; zero and seven months fail. Added complete negative coverage for s 18B(1)'s responsible-DG, consultation-office, necessity, scope, incident-nexus and DVA-object conjuncts; added active-core projections for all four s 18B subsections and s 18A operative/publication boundaries. Exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([53108655703](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).

Batch 9 AR-081–AR-090 is accepted for all 62 nested source units, semantic model/test evidence, reverse traceability and exact-head CI. Batch 10 AR-091–AR-093 remains active. Whole-Act assurance and independent legal review remain separate gates.


## Batch 11 released — A5 section 1 definition-consumer audit (1 January 2027)

The final ActRule batches (AR-001–AR-093) are accepted for their batch-level source/model/test and reverse-traceability work. The next increment at that historical checkpoint was the 52-term section 1 definition-consumer audit; the candidate inventory is now accepted, while exhaustive per-use closure remains open. The existing A5 table has 52 rows; this pass corrected stale records for complainant/respondent territorial links and social-worker/SAPS reporting recipients against exact-head full CI, corrected the prescribed consumer count from 27 to 72/72, and completed the source-first functionary occurrence disposition across ss 2A, 4(3) and 18B(1), (2)(b), (2)(e) and (3). The current DVA-only exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([53108655703](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).

**Batch 11 remains active** for the complete 52/52 source-first occurrence scan, explicit disposition of every operative/literal/external/no-use occurrence, active-core predicate/test mapping, and reverse term-to-consumer traceability. The detailed domestic-violence umbrella consumer inventory remains a named gap. Program increment: `docs/PROGRAM_INCREMENT_BATCH_11_A5_DEFINITION_CONSUMERS.md`.

The A5 work remains distinct from A1 source-currency/effective-interval reconciliation and Stage 10 independent South African legal review. U-083 and U-096 remain explicit interpretive holds.

## U-155 closed — s 3A incident identity (1 January 2027)

The s 3A typed DVA s 1 domestic-violence evidence is now bound to the same incident identity as the report and alleged offence. The active gateway requires `domesticViolenceIncidentIdentity = incidentIdentity`; an explicit theorem, negative mismatched-incident regression and active-core projection are included. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([53110222352](https://github.com/zharia/legal-za-domestic-violence-act)). U-155 is closed.

U-156 remains open for the provision-specific classification of incident/report/suspicion uses in ss 2, 2A, 2B and 3. Preserve the lower epistemic thresholds; do not turn them into final-order or criminal-conviction proof.

## Batch 12 and Batch 13 accepted — AR-011–AR-030 (1 January 2027)

The previously open semantic tranches are now closed at batch level:
- **Batch 12 AR-011–AR-020:** 49/49 unique nested units across s 3A, s 4 and s 4A(1)–(8), each mapped to active DVA-only modules, predicates/tests and reverse traceability.
- **Batch 13 AR-021–AR-030:** 66 source-unit occurrences across s 4A(7)–(12), s 5, s 5A and the s 17(2) interface. Seven s 4A(7)–(8) units are shared with Batch 12; s 17(2) is shared with Batch 8. These overlaps are graph relationships, not additional unique rows in the 693-unit register.
- U-155 closed the missing s 3A same-incident identity between typed DVA evidence and the reported incident.
- Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([53110222352](https://github.com/zharia/legal-za-domestic-violence-act)).

**All AR-001–AR-093 batch-level source/model/test work is accepted.** Batch 11 (A5 52-term section 1 definition-consumer audit) remains active. Global 720-row/693-unit assurance, semantic-vacuity/cross-section integrity, A1 source-currency/visual review, U-156 incident-stage semantics, U-083/U-096 interpretation, commencement holds and independent South African legal review remain open.


## Batch 11 accepted — A5 52-term definition-consumer audit (1 January 2027)

Batch 11 A5 is accepted for the 52-term candidate inventory and candidate-level source-first dispositions. Exhaustive per-occurrence consumer-to-active-module/predicate/test or explicit class-level/external/no-use closure remains open across the 184 definition-unit nodes. The prescribed-use sub-inventory is 72/72 exact, duplicate-free, complete and operationally joined. The functionary source scan is complete; the 46-hit domestic-violence consumer scan is complete; U-155 closes the s 3A typed-evidence/same-incident identity gap; U-156 closes the incident/report/suspicion procedural-stage disposition.

Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([53110222352](https://github.com/zharia/legal-za-domestic-violence-act)). U-083 and U-096 remain explicit interpretive holds. A1/B1 source-currency/effective-interval and Gazette visual review, external/delegated content, commencement intervals, semantic-vacuity/cross-section integrity and Stage 10 independent South African legal review remain open.

## Batch 14 accepted — Preamble and Arrangement (1 January 2027)

All 18 non-Schedule rows in the 27-row Preamble/Schedule register are now mapped: exact long title and enacting formula constants; 15 typed Preamble items with per-group and total cardinality proofs; and a 34-entry Arrangement inventory (33 numbered section headings plus Schedule) with uniqueness and Schedule-last proofs. Preamble and Arrangement are imported by the active core. Exact-head full CI passed at `085000b6a33b2141c6a8e10bb1ba8db727d0f794` ([53111730949](https://github.com/zharia/legal-za-domestic-violence-act)).

Together with Batch 10's nine Schedule parent/operative units, the full 27-row Preamble/Schedule register is reconciled. A1 source currency/effective intervals remain open; 720/720 locator mapping is not itself semantic/legal acceptance.

## Batch 15B accepted — section 1 source hierarchy (1 January 2027)

The 185-node section 1 slice is fully mapped: 185/185 unique canonical source IDs, all 52 definition parents cross-referenced to A5, all child paths retained, and s 1(2)(a)–(c) treated as distinct operative routes. The reverse map covers 88 distinct modules; every referenced module file exists and is imported by the active DVA-only core. The base `DVAActOnly.Definitions` module is now an explicit core import. Exact-head full CI passed at `2930621000a5ae708a8dfe12ed1b10a6c4043e5e` ([53112271359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53112271359)). U-083 remains a legal interpretation hold; A1 source-version/effective-interval review and independent legal review remain open.


## Batch 15 accepted — Section 1 185-unit matrix; global 720/720 mapping closed (1 January 2027)

Batch 15 maps all 185 section 1 nested-source IDs to base `DVAActOnly.Definitions` and term-specific active modules. The 52 definition parents also map to the accepted A5 consumer matrix. `Definitions` is now an explicit active-core import. Exact-head full CI passed at `a79438f5390b178c304173cd2b6d64b9cc40b0cc` ([53112135956](https://github.com/zharia/legal-za-domestic-violence-act)).

**Global source-unit mapping is now complete: 693/693 nested IDs and 720/720 locator paths.** The 693 comprise 507 unique AR-matrix IDs (515 occurrences less eight shared edges), 185 section 1 IDs and one Preamble component heading. The separate 27 Preamble/Schedule units (18 front matter/Arrangement and nine Schedule units) complete 720. Full arithmetic and source records: `source/b2-whole-act-720-source-unit-closure-2027-01-01.md`.

Remaining work is now global semantic-vacuity/cross-section identity assurance, A1 source currency/effective intervals and Gazette visual review, U-083/U-096 interpretation, commencement/external-law holds and Stage 10 independent South African legal review.

## 1 January 2027 — Batch 16 first cross-section correction

Implemented U-158: s 8(1) warrant authorisation and s 8(2) warrant duration now have a tested composition requiring the same protection-order identity and, if issued, the same warrant identity. Added positive and mismatched-order/mismatched-warrant negative regressions, a theorem and an active-core projection. Exact-head full CI is pending at `048e2539364019e5c95a075045ef044a963b42e3`. Batch 16 remains active for the other actor, order, incident, chronology, alternative-route, semantic-vacuity and module-reachability audits.


## 1 January 2027 — U-158 closed and verified

The s 8(1)–(2) warrant lifecycle composition is now tested and exposed in the active core. Positive and mismatched-order/mismatched-warrant negative regressions pass. Exact-head full CI passed at `048e2539364019e5c95a075045ef044a963b42e3` ([workflow 53115353201](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53115353201)). Batch 16 remains active for the other global identity, chronology, conditionality, vacuity and reachability audits.


## 1 January 2027 — U-159 and U-160 closed

Completed and verified the representative-applicant s 4(3)/s 4(7)(a)/(b) capture/submission identity chain, including negative regressions for mismatched clerk, application, affidavit capture and prescribed-information repository, with active-core projections. Also resolved all four compiler-reported unused proof arguments by strengthening a theorem result, removing a vacuous theorem and removing two redundant assumptions. Exact-head full CI passed at `b8a5feea22292429bfabb29484dd1eaa346e95a2` ([workflow 53116531915](https://github.com/zharia/legal-za-domestic-violence-act)); full Lean build and executable model inventory passed, and no unused-variable warnings remain. Batch 16 remains open for its global audits.


## U-161 closed — s 4A optional additional evidence proved non-vacuously (1 January 2027)

The former s 4A(5) optional-evidence theorem merely returned the supplied empty-list assumption and did not establish that the court's consideration remained compliant without additional evidence. Replaced it with `dva_s4a_5_consideration_remains_compliant_without_additional_evidence`: from an otherwise compliant s 4A(5) consideration, the model constructs a compliant consideration with the discretionary additional-evidence list empty while preserving the application, clerk submission, court identities and prompt-consideration requirements. The empty list satisfies the evidence-record and uniqueness conditions without imposing an additional duty.

The s 4A(6) issuance theorem now composes this result: an issued notice retains the same compliant application, court and notice-threshold linkage when the discretionary evidence list is empty. The active core exposes both results. Exact-head full CI passed at `7e83868c90521604f21b948ffc9c334c509e4daa` ([workflow 53118109794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53118109794)); full Lean build and executable model inventory succeeded. **U-161: CLOSED.** Batch 16 remains active for its other cross-section audits.


## U-162 closed — active-core import reachability and duplicate import (1 January 2027)

Audited the DVA-only Lean module set against the active `DomesticViolenceActCore.lean` import graph. All 154 `DVAActOnly/*.lean` modules are reachable: 152 are direct unique imports and the remaining two (`Reporting`, `Section5BDirectedParticulars`) are reached transitively through `Offences` and the s 5B provider/particulars compositions respectively. The core contained a duplicate direct `DVAActOnly.Schedule` import; removed the redundant import. No module was orphaned and no substantive rule changed. Exact-head full CI passed at `242bb06b3ff6d6fac186bf7916a258b0fbdbeea9` ([workflow 53118562160](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53118562160)), including full Lean build and executable model inventory. **U-162: CLOSED** for the audited active-core import graph. Batch 16 remains open for semantic identity, chronology, alternative-route and global vacuity work.


## U-163 closed — s 17(4) imprisonment ceiling corrected (1 January 2027)

A current-text check found that the active DVA-only model assigned 36 months to the s 17(4) offence for failure to report under s 2B(4). The enacted s 17(4) text states a maximum of **three months**. Corrected `DVASection17Subsection4Penalty` from 36 to 3 months, renamed the theorem to `dva_s17_4_penalty_three_months`, and added a negative proof rejecting 36 months. The active core now exposes the three-month limit and the negative boundary. The same active core also exposes the exact s 2B(4)/s 17(4) offence identity and its adult reporter, s 2A exclusion, protected-person, epistemic-trigger and failure-to-report conditions.

Exact-head full CI passed at `cec9c29f467747ef32c53db4e1a1afa2a4c3338c` ([workflow 53119026526](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53119026526)); full Lean build and executable model inventory passed. The executable output explicitly reports `Section 17(4) imprisonment ceiling (months): 3`. **U-163: CLOSED.** The quarantined legacy `DomesticViolence/` tree remains outside the active current-law build and completion target.


## U-164 — s 5(7)(b) prescribed-notification lifecycle composition (1 January 2027)

Found that the post-respondent-service lifecycle composed clerk notification/service and capture facts but did not compose the separately modelled prescribed form/manner link for the complainant notification. Added an identity-preserving composite requiring the exact same service facts, notification event and interim-order identity; added a theorem exposing notification form, notification manner and complainant-service manner evidence, plus a negative unprescribed-notification theorem. Active-core projection is committed. Initial code head 5b44a4d035249e04382a1291e799c0497c90adfd; core projection e2ef41258311b09f256d820ca02ee3abefd24bf3. Proof correction 26fbeb2f74f3513a490a93d3659dce7e720f6e7c passed full CI [53130486823](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53130486823); expanded positive regression ffb0708f23a01c744c5a1cd6124301a3a3888f51 passed full CI [53131643015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53131643015). U-164–U-170 later passed full CI at c5652acda7062eff3754aba1f41a9b953309297b [53134649128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53134649128).


## U-164/U-165 — prescribed service lifecycle compositions closed (1 January 2027)

- **U-164, s 5(7)(b)–(c):** composed the post-respondent service-return lifecycle with prescribed notification-form/manner and complainant-service-manner evidence, requiring the same service facts, notification event and interim-order identity. Added a positive composition regression and negative unprescribed-notification theorem; exposed through the active core.
- **U-165, s 6(5)–(6)(a):** composed the final-order service/forwarding/capture lifecycle with prescribed service-manner and forwarding-manner links, requiring the same service and forwarding records and final-order identity. Added positive composition and negative wrong-service-event regression; exposed through the active core.
- Exact-head full CI passed at `d35454c2cb997f5689ee0fb4c2483b29067f453c` ([workflow 53131794618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53131794618)). Both issues are closed for implementation and executable verification. Batch 16 remains active for its other global audits.


## A1 status reconciliation (1 January 2027)

Corrected the stale A1 acceptance boundary: U-053 is closed for operative-text selection, and B1 nested source mapping/reverse traceability is complete (693/693 + 27/27 = 720/720 locator paths). Remaining A1 tasks are the component-specific source-version/effective-interval join, specifically identified retained-text/legal-effect ambiguities and independent South African legal review. The bounded 26 December 2026 currency refresh remains the latest permitted index check; no broader search is claimed.


## A1 remaining-work increment created (1 January 2027)

Added `docs/PROGRAM_INCREMENT_A1_SOURCE_CURRENCY_EFFECTIVE_INTERVALS.md`. The increment removes stale references to the already-closed U-053 operative-text question and 693/693 B1 mapping task. It defines the remaining A1 work as the 35-component source-version/effective-interval join, targeted retained-text and discrepancy reconciliation, explicit commencement/external-law reservations and independent South African legal review.


## Batch 16 — Section 5/6 prescribed lifecycle composition sweep (1 January 2027)

Closed U-164 through U-170. The sweep now joins every s 5 prescribed-use route in the lifecycle models: interim-order form/notification; respondent service and s 5(6) effect; no-order service/notification/return capture; post-respondent notification/complainant service; and police-station forwarding. It also joins s 6 final-order form, service, forwarding and repository capture, preserving the three final-order form routes.

A model overconstraint was removed from U-167: the Act does not say that one natural-person clerk must perform both no-order service and complainant notification. The two clerk actors are separately qualified and bound to the same application without asserting same-individual identity.

Added U-171 as an explicit open question: whether the peace officer identified by the court for s 6(5) service must be bound to the final-order issuing court identity. No unsupported equality has been imposed.

Exact-head full CI passed at `c5652acda7062eff3754aba1f41a9b953309297b` ([workflow 53134649128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53134649128)). Batch 16 remains active for U-171 and the other global actor/order/chronology/alternatives/vacuity reviews.


## A1 technical source-evidence tranche accepted (1 January 2027)

The five-Act source manifest, 35-component/49-operation version register, 720/720 B1 locator map, targeted Gazette image coverage and discrepancy dispositions are reconciled. Every effective interval is either established from permitted Act text or explicitly unresolved. A1 technical source-evidence work is complete; independent legal review and U-083/U-096 remain open.


## U-171 — s 6(5) peace-officer court identity closed (1 January 2027)

The s 6(5) peace-officer identification route now carries a typed identifying-court identity and requires it to equal the court identity on the final-order service/lifecycle facts. The final-order prescribed-form composite also binds the order facts to that same court. Added a positive route fixture, negative wrong-court regression, theorem and active-core projection. Exact-head full CI passed at `cc8122bd4ddd9a5cc25de0707f9d6733709bb094` ([workflow 53135913147](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53135913147)). U-171 is closed. Batch 16 remains open for the wider cross-section audit.


## B1–B2 historical 676-row input provenance closed (1 January 2027)

Independently verified the reconstructed 676-row input against the exact historical 686-row nested-register snapshot. Historical blob SHA matches; 676 IDs are unique and all present; the ten excluded nodes are exactly the set difference; category counts reconcile to 35 + 589 + 52; the current register contains 693 unique IDs with exactly seven later-added nodes. No missing or duplicate input IDs. The original generator executable is absent, so the closure is for exact input membership/reconstruction, not binary reproduction.


## U-172 closed — s 8 member-of-SAPS definition link exposed through active core (1 January 2027)

The typed section 1 member-of-SAPS link for s 8(4)(a) was already modelled and regression-tested, including same identity, unqualified-member rejection and the no-handover conditional boundary. The active core lacked an explicit projection. Added core theorems exposing the typed qualification and identity equality, and same-member propagation through s 8(5), conditional s 8(4)(c) notice and s 8(6). Exact-head full CI passed at `05800494dc59203712d3d77ab4cfcb0561e2d792` [53140933259](https://github.com/zharia/legal-za-domestic-violence-act), including DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory. U-172 closed. This closes one actor-link reachability sub-gate, not the whole Batch 16A audit.


## Batch 16A — U-174/U-175 closed (1 January 2027)

Added active-core projections for the s 4A(7) monitoring-direction member identity/command continuity and both s 18B(2)(d) scene-assistance actor alternatives (DVA-defined SAPS member or peace officer). Added a negative s 4A(7) member-identity mismatch theorem; s 18B already had positive and negative route regressions. Exact-head full CI passed at `f2a822623b9b4cbda22a4004a12ce63306589c51` [53141973495](https://github.com/zharia/legal-za-domestic-violence-act). These are focused actor-link closures, not global Batch 16A acceptance.


## U-173 closed — s 8 unused identity field removed (1 January 2027)

Removed the unconsumed duplicateOriginalIdentity field from the s 8 notice model; retained the duplicate-to-notice correlation, immediate forwarding and conditional prima facie effect. Exact-head full CI passed at a6c2846fc4170a988afd24ca05d0e0ec58fbbc0c [53141297876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53141297876).


## U-176 closed — s 6(5) typed sheriff and peace-officer service actors (1 January 2027)

The final-order service model now requires a DVA-defined sheriff for the sheriff route and a DVA-defined peace officer for the peace-officer route, each bound to the same service-actor identity. The peace-officer identifying court remains bound to the final-order/service court. Positive and negative route regressions and active-core projections pass. Exact-head full CI passed at `3e6f7cb9fe53d073850d3d6838c1b889b9194d32` [53143737201](https://github.com/zharia/legal-za-domestic-violence-act). U-176 closed.


## U-177 partially closed — recipient-specific s 6(5) actors represented (1 January 2027)

The model now supports both arrangements without selecting the legal interpretation: serviceActor supplies the respondent-side service actor; an optional complainantServiceActorOverride supplies a separately qualified complainant-side actor. With no override the same actor is used for both. Each route requires DVA section 1 qualification and actor identity; a peace officer is bound to the issuing/service court. Positive different-actor composition and negative mismatched-identity/wrong-court regressions pass. Exact-head full CI passed at 6bb3e1f6fcef258cacf9337467273235255afa01, [full workflow 53146809825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53146809825). Independent South African legal interpretation remains open to determine whether the shared statutory phrase requires one person or permits separate authorised actors. The technical model no longer hard-codes the same-person reading.


## U-178 closed — s 5/s 6 directed-service actor alternatives exposed through active core (1 January 2027)

Added active-core projections for DVA-defined sheriff and peace-officer routes in the shared s 5(3)(a)/s 6(5) directed-service model. The peace-officer route retains same-court identity; wrong actor identity is rejected for both alternatives. Positive/negative regressions and exact-head full CI passed at `47e8fc53ba73f450cd5e6e5ef0733f519464f55e` [53144326307](https://github.com/zharia/legal-za-domestic-violence-act). U-178 closed.


## U-180 closed — exact structural inventory projections (1 January 2027)

Strengthened the DVA-only Arrangement, section/subsection coverage and Schedule indices with exact ordered equality theorems. The proofs validate all 34 Arrangement number/heading pairs, all 35 component/subsection lists, all four Schedule metadata tuples and all five Schedule provision targets. Exact-head full CI passed at `0da6004653f228ac86aeaac6b679613b67c6095e` ([53151424340](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53151424340)). This is a focused Batch 16E closure, not global completion of semantic-vacuity review.


## U-181 closed — s 4A(9)(a) triggered event identities (1 January 2027)

The s 4A(9)(a) clerk notification/forwarding model now requires positive correlation identities only for triggered events: application-outcome notification when the outcome is known, service notification when service or a return is received, and certified-copy forwarding when a monitoring notice is issued. Event identities may coincide; no distinct-event requirement is inferred. Zero remains valid for an untriggered branch.

Added conditional positivity, extraction theorems, zero-token rejection regressions and active-core projections. The positive fixture uses explicit nonzero identities. Exact-head full CI passed at `fb964fcdf237a7370693ded4a009a832b4747f34` ([53154532013](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53154532013)), including the DVA-only boundary, proof-hole scan, full Lean build and executable model inventory. **U-181: CLOSED** for this technical event-identity gate.

## U-182 closed — s 4(2) triggered clerk-information event identity (1 January 2027)

The s 4(2) clerk-information model now requires a positive event-correlation token when the recipient is not represented by a legal representative. The represented-recipient branch remains conditional and does not acquire a prescribed-manner evidence or positive-token requirement. Added positive extraction, zero-token rejection and active-core projections; the positive fixture now carries event identity `101`.

**Correction trail:** runs [53155311048](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53155311048), [53171333292](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53171333292) and [53171565500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53171565500) failed on incorrect conjunction projections/tactic syntax in `Section4PrescribedLink.lean`. The proof projections and tactic-mode syntax were corrected; no failure was suppressed or waived.

Exact-head full CI passed at `685c9ee2c69ec71cc08bb82625053f7669555ede` ([53171768001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53171768001)). All gates passed, including executable model inventory. **U-182: CLOSED** for this technical event-identity gate.


## U-183/U-184 — s 8(3) and s 4A(8) event-correlation integrity — CLOSED (1 January 2027)

## 1 January 2027 — current implementation checkpoint

**Latest accepted code head:** `bd50951cea807ad935a4e25e14b424abb97b80d1` on `main`. Exact-head full CI [53193943686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882) passed every gate: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. No Lean warnings were emitted in the accepted build.

**Batch 16 focused closures:** U-180 structural inventories; U-181 conditional s 4A(9)(a) notification/forwarding event identities; U-182 conditional s 4(2) clerk-information event identity; U-183 positive s 8(3) affidavit/existing-warrant/further-warrant correlation identities on the triggered branch; and U-184 positive s 4A(8) service-event identities for both mandatory recipients. For U-183/U-184, identifiers are internal correlation metadata, not real-world identity, uniqueness, authentication or additional statutory duties. The s 4A(8) model expressly permits the two recipient services to share an event token.

**Accepted foundation:** AR-001–AR-093; A5's 52 definition candidates and 72 prescribed-use joins; AR-011–AR-030; 18 Preamble/Arrangement units; 185 section 1 source units; and 720/720 source-path mappings.

**Still open:** Batch 16A–16F global actor/protected-person, order/court/proceeding, event/document chronology, statutory alternatives/conditionality, semantic-vacuity and reverse-traceability review; U-157 assurance; retained legal/commencement holds; and independent qualified South African legal review. The project remains **IN PROGRESS — NOT COMPLETE**.

Exact-head full CI passed at `bd50951cea807ad935a4e25e14b424abb97b80d1` ([53193943686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882)). The three s 8(3) negative regressions reject zero affidavit, existing-warrant and further-warrant identities only on the triggered branch; the positive fixture uses `19`, `20` and `21`. The s 4A(8) service model rejects zero event tokens for either required recipient while preserving the same-event case. These are internal correlation-token integrity conditions, not statutory numeric-identity requirements.

## 1 January 2027 — U-185 s 5–6 event-correlation and application-continuity increment — CLOSED

**Code head:** `c9c49fc2addb0fc56962bd53fa5253492b771340`.  
**Exact-head full CI:** [workflow 53188536560](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53188536560) passed all gates, including the executable model inventory; no Lean warnings were reported.

Triggered s 5(7)(b)–(c), s 5(8)(b), s 6(2A), s 6(2B) and s 6(6)(a) event/date/order identities are positive on their applicable trigger branches. Positive extraction, zero-sentinel rejection and active-core projection theorems are present. The s 6(2A) alternatives remain separate; no statutory numeric-identity or distinct-event requirement is invented.

The s 5(4)(a)–(c) lifecycle now binds the lifecycle application identity to the underlying s 4 application record, the prescribed service link to the same application, and the s 5(4)(b) notification record/application identity to that same application. Wrong-notification-application and wrong-underlying-application regressions reject mismatches. The application identity field remains as correlation metadata for the prescribed-use join; no standalone numeric positivity rule was added.

Detailed source/model/test disposition: `source/b2-s5-s6-event-correlation-integrity-2027-01-01.md`. **U-185 closed** for this bounded technical integrity increment.

## 1 January 2027 — current completion disposition

**Accepted:** AR-001–AR-093 (Batches 1–10); A5's 52 definition candidates and 72 prescribed-use joins; B1's 720/720 source-path map; A1 technical source-evidence tranche; U-027 current s 4/s 4A coverage; U-185 bounded s 5–6 event/application integrity; and Batch 16E active-core module reachability (154/154 modules).

**Still open:** Batch 16A–16F global cross-section semantic-vacuity, actor/protected-person, order/court/proceeding, incident/document chronology, alternatives/conditionality and source-to-predicate/test assurance; U-157 substantive assurance; U-055/U-056 commencement/transitional holds; U-076/U-078/U-083/U-096/U-177 legal interpretations; and independent qualified South African legal review. The project remains **IN PROGRESS — NOT COMPLETE**.

## Batch 16E module-reachability sub-gate — CLOSED (1 January 2027)

A recursive repository-tree/import-graph audit found 154 DVA-only Lean modules and 152 direct imports in `DomesticViolenceActCore.lean`. The remaining two modules (`DVAActOnly.Reporting` and `DVAActOnly.Section5BDirectedParticulars`) are imported transitively by modules directly imported by the core. **154/154 module reachability is verified.** The exact import edges and audit method are in `source/b2-active-core-import-reachability-2027-01-01.md`.

This closes only the active-core reachability sub-gate. Semantic-vacuity, unused/disconnected facts, duplicate definitions and complete source-to-predicate/test assurance remain open under Batch 16E/U-157.


## 1 January 2027 — Batch 16 focused s 13/s 6 integrity corrections — ACCEPTED

The follow-on cross-section pass identified two additional concrete gaps after U-185:

- **s 13 service-event continuity:** effected ordinary service and shared-residence personal service now require positive internal service-event correlation identities on the applicable branch. The end-to-end s 13(a)/(b) composition binds ordinary and shared-residence service to the same service event. Added zero-event rejection, positive extraction, no-shared-residence conditionality and active-core projections.
- **s 6(5) issuing/service court continuity:** the final-order capture lifecycle now binds its issuing-court identity to the court recorded on the final-order service facts. The peace-officer identifying court is composed with that lifecycle equality; the proof uses an explicit equality composition rather than a fragile rewrite.

Exact-head full CI passed at `fba2a28168e7799c39cd14cc6cc65b72e7dbe4a5`, workflow [53190575372](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53190575372), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory. **The focused s 13 and s 6 defects are accepted as corrected.**

This does not close Batch 16 globally. Actor/protected-person continuity, broader order/court/proceeding continuity, incident/document chronology, alternatives/conditionality, semantic-vacuity/unused-fact review, reverse traceability, U-157 substantive assurance and independent legal/source holds remain open.


## 1 January 2027 — Batch 16E U-188 s 9 disconnected metadata correction — accepted

A repository-wide exact-name search found two fields in `DVASection9ParagraphBWeaponCustodyFacts` that were declared and fixture-populated but not consumed: `distinctiveMarkIdentity` and `retentionPeriodIdentity`. Both fields and fixture assignments have been removed. The statutory marking, custody, retention-period determination and same-court requirements remain intact. No numeric identity requirement has been invented. See `source/b2-s9-unused-correlation-metadata-removal-2027-01-01.md`.

Code commit: `471fddef853d64e048424b06c9ce5026da1ff7ba`; workflow [53192880015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53192880015) passed the full Lean build and all preceding gates; executable model inventory passed. U-188 is closed for this bounded technical integrity correction.


## 1 January 2027 — Batch 16B U-189 s 6-to-s 9 final-order notification join — ACCEPTED

The s 9(4)(a) notification model is now composed with the actual s 6 final-order capture lifecycle. The join binds the same final-order identity, respondent, issuing court and final-order trigger across the s 6/s 9 boundary. Positive extraction and negative mismatch-rejection theorems cover order, respondent and court identity. The active core exposes the composed result.

Source/model record: `source/b2-s9-final-order-section6-lifecycle-join-2027-01-01.md`. Exact-head full CI passed at `2600fa91623faec9b3e3181c4ebe4337c2a912f5`, [workflow 53193173174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193173174); module-level CI [53193153101](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193153101) also passed. **U-189 closed** for this bounded technical gap. Batch 16B remains globally open.


## 1 January 2027 — final Batch 16 continuation checkpoint

The latest accepted technical increments are:
- U-188: s 9(3) disconnected metadata removed; exact-head full CI [53192880015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53192880015) passed.
- U-189: s 9(4)(a) notification joined to the s 6 final-order lifecycle for order/respondent/court/trigger continuity; exact-head full CI [53193173174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193173174) passed.
- U-190: s 6(6)(a) forwarding record joined to the s 6 final-order lifecycle; exact-head full CI [53193943686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882) passed.

The project remains **IN PROGRESS — NOT COMPLETE**. Batch 16A–16F global acceptance and U-157 substantive assurance remain active; the outstanding commencement and statutory-interpretation holds, independent qualified South African legal review and final release gate remain non-self-certifiable external work.


## 1 January 2027 — Batch 16B U-190 s 6(6)(a) forwarding order identity — accepted

The s 6 final-order capture lifecycle now binds `forwardingFacts.finalOrderIdentity` to the lifecycle's `finalOrderIdentity`. This closes a gap between the s 6(6)(a) forwarding record (also used by the prescribed-manner evidence link) and the order served/captured in the end-to-end lifecycle. Added positive extraction, mismatch rejection, a negative fixture and an active-core projection. Source/model record: `source/b2-s6-forwarding-final-order-identity-join-2027-01-01.md`.

Code commits: `2e01cd808b8b5291b73a4b714510d9cffa9f580f`, `9bde64cf37fedb0e5f26f1201734e0f99161c036` and projection correction `bd50951cea807ad935a4e25e14b424abb97b80d1`. Exact-head full CI [53193943686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882) passed all gates, including executable model inventory. **U-190 closed** for this bounded technical gap.


## 1 January 2027 — Batch 16 accepted sub-gates U-188 to U-190

- **U-188:** removed disconnected s 9(3) weapon-mark/retention metadata; exact-head full CI [53192880015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53192880015) passed.
- **U-189:** joined s 9(4)(a) notification to the s 6 final-order lifecycle; exact-head full CI [53193173174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193173174) passed.
- **U-190:** joined the s 6(6)(a) forwarding record to the same s 6 final-order lifecycle; exact-head full CI [53193943686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882) passed after correcting the issuing-court projection affected by the additional conjunct.

These are bounded accepted sub-gates, not global Batch 16 closure. The remaining work is the global 16A–16F actor/order/event/alternatives/vacuity/reverse-traceability audit and U-157 substantive assurance. Independent qualified South African legal review, unresolved statutory interpretation and commencement/source holds remain release blockers. **Project status remains IN PROGRESS — NOT COMPLETE.** The exact-head CI for this documentation checkpoint is pending.


## 1 January 2027 — Batch 16D U-191 s 8(1) statutory-scope correction — ACCEPTED

The s 8(1) model now covers both statutory routes expressly named by Act 14/2021 s 14(a): a protection order in terms of s 5(2) and a final protection order in terms of s 6. The erroneous exclusion of the section 6 use-context was removed. The s 6 final-order and s 8 breach-response fixtures use the s 6 context; the s 5 interim route remains separately qualified. Positive tests cover both routes, and a negative test rejects a s 5 interim order incorrectly marked as s 6 context. The active-core projection and historical source/crosswalk records were corrected; DEC-044 records the decision.

Source/model record: source/b2-s8-1-final-order-coverage-2027-01-01.md. Exact-head full CI passed at 341666ad568b3103953b86c10ae26501db194156, [workflow 53195627093](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53195627093), including executable model inventory. **U-191 closed** for this bounded statutory-scope correction.


## 1 January 2027 — Batch 16B U-193 s 6-to-s 8 warrant lifecycle join — ACCEPTED

The s 8 warrant lifecycle is now joined to the actual s 6 final-order lifecycle. The composition binds the same final-order identity, issuing court and section 6 use-context. When a warrant is handed to a SAPS member, it also binds the handover order and respondent to the s 6 lifecycle and requires the full s 8 breach-response predicate. Added mismatch rejection and conditional respondent extraction; exposed the join through the active core.

Source/model record: source/b2-s8-s6-final-order-warrant-join-2027-01-01.md. Exact-head full CI passed at d30edd4d1baa33e38a8418d04df74ca559f6a086, [workflow 53196258747](https://github.com/zharia/legal-za-domestic-violence-act), including executable model inventory. **U-193 closed** for this bounded cross-section gap.


## 1 January 2027 — Batch 16B U-194 s 5(2)-to-s 8 warrant lifecycle join — ACCEPTED

The s 8 warrant lifecycle is now joined to the actual s 5(2) interim-order issuance, clerk-notification and capture lifecycle. The composition binds the same interim-order identity, issuing court and s 5 interim use-context. When a warrant is handed to a SAPS member, it also binds the handover order and respondent to the s 5 lifecycle and requires the full s 8 breach-response predicate. Added mismatch rejection and conditional respondent extraction; exposed the join through the active core.

Source/model record: source/b2-s8-s5-interim-order-warrant-join-2027-01-01.md. Exact-head full CI passed at 8d8b43cc0e1246f89c020232815f1b99cf5f445f, [workflow 53196441514](https://github.com/zharia/legal-za-domestic-violence-act), including executable model inventory. **U-194 closed** for this bounded s 5(2)-to-s 8 gap.



## 1 January 2027 — U-195 s 9(4)(b) station-commander decision joined to s 6 final-order lifecycle — ACCEPTED

**Finding:** U-189 joined the s 9(4)(a) clerk notification to the s 6 final-order lifecycle, but the downstream s 9(4)(b) station-commander decision did not have an explicit end-to-end composition proving that its consumed notification remained tied to the same s 6 order, respondent, issuing court and final-order trigger.

**Correction:** Added `DVASection9Section6StationCommanderDecisionLifecycleFacts` and `DVASection9Section6StationCommanderDecisionLifecycleCompliant` in `DVAActOnly/Section9Section6StationCommanderJoin.lean`. The composition requires both the s 6 final-order capture lifecycle and s 9(4)(b) station-commander decision to be compliant, then binds notification order, respondent, court and trigger to the s 6 lifecycle. Added extraction and wrong-order/respondent/court rejection theorems. The active core imports the module and exposes the joined invariant. Existing station-commander duties and decision criteria are unchanged.

**Source/model record:** `source/b2-s9-s6-station-commander-join-2027-01-01.md`.

**Verification:** code commits `82bb70c389c0748c6b7a87ae02b7c59e03ec8666` and `578217bc5ced37f3d5f9086c413cbcc0b44bc2a7`; exact-head full CI passed at `772a93a4167467bd57bf579c71366f63b2a27bf4`, [workflow 53196816939](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53196816939). The DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory passed. **U-195 is closed for this bounded technical continuity gap.**

This does not close Batch 16B globally, the global Batch 16A–16F audit, U-157 substantive assurance, outstanding source/commencement/interpretation holds or independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — Batch 16B U-195 s 9(4)(b) station-commander decision join — ACCEPTED

The s 9(4)(b) station-commander decision is now explicitly joined to the s 6 final-order lifecycle through its s 9(4)(a) notification. The composition binds the same order identity, respondent, issuing court and final-order trigger, while preserving the existing station-commander, firearm-authorisation, s 102 fitness and National Commissioner reporting duties. Added positive extraction and order/respondent/court mismatch rejection; exposed the joined result through the active core.

Source/model record: source/b2-s9-s6-station-commander-join-2027-01-01.md. Exact-head full CI passed at 772a93a4167467bd57bf579c71366f63b2a27bf4, [workflow 53196816939](https://github.com/zharia/legal-za-domestic-violence-act), including executable model inventory. **U-195 closed** for this bounded s 9(4)(b) continuity gap.


## 1 January 2027 — Batch 16B U-196 s 10 variation application join — ACCEPTED

The s 10(1) variation/setting-aside application is now joined to the actual s 6 final-order lifecycle. The composition binds the same final-order identity, issuing court, complainant and respondent, and requires an actually made s 10 application while preserving applicant-role, written-notice and prescribed-manner conditions. Added mismatch rejection and active-core projection.

Source/model record: source/b2-s10-s6-variation-join-2027-01-01.md. Exact-head full CI passed at 9f4c82c54b2e25da781438c3daf1193bdd24130a, [workflow 53197085103](https://github.com/zharia/legal-za-domestic-violence-act), including executable model inventory. **U-196 closed** for this bounded s 10 application continuity gap.


## 1 January 2027 — Batch 16B U-197 s 10 court-decision join — ACCEPTED

The s 10 court-decision lifecycle is now joined end-to-end to the s 6 final-order lifecycle. The composition binds the application order, court, complainant and respondent to the original s 6 order and requires the resulting court-order identity to remain the same. It preserves the s 10(2) discretionary court power and its material-change, good-cause and proper-service conditions. Added mismatch rejection and active-core projection.

Source/model record: source/b2-s10-s6-court-decision-join-2027-01-01.md. Exact-head full CI passed at fbadbbc2e1d2caa314cd404f8d1ce908e1259260, [workflow 53198545882](https://github.com/zharia/legal-za-domestic-violence-act), including executable model inventory. **U-197 closed** for this bounded s 10 court-decision continuity gap.


## 1 January 2027 — U-198 s 2B(2) positive identity for an actually made report — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 2B report-procedure record carried a report correlation identity and was joined to the failure, recipient and protection records, but `DVASection2BReportProcedureCompliant` did not reject the zero/unset identity when `reportMade` was true.

**Correction:** The predicate now requires a positive internal report-correlation identity only on the actually-made-report branch. The no-report branch remains conditional and does not acquire an identity obligation. Added positive extraction and zero-identity rejection theorems, preserved the existing form/manner/reasons theorem's result shape, and exposed the invariant through `DomesticViolenceActCore.lean`.

**Source/model record:** `source/b2-s2b-report-positive-identity-2027-01-01.md`.

**Verification:** code commits `626a69bc615b0fb17acf433c7f08159a2e691327` and `d6235dad1373cccc9321e4b3f3c0382f3289b519`; exact-head full CI passed at `d6235dad1373cccc9321e4b3f3c0382f3289b519`, [workflow 53197343529](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53197343529). The DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory passed. **U-198 is closed** for this bounded technical report-identity gap.

The positive value is an internal correlation token, not a statutory numeric identifier, uniqueness rule, authentication claim or additional reporting duty. The s 2B(4) offence remains tied to failure to comply with subsection (1), not a separate offence for subsection (2).

This does not close Batch 16A–16F globally, U-157 substantive assurance, unresolved statutory interpretation/commencement holds or independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — Batch 16B cross-section acceptance: U-199, U-200 and U-201 — CLOSED; EXACT-HEAD FULL CI PASSED

### U-199 — s 10(3) clerk notice to s 6 final-order lifecycle

Joined the s 10(3) clerk-notice record to the actual s 6 final-order lifecycle. The composition requires an actual varied/set-aside outcome and binds the s 10 application order, court and parties to the same s 6 order; the clerk court and notice recipients then resolve to that same order and parties. The notice duty remains conditional on the order being varied or set aside. Added order/respondent mismatch rejection and active-core projection.

Source/model record: `source/b2-s10-s6-clerk-notice-join-2027-01-01.md`. Code commits: `27c3c254138b4c958349db36f433b66fe8b86bcb`, `29385c099759303042c61be702a400a94ffd536e`, `7e41524164d25078da3102d094601fec3761c985`. **U-199 closed** for this bounded notice-continuity gap.

### U-200 — s 10 court-decision identity to the application and s 6 issuing court

Added `courtDecisionCourtIdentity` to the s 10 court-decision facts. Where a court order is issued, the decision court must equal the court to which the application was directed. The s 10-to-s 6 composition derives equality with the s 6 lifecycle issuing court. Added extraction and negative mismatch rejection, with active-core projections. The no-order branch remains conditional.

Source/model record: `source/b2-s10-s6-court-decision-issuing-court-join-2027-01-01.md`. Code commits: `ee972a1570583209d161744748403616cfa80dfb`, `293379444089f88d1633faeb708208f82e5e4120`, `4e4d4f4e8a86f7c97377edffb2d1a566469d1efe`, `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`. **U-200 closed** for this bounded decision-court continuity gap.

### U-201 — s 13 shared-residence service document and recipient to s 6 final-order lifecycle

Joined the s 13 shared-residence document group to the corresponding s 6(5)(a) respondent-side order or s 6(5)(b) complainant-side order/warrant, and to the correct respondent or complainant recipient. The implementation uses the actual `recipientIdentity` field in the shared-residence record. Added negative rejection for a mismatched respondent recipient, complainant recipient, and complainant document matching neither the s 6 order nor warrant. The shared-residence and document-group conditions remain intact.

Source/model record: `source/b2-s13-s6-final-order-service-join-2027-01-01.md`. Code commits: `23f3650e40ff62294e0ec5aed5deb150bdf82961`, `02d2c73a137897c2b6b94114c3d4a2c5e85dd321`, `a3d5a8a928df262eed980b03305b0a84a2117361`, `4e4d4f4e8a86f7c97377edffb2d1a566469d1efe`, `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`. **U-201 closed** for this bounded document/recipient continuity gap.

**Verification for all three:** exact-head full CI passed at `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`, [workflow 53198545882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882). DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory passed.

These bounded technical closures do not complete Batch 16A–16F globally, U-157 substantive assurance, statutory interpretation/commencement holds, or independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-202 s 6 service record bound to the same captured final-order identity — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 6 final-order capture lifecycle bound respondent-side service, complainant-side service, forwarding and capture document identities to the lifecycle's final-order identity, but did not bind `DVASection6FinalOrderServiceFacts.finalOrderIdentity` itself to that same lifecycle identity. The s 6 prescribed-manner evidence link consumes the service record's order identity, leaving a detached-record path.

**Correction:** `DVASection6FinalOrderCaptureLifecycleCompliant` now requires `serviceFacts.finalOrderIdentity = finalOrderIdentity`. Added extraction and mismatch-rejection theorems and active-core projections. Existing positive fixture already carries the same order identity; no statutory service condition was added.

**Source/model record:** `source/b2-s6-service-record-final-order-identity-join-2027-01-01.md`.

**Verification:** code commit `f38b9b30b44aa4510d9516258a562a7943fcdcec`; exact-head full CI passed at the same head, [workflow 53198956564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198956564), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory. **U-202 closed** for this bounded service-record/order continuity gap.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-203 downstream joins require the full s 6 issued-order/form/service/capture lifecycle — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 8 warrant/breach-response, s 9 notification and station-commander, s 10 variation/decision/clerk-notice, and s 13 shared-residence service joins accepted the base s 6 service/forwarding/capture lifecycle. They did not require the separately formalised s 6 final-order issuance and route-specific prescribed-form lifecycle.

**Correction:** Each downstream join now carries the s 6 service-prescribed, forwarding-prescribed and final-order-prescribed link facts and requires `DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant`. This binds the actual s 6 order facts, route-specific prescribed form, service and forwarding evidence, order identity, court and parties to the same lifecycle before a downstream section can consume it.

**Source/model record:** `source/b2-s6-full-issued-order-lifecycle-in-downstream-joins-2027-01-01.md`.

**Verification:** code commit `e863ddf27ead92ff3f901d4916e4dba0f1c2f48d`; exact-head full CI passed at the same head, [workflow 53199425691](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53199425691), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory. **U-203 closed** for this bounded cross-section lifecycle gap.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — Batch 16B/16D acceptance: U-204 and U-205 — CLOSED; EXACT-HEAD FULL CI PASSED

### U-204 — s 15(2) mandatory costs joined to the actual s 6 final-order lifecycle

Added `DVASection15MandatoryCostsSection6LifecycleFacts` and its compliance predicate. It requires the full s 6 final-order form/service/forwarding/capture lifecycle, the s 15(2) mandatory-costs predicate, and equality of the final-order trigger, order identity, issuing court and respondent. Added extraction and negative mismatch-rejection theorems and active-core projections. The four mandatory cost categories and the separate s 15(1) discretionary test remain unchanged.

Source/model record: `source/b2-s15-mandatory-costs-s6-lifecycle-join-2027-01-01.md`. Code commit: `d454d3fc98d8f190c8496a5810e31c034034b734`. **U-204 closed** for this bounded s 15(2) continuity gap.

### U-205 — s 6(6)(a) forwarding clerk identity traceability and regression isolation

The s 6 lifecycle predicate already required the forwarding record's clerk identity to equal the qualified lifecycle clerk/capture clerk. This increment makes that existing equality explicit through extraction, mismatch rejection and active-core projections. The positive and negative forwarding-duty fixtures identify the clerk where appropriate, so zero-identity and wrong-station regressions isolate their intended conditions. No new actor qualification rule was introduced.

Source/model record: `source/b2-s6-forwarding-clerk-identity-continuity-2027-01-01.md`. Code commits: `4b90de10bdcd29dc70695bab595138e3de929f2a`, `100d2f54cf2685f91aacec8f2095a752b1788be0`, `2a0a7b1bd5e17ca760f0945d9a887d1f576aa8cb`. **U-205 closed** for this bounded s 6(6)(a) traceability/regression increment.

**Verification for both:** exact-head full CI passed at `2a0a7b1bd5e17ca760f0945d9a887d1f576aa8cb`, [workflow 53200217900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53200217900), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-206 s 15(1) discretionary costs restricted to DVA proceedings — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 15(1) discretionary-costs predicate represented the court's conduct finding, regard to relevant party conduct and same-party identity, but omitted the statutory context that the costs order is made in proceedings under the DVA.

**Correction:** Added `proceedingsUnderThisAct` to `DVASection15DiscretionaryCostsFacts`. Where a costs order is made, the predicate now requires DVA proceedings alongside the existing conditions. The no-cost-order branch remains conditional. Added positive extraction, non-DVA rejection, active-core projections and fixtures isolating each condition. The s 15(2) mandatory-costs duty remains separate.

**Source/model record:** `source/b2-s15-discretionary-costs-dva-proceeding-scope-2027-01-01.md`.

**Verification:** code commits `1f1f0c7a8db5597737c853809ed1590d0b1664f2`, `c94dd58fe66f373c52906309ebab46cefd26be25`, `1755c432425ae8dde4f7044655eca7410d3944d3`, `90e5acc679207a2bd025962fa015402b0b0b8972`; exact-head full CI passed at `90e5acc679207a2bd025962fa015402b0b0b8972`, [workflow 53200626852](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53200626852). DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory passed. **U-206 closed** for this bounded statutory-context correction.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-207 s 13 shared-residence document source section disambiguation — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 13(1)(b) document groups combine section 5 and section 6 alternatives. The s 13-to-s 6 join bound document and recipient identities to the s 6 lifecycle but lacked explicit provenance identifying which underlying section supplied the document. A section 5 record could therefore be presented to the s 6 join if numeric identities coincided.

**Correction:** Added `DVASection13DocumentSourceSection` and `documentSourceSection` to shared-residence service facts. Existing base fixtures explicitly identify section 5 records. The s 6 join now requires `.section6` as well as the full s 6 issued-order/form/service/capture lifecycle and same-document/recipient conditions. Added extraction, section 5 rejection and active-core projections. The statutory document-group and recipient rules remain unchanged.

**Source/model record:** `source/b2-s13-document-source-section-disambiguation-2027-01-01.md`.

**Verification:** code commit `18d6f072c3ad8d615f4df6ae4e24301ba563c87c`; exact-head full CI passed at the same head, [workflow 53201201795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53201201795), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-207 closed** for this bounded source-provenance gap.

The s 13 section 5 routes remain represented in the base service model; a separate s 5 lifecycle join remains a candidate for the next cross-section batch. Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-208 section 13 service joined to all section 5/6 document routes — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 13 shared-residence document groups combine section 5 and section 6 alternatives. A section-level discriminator was needed to prevent a section 5 document from satisfying an s 6 lifecycle join through coincident numeric identities. The section 5 source also needed to distinguish interim-order service from no-interim-order show-cause service.

**Correction:** Refined `DVASection13DocumentSourceSection` into `.section5InterimOrder`, `.section5NoInterimOrder` and `.section6FinalOrder`. Added:
- An s 5 interim-order join binding respondent-side s 13 service to the s 5 order, respondent, service event and service actor; and complainant-side service to the same order, complainant, post-respondent service event and clerk.
- An s 5 no-interim-order join binding respondent-side service to the show-cause notice, service event, clerk and primary respondent derived from application evidence.
- A base predicate guard preventing the s 5 no-interim-order route from using the complainant-side s 5(7)(c)/s 6(5)(b) document group.
- The s 6 join now requires `.section6FinalOrder` provenance.

**Source/model record:** `source/b2-s13-section5-interim-and-no-order-lifecycle-joins-2027-01-01.md`; follow-on provenance record `source/b2-s13-document-source-section-disambiguation-2027-01-01.md`.

**Verification:** implementation commits `d3aaa2bcdae8097bccb7393025868c0ff3c48240`, `f705bc02ff620650203e003e3d22ebbd06098082`, `d174268b04bfcd61fbf2da8ce66a3d2a6736665e`; exact-head full CI passed at `d174268b04bfcd61fbf2da8ce66a3d2a6736665e`, [workflow 53202249541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202249541), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-208 closed** for this bounded s 13 route-lifecycle integration.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-208 s 13 section 5 interim/no-order lifecycle joins and document-group integrity — CLOSED; EXACT-HEAD FULL CI PASSED

Added the two s 13-to-s 5 lifecycle joins: (1) interim-order route, joining the s 13 respondent-side order service and complainant-side post-respondent service to the same s 5 interim order, parties, service events and actors; and (2) no-interim-order route, joining the respondent-side s 13 service to the s 5 show-cause notice, service event, clerk and primary respondent. Refined the s 13 source discriminator to distinguish `.section5InterimOrder`, `.section5NoInterimOrder` and `.section6FinalOrder`. The base personal-service predicate now rejects the complainant-side s 13 document group for the no-interim-order route.

The first full CI exposed a proof-script issue in the negative document-group theorem; this was corrected by deriving and eliminating an explicit impossible equality between distinct constructors. Exact-head full CI passed at `d174268b04bfcd61fbf2da8ce66a3d2a6736665e`, [workflow 53202249541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202249541), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-208 closed** for this bounded integration.

Source/model records: `source/b2-s13-document-source-section-disambiguation-2027-01-01.md` and `source/b2-s13-section5-interim-and-no-order-lifecycle-joins-2027-01-01.md`. Implementation commits: `d3aaa2bcdae8097bccb7393025868c0ff3c48240`, `f705bc02ff620650203e003e3d22ebbd06098082`, `370275cb4a20a2c5465741696b55968dc706612a`, `d174268b04bfcd61fbf2da8ce66a3d2a6736665e`.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-209 s 7 protection-order context and emergency relief joined to s 5/s 6 lifecycle — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** Section 7 prohibition context carried order identity, source, court and parties, while s 7(4) emergency monetary-relief facts carried court and party identities but no protection-order identity. Neither was required to resolve to the actual s 5 interim or s 6 final protection-order lifecycle.

**Correction:** Added a source-sensitive `DVASection7ProtectionOrderLifecycleFacts` selecting the full s 5 interim-order prescribed lifecycle or the full s 6 final-order form/service/forwarding/capture lifecycle and binding order identity, court, complainant and respondent. Added a prohibition-context lifecycle join. Added `protectionOrderIdentity` to s 7(4) emergency-relief facts and a join requiring the relief order to use the same protection order, court and parties. Added extraction and wrong-order rejection theorems and active-core projections.

**Source/model record:** `source/b2-s7-protection-order-and-emergency-relief-lifecycle-join-2027-01-01.md`.

**Verification:** code commit `09fadc30beb09337050fcf44d64b08c46f065e33`; exact-head full CI passed at the same head, [workflow 53202589563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202589563), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-209 closed** for this bounded s 7 context/emergency-relief lifecycle link.

Section 7 additional-condition, shared-residence, housing-payment, address-protection and electronic-communication term joins are being strengthened in the follow-on batch. Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.

## 1 January 2027 — U-210 section 2B reporting/protection/procedure continuity — CLOSED; EXACT-HEAD FULL CI PASSED

Added the section 2B(1)–(3) three-record composition binding report and reporter identity across the reporting duty, procedure and protection records. Conditional procedure compliance and report-status continuity are explicit; extraction and generic negative mismatch theorems are exposed through the active core. Source: `source/b2-s2b-reporting-protection-procedure-lifecycle-join-2027-01-01.md`; batch plan: `docs/REPORTING_INTEGRITY_BATCH_2027-01-01.md`. Exact-head full CI passed at `43ae059778b42e70350738dad44c67399d6bea02`, [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139), including executable model inventory. U-210 is closed for this bounded technical gap. Batch 16 global assurance and legal/commencement/reviewer gates remain open.

## U-211 — section 2A reporting/protection/procedure active-core projection — CLOSED; EXACT-HEAD FULL CI PASSED

The section 2A(2)–(3) reporting/procedure/protection composition already existed in `ReportingProtection.lean`, but the active core lacked a corresponding projection. Added `act_only_core_s2a_reporting_protection_uses_same_report_and_procedure`, projecting the existing report/reporter identity equalities, reporting trigger and both existing status/chronology equivalences without strengthening the predicate. Source: `source/b2-s2a-reporting-protection-active-core-projection-2027-01-01.md`. The initial projection was corrected to expose the exact linked conditions. Exact-head full CI passed at `43ae059778b42e70350738dad44c67399d6bea02`, [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139), including executable model inventory. U-211 is closed for this bounded active-core projection.

## U-212 — section 4A(11) expiry-report prescribed information/manner active-core projection — IMPLEMENTED; CI PENDING

The expiry-report prescribed-information and prescribed-manner composition already existed in `Section4APrescribedLink.lean`, with each evidence record bound to the same report identity and negative mismatch theorems. The active core exposed the base expiry-report notice/clerk lifecycle but not this composed prescribed-use link. Added `act_only_core_s4a_11_expiry_report_uses_prescribed_information_and_manner` to expose the existing predicate unchanged. Source: `source/b2-s4a11-expiry-report-prescribed-active-core-2027-01-01.md`. Code commit: `976908f0088c905f23b43082224beac252dcfccf`; exact-head full CI is pending. Do not close U-212 until all gates, including executable model inventory, pass.



## 1 January 2027 — U-209 expanded section 7 order-context and lifecycle integrity — CLOSED; EXACT-HEAD FULL CI PASSED

The section 7 lifecycle integration now covers the source-sensitive s 5 interim-order / s 6 final-order context and the s 7(4) emergency monetary-relief order; the s 7(1)(a), (b), (d), (e), (f), (g), and (h) route contexts; the existing s 7(1)(c) shared-residence prohibition and s 7(3) housing-payment joins; s 7(2) additional conditions; s 7(5)(a)–(b) address omission/safety directions and (c) child-address non-disclosure; s 7(6) child-contact powers; and s 7(7)(b) limited-period continuation. Active-core projections expose the added joins.

Conditionality is preserved: safety-direction identity constraints apply only when a direction is issued; the s 7(7)(b) order/court join applies only when both statutory opinion predicates are formed. The attempted s 7(4A)-to-issued-final-order join was removed because the enacted paragraph requires evidence from a s 6 hearing but does not expressly require that a final protection order was issued; the existing s 7(4A) chain retains its internal same-hearing/order-reference/respondent/report/certification links. No new final-order prerequisite is inferred.

Code head: `c8b5b5208c852fa2bf0925219923770a036ab1c4`. Documentation-synchronised exact-head full CI passed at `59d5c5c18ebfee7426c42db7fbde8f5e02bb15c1`, [workflow 53203983930](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203983930). All gates passed: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-209 closed** for this bounded section 7 order/court/party lifecycle integration.

Source/model record: `source/b2-s7-protection-order-and-emergency-relief-lifecycle-join-2027-01-01.md`. The global Batch 16A–16F review and U-157 substantive assurance remain open; this focused acceptance is not whole-Act completion.


## 2 January 2027 — U-242 s 6(5)(b) complainant copy/warrant prescribed-manner composition — ACCEPTED

U-235 joined s 13(1)(a) ordinary service of the s 6(5)(b) certified final-order copy and original warrant to the correct complainant, final-order lifecycle, event and effective actor, but represented the two service records only as affected-recipient facts. That left the typed s 1 prescribed-manner evidence unjoined for this pair. U-242 adds separate `DVASection13OrdinaryServicePrescribedLinkFacts` records for the copy and warrant, requires each to be compliant and exactly equal to its corresponding service facts, and exposes the typed prescribed-use site, service-event and document identities through extraction theorems and the active core. Detached copy/warrant prescribed facts are rejected. The U-177 same-actor/separate-actor interpretation remains deliberately unresolved.

Source record: `source/b2-s13-ordinary-s6-complainant-copy-warrant-prescribed-service-join-2027-01-02.md`. Code commits: `2dce34dc` (prescribed-link facts and lifecycle composition), `d190bf3c` (active-core projection), `05be963a` and `b3fc9b94` (proof repairs), `d7f65b9f297a1139c745af464a81605ca0055cd5` (accepted final code). Corrected exact-head full CI [53238935125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238935125) passed every gate, including executable model inventory. **U-242 is ACCEPTED** for this bounded s 6(5)(b)/s 13(1)(a) prescribed-evidence composition. Failed earlier proof attempts remain in the source record as repair history.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. Global Batch 16A–16F assurance, A5/U-157 semantic and reverse mapping, statutory interpretation/commencement holds, U-177 legal interpretation and independent qualified South African legal review remain open.


## 2 January 2027 — U-243–U-246 s 5/s 6 ordinary-service prescribed-evidence sweep — ACCEPTED

The earlier s 5/s 6 ordinary-service joins already bound document, party, event and actor identities, but four paths lacked typed s 1 prescribed-manner evidence. Added `DVASection13OrdinaryServicePrescribedLifecycleSweep.lean` with four wrappers: U-243 s 6(5)(a) respondent original order; U-244 s 5(2)/(3)(a) respondent interim order; U-245 s 5(4)(a) clerk-directed show-cause notice; and U-246 s 5(4)(a) application/affidavit packet. Each wrapper binds prescribed-use evidence to the exact service facts; the two s 5(4)(a) paths remain conditional on the clerk-service trigger and do not invent a service where none is directed. Detached prescribed-link facts are rejected. Active-core projections expose all four evidence paths.

Source record: `source/b2-s13-s5-s6-ordinary-service-prescribed-evidence-sweep-2027-01-02.md`. Code commits: `220384dc` (four wrappers and regressions), `e442ec32c7f88d80d2c121bfab09726fc48be143` (active-core projections). Exact-head full CI [53239381599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53239381599) passed every gate, including executable model inventory. **U-243–U-246 are ACCEPTED** for these bounded prescribed-evidence compositions.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. Global Batch 16A–16F, A5/U-157 semantic and reverse mapping, statutory interpretation/commencement holds, U-177 legal interpretation and independent qualified South African legal review remain open.

## U-304 — sheriff six-occurrence disposition — 2 January 2027

The secondary comparison transcription contains six literal sheriff hits: the section 1 defined term, two external appointment-reference limbs, and operative service uses in ss 5(3)(a), 6(5)(a)–(b) and 13(1)(a)–(b). All 6/6 are classified. Existing DVA-only predicates bind appointed/acting-sheriff qualification evidence to the selected service actor identity; external Sheriffs Act tests remain opaque. Source: `source/a5-sheriff-six-occurrence-disposition-2027-01-02.md`. Current code head c534b48 passed full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454); U-304 documentation-synchronised CI pending.

## U-305 — weapon fifteen-occurrence disposition — 2 January 2027

The current comparison transcription contains 15 literal “weapon” occurrences: s 1 definition 1; s 7(2) 1; ss 9(1)–(3) 12; and s 18(1) 1. All 15/15 are classified against the DVA-only weapon predicate and the direct s 7, s 9 and s 18 consumer groups. The s 9 lifecycle and Ministerial value threshold preserve weapon identity; s 18's optional weapon evidence is definition-qualified. Source: `source/a5-weapon-fifteen-occurrence-disposition-2027-01-02.md`. Existing code head c534b48 passed full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454); U-305 documentation-synchronised CI pending.
