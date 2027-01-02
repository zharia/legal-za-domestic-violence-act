# Active DVA-only core import reachability — current-head reconciliation

**Date:** 2 January 2027  
**Repository head audited:** `f046bad90c23f055bca9ddd16ab64c666557f7f0`  
**Status:** ACCEPTED — exact import-graph reconciliation

## Result

A fresh comparison was made between the tracked `DVAActOnly/*.lean` tree and the imports in `DomesticViolenceActCore.lean`.

| Measure | Count |
|---|---:|
| Tracked DVAActOnly Lean modules | 201 |
| Unique direct imports from DomesticViolenceActCore | 199 |
| Transitive dependencies not directly imported by the core | 2 |
| Total modules accounted for by the active core graph | **201/201** |
| Tracked modules outside the active core graph | **0** |

The two transitive modules are:

- `DVAActOnly.Reporting`, imported by `Section2A2BPrescribedLink`, `Offences`, `ReportingProtection` and `Section2BRecipientDefinitionLink`.
- `DVAActOnly.Section5BDirectedParticulars`, imported by the s 5B provider/particulars composition modules, including `Section5BProviderDuties`, `Section5BDirectionAndInformationPrescribedLink`, `Section5BParticularsHostDisclosureComposition` and `Section5BProviderRegisterAndCosts`.

All other 199 tracked modules are direct imports from `DomesticViolenceActCore.lean`. There are no missing import paths and no tracked DVAActOnly module is orphaned from the active core graph at this head.

## Supersession of prior denominator

The previously recorded 154/154 result was valid for the earlier repository tree at the time of its audit. Subsequent additions expanded the DVAActOnly tree and active-core import list. It is a historical checkpoint, not the current denominator. The controlling current denominator is **201/201**.

This result proves module reachability only. It does not prove that every declaration or structure field is semantically used, non-vacuous, source-backed, correctly constrained or tested. Those are the remaining Batch 16E and U-157 gates.

## Verification boundary

The reviewed code head's exact-head full CI [53348754987](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53348754987) passed. This audit reconciles the Git tree and direct-import list; it does not claim a fresh Lean compiler theorem for the graph count.

**Disposition:** current module reachability is **201/201**, with zero orphaned tracked DVAActOnly modules. Whole-core semantic non-vacuity and per-declaration reverse traceability remain open.
