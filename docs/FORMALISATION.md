# Formal model: architecture, coverage and verification boundary

## Model layers

The Lean application is arranged as four layers. The layers import in dependency order; `DomesticViolence.lean` is the public aggregate module.

| Module | Model responsibility |
|---|---|
| `Model` | Core domain: parties, proceeding roles, relationship bases, violence taxonomy, harm basis, allegation/finding distinction, evidence thresholds, orders, warrants, service, safety monitoring, reporting, arrest, weapons, ECSP evidence/removal, repository records, offences, institutions and privacy. |
| `Definitions` | Defined classes and detailed concepts: child, caregiver, older person, disability, functionary (including NHA/DG Health designation gates), domestic-relationship routes, educator and incorporated institutional roles, electronic communication/disclosure/network/service/provider, emergency monetary relief, repository/capture, residence, property interests, weapons, and qualifying fact patterns for statutory abuse categories. |
| `Procedure` | Case stages and transitions; final-order routes; return-date and notice constraints; service-based effectiveness; variation/set-aside; appeal; costs; separation of protection-order and criminal-complaint processes. |
| `Institutions` | Institutional actors and actions; normative-rule catalogue with modal force, trigger description and section anchor; coverage map for principal and inserted sections. |
| `WholeAct` | Whole-Act register for all 35 components (Preamble, sections 1–22, eleven inserted sections and Schedule); subsection register; 92 actor/force/effect rules; Schedule amendments; amendment history; external statutory dependencies; and additional executable models for reporting, evidence entry, provider deadlines, weapons, attendance, jurisdiction and commencement. |
| `Regulations` / `RegulationSemantics` | All 37 regulation headings; substantive rules for R.3289 regs 2–31 and 33–37; Regulations 1–37 now have typed model coverage; C1 remains open pending paragraph-level legal reconciliation. Forms 1–42 plus the separate Form 6A introduced in 2025; regulatory age and electronic-service rules; electronic-document/oath rules; and the Form 6A non-service privacy invariant. Regulations 9–37 remain partial or inventory-only. |
| `Sanctions` | Preamble principles; all nine penalty-ceiling profiles in sections 17 and 19; section 19A calendar-month deadline; and separate judicial discretion for dangerous-object forfeiture and return. |
| `Verification` | Compile-time regression examples over core invariants and ontology inventories. |

## Principal formal invariants

The current kernel-checked propositions include:

- Sixteen named domestic-violence forms and fifteen principal order-term constructors are present in the finite vocabularies.
- A protection order's effectiveness requires both issuance and service of its existence and content on the respondent.
- The interim threshold is conjunctive: prima facie domestic violence, harm suffered or likely, and immediate necessity.
- The opposed final-order route uses a balance-of-probabilities finding.
- Third-party attribution requires both the respondent's use/procurement/conspiracy relationship and the third party's commission or assistance.
- Section 3(1)'s discretionary arrest threshold and section 3(2)'s mandatory threshold are modelled separately; the model deliberately does not infer one factual threshold from the other.
- A breach-arrest path requires the prescribed warrant/affidavit presentation and the statutory harm-risk grounds; the notice-to-appear path is represented separately.
- Safety monitoring requires both the shared-residence and reasonable-threat grounds.
- Provider notification is bounded by 48 hours; the provider challenge model records the 14-day limit.
- Ordinary return dates require at least ten days after service; anticipated return dates require at least 24 hours' written notice.
- Variation requires written notice, material change, good cause and proper service, with the additional free-and-voluntary constraint for a complainant's application.
- Appeal alone does not suspend execution; a separate court order is modelled independently.
- Section 6A's source-text commencement annotation remains `awaitingProclamation`; it is not silently assumed to have commenced.
- Privacy constraints remain explicit, conjunctive requirements.

These are proofs of the formal predicates as encoded. They are not proofs that the statutory text has been interpreted correctly.

## Statutory coverage

The section index covers sections 1–22, the inserted provisions 2A, 2B, 3A, 4A, 5A, 5B, 5C, 6A, 18A, 18B and 19A, and the Schedule. The source ontology and the formal model retain section anchors so that concepts and rules can be audited against the primary text.

