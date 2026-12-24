# Section 3A and National Instruction 7/1999 paragraph 10(2) — constructive divergence tests

**Date:** 25 December 2026  
**Scope:** DVA s 3A(1) compared with SAPS National Instruction 7/1999 V04.00, topic 10(2).  
**Code:** `DomesticViolence/NationalInstructionAudit.lean`; production Act predicate remains in `DomesticViolence/ArrestAndEntry.lean`.

## Audit refinement

The prior audit recorded the difference between the Instruction's "element of violence" wording and the Act's "element of physical violence" condition, but expressed the difference only as an implication theorem with a supplied non-Act premise. It did not exhibit concrete model inputs demonstrating the divergence.

The audit predicate `ActSection3AEntryThreshold` now includes the same three minimum conditions used by the current Act-level entry gateway: a physical-violence offence element, SAPS-member-attributed reasonable suspicion, and a supported evidence basis. The Instruction predicate remains separately expressed as an offence containing an element of violence plus a SAPS-member-attributed suspicion assessment.

Two concrete witnesses now demonstrate independent differences:

1. **Offence-class difference:** an offence contains an element of violence but not an element of physical violence. The Instruction threshold passes while the Act threshold fails, even though the suspicion basis is supported.
2. **Evidence-support difference:** the offence contains an element of physical violence and the SAPS member records reasonable suspicion, but the structured basis lacks an identified source, contemporaneously available facts and consideration of relevant factors. The Instruction predicate passes while the Act-level model fails.

These are formal counterexamples to treating the two predicates as interchangeable. They do not determine the legal validity or enforceability of the Instruction, nor do they purport to resolve the hierarchy question. The model deliberately does not import the Instruction's broader offence wording into DVA s 3A or relax the Act-level evidence gate.

## Source boundary

The source/version audit for National Instruction 7/1999 V04.00 remains in `source/national-instruction-7-1999-v04-source-audit.md`; the statutory section 3A source and evidence-support boundary is recorded in `source/section-3a-supported-evidence-gate-2026-12-25.md`. The Instruction is a subordinate operational instrument and cannot be treated as an amendment to the Act. Any legal reconciliation requires independent South African legal review.

## Verification status

The two constructive examples are Lean `example` declarations in `NationalInstructionAudit.lean`. Exact-head CI is required before acceptance. The preceding section 3A evidence-gate increment also remains unaccepted until its corrected Verification module and executable model inventory pass.


## Combined exact-head verification — 25 December 2026

The latest combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed the complete Lean formalisation workflow, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory: [CI run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876). This verifies the code in this note as part of the combined repository head. The note's bounded scope and stated external/legal-review limitations remain unchanged.
