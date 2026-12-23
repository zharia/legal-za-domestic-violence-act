# Whole-Act formalisation gap audit — 23 December 2026

**Repository:** `zharia/legal-za-domestic-violence-act`  
**Branch:** `main`  
**Audited head:** `a802344e47663f9f5e4f8bc9f045796de1d3ec71`  
**Audit type:** repository-structure and completion-claim audit; documentation only  
**Result:** WHOLE-ACT FORMALISATION NOT COMPLETE

## 1. Controlling conclusion

The repository contains substantial Lean models and a whole-Act inventory, but the existence of an inventory, a corresponding declaration, or a successful aggregate Lean build does not establish that every operative provision of the Domestic Violence Act 116 of 1998 has been semantically formalised.

The controlling checklist correctly leaves A1 open, B1 open, B2 open and B3–B10 partial. Those statuses remain controlling. No Act-wide completion claim is made by this audit.

## 2. Verified repository facts at the audited head

The following facts were checked against the live `main` tree and current documentation:

- `DomesticViolence/WholeAct.lean` contains a 35-component Preamble/Act/Schedule inventory, a subsection-coverage register, a statutory-rule catalogue exceeding 80 entries (the documentation identifies 93 ActRule records), Schedule amendment entries, and typed external-dependency interfaces.
- `source/section-1-definitions-coverage-matrix.md` maps all 52 defined-term labels in the current consolidated section 1 text to Lean declarations, types, predicates or cross-reference anchors.
- The same definition matrix explicitly states that term-level anchors do not establish complete operative-use reconciliation, current incorporated-definition versions, or complete Gazette redline.
- `docs/OUTSTANDING_WORK_CHECKLIST.md` keeps B1 (paragraph-level disposition) and B2 (substantive treatment of every ActRule) open.
- The same checklist records B3–B10 as partial, and A1 as open pending exhaustive source reconciliation and independent South African legal review.
- The live branch head is `a802344e47663f9f5e4f8bc9f045796de1d3ec71`. The exact-head documentation CI run `51386712122` completed successfully. That run verifies the configured Lean build and repository checks; it does not certify legal or semantic completeness.

## 3. Coverage distinctions that must not be collapsed

| Layer | What counts as evidence | What does not suffice |
|---|---|---|
| Structural inventory | Every Preamble, section, inserted section, subsection, paragraph and Schedule unit has a stable source identity and locator | A list of section headings or a count of components |
| Source authority | The exact operative wording is reconciled to the authoritative promulgated and amending instruments, with commencement/version boundaries | A secondary consolidation or OCR text alone |
| Legal disposition | Each unit is classified by legal effect, including duties, powers, prohibitions, rights, conditions, discretions, deeming rules, offences, amendments, savings and commencement | A descriptive string or generic catalogue constructor |
| Semantic model | Each mechanisable unit has a typed predicate, relation, state transition, rule or consequence that preserves its statutory conditions and exceptions; non-mechanisable units have a reasoned disposition | A declaration bearing the section number, a Boolean standing in for a compound rule, or a catalogue entry |
| Verification | Positive, negative and boundary regressions exercise the statutory branches; invariants/proofs establish the claimed implications | Successful compilation alone |
| Traceability | Bidirectional links connect source unit, effective version, model anchor, tests/proofs, and unresolved issue | A broad section-level link that leaves paragraphs unaccounted for |

## 4. Mandatory completion ledger

The next audit pass must turn the existing structural inventory into a paragraph-level ledger. It must not infer completion from the present `subsectionCoverage` count or `wholeActRules` count.

For every unit in the Preamble, sections 1–22 (including inserted sections and subsections), and the Schedule, record:

1. stable provision identifier and exact paragraph/subparagraph locator;
2. authoritative source instrument, Gazette locator, and effective interval;
3. legal-effect classification, allowing multiple classifications where the text does multiple things;
4. all actors, addressees, protected persons, triggers, thresholds, exceptions, provisos, discretions, deadlines and consequences;
5. the Lean declaration(s) implementing the rule, or a reasoned non-mechanisable disposition;
6. positive, negative and boundary tests, including actor/identity/time/route mismatches where relevant;
7. theorem/invariant evidence where the rule supports a general property;
8. unresolved interpretation or source issue, explicitly parameterised rather than guessed;
9. reviewer and review date; and
10. exact-head CI evidence for the relevant code and documentation state.

The ledger must distinguish a provision that is structurally indexed, source-reconciled, semantically implemented, tested, independently reviewed and complete. These are separate statuses.

## 5. Dependency-ordered execution

### Gate A — authoritative Act text and temporal operation

A1 remains open until every operative unit in the original Act and each identified amending Act has an authoritative source locator, amendment operation, current-text reconciliation and discrepancy disposition. Existing Gazette page-image checks and section audits are reusable evidence, but do not waive uncovered retained-text verification or independent legal review.

A2's bounded chronology and provision-version register are retained. A3 must continue to distinguish commencement evidence from assent/publication and must not invent an operative date for s 6A. A5 definition-use closure depends on fixed wording and version boundaries.

### Gate B — complete operative semantics

B1 is the first substantive coverage gate: classify every paragraph-level unit in the Act and Schedule.

B2 follows: audit every registered ActRule against its actual statutory unit. Replace descriptive-only catalogue records with substantive typed semantics or a reasoned non-mechanisable disposition. A rule can be marked complete only when all material statutory elements, alternatives, exceptions and consequences are accounted for and verified.

B3–B10 remain open until their section-level models have been reconciled against the B1 ledger. Existing work is retained; this audit does not reopen completed narrow increments or authorise unrelated scope expansion.

### Gates C–F

Only after the relevant Act dependency is identified should delegated instruments, prescribed forms and external-law interfaces be used to complete it. Verification and documentation must then be run against the complete dependency graph. Independent legal review remains a distinct acceptance requirement.

## 6. Immediate next tranche

1. Reconcile the current 35-component inventory with the complete section/subsection/paragraph structure in the authoritative current Act text.
2. Generate the paragraph-level B1 ledger without treating heading counts or catalogue counts as proof of coverage.
3. Map each of the 93 registered ActRule records to exactly one or more source units; identify source units with no rule and rules with no adequate source locator.
4. For each B2 row, classify the current implementation as substantive, partial, descriptive-only, missing, or non-mechanisable.
5. Select the first dependency-ready statutory tranche and implement its missing semantics with positive, negative and boundary regressions.
6. Update the controlling checklist, traceability and completion progress with exact commit and CI evidence.

No new statutory interpretation is introduced by this audit. No source discrepancy is silently resolved. No B1/B2 item is marked complete.

## 7. Completion rule

The Domestic Violence Act may be described as fully formalised only when every operative unit has passed the source, legal-disposition, semantic-model, verification and traceability requirements above, every necessary temporal and incorporated-definition dependency is accounted for, and the remaining legal-review gate is transparently reported. A passing Lean build is necessary but not sufficient.
