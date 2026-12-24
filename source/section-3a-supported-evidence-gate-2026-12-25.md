# Section 3A evidential support for entry and force assessments

**Date:** 25 December 2026  
**Scope:** DVA section 3A(1), including its conditional force gateway  
**Implementation:** `DomesticViolence/ArrestAndEntry.lean`; regressions in `DomesticViolence/Verification.lean`.

## Audit finding

The earlier section 3A predicate required a determined reasonable-suspicion assessment attributed to the SAPS member, but did not require the assessment's evidence basis to be supported. Likewise, where force was used after refusal and resistance, the model required a determined necessity assessment attributed to the SAPS member, but did not require a supported basis. This admitted a bare assertion as sufficient model input.

## Change

The section 3A entry gateway now requires both:
- a determined reasonable-suspicion assessment; and
- `OpenTexturedEvidenceBasis.Supported` for that assessment.

Where force is used, the procedure now requires refusal, resistance, a determined necessity assessment, a supported necessity evidence basis, and SAPS-member attribution. The evidence-support condition applies only when force is used; it does not burden an entry where no force is used.

The projection theorem for the entry suspicion now exposes the supported-basis condition. Verification includes negative regressions showing that unsupported suspicion cannot authorise entry and unsupported necessity cannot support force, even when the relevant decision is asserted as determined.

## Boundaries

The evidence-basis predicate requires an identified source, facts available at decision time, and consideration of relevant factors. It does not independently prove the evidence is true, complete, admissible, or correctly weighed. It is a minimum structured support condition, not a substitute for judicial review of the actual facts.

The Act's s 3A remains distinct from SAPS National Instruction 7/1999 topic 10(2). The Instruction may impose its own operational wording and controls; this change does not import those controls into the Act predicate or resolve any discrepancy between the instruments. It also does not turn the discretionary entry power into a duty to enter.

Exact-head CI and executable model inventory are required before this increment is accepted.



## Verification expansion — 25 December 2026

The regression suite now includes a positive force-use path: refusal, resistance, and a supported necessity assessment attributed to the SAPS member allow the linked entry model to pass. The no-force path remains valid without a necessity finding; its suspicion basis must still be supported. Negative tests continue to reject unsupported suspicion and unsupported force necessity. Exact-head CI for the expanded verification suite is pending.


## Combined exact-head verification — 25 December 2026

The latest combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed the complete Lean formalisation workflow, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory: [CI run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876). This verifies the code in this note as part of the combined repository head. The note's bounded scope and stated external/legal-review limitations remain unchanged.
