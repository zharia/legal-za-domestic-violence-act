# DVA-only scope quarantine register — 29 December 2026

**Authority:** `docs/DVA_SCOPE_MANDATE.md` (binding user instruction; effective 27 December 2026).  
**Purpose:** isolate legacy or out-of-scope work from the Act-only completion path without deleting the historical record.  
**Status:** active core boundary verified; legacy documentation/code quarantine and progress-denominator reconciliation in progress. The current-only status authority is `docs/CURRENT_ACT_COMPLETION_CHECKLIST.md`; the former broad-scope checklist is superseded.

## 1. Permitted completion corpus

Only the following substantive legal sources may ground DVA propositions:

1. Domestic Violence Act 116 of 1998, including its enacted Schedule.
2. Provisions of Acts 55/2003, 31/2008, 1/2011, 14/2021 and 15/2023 only insofar as those provisions amend, insert, substitute, delete, repeal, save, transition or otherwise expressly alter Act 116, including the amending Act's own commencement provision insofar as it governs that DVA amendment.

A source reference in the DVA to another Act, instrument, authority or concept remains an opaque external symbol. Its contents, definitions, procedures, legal consequences and commencement history are not formalised.

## 2. Active Lean boundary — verified

- `lakefile.lean` declares `lean_lib DVAActOnly`, `lean_lib DomesticViolenceActCore` and the `dvaFormalisation` executable. It does **not** declare the legacy `DomesticViolence` tree as a library.
- `DomesticViolenceActCore.lean` imports the DVA-only modules and explicitly documents that it excludes the legacy `DomesticViolence` aggregate.
- The core's external statutory references are represented as opaque qualification inputs or literal cross-references. Target statutes are not imported.
- The former active chronology module is not imported by the current core. Minimum amendment provenance remains only where needed to establish the current wording; no historical-version model or chronology is a deliverable. Proclamation-required intervals remain unresolved; the only commencement date established by permitted text is DVA s 19A's commencement on publication under Act 14/2021 s 28(2).
- `DVAActOnly.Schedule` represents the DVA's own four Schedule groupings and five provision-level instructions. It does not formalise the external target Acts.
- The `DVAActOnly` modules for s 18A, s 18B, s 19 and s 4A(12) represent the DVA's own statutory requirements only; the contents of actual directives, regulations, prescribed forms and National Instructions remain opaque.
- `DVAActOnly.DomesticViolenceForms` is the s 1 inventory of domestic-violence forms of conduct, not an inventory or schema of prescribed court forms.

## 3. Legacy code quarantined

### `DomesticViolence/` tree

This tree contains historical models of DVA regulations, prescribed forms, directives, National Instructions, external statutes, delegated instruments, external institutional/ministerial transfers and other operational material. It is **not imported by `DomesticViolenceActCore`**, is not declared as a Lake library, and is excluded from the DVA-only completion denominator and acceptance evidence.

The tree is preserved for historical provenance only. No further edits, tests, dependency expansion or feature work may be counted as DVA formalisation. A directory-level README and a root `DomesticViolence.lean` quarantine banner make this boundary visible at the source location.

### Other historical/out-of-scope repositories files

The following classes are preserved only as historical discovery/implementation records and are not current DVA source authority:

- `source/delegated-instrument-register-2026-12-19.md`, `source/instruments/`, `source/regulations-and-commencement-supplement.md`, and source audits of R.3289, R.5966, R.7372, R.3281–R.3283, R.3364 and R.7372;
- prescribed-form field schemas, form rendering/validation/privacy work, including Form 6A and Forms 1–42;
- National Instruction 7/1999 and its revision;
- actual directive texts, departmental directive issuance evidence, policy directives and external parliamentary/operational compliance records;
- Legal Aid SA rules/procedures and external statutory definitions/procedures;
- proclamation searches and proclamation-derived commencement intervals;
- legacy ministerial-transfer intervals sourced from Proclamation 199 of 2024;
- assistant/ontology material that relies on any of the above as substantive DVA law.

The optional `assistant/` corpus and exchange contracts have a directory-level out-of-scope banner; the `ontology/` tree has a quarantine README. Neither is part of the active DVA completion denominator. The DVA's own statutory provisions about regulations, directives, prescribed matters, legal aid, reports, appointments, external definitions and Schedule amendments remain in scope only to the extent the proposition is stated in Act 116 or an amending-Act provision. The external instrument or external legal regime itself remains out of scope.

## 4. Commencement corrections

The following effective dates are **unresolved** because they depend on commencement instruments excluded by the binding mandate:

- Act 116 of 1998 commencement under s 22;
- Act 55 of 2003 commencement under s 34 (including former DVA s 5(1A));
- Act 31 of 2008 commencement under s 11(1) (including the s 1 “court” substitution);
- Act 1 of 2011 commencement under s 37 (including the s 18 amendments);
- Act 14 of 2021 s 28(1) amendments, including the s 6A exception: no commencement status is inferred for s 6A;
- Act 15 of 2023 s 19 amendment to DVA s 17(1)(d), because the permitted text does not state its effective date.

