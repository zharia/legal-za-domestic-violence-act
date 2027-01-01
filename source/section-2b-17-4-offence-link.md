# Section 2B(4) / section 17(4) offence identity link — 23 December 2026

**Source units:** s 2B(1), (4); s 17(4).  
**B1 source locators:** see `b1-nested-source-unit-register-2026-12-23.md` for the current nested source-unit candidates; s 17(4) and s 2B(4) are separate provisions connected by an express penalty reference.  
**Lean:** `DomesticViolence/Reporting.lean`, `DomesticViolence/Offences.lean`, `DomesticViolence/Verification.lean`.

## Defect in the previous model

The previous `Section17AdultReportingOffenceFacts` stored only two disconnected propositions:

- `section2BTriggerApplies`;
- `reportOmitted`.

That interface was weaker than the enacted cross-reference. It did not require the full s 2B failure predicate, including the adult reporter, the residual route outside s 2A functionary circumstances, the knowledge/belief/suspicion trigger, and failure to report as soon as possible. It therefore allowed a s 17(4) offence interface to be populated without the complete s 2B(1) facts.

## Correction

`Section17AdultReportingOffenceFacts` now contains the complete `Section2BReportFacts` as `reportingFacts`. The offence predicate is definitionally:

`Section17AdultReportingOffenceCommitted f = Section2BFailureOffence f.reportingFacts`.

This reuses the operative s 2B predicate rather than duplicating a weaker trigger/omission abstraction. The statutory penalty remains the separate `Section17_4Penalty` profile. The model records the offence conditions; it does not infer guilt, conviction or sentence in an individual case.

## Proof and regression coverage

- `section17_4_offence_projects_to_section2b_failure` proves that every s 17(4) offence instance satisfies the complete s 2B failure predicate.
- `section17_4_offence_is_exact_section2b_failure` proves definitional identity, not merely implication.
- A negative regression rejects an offence where the s 2B epistemic trigger is absent.
- A negative regression rejects an offence where the adult report was made as soon as possible.
- Existing `section2b_failure_offence_requires_trigger_and_omission` continues to expose the adult/residual/epistemic/omission conditions.
- Existing `Section17_4Penalty` remains a maximum of three months' imprisonment or a fine or both, as represented by the penalty profile.

## Scope boundary and remaining review

This closes a narrow cross-section semantic identity defect between s 2B(4) and s 17(4). It does not close s 2B's recipient/form instrument dependencies, independent legal review, or the B2 crosswalk as a whole. Exact-head CI passed in [run 51400283767](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51400283767) for code head `d340bcafb434ad9edf373dc670d746c1d23685ae`, including the full Lean build and executable model inventory.


## Section 17(4) versioned adult identity route — 25 December 2026

The new `Section17VersionedAdultReportingOffenceIdentityFacts` joins the section 17 commencement boundary with `Section2BFailureOffenceAdultReporterLinked`. The same report facts and adult qualification now establish both the failure offence and the identified adult reporter. Positive and negative regressions cover same identity, identity mismatch and the age threshold. Exact-head CI pending.


## Section 17(4) adult-reporter identity route — accepted

Exact-head full CI [51761330427](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761330427) passed for code head `7d89cb1a07a09a66721bf9ee3197328ee0c40d85`, including the full Lean build and executable model inventory. The s 17(4) identity-complete route therefore has accepted positive same-identity, identity-mismatch and under-18 reporter regressions.


## U-163 — current s 17(4) penalty correction and s 2B(4) offence projection

The current Act text at s 17(4) states that a person convicted of the s 2B(4) offence is liable to a fine, imprisonment not exceeding **three months**, or both. The active DVA-only model had erroneously represented 36 months. The penalty profile now uses 3 months, with an exact-value theorem and a negative proof rejecting 36 months. The active core exposes the exact offence identity between s 2B(4) and s 17(4), and the constituent failure-offence conditions. Full exact-head CI passed at `cec9c29f467747ef32c53db4e1a1afa2a4c3338c` ([workflow 53119026526](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53119026526)); the executable inventory prints 3 months. This correction concerns current DVA text only; no external law is imported.
