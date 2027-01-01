# Active DVA-only core import reachability audit

**Date:** 1 January 2027  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Core:** `DomesticViolenceActCore.lean`  
**Scope:** DVA-only Lean module reachability, as a Batch 16E sub-gate.

## Result

The repository tree contains **154** `DVAActOnly/*.lean` modules. The active core has **152 direct imports** from that namespace. The two modules not imported directly by the core are both reachable transitively:

| Module | Direct importing module(s) | Reachability |
|---|---|---|
| `DVAActOnly.Reporting` | `DVAActOnly.Section2A2BPrescribedLink`, `DVAActOnly.Offences`, `DVAActOnly.ReportingProtection`, `DVAActOnly.Section2BRecipientDefinitionLink` | Core imports `Section2A2BPrescribedLink` and `Offences`; both import `Reporting`. |
| `DVAActOnly.Section5BDirectedParticulars` | `DVAActOnly.Section5BProviderDuties`, `DVAActOnly.Section5BDirectionAndInformationPrescribedLink`, `DVAActOnly.Section5BParticularsHostDisclosureComposition`, `DVAActOnly.Section5BProviderRegisterAndCosts` | Core imports `Section5BProviderDuties`, `Section5BDirectionAndInformationPrescribedLink`, `Section5BParticularsHostDisclosureComposition` and `Section5BProviderRegisterAndCosts`; those modules import `Section5BDirectedParticulars`. |

**Disposition:** 154/154 DVA-only Lean modules are reachable from the active core by the recorded import graph. There are no DVAActOnly modules outside that graph in the current repository tree. The two modules above are transitive dependencies, not orphan modules.

## Verification method

1. Enumerated all current `DVAActOnly/*.lean` paths from the repository's recursive Git tree.
2. Parsed the top-level `import DVAActOnly.*` declarations in `DomesticViolenceActCore.lean`.
3. Compared the module set with the direct import set (154 modules; 152 direct imports).
4. Inspected the import declarations of the two non-direct modules and their importing modules.
5. Confirmed that the active core imports the intermediary modules identified above.

The current `DomesticViolenceActCore.lean` blob SHA at the time of the check was `efff1ce2bbdc2e57004290929ec7246cd794c43f`. The import graph is unchanged by the later s 5 lifecycle proof corrections.

## Limits

This audit establishes module reachability only. It does **not** establish that every declaration or field in every reachable module is semantically consumed, that every operative source unit has a non-vacuous predicate, or that the whole-core identity/chronology model is free of redundant or disconnected facts. Those remain part of Batch 16E and U-157. Exact-head Lean/CI verification remains separately required for code changes.
