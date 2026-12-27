# Act-only repository audit — 27 December 2026

**Purpose:** establish the first concrete repository-cleanup and formalisation baseline under the binding user scope.  
**Legal corpus:** only the enacted Domestic Violence Act 116 of 1998 and provisions of amending Acts that amend that Act.  
**Branch:** main.  
**Latest observed repository commit:** `72b0063a57b44c18555d7c406af9331070cddf26` (close-relationship assessment identity correction).  
**Status:** initial static audit; not yet a complete import-closure audit and not a claim that legacy material has been removed.

## 1. Governing rule

No regulation, form, directive, tariff, determination, National Instruction, other statute, case, policy, manual, FAQ, commentary, or inferred proposition is part of the DVA formalisation. An express DVA cross-reference to another enactment or instrument may be represented only as an uninterpreted external symbol where necessary to preserve the DVA wording. The referenced material itself must not be formalised.

## 2. Confirmed scope contamination

The live root aggregate `DomesticViolence.lean` imports the following modules which are not, as modules, Act-only deliverables:

- `DomesticViolence.Regulations` and `DomesticViolence.RegulationSemantics`: Domestic Violence Regulations 2022 and later regulation content.
- `DomesticViolence.Instruments`, `DomesticViolence.DelegatedInstrumentRegister`, `DomesticViolence.RegulationRegister`: delegated-instrument registers.
- `DomesticViolence.NationalInstruction`, `DomesticViolence.NationalInstructionFrontMatter`, `DomesticViolence.NationalInstructionAudit`: SAPS National Instruction material.
- `DomesticViolence.PrescribedFormRegister`, `DomesticViolence.FormSchemas`, `DomesticViolence.Form6CurrentVersion`: prescribed-form content.
- `DomesticViolence.ClerkDirectives` and `DomesticViolence.DepartmentalDirectives`: directive content beyond the Act's own enabling provisions.
- `DomesticViolence.BailSafeguards` and `DomesticViolence.BailDisclosure`: Constitution/Criminal Procedure Act material.
- `DomesticViolence.Sanctions` is mixed: it contains DVA s 17/s 19A-related material, but also regulation-offence penalties, delegated weapon-value material and other non-Act content. It must be split provision-by-provision; do not discard DVA-grounded semantics merely because the module is mixed.

The executable entry point `Main.lean` imports the broad aggregate and `DomesticViolence.Verification`, and currently prints external-statute, regulation, form, directive, National Instruction and tariff inventories as though they were part of the project deliverable. Those output claims must be replaced by an Act-only inventory once the Act-only import closure is established.

## 3. Confirmed mixed or cross-reference-sensitive areas

- `DomesticViolence.Definitions` contains DVA definitions whose wording refers to external Acts (for example, older-person, health-care personnel, court, clerk, sheriff, peace-officer and SAPS-member qualifications). Keep only the DVA's own stated qualification and preserve external references as opaque predicates. Do not import or encode the referenced Acts' definitions.
- `DomesticViolence.WholeAct` includes an Act-component register and DVA-anchored rules, but its imports and some catalogue entries require a row-by-row source audit. A DVA provision that itself requires the making or issuing of regulations/directives remains in scope only as the DVA's own duty, power, condition or reporting rule; the contents of those instruments do not.
- `DomesticViolence.Schedule` is within the DVA text. Formalise the Schedule's own amendment instructions as enacted DVA text, but do not formalise the resulting contents of the other amended Acts.
- `DomesticViolence.TransitionAndCommencement` may represent the DVA's own repeal, savings and commencement wording. It must not formalise the predecessor Act's substantive law or use non-permitted commencement proclamations to supply dates.
- `source/section-1-third-party-remedy-and-concurrent-application.md` currently describes the Protection from Harassment Act condition. That condition may remain only as an uninterpreted external-law input because DVA s 1(2)(a) itself refers to it. Its substantive definition and remedy are not DVA content.
- The primary-source manifest lists commencement proclamations and delegated instruments. Under the present mandate, proclamations and delegated instruments are not permitted substantive sources. Where the amending Act's own commencement provision does not establish an effective date without an external proclamation, mark that date unresolved rather than importing the proclamation.

## 4. Immediate cleanup and formalisation sequence

1. **C0 — isolate the Act-only build path.** Determine the minimal import closure for the principal Act model and tests. Remove external-only modules from that closure. Split mixed modules rather than deleting DVA-grounded semantics.
2. **C1 — repair the whole-Act inventory.** Every catalogue row must map to an exact DVA section/subsection/paragraph or Schedule entry. Remove or quarantine rows whose substance is from another instrument or enactment. Retain Act provisions that merely delegate or cross-reference, without formalising the external content.
3. **A1 — permitted-text corpus.** Reconcile the original Act and each amending Act only for provisions that alter Act 116. Do not use a consolidated secondary text or external proclamation as a source of a DVA proposition. Record unresolved effective dates where the permitted texts do not establish them.
4. **A2 — amendment/version map.** Preserve the text deltas and commencement rules stated in the principal/amending Acts. Do not treat proclamation dates as established under this scope.
5. **B — provision-level semantics.** After C0/C1 and the source baseline, resume the next genuinely incomplete DVA provision in statutory order, with positive, negative and boundary regressions.
6. Update the README, checklist, progress ledger, traceability and unresolved-issues register after each coherent increment. Exact-head CI is required before acceptance.