The source consolidation's own amendment metadata is authoritative only as a description of that supplied file. In particular, the source file says section 6A is to be proclaimed. The ontology and formal model preserve this caveat.

## What remains an explicit input

The model does not pretend to mechanise judicial or professional judgment where the statute uses open-textured standards. The following remain explicit propositions or external determinations; their presence as proposition-valued inputs does not mean the model has established the underlying fact or supplied its evidential provenance:

- reasonable belief, reasonable suspicion, likely harm and immediate necessity;
- whether a relationship is close, assessed by the court using statutory factors;
- best interests of a child or another person;
- whether conduct is unreasonable, humiliating, offensive, intimidating or degrading in context;
- whether property, contact or exclusion conditions are reasonably necessary;
- good cause and material change in circumstances;
- whether a person qualifies as an older person under the Older Persons Act;
- disability classification and whether a particular professional category is designated by directive;
- whether a provider can identify a discloser, host, sender or remove/disable access;
- commencement, directives, regulations and external-law questions.

A proposition-valued field means “this fact or conclusion must be supplied or established”; it is not a hidden automated finding.

## Formalisation boundary

- The Act's components and operative rule families are represented in the whole-Act register and a mixture of formal predicates, typed inputs and descriptive catalogue entries. The inventory is not proof that every operative provision has substantive Lean semantics. This is a formal model of the supplied consolidation, not a mechanically verified legal interpretation of every possible fact pattern.
- The Act's referenced external statutes are represented as dependencies and typed concepts, not re-formalised in full. Where the Act imports a definition, procedure or consequence from another enactment, the relevant external-law determination remains an input.
- The model does not calculate means-tested State assistance, prescribed tariffs, maintenance amounts or monetary loss quantum; the applicable values depend on regulations, evidence and judicial determination. Statutory penalty ceilings and offence classes are represented, but no sentencing outcome is inferred.
- The model does not replace prescribed forms, regulations, directives, court rules, evidence or case-specific facts.
- The source conversion has not been independently legally verified in full against the Government Gazette and all subsequent official amendments. The 17 April 2026 R.7372 amendment to regulation 1(1) has been added to the regulation model and source supplement; the source corpus and all delegated instruments still require complete official-source reconciliation. The model therefore inherits any transcription, consolidation or interpretation defect in that source. In particular, the supplied consolidation marks section 6A as awaiting proclamation; the model preserves that source status rather than assuming commencement. Currency of the consolidated text and commencement of every amendment require official-source confirmation.

## Development discipline

When extending the model:

1. Add a source anchor to every statutory rule or constraint.
2. Preserve the distinction between `must`, `may` and prohibition.
3. Model thresholds as inputs unless the statute supplies a deterministic test.
4. Add a theorem or regression example for each newly formalised invariant.
5. Never use `sorry`, `admit` or an unproved axiom to make a build pass.
6. Keep statutory interpretation, formal abstraction and implementation choices visibly separate.


## Outstanding completion status (18 December 2026)

The project is **partially complete**. The following material gaps remain and must not be hidden by inventory counts:

- The Act text still carries a 3 April 2024 consolidation date and has not been fully compared against primary Gazette sources.
- R.7372 (2026) is represented for the regulation 1 definition of “sign”; full consolidated regulation source verification and complete ECT Act interface analysis remain required.
- R.3281 (three R150 tariffs), R.3282 (selected section 18A duty clusters), R.3283 (R200 weapon threshold) and R.3364 (National Instruction metadata and selected duties) now have partial Lean models. Full paragraph-level modelling and a later-instrument currency search remain outstanding.
- Form 6A privacy is represented as a handling invariant, but only Form 6A now has a field-level inventory; the remaining prescribed forms do not yet have complete field-level schemas.
- The whole-Act rule catalogue remains partly descriptive. Each provision still requires an explicit semantic disposition and traceability to formal declarations and tests.
- The external dependency register now includes the ECT Act 25 of 2002 (25 entries total), but the dependencies and Schedule amendments remain registers/interfaces, not complete formal models.
- Section 6A remains marked as awaiting proclamation based on Proclamation 117 of 2023 and official Department material through December 2025; a complete search for any 2026 commencement proclamation remains outstanding.
- Legal review of interpretive choices has not been recorded as complete.