Act 14 of 2021 s 28(2) expressly states that DVA s 19A comes into operation on publication; 28 January 2022 is therefore retained. Assent and publication dates may be recorded as events, but they are not substituted for commencement dates unless the permitted Act text says so.

The controlling record is `source/dva-provision-version-interval-register.md`, subject to the current-law-only clarification: it may be used only to establish the present wording and unresolved commencement boundaries. `DVAActOnly.AmendmentChronology` is not an active core import. Older documents that state proclamation-derived dates are historical and superseded; they must not be used to ground active DVA propositions.

## 5. Unresolved-issues register reclassification

The following historic issue classes are removed from the DVA completion denominator. U-053 is closed for DVA formalisation because the enacted s 1 text controls and the secondary consolidation is excluded; U-054 is quarantined as excluded proclamation metadata; U-052 is quarantined as external FCA/CPA procedure. See `docs/UNRESOLVED_ISSUES.md` for the updated row dispositions.

- actual s 18A/18B directive texts, publication, parliamentary tabling and operational compliance records;
- actual s 19A reports, external reporting evidence and actual six-monthly reports;
- National Policy Directives for prosecutors and National Instruction 7/1999;
- prescribed-form schemas, form field validation and form privacy/service flows;
- delegated-instrument currency and regulations/form amendments;
- external statute definition/procedure expansion;
- commencement proclamation searches and proclamation-derived dates;
- external ministerial-transfer instruments and dates.

The in-scope DVA provisions that refer to those subjects remain in the formalisation: the model must preserve the DVA's own statutory actor, duty, trigger, conditions, exception and consequence, with external text/status represented as opaque or unresolved where the DVA itself requires it.

## 6. Remaining in-scope completion gates

1. Stage 1: all 693 nested statutory units and 27 Preamble/Schedule units require semantic/version disposition, exact active model or reasoned non-formalisation, positive/negative/boundary evidence, reverse traceability and proportionate source review.
2. A1: complete current-Act-to-permitted-source coverage reconciliation and specifically identified retained-text/discrepancy checks under the proportionate standard; no blanket character-by-character redline.
3. B2: complete element-by-element semantic acceptance for all 93 ActRule rows and their nested source units.
4. Lean: continue the semantic-vacuity audit of active DVA-only predicates and preserve source-grounded identity, actor, trigger, modality, exception and consequence joins.
5. Reverse traceability: every active declaration/test must map back to an exact DVA provision or permitted amending-Act provision; no orphaned or externally grounded declarations.
6. Independent South African legal review of the DVA-only formalisation.
7. Final exact-head CI and completion accounting.

## 7. Automated boundary enforcement

`scripts/check-dva-only-import-boundary.sh` checks active core imports, rejects legacy `DomesticViolence` imports and legacy Lake library declarations, and rejects proclamation-derived effective dates or named commencement proclamations in active `DVAActOnly` code. The Lean workflow now watches only active DVA-only Lean paths, the core entry points, source/docs, Lake configuration and the boundary script; changes in quarantined `DomesticViolence/`, `assistant/` and `ontology/` trees do not trigger DVA formalisation CI. `make check-scope` exposes the same check locally. Exact-head full CI [52545723283](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52545723283) passed at code head `6bf8afa90ef76ff550feeb6106fa7703207ae90c`, including this boundary check.

## 8. Acceptance rule

A legacy item is quarantined only when it is absent from the active core imports, absent from the DVA completion denominator and clearly labelled as historical/out-of-scope. A DVA statutory reference to an excluded source is accepted only as an opaque symbol, not as a model of the external source. No excluded item can be used to close a DVA legal proposition or commencement interval.


## 9. Source-ledger correction status

The A1 master ledger and Gazette page-image register now implement proportionate provision-level source verification. The original Act and primary amendment chronology files explicitly supersede proclamation-derived dates. The exact-gazette, amendment-audit, retained-text and historical-lineage source notes under `source/` have been given scope-correction banners; historical references remain only as provenance and cannot be used as legal authority. U-053 is closed from enacted DVA text, while U-052 and U-054 are quarantined. The controlling version register remains `source/dva-provision-version-interval-register.md`.



## 10. Section 4/4A commencement-source correction — 29 December 2026

The prior quarantine status said the historical source notes had been given scope banners, but the newer DVA-only section 4/4A consumer notes and their exact collation records still carried unqualified proclamation-derived commencement assertions. Those records are now corrected: enacted amendment operations remain permitted source evidence; proclamation-dependent effective intervals are unresolved. Exact-head full CI [52569757735](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52569757735) passed at `5f7e8d07a36a497f4221eaf6f931b6ee5d038708`. Broader historical/assistant corpus reconciliation remains separately open; those excluded materials do not enter the DVA completion denominator.


