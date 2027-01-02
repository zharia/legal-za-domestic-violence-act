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

## Quantified status

| Workstream | Accepted / inventoried | Outstanding | Meaning |
|---|---:|---:|---|
| A5 candidate terms | 52/52 inventoried | 0 inventory gaps | Candidate inventory complete. |
| A5 per-occurrence dispositions | **50/52 (96.15%)** | **2/52 (3.85%)** | U-083 close relationship and U-078 harassment remain open for legal interpretation. |
| Prescribed-use inventory | 72/72 | 0 inventory gaps | Inventory complete; whole-Act consumer/proof/reverse assurance remains separate. |
| Section 1 detailed semantic tranche | 184/184 | 0 | Accepted semantic/proof/test tranche. |
| Section 1 structural mapping | 185/185 | 0 mapping gaps | Structural coverage is not independent legal approval. |
| Whole-Act source-path mapping | 720/720 | 0 mapping gaps | U-157 substantive reverse assurance remains open. |
| ActRule inventory | 93/93 | 0 inventory gaps | Inventory is not whole-Act semantic acceptance. |
| Batch 16A–16F global assurance | 0/6 | 6 packages | Bounded fixes do not constitute global sweep acceptance. |

## Accepted in this continuation

- U-367 child: 25 singular locators plus four overlapping plural matches, 19 semantic use-site classes and consumer/proof/test traceability.
- U-368 clerk: 31 locators, 11 semantic source groups, role distinctions and active consumer/proof/test anchors.
- U-369 close relationship: both U-083 criteria readings explicit and testable.
- U-370 harassment: both U-078 belief-scope readings explicit and exposed in active core.
- U-371 witness scope: both U-299 readings explicit; ordinary-meaning evidence binds distinct witness and same respondent identities.
- U-340/U-366/U-082 capture: 17 statutory source-use-site classes bijectively mapped to 17 Act-only consumers.

## Remaining gates

1. A5 U-083 and U-078 qualified legal interpretation.
2. U-157 nested-unit source-to-predicate/proof/test and reverse-traceability acceptance.
3. Batch 16A–16F global cross-section sweeps (0/6 accepted).
4. U-056 transitional applicability; U-076 literal s 15(2)(c)–(d) reference anomaly; U-096 s 18(1) authorisation proviso; U-177 s 6(5) common-actor interpretation; U-299 s 6(3)(b) witness scope.
5. U-055 s 6A commencement and other Act 14/2021 s 28(1) effective-interval holds.
6. Independent qualified South African legal review.

**Project status: IN PROGRESS — NOT COMPLETE.** Engineering and CI cannot determine unresolved statutory interpretation or establish commencement where the permitted source corpus does not supply it.

