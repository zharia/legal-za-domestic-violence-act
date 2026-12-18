# Lean formalisation application

This repository contains a Lean 4 application for machine-checkable modelling of the South African **Domestic Violence Act 116 of 1998**, using the supplied consolidated text and the repository ontology as its source corpus.

## Build and run

Requirements: Lean 4 and Lake, pinned by `lean-toolchain`.

```sh
make setup
make verify
```

Equivalent direct commands are `lake update`, `lake build`, and `lake exe dvaFormalisation`.

No Mathlib dependency is required. The model uses Lean's standard library and is intended to remain reproducible with the pinned toolchain.

## Project structure

- `DomesticViolence/Model.lean` — core actors, roles, domestic relationships, violence forms, harm basis, allegations/findings, order kinds and terms, warrants, reporting, arrest thresholds, ECSP deadlines, repository records, offences, privacy constraints and proved invariants.
- `DomesticViolence/Definitions.lean` — statutory classes and detailed vocabularies for functionaries, disability, communication, disclosure, residence, property, weapons and selected conduct mechanisms.
- `DomesticViolence/Procedure.lean` — case-stage transition relation, final-order routes, service/effectiveness, return-date constraints, variation, appeal and costs.
- `DomesticViolence/Institutions.lean` — institutional actors, normative-rule records, and a section / inserted-section coverage index.
- `DomesticViolence/WholeAct.lean` — complete 35-component Preamble/Act/Schedule register, subsection inventory, 90 anchored statutory rules, four Schedule amendment groups, amendment history, 24 external-law dependencies, and additional formal predicates for the operative procedures and powers.
- `DomesticViolence/Regulations.lean` — all 37 Domestic Violence Regulations, 2022; Forms 1–42 plus the separately numbered Form 6A introduced in 2025; electronic service/document rules, regulatory age thresholds, and the Form 6A privacy invariant.
- `DomesticViolence/Sanctions.lean` — Preamble principles, statutory penalty ceilings, section 19A parliamentary deadlines, and dangerous-weapon forfeiture/return predicates.
- `source/regulations-and-commencement-supplement.md` — official Gazette sources for the regulations, 2025 amendment and 2023 commencement proclamation.
- `Main.lean` — executable inventory entry point.
- `DomesticViolence.lean` — aggregate import for the full library.
- `DomesticViolence/Verification.lean` — compile-time regression examples.
- `docs/FORMALISATION.md` — detailed coverage, invariant inventory and formalisation limits.
- `docs/COMPLETION_SPECIFICATION.md` — controlling specification for the remaining source audit, semantic formalisation, corrections, verification, traceability and documentation work.
- `Makefile` — convenient setup, build, run and verification targets.
- `.github/workflows/lean.yml` — build and executable smoke check on relevant changes.

## Formalisation principles

1. **Allegation is not a finding.** The model has separate structures for allegations and findings.
2. **Interim and final thresholds differ.** Interim relief requires prima facie domestic violence, harm suffered or likely, and immediate necessity. The opposed final-hearing route uses a balance-of-probabilities finding.
3. **Modal force is retained.** `must`, `may`, and `mustNot` are distinct constructors. A discretionary arrest threshold is not conflated with the mandatory arrest threshold.
4. **Issuance is not service.** An order's effectiveness predicate requires both issue and service of its existence and content on the respondent.
5. **Protection-order enforcement is not criminal conviction.** The application, order, breach response and criminal complaint remain distinct.
6. **Delegated implementation is not invented.** Repository schema, access, security and capture-format details are left to directives where the Act delegates them.
7. **Statutory labels are anchored.** Inserted sections (2A, 2B, 3A, 4A, 5A–5C, 6A, 18A, 18B and 19A) are separately indexed.

## Scope and legal-status caveats

This is a formal model of the repository's source text, not a legal opinion or a certification that the consolidation is current. The source document says it is updated to **3 April 2024**, was last checked **19 September 2025**, and marks section 6A as **to be proclaimed**. The source conversion itself says the wording has not been independently legally verified and apparent source-text errors have been retained. Those qualifications are inherited by this model.

The model now covers the complete architecture of the supplied Act and Schedule: the Preamble, every principal and inserted section, every subsection, and the operative rule families are registered with statutory anchors and legal modality. Because section 1 includes regulations within “this Act”, the delegated layer is included as well: all 37 regulations and the prescribed forms, including the Form 6A privacy separation introduced by the 7 March 2025 amendment. Core statutory thresholds, deadlines, powers, duties, procedural routes, offences, privacy protections and consequential amendments have formal predicates or typed representations. This is a comprehensive formal model of the supplied consolidation, not a claim that every fact-sensitive judgment or every external enactment can be reduced to a deterministic computation. Where the Act uses open-textured standards (for example, reasonable belief, best interests, good cause, close relationship, or reasonable necessity), the model represents those standards as explicit inputs rather than pretending to decide them mechanically.

A Lean theorem proves only the proposition encoded in the formal model. It does not prove that the model is a correct interpretation of South African law. Every rule should retain its statutory anchor and be reviewed against authoritative legislation and commencement notices before operational use.

## Source mapping

- Primary text: [Domestic Violence Act 116 of 1998](source/domestic-violence-act-116-of-1998.md)
- Delegated legislation and commencement: [Regulations and commencement supplement](source/regulations-and-commencement-supplement.md)
- Conceptual ontology: [Ontology](ontology/domestic-violence-act-ontology.md)
