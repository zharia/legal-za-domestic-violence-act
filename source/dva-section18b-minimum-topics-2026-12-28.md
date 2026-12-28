# DVA section 18B(2) minimum directive topics and section 1 child link — 28 December 2026

## Governing scope

This increment formalises the statutory requirements imposed by DVA section 18B itself. It does **not** formalise, import, interpret or reproduce any directive, regulation, prescribed form, policy or other instrument. The only age rule used is the DVA's own section 1 definition: a child is a person under 18 years.

Primary transcription: `source/domestic-violence-act-116-of-1998.md`, section 18B(2), inserted by section 24 of Act 14 of 2021 with effect from 14 April 2023.

## Statutory structure

Section 18B(2) says that, without limiting the scope of the directives under subsection (1), the directives must provide for eight listed subject matters:

1. Services for a complainant who is a child, a person with a disability or an older person.
2. The manner in which a functionary must deal with a complainant in those classes to protect them against further domestic violence.
3. Services for an adult complainant.
4. Assistance by an SAPS member or peace officer attending an incident scene to a complainant and affected children.
5. Public education and communication initiative.
6. Designation of accredited shelters.
7. Standards and minimum conditions for accredited-shelter services.
8. Manner of risk assessment for further services to or referral of a complainant.

The model enumerates all eight categories and requires each category in the statutory minimum-topic predicate. It does not treat the eight topics as an exhaustive limit: the source expressly says “without limiting the scope”.

Three topic categories expressly include children: (1), (2) and (4). The section 1 age predicate is consumed for the child class in the new child-topic projection. This is a DVA-to-DVA definition link, not a reconstruction of directive content.

## Implementation

- `DVAActOnly/Section18BDirectives.lean`: added `DVASection18BRequiredDirectiveTopic`, the eight-item inventory, `DVASection18BDirectiveContentFacts`, `DVASection18BSubsection2Compliant`, the three-item child-related inventory and `DVASection18BChildTopicCoverageForDVAChildClass`.
- `DomesticViolenceActCore.lean`: added core inventory theorems and a projection theorem connecting subsection 18B(2) compliance to `DVASection1Child`.
- Regression examples cover complete eight-topic provision, omission of one required topic, a 17-year-old within the DVA child class, age 18 outside it, and omission of a child-related topic.

The term “directive content” in the fact structure means only the truth-values of the DVA-mandated subject-matter categories for purposes of testing the Act's statutory command. No actual directive text, operational instruction, standard, procedure or content is modelled.

## Verification

Implementation commits:
- `26e902e71a37e960dcda801241df64e4c0c9c777` — section 18B(2) topic and child-boundary predicates.
- `e0ef4db0191684bdfbb6e664d72881d2fc04e793` — Act-only core integration.

Exact-head full CI is pending. This increment is not accepted until whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory pass at the exact combined head.

## Regression correction

The first full run was stopped by the repository's proof-shortcut scan because three regression branches used `by trivial`. These were replaced with explicit `True.intro` proofs. The next run passed that scan, Lake resolution and the full build, but found that the positive age-17 fixture needed the reducible definition `DVASection1Child` unfolded before decidability could be synthesised. The fixture now states `17 < 18` explicitly before deciding it.

Corrected code head: `cb0f1b255abd2ea7e8ad2fcfb8fab19f1dd3ce60`. Exact-head full CI [52330056198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52330056198) passed at documentation head `4e87a767d4bd8ed94f0dfb128ad4c836bbf3e072`; the code head `cb0f1b255abd2ea7e8ad2fcfb8fab19f1dd3ce60` passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory in [52329999715](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52329999715). **Accepted.**


## Section 18B(3) — adequate disciplinary steps

Added `DVASection18BDirectiveFailureFacts` and `DVASection18BSubsection3Compliant`. If a person fails to comply with any directive, the predicate requires adequate disciplinary steps against that same person identity. The condition is not triggered where no failure occurred. This captures the DVA's statutory safeguard without importing disciplinary codes, employment law, sanctions or the content of any directive. Positive and negative regressions cover same-person attribution, mismatched person identity, inadequate steps, and the no-failure case. Core integration: `act_only_core_s18b_subsection3_requires_same_person_disciplinary_steps`. Exact-head CI pending for this additional subsection 3 increment.


The first subsection 18B(3) build exposed an invalid projection in two negative examples: compliance is an implication, so the tests must first apply it to the failure hypothesis before projecting the resulting conjunction. The tests now do so. Corrected code head: `f1a7506b04b3f638cb789b0aac773be1b724b762`; exact-head full CI pending.


The next regression run showed that `Nat.noConfusion` did not close the arithmetic contradiction between the literal identities 42 and 41. The wrong-person regression now uses the arithmetic decision procedure on the derived equality. Corrected code head: `7d9dcc9bfaa0e1305a5a1535aa3cd03cbed1bd11`; exact-head full CI pending.


The arithmetic tactic initially treated the identity fields as opaque projections. The negative regression now exposes their literal values by changing the derived equality to `42 = 41` before solving the contradiction. Corrected code head: `ec079566974ec6fb784ca1e83748d7b9643fe45d`; exact-head full CI pending.


The follow-up build clarified that the `change ... at hSteps.1` syntax cannot target a projected expression directly. The regression now names the derived equality as a local hypothesis with its concrete type `(42 : Nat) = 41`, then discharges the contradiction. Corrected code head `72f5fd508fccca0266e5486897751fafdc2839bf` passed exact-head full CI [52331266365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52331266365). The subsequent documentation-head run [52331297765](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52331297765) also passed. All required gates passed, including executable model inventory. **Section 18B(3) accepted.**
