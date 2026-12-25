# Section 18B(2)(e) — typed complaint-institution coverage

**Date:** 25 December 2026  
**Source:** Domestic Violence Amendment Act 14 of 2021, s 24, GG 45824, printed folios 58–60; section 18B commenced 14 April 2023 under Proclamation R.117, GG 48419. Exact collation: `source/sections-18a-18b-exact-gazette-collation.md`.

## Enacted requirement

Section 18B(2)(e) requires public education and communication about the Act, the obligations of functionaries under the Act, and the institutions where complaints may be lodged against:
1. functionaries;
2. members of the South African Police Service; and
3. peace officers.

The statutory subject classes are distinct. The text does not require three distinct institutions, prescribe the identity of each institution in the abstract, or prescribe a particular complaint-channel technology.

## Formalisation

Added `Section18BComplaintSubject` with the three enacted subject classes and `Section18BComplaintInstitutionRoute`, which records:
- the subject class;
- a stable institution correlation token;
- whether the institution is identified in the directive; and
- whether complaints against that subject may be lodged there.

`Section18BComplaintInstitutionCoverageComplete` requires an exact permutation of the three subject classes and requires each mapped institution to be identified and capable of receiving the relevant complaint. Exact permutation rejects omission and duplicate-subject substitution. The same institution identity may be used for multiple subject classes; the model deliberately does not impose three separate institutions.

The route's numeric identity is a correlation token, not authentication. The predicate is an acceptance criterion for the content of a directive, not evidence that a particular real institution exists, is currently designated, or has accepted a complaint.

The existing broad public-education fields remain: explanation of the Act, functionary obligations and SAPS obligations. The three formerly independent complaint-institution booleans have been replaced by the typed, per-subject route inventory.

## Regression coverage

- Positive: all three subject classes mapped; same institution token reused across all three.
- Negative: one subject omitted.
- Negative: duplicate subject substituted for a missing subject.
- Negative: an institution is identified but is not represented as a place where the relevant complaint may be lodged.

No institution names, current officeholders, complaint channels, service levels or external legal powers have been invented.

## Verification

Exact-head full CI is pending for this increment. Acceptance requires the complete Lean build, proof-hole/workspace checks and executable model inventory.

## Remaining work

This increment formalises the completeness and structure of the s 18B(2)(e) complaint-institution content requirement. It does not close U-003: the actual final directives, institution identities and powers, Gazette publication, prior parliamentary submission, effective date and amendment/withdrawal history remain external evidence requirements.

## Executable-inventory correction — 25 December 2026

The first exact-head attempt compiled the formalisation module but the executable inventory exposed one stale Verification.lean projection that still named the three superseded Boolean fields. It also identified the need to unfold the new typed route-coverage predicate and fixture in the operational-content and integrated-directive simplification sets. The projection now returns the typed coverage proposition, and the relevant simplification sets include the coverage predicate, required subject list and positive fixture. No statutory requirement was added or removed. Corrected exact-head CI pending.

## Executable proof correction — finite route validity (25 December 2026)

The first executable inventory found that the complaint-route coverage predicate used list membership over a structure containing proposition-valued fields. That formulation did not provide a computable decision procedure for the positive fixture. The per-route validity condition now uses List.Forall over the route list, while exact List.Perm coverage remains over the finite subject enumeration. This preserves the same legal conditions and makes the finite regression executable without requiring decidable equality for the entire evidence record. The projection example now exposes the typed route-coverage proposition. Corrected exact-head CI pending.

## Executable data refinement — 25 December 2026

The next CI run showed that List.Forall over proposition-valued route fields still lacked a decidable instance for the executable inventory. The two route-evidence fields are now Bool values, and the acceptance predicate requires each to equal true. This keeps the route inventory finite and executable while distinguishing the presence of documentary evidence from a proof of the real-world fact. No new substantive statutory criterion has been introduced. **Status:** Accepted; exact-head full CI passed in [run 51695444869](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51695444869) for code head `ec5482e694d2f740cd22dc6dcd47c6f295cc9b74`.

## Executable predicate correction — 25 December 2026

The pinned Lean toolchain does not expose List.Forall in the imported core environment. The route-validity conjunct now uses the executable List.all Boolean fold over the two Bool evidence fields, with an explicit equality to true. This retains the intended all-routes condition and is compatible with the repository's core Lean dependency set. Exact-head CI pending.

## Executable coverage correction — 25 December 2026

The pinned core Lean environment does not provide a decidable procedure for the List.Perm proposition used in the initial exact-subject formulation. Coverage now uses a computable equivalent for this fixed three-member enumeration: route-list length must equal the required-subject count, every required subject must occur in the route list, and every route must have both evidence flags true. With exactly three enumerated subjects, these conditions reject both omissions and duplicate-subject substitution while allowing any route order. Exact-head full CI pending.

## Proof elaboration correction — 25 December 2026

The executable inventory now reduces the positive route-coverage fixture by explicit simplification rather than asking Lean to synthesize a generic Decidable instance for the full proposition. The fixed finite subject list and Boolean evidence fold are unfolded directly. The previous run had already passed the remaining route coverage regressions and operational-content simplifications; this was the sole reported failure. Exact-head CI pending.