## 5. Acceptance conditions for this audit

This initial audit is **Partial**. It establishes confirmed out-of-scope imports and the first cleanup sequence. It does not yet:
- enumerate every transitive import or every declaration that depends on external material;
- establish a compiling Act-only root module;
- remove or quarantine legacy modules from the executable build and completion denominator;
- complete the provision-by-provision DVA source reconciliation; or
- establish exact-head CI for an Act-only build.

No legacy external-law implementation is counted as DVA progress. Historical records are retained as history but must be visibly labelled as excluded from the Act-only completion denominator.

## 6. First isolation implementation — 27 December 2026

Added `DomesticViolenceActCore.lean` as a separate root module and registered `lean_lib DomesticViolenceActCore` in `lakefile.lean`. The module imports only `DomesticViolence.Preamble` and `DomesticViolence.WholeAct`, then checks the 35-component and subsection inventory projections. It does not import the broad `DomesticViolence.lean` aggregate, regulation semantics, forms, directives, National Instructions, bail models or delegated-instrument registers.

Added `make build-act-only` to build this isolated core target independently. Switched `Main.lean` to import only `DomesticViolenceActCore`, removed the broad verification aggregate from the executable, and changed `make build` to build the `dvaFormalisation` executable dependency graph rather than every declared library target. The `DomesticViolence` library declaration remains so the Act-core imports can resolve modules under that namespace; its broad root module is explicitly marked legacy and is not imported by the executable. This is an initial core boundary, not yet a complete Act-only build: the DVA Schedule and amendment chronology remain deliberately excluded pending separation of the Schedule's collateral-amendment effects and the chronology's proclamation-derived commencement dates.

**Commits:** core module `3e168cb5594db90ebe37c162aeec460e7185bc10`; Lake target `51e2d745ede78e9e7f81f5ad4dc61c337b18a568`; Make target `f7bd16950fd7aed4c613f7e335911aacd4a8b4d3`. No workflow run was returned for the latest commit, so compilation is **not yet verified**. Run `make build` and `make build-act-only` locally or arrange an exact-head CI run before accepting C0.


## 7. Executable/build-path correction — 27 December 2026

`Main.lean` now imports only `DomesticViolenceActCore` and reports only the Act-component and subsection-coverage inventories. The executable no longer imports `DomesticViolence` or the broad `DomesticViolence.Verification` suite. The `DomesticViolence` library remains declared in Lake solely because the core imports modules in that namespace; the broad root aggregate is marked legacy and is not in the executable dependency graph. `make build` now invokes `lake build dvaFormalisation`, while `make build-act-only` invokes `lake build DomesticViolenceActCore`. A workflow lookup for the latest Makefile commit returned no run; no compilation success is claimed.

## 8. DVA Schedule exact-head verification — 27 December 2026

The Schedule text-only replacement and its import into `DomesticViolenceActCore` passed exact-head workflow [52157559410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157559410) at `6e560c7429257e333f79e6f62c4cfe7e9960a398`. The single build job passed whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. The log confirms `DomesticViolenceActCore` and `dvaFormalisation` built. The executable at that head printed 35 Act components and 35 subsection entries. The schedule theorem was part of the compiled core; the schedule count is added to executable output in a later commit whose exact-head workflow is pending.

## 9. Permitted-text amendment chronology — 27 December 2026

Replaced the former proclamation-derived date model in `DomesticViolence/AmendmentChronology.lean`. The original DVA, Acts 55/2003, 31/2008, 1/2011 and 14/2021 general provisions are now marked proclamation-required with no date. The Act 14 s 19A date of 28 January 2022 remains because s 28(2) expressly states commencement on publication. The Act 15/2023 amendment to DVA s 17(1)(d) is marked not specified by the permitted text; s 35(2) only specifies commencement for s 9. The prior special claim that s 6A remains uncommenced is removed. The 26-section amendment map, 30 target entries and 17 provision-level links remain.

Exact-head workflow [52157956884](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157956884) passed at `0d60fcefcdcd789fbad861e305613f80a3fa4659`, including full Lean build and executable inventory. The corrected module is imported into the Act-only core.


## 10. Updated Act-only isolation and section 1 progress — 27 December 2026

The current `DomesticViolenceActCore.lean` direct import closure consists of top-level `DVAActOnly.*` modules; `Main.lean` imports only `DomesticViolenceActCore`. The active build and executable no longer import the broad legacy `DomesticViolence` aggregate. This establishes the direct import boundary, not yet a completed transitive declaration-level audit of every DVAActOnly module. External cross-references in DVA definitions must remain opaque; any DVAActOnly module that imports or encodes substantive external law remains subject to quarantine/removal under the mandate.

The DVA section 1 respondent/third-party actor model passed exact-head full CI [52175049149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175049149) at `97c624f2652471dd934037ba06188d65d1286325`. The DVA weapon definition has been added to the Act-only core; exact-head full CI [52175429146](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175429146) passed at `4a6e61105711c905d1f0cfe56649d29336325498`. The weapon model leaves the Firearms Control Act s 1 qualification opaque and represents the DVA residual-object likelihood alternatives directly.

The active scope audit remains **Partial**. A complete transitive import/declaration audit, quarantine of all out-of-scope legacy source files from the completion denominator, and full provision-by-provision reconciliation of Act 116 and its amending Acts remain open.
