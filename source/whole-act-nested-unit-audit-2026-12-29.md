# Whole-Act nested-unit audit — 29 December 2026

**Plan stage:** 1 of 11 — Whole-Act provision audit  
**Branch:** `main` only  
**Scope:** Act 116 of 1998, its Schedule, and only those provisions of amending Acts that alter Act 116  
**Status:** IN PROGRESS — NOT ACCEPTED

## 1. Audit result

The live B1 locator ledger contains **682 distinct candidate rows**, not the 664 rows stated in its structural-totals paragraph. The 682 IDs are unique within the ledger. Of those rows, **355 are explicitly marked Unassessed** and **327 carry some other recorded disposition**. A non-Unassessed label is not, by itself, evidence of closure: several dispositions are provisional, scoped to a narrow source tranche, or expressly retain unresolved issues.

This corrects the earlier arithmetic and makes the live ledger count reproducible. It does not establish that 682 is the exhaustive statutory-unit denominator.

## 2. Component count reconciliation

The 682 current rows reconcile as follows (including component-heading rows and manually added unnumbered units):

| Component | Current locator rows |
|---|---:|
| Front matter / Preamble / Arrangement | 19 |
| s 1 | 148 |
| s 2 | 4 |
| s 2A | 15 |
| s 2B | 10 |
| s 3 | 10 |
| s 3A | 7 |
| s 4 | 22 |
| s 4A | 29 |
| s 5 | 37 |
| s 5A | 12 |
| s 5B | 64 |
| s 5C | 10 |
| s 6 | 43 |
| s 6A | 20 |
| s 7 | 36 |
| s 8 | 22 |
| s 9 | 20 |
| s 10 | 9 |
| s 11 | 16 |
| s 12 | 8 |
| s 13 | 8 |
| s 14 | 2 |
| s 15 | 7 |
| s 16 | 2 |
| s 17 | 19 |
| s 18 | 19 |
| s 18A | 5 |
| s 18B | 15 |
| s 19 | 13 |
| s 19A | 9 |
| s 20 | 2 |
| s 21 | 3 |
| s 22 | 3 |
| Schedule | 14 |
| **Total** | **682** |

The count is a locator-ledger count, not a count of independently proved operative rules. It includes headings and source-line candidates; it is not safe to use as the completion denominator until hierarchy, omissions, source versions and amendment operations have been reconciled.

## 3. Source and hierarchy limitations

The locator ledger says it was initially extracted from `source/domestic-violence-act-116-of-1998.md`, a transcription of the SAFLII consolidation updated to 3 April 2024. That file expressly identifies itself as a secondary comparison transcription, not the authoritative promulgated text. It is useful for navigation and candidate discovery only; it cannot establish legal wording or close a statutory unit.

The ledger's own method statement confirms that:

- labels were collected from source lines beginning with parenthesised alphanumeric labels;
- nested parent-child hierarchy was not reconstructed;
- unnumbered prose, table cells, Preamble recital clauses and labels not at line start require separate treatment;
- excerpts are abbreviated and can span multiple lines;
- the 93-row ActRule crosswalk is provisional and does not establish legal hierarchy or semantics.

Accordingly, **no exhaustive nested-unit claim is made**. A full hierarchy must be reconstructed from the permitted enacted text and amendment instructions, not inferred from the secondary transcription's line layout.

## 4. Disposition rules applied

Each candidate must ultimately be assigned one of the controlling plan's dispositions:

1. formally represented and proved;
2. retained unchanged with source lineage;
3. literal opaque cross-reference;
4. unresolved interpretation/source issue; or
5. out-of-scope legacy quarantined.

The disposition must identify the exact permitted source unit and amendment/version operation, legal effect, Lean declaration or reasoned non-formalisation, relevant regressions/proofs, and any unresolved issue. A section heading, module name, source-line candidate or descriptive ActRule record is insufficient.

## 5. Known source/interpretation holds retained

This audit does not resolve or overwrite U-083, U-096, the s 7(2)(a)(i)–(ii) conjunction issue, or the commencement uncertainty for s 6A. Commencement dates not stated by the permitted Acts remain absent. No proclamation, regulation, prescribed form, directive, National Instruction, other statute, case law, commentary or administrative source is used to close a DVA proposition.

## 6. Required work to close stage 1

- Reconstruct the full hierarchy of every unit from the permitted Act and amendment texts, including unnumbered operative clauses, provisos, exceptions, subparagraphs, amendment instructions, savings/transitional provisions and Schedule operations.
- Reconcile every hierarchy node against the B1 locator ledger; identify missing, duplicate, mis-parented and obsolete candidates.
- Give every node a stable source-unit identifier and exact permitted source locator.
- Record the relevant amending provision and version operation; leave effective intervals unresolved wherever the permitted texts do not establish them.
- Map each node to its actual Lean/test/proof anchor or an explicit non-mechanisable/unresolved disposition.
- Reconcile the Preamble, long title, enacting formula, inserted sections, s 20 amendment operations, ss 21–22 and every Schedule operation.
- Obtain exact-head verification after any implementation changes and synchronise the controlling checklist, traceability and progress ledger.

**Acceptance remains open** until no in-scope nested statutory unit is unaccounted for and every node has the evidence required by stage 1 of the controlling plan.

## 7. Verification note

This is a source-inventory and audit-record correction. It makes no change to Lean semantics and does not claim a legal formalisation increment. Exact-head CI must be reported separately from legal acceptance.