## 11. Section 10 proclamation-based legacy version selector — 30 December 2026

`DomesticViolence/ProceedingsAndCosts.lean` contains historical `Section10VersionedOppositionFacts` and merits predicates that choose between old/new section 10 text using a commencement date derived from Proclamation R.117. This is outside the permitted corpus and the module is not imported by `DomesticViolenceActCore.lean`. The source notes `section-10-versioned-formalisation-2026-12-23.md` and `section-10-1b-opposition-notice-destinations-2026-12-23.md` are explicitly marked historical/out-of-scope. The active DVA-only model is `DVAActOnly/Section10Variation.lean`, which formalises the amended s 10(1)–(2) and retained s 10(3) text without assigning an excluded effective date. The effective interval remains unresolved. U-095 is therefore removed from the active completion denominator and retained only as a quarantined historical record.


## 12. Current-only checklist supersession — 31 December 2026

The former `docs/OUTSTANDING_WORK_CHECKLIST.md` mixed current DVA statutory work with excluded regulations, forms, National Instructions, directives, external statutes, Legal Aid procedures and historical-version tasks. It has been replaced by a supersession notice. The controlling task register is now `docs/CURRENT_ACT_COMPLETION_CHECKLIST.md`, limited to current Act 116 operative units and the cross-cutting proof/source/traceability/verification controls required to formalise them. The former checklist contents remain in Git history and are not a completion denominator.


## 13. Section 17(1)(d) legacy declaration identity and occurrence models — 31 December 2026

`source/section-17-1-d-declaration-application-identity-link-2026-12-25.md` and `source/section-17-1-d-declaration-occurrence-evidence-2026-12-25.md` document the superseded `DomesticViolence/Offences.lean` versioned implementation. They previously claimed a proclamation-based date gate and a matching declaration/application/declarant identity interface. Those claims are not part of the active current-Act model. The active `DVAActOnly/Offences.lean` predicate `DVASection17ParagraphDCurrentTextSatisfied` represents the current text's two alternative document routes (s 8(4)(a) affidavit OR declaration relating to an application contemplated in the Act), with material falsity AND wilfulness. It adds no unsupported identity-continuity requirement and imports no proclamation-derived commencement date. Both legacy notes now carry an explicit out-of-scope banner. Current model source: `source/section-17-act-only-text-model-2026-12-27.md`.


## 14. U-030–U-051 external instruments, forms and operational records — 31 December 2026

The U-030–U-051 block in `docs/UNRESOLVED_ISSUES.md` has been reclassified against the binding DVA-only mandate. The following are not project blockers or completion deliverables: actual administrator appointments and s 6A commencement instruments; National Instruction 7/1999 and any SAPS correction; prescribed Forms 1–42/Form 6A and field schemas; actual s 18B/Part 28 directives, s 18(5) submissions/reports and s 19A reports; parliamentary questions/answers and receipt records; R.3289/R.7372 and other delegated regulations; tariffs and weapon-value determinations; external instrument title/commencement chronology; and any exhaustive search for those materials. They remain outside the active DVA-only denominator.

The DVA's own text remains in scope: s 6A repository-governance provisions (with commencement interval unresolved); s 3, 3A, 4A(12), 17, 18(2)–(5), 18A, 18B, 19 and 19A statutory duties, powers, offences and deadlines; the DVA Schedule; and DVA references to prescribed forms, external offices, instructions, regulations or other statutes represented only as opaque conditions where necessary. Current text-source reconciliation and DVA-only semantic/proof/test/reverse-traceability work remain open. No external instrument is used to establish an Act proposition or commencement date.

Specific dispositions: U-030 is partially closed for s 6A DVA text only; U-033 and U-043 remain in scope only for current wording/source reconciliation with commencement/history limits; U-029 and U-027 are narrowed to DVA-only procedural semantics; all other external-material tasks in U-030–U-051 are quarantined. The current status register, not the superseded historical descriptions, controls.


## 15. Legacy s 17(4) penalty value — non-authoritative quarantine clarification (1 January 2027)

The quarantined legacy file `DomesticViolence/ActOnlyOffences.lean` retains an older s 17(4) penalty value of 36 months. It is not imported by `DomesticViolenceActCore.lean`, is excluded from the active DVA-only build and must not be treated as current law or completion evidence. The authoritative current model is `DVAActOnly/Offences.lean`, where s 17(4) is correctly represented as a maximum of **three months**, matching the enacted Act 116 of 1998, s 17(4). Exact-head full CI passed at `cec9c29f467747ef32c53db4e1a1afa2a4c3338c` ([workflow 53119026526](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53119026526)); the executable model inventory prints three months. This is a scope/quarantine warning, not an instruction to restore or extend the legacy tree.
