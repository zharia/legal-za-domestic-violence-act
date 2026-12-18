# Formal model: architecture, coverage and verification boundary

## Model layers

The Lean application is arranged as four layers. The layers import in dependency order; `DomesticViolence.lean` is the public aggregate module.

| Module | Model responsibility |
|---|---|
| `Model` | Core domain: parties, proceeding roles, relationship bases, violence taxonomy, harm basis, allegation/finding distinction, evidence thresholds, orders, warrants, service, safety monitoring, reporting, arrest, weapons, ECSP evidence/removal, repository records, offences, institutions and privacy. |
| `Definitions` | Defined classes and detailed concepts: child, caregiver, older person, disability, functionary, domestic-relationship routes, communications, disclosure, network/service, residence, property interests, weapons, and qualifying fact patterns for statutory abuse categories. |
| `Procedure` | Case stages and transitions; final-order routes; return-date and notice constraints; service-based effectiveness; variation/set-aside; appeal; costs; separation of protection-order and criminal-complaint processes. |
| `Institutions` | Institutional actors and actions; normative-rule catalogue with modal force, trigger description and section anchor; coverage map for principal and inserted sections. |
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

The model does not pretend to mechanise judicial or professional judgment where the statute uses open-textured standards. The following remain explicit propositions or external determinations:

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

## Known formalisation limits

- The Act's referenced external statutes are represented as dependencies and typed concepts, not re-formalised in full.
- The institutional rule catalogue is an indexed rule register; its trigger descriptions are not yet a complete executable operational semantics.
- The model does not calculate penalties, means-tested State assistance, tariffs, maintenance amounts or monetary loss quantum.
- The model does not replace prescribed forms, regulations, directives, court rules, evidence or case-specific facts.
- The source conversion has not been independently legally verified. The model therefore inherits any transcription, consolidation or interpretation defect in that source.

## Development discipline

When extending the model:

1. Add a source anchor to every statutory rule or constraint.
2. Preserve the distinction between `must`, `may` and prohibition.
3. Model thresholds as inputs unless the statute supplies a deterministic test.
4. Add a theorem or regression example for each newly formalised invariant.
5. Never use `sorry`, `admit` or an unproved axiom to make a build pass.
6. Keep statutory interpretation, formal abstraction and implementation choices visibly separate.
