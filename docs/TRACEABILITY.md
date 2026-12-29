> **CONTROLLING WHOLE-ACT COMPLETION PLAN — 29 DECEMBER 2026**  
> The aggregate report, per-section status, ordered completion sequence and acceptance criteria are consolidated in [WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md](WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md). Traceability is incomplete until every nested statutory unit maps to a Lean representation/test or explicit unresolved disposition, and every operative Lean proposition maps back to a permitted DVA source unit.  
>  
> **Last exact-head CI-verified baseline:** `main` `db14565bc5aa288de8f5c9167eecb8b833761667`; exact-head full CI [52437158816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52437158816) passed. Subsequent stage-1 source-register/documentation commits are pending exact-head verification. Build success is not legal completeness. Preserve the Act-only source lock and execute the controlling plan in order.  
>  
> ---
> 
# DVA-only formalisation — controlling scope and current execution

**Scope: Act 116 of 1998 + amendments only.**

**Binding authority:** [DVA Scope Mandate](docs/DVA_SCOPE_MANDATE.md) and repository [AGENTS.md](AGENTS.md).

The sole legal subject is the South African Domestic Violence Act 116 of 1998, including its Schedule and every provision of an amending Act that changes Act 116. Nothing else is included. Regulations, forms, directives, Legal Aid rules, other statutes, National Instructions, case law, manuals, policies and inferred obligations are excluded. A statutory cross-reference to an external source remains an uninterpreted reference; it does not import that source.

## Stage 1 — B1 canonical inventory reconciliation (29 December 2026)

The B1 locator ledger contains 720 rows, the corrected nested register 693 nodes, and the separate Preamble/Schedule register 27 rows. The three-register crosswalk maps all 720 locator rows one-to-one, with zero unmatched rows and zero destination collisions. It generates 720 unique proposed canonical statutory IDs from normalized statutory paths, with no source line numbers embedded. Seven separately identified unnumbered operative units have been added to the nested register, and the 38 nested rows previously absent from the locator ledger (37 s 1 definition parents and s 2(c)) have been integrated. The s 6A(3)(i) path/parent fields were corrected to reflect its sibling status under s 6A(3).

The 355 locator rows previously marked `Unassessed` now carry their mapped nested-register B1 source/hierarchy disposition; zero locator rows remain labelled `Unassessed`. This is not B2 semantic acceptance or Lean proof/test closure. All 720 candidate mappings and proposed IDs still require direct permitted-source verification, stable canonical statutory ID acceptance and migration rules, amendment/version operations, Lean anchor/test/proof or explicit non-mechanisable disposition, and reverse traceability from every operative predicate. The B1–B2 join remains a separate provisional catalogue crosswalk (676 rows processed; 458 distinct IDs attached to 93 ActRule entries). The 676 count is reproduced as 35 component headings + 589 labelled candidates + 52 definition-parent candidates; it is a defined processing subset, not the source-unit denominator. The row-level generator/input manifest is still needed to verify exact membership and exclusions. Detailed audit: `source/whole-act-nested-unit-audit-2026-12-29.md`; crosswalk: `source/b1-locator-to-nested-register-candidate-crosswalk-2026-12-29.md`.
