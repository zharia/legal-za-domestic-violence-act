## U-373 — s 5B/s 9 Lean warning cleanup — 2 January 2027

**Accepted:** exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) passed at `a38450628ebb5b87d53c54f7f6c5254933491b82`, including the full 408-target Lean build and executable model inventory. The final job log contains **zero Lean compiler warnings**.

- Replaced two unused `hCourt` binders in s 5B(8) fixtures with anonymous binders; the quantified court-availability proposition is unchanged.
- Replaced the s 9(1) negative regression's `simpa ... using` pattern with `simp ... at hQualified`; the simplifier already closes the contradiction, so the redundant subsequent tactic was removed.
- No statutory predicate, qualification, identity join, fixture value or regression assertion was weakened.

**U-373 ACCEPTED** as proof/linter hygiene only. Whole-core Batch 16E vacuity/unused-fact audit remains open; Batch 16A–16F global acceptance remains 0/6. Project remains **IN PROGRESS — NOT COMPLETE**.

# Current execution checkpoint — 2 January 2027

**Last verified code baseline before this documentation reconciliation:** `main` at `a38450628ebb5b87d53c54f7f6c5254933491b82`; exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) passed, including the DVA-only import boundary, proof-shortcut scan, pinned Lean/Lake setup, full 408-target build and executable model inventory. This documentation batch requires its own exact-head CI before acceptance.

## Accepted source and model evidence

| Deliverable | Accepted | Remaining |
|---|---:|---:|
| A1 current-Act technical source evidence | Complete | Independent legal review only; no identified source-collation gap. |
| A2 amendment chronology/version index | Complete within five identified amending Acts | Intervals not stated by permitted enacted text remain unresolved. |
| Section 1 detailed semantic tranche | 184/184 | 0 |
| Section 1 structural mapping | 185/185 | 0 |
| Whole-Act unit-level evidence | 720/720 | 0 |
| Whole-Act source-path mapping | 720/720 | 0 |
| ActRule inventory | 93/93 | 0 |
| DVA-only module reachability | 154/154 | 0 orphan modules |
| A5 definition candidates | 52/52 inventoried; 50/52 dispositions accepted | U-078 and U-083 remain legal-interpretation holds. |
| Prescribed-use sites | 72/72 inventoried and operationally joined | 0 inventory/operational-join gaps. |
| Batch 16 global assurance | 0/6 packages accepted | Six global cross-section sweeps remain. |

These are separate, overlapping denominators; **no aggregate completion percentage is claimed**. The 720/720 unit-level evidence result and 154/154 module reachability do not establish global semantic non-vacuity or prove that every reachable declaration/field is consumed.

A1 technical closure is supported by the 35-component / 49-operation provision-version register, targeted Gazette page-image coverage and discrepancy dispositions. A2 chronology/version indexing is complete within the identified corpus. A3 commencement remains unresolved where the permitted Act/amending-Act text supplies no date, particularly U-055 / s 6A; no proclamation is imported or inferred. The only commencement date established by that corpus is s 19A's publication commencement on 28 January 2022.

## Remaining work — ordered queue

1. **U-157 / Batch 16E residual semantic assurance:** audit declarations and structure fields across the 154 reachable DVA-only modules for non-vacuous predicates, actual semantic consumption, disconnected/redundant facts and source-to-declaration/reverse-use traceability. The 720/720 unit-evidence and 154/154 reachability results are accepted prerequisites, not proof of this global property.
2. **Batch 16A–16D and 16F:** complete global actor/protected-person continuity; order/court/proceeding continuity; incident/communication/document chronology; statutory alternatives and conditionality; and correction/reverse-traceability acceptance. Numerous focused U-158–U-246 sub-gates are accepted, but the package-level checklist remains 0/6.
3. **A5 legal holds:** obtain qualified interpretations for U-078 (harassment paragraph (a) belief-scope) and U-083 (close-relationship criteria). Both alternatives are represented; neither is to be silently selected.
4. **Other interpretation holds:** U-056 transitional applicability; U-076 s 15(2)(c)–(d) cross-reference anomaly; U-096 s 18(1) authorisation proviso; U-177 s 6(5) common-actor question; U-299 s 6(3)(b) witness scope.
5. **Commencement/effective intervals:** retain U-055 / s 6A and other Act 14/2021 s 28(1) boundaries as unresolved where the permitted enacted text does not supply the date. Do not import proclamations or infer commencement.
6. **Independent legal review:** obtain qualified independent South African legal review. This external gate cannot be self-certified by engineering or CI.
7. **Final reconciliation:** synchronise controlling records, inspect every remaining issue, run exact-HEAD CI and verify no contradictory current-status claims.

## Scope and execution controls

The sole legal subject is the current operative Domestic Violence Act 116 of 1998 and only those provisions of amending Acts that amend it. Regulations, forms, directives, other statutes, case law and operational instruments remain excluded; external references stay uninterpreted where necessary. Preserve historical checkpoints but do not treat them as current. Work directly on `main`; no branch or PR is authorised or required.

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

