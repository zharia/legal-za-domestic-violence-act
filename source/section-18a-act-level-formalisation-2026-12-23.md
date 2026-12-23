# Section 18A Act-level clerk-directive formalisation — 23 December 2026

**Source units:** DVA s 18A(1)–(4).  
**Lean:** `DomesticViolence/ClerkDirectives.lean`, `DomesticViolence/Verification.lean`.  
**Status:** implemented and exact-head CI verified for this bounded increment.

## 1. Gap identified

The existing `ClerkDirectives.lean` module modelled the particular R.3282 of 2023 instrument, including its nine directives, issuer qualification, parliamentary submission and disciplinary content. That instrument model did not by itself provide a single abstract predicate for the four duties imposed directly by DVA s 18A(1)–(4). The Act-level provision and the specific instrument are now separate layers.

## 2. Act-level model

`Section18AClerkDirectiveFacts` and `Section18AClerkDirectivesCompliant` require:

1. issuance by the Director-General;
2. coverage of clerks' functions under the DVA;
3. publication in the Gazette;
4. submission by the Minister to Parliament; and
5. submission before the directives take effect;
6. adequate disciplinary steps specified for a clerk who fails to comply; and
7. any amendment or withdrawal made in like manner.

The predicate does not infer that R.3282 or any later directive exists merely because the Act requires one. The concrete instrument's publication, content, issuer and parliamentary-submission evidence remain separately represented by the R.3282 instrument model.

## 3. Proofs and regressions

- `section18a_directives_require_director_general`;
- `section18a_directives_require_gazette_publication`;
- `section18a_directives_require_prior_parliamentary_submission`;
- `section18a_directives_require_disciplinary_steps`;
- `section18a_amendment_withdrawal_requires_like_manner`;
- negative regressions reject missing Gazette publication, absence of prior Parliamentary submission and omission of adequate disciplinary steps.

## 4. Verification

Exact-head workflow [51403008586](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51403008586) passed for code head `8f948d600d04e3120df7a82ea579e9a8f7b58a73`, including proof-hole checks, full Lean build and executable model inventory.

## 5. Scope boundary

This closes the abstract s 18A(1)–(4) code predicate and its boundary regressions. It does not prove that a particular directive was properly issued, published or submitted; those are documentary facts. The R.3282 instrument remains a separate evidence and operational-content model. Independent legal review and exact B1 source-unit joins remain open.
