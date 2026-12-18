# Formalisation decisions log

**Last updated:** 18 December 2026  
**Status:** Living record. Decisions below describe the current model; they are not legal opinions.

| ID | Decision | Rationale / boundary | Current implementation |
|---|---|---|---|
| DEC-001 | Use the supplied 3 April 2024 Act consolidation as the base text, with later primary-source amendments recorded as explicit patches. | Do not imply that the base PDF is a certified current consolidation. | `source/domestic-violence-act-116-of-1998.md`; `source/instruments/2023-2026-instruments.md` |
| DEC-002 | Treat section 6A as awaiting proclamation until an actual commencement proclamation is verified. | Proclamation 117 of 2023 excluded section 6A. The December 2025 ministerial reply says it remains excluded; a September 2026 speech's broad statement that the Amendment Act is operationalised does not identify a section 6A proclamation. | `DomesticViolence/Model.lean`; source status caveat in progress ledger |
| DEC-003 | Distinguish section 18(2) prosecution policy/directives, section 18A clerk directives, section 18B departmental directives, section 18(5) reporting and section 19A reporting. | These are distinct statutory powers, actors, instruments and reporting obligations; one stream's tabling does not establish another's compliance. | `DomesticViolence/WholeAct.lean`; `DomesticViolence/Instruments.lean`; source register |
| DEC-004 | Treat open-textured standards as explicit propositions supplied to the model, not as mechanically adjudicated facts. | Terms such as reasonable belief, best interests, good cause, close relationship and reasonable necessity require evidence and legal evaluation. | Core model structures and predicates |
| DEC-005 | Distinguish statutory issuance validity from factual proof that a particular instrument was actually issued and is in force. | A model of the enabling conditions is not evidence of compliance by a department or office. | Section 18B issuance facts and separate unresolved instrument register |
| DEC-006 | Model section 19A's original dates from assent on 28 January 2022: 28 January 2023 submission deadline and 28 February 2023 failure-report deadline. | Use calendar dates, not a 365-day approximation; late submission validity is distinct from the failure-report obligation. | `DomesticViolence/Sanctions.lean` |
| DEC-007 | Model the section 17(1)(d) offence using both statutory document routes, wilfulness and materiality. | Act 15 of 2023 expressly added a declaration relating to any application under the Act to the specified section 8(4)(a) affidavit route. | `DomesticViolence/Model.lean`; `DomesticViolence/WholeAct.lean` |
| DEC-008 | Treat the 53 Form 6A entries as schema fields, not as a declaration that every field is mandatory. | Some fields are conditional or repeatable; affected-person and witness fields are represented as repeatable. | `DomesticViolence/Regulations.lean` |
| DEC-009 | Do not equate a green Lean build or a count of indexed rules with legal or semantic completeness. | Compilation verifies the encoded propositions only. It does not establish source accuracy or correct legal interpretation. | README; completion specification; progress ledger |
| DEC-010 | Keep external enactments as versioned dependencies unless their operative text is separately modelled and verified. | A reference to another Act is not a formalisation of that Act. | `DomesticViolence/WholeAct.lean` dependency register |

## Change control

A decision is changed only when an authoritative source or a documented model defect requires it. Record the source, affected provision, old/new interpretation, code changes, regression evidence and review date in the same commit series.
