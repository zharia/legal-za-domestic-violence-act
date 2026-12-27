> **HISTORICAL / SUPERSEDED COMMENCEMENT ASSUMPTIONS — 27 DECEMBER 2026:** This record preserves prior implementation work and/or statutory-text collation. Do not treat its references to 14 April 2023 or 3 April 2024 as established commencement dates for DVA amendments. Act 14 of 2021 s 28(1) requires a proclamation except for the express s 19A publication rule in s 28(2); Act 15 of 2023 s 35(2) specifies commencement only for s 9 and does not state a commencement date for s 19's DVA amendment. The Act-only formalisation therefore leaves those effective dates unresolved and no longer uses date-gated predicates from the legacy Offences module. See [the date-free Act-only section 17 model](section-17-act-only-text-model-2026-12-27.md) and [the permitted-text amendment chronology](dva-amendment-commencement-permitted-text-2026-12-27.md).

---

# Section 17(2)–(4) — commencement gates for inserted offence/penalty routes

**Date:** 25 December 2026  
**Code commits:** `e582275c6aa72e4bfa1a92f73703ed40196c2f4d`, `549d91585117889d14f16ed651a5f8b0c32d6d9a`, `f10c25a582bfd359b62c86025c9553ec49c738a4`, `67549448d52870098c9beb733e724622a13dcbf9`

## Formalisation increment

Act 14 of 2021 inserted section 17(2), (3) and (4), with the replacement section 17 commencing on 14 April 2023. The underlying offence models were already present:
- s 17(2) reuses the complete s 5A(3) witness offence (subpoena or warning plus an enumerated failure);
- s 17(3) reuses the four typed s 5B(11)(a)–(d) provider/employee offence routes, retaining actor identity for the separate penalty selection;
- s 17(4) reuses the complete s 2B(4) failure-to-report predicate.

The gap was that these s 17 offence/penalty interfaces did not themselves carry the commencement date. Added versioned wrappers for all three subsections. Each requires conduct on or after 14 April 2023 and retains the complete underlying offence predicate. Positive commencement-day and negative pre-commencement regressions were added for each route.

## Legal boundary

This is a temporal overlay on the inserted s 17 offence/penalty provisions. It does not change the underlying s 5A, s 5B or s 2B elements, nor does it settle case-specific retrospective-application questions. For s 17(3), actor-specific sentencing remains separately represented; the service-provider and employee penalty regimes are not conflated.

## Verification

Exact-head CI is pending for code head `67549448d52870098c9beb733e724622a13dcbf9`.


## Declaration-order correction

The first CI attempt exposed a Lean declaration-order issue: the shared commencement predicate was declared below the new wrappers that referenced it. The predicate has been moved ahead of those wrappers. No offence element, date or penalty rule was changed. The corrected exact-head run is pending.

A subsequent compile attempt showed that the shared date comparator and date structure were also declared below the new wrapper layer. Those date definitions have now been moved alongside the commencement gate, before all consumers. This is declaration ordering only; the date representation and 14 April 2023 boundary are unchanged.

The date structure and comparison functions are now physically placed before the commencement helper and all three wrappers. The prior run still failed because the first relocation had left those definitions below their consumers; this corrected move addresses that precise dependency ordering. Exact-head verification pending.


## Regression namespace correction

The full Lean build passed, but the executable regression module then exposed a namespace placement error: the newly appended tests were outside `DomesticViolenceAct`, while the offence definitions live inside it. Reopened the correct namespace around the entire s 17(2)–(4) regression block and closed it at EOF. No offence semantics were changed. Exact-head CI for this correction is pending.


## Incorporated-offence projection proofs

Added explicit projection theorems for the versioned s 17(3) and s 17(4) wrappers. Given a versioned offence instance, the theorem exposes the complete underlying s 5B(11)(a)–(d) offence or s 2B(4) failure predicate respectively. This makes the wrapper's two responsibilities inspectable: temporal applicability and preservation of the incorporated offence. Exact-head CI pending.


## Section 17(3) actor identity composition

Added a stronger versioned s 17(3) interface that joins the 14 April 2023 commencement gate, the complete typed s 5B(11)(a)–(d) offence facts, the offence actor class, and the provider/employee identity link in one record. Regressions accept a provider whose identity matches the provider in the offence record and reject an employee route that substitutes the employer's provider identity for the employee's identity. The earlier generic versioned offence interface remains available for callers that have not yet supplied the actor-identity evidence; the stronger interface is the identity-complete route. Exact-head CI pending.


## Actor-link declaration ordering correction

The first compile of the stronger identity-complete s 17(3) wrapper found that its declaration preceded `Section17ECSPOffenceActorRouteLinked`. Moved the versioned wrapper below the actor-link definition so the dependency is explicit and available at declaration time. The predicate is unchanged; exact-head CI pending.


## Actor-specific penalty selection proof

The identity-complete s 17(3) interface now derives its penalty profile from the actor identity record and proves that this is exactly the actor class in the underlying offence facts. Thus the service-provider/employee distinction is not merely stored twice: the joined predicate establishes the actor-class equality used by the penalty selector. Exact-head CI pending.


## Employee-branch positive regression

Added a positive joined s 17(3) regression for an employee whose identity differs from the employer/provider identity but is linked to that provider through the employment relation. The same test verifies selection of the employee penalty profile (fine permitted, imprisonment maximum six months, both permitted). This complements the negative substitution test and the provider-branch positive case. Exact-head CI pending.


## Verification milestone — identity-complete s 17(3) core accepted

Exact-head full CI [51759408652](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759408652) passed for code head `7821e75b064ca48914f3d93ada2e5b76f09f0988`, including the full Lean build and executable model inventory. This accepts the shared s 17(2)–(4) commencement wrappers, the s 17(3) actor-route composition, and the theorem that penalty selection follows the offence actor class. A further positive employee-profile regression was added afterwards; its exact-head run remains pending and will be recorded separately.


## Employee-branch verification — accepted

Exact-head full CI [51759596207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759596207) passed for code head `f2ef9dd14a2a6bd9cce93fd20c7c110369daa4ce`, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. The accepted s 17(3) actor-complete tranche now covers a positive provider route, a positive employee route with distinct employee/provider identities and the employee penalty profile, and a negative employee/provider identity substitution.

## Section 17(1) offence-to-penalty selector

Added `Section17Subsection1PenaltyFor`, which selects the penalty band from both the offence class and conviction history. Paragraph (a) is assigned the five-/ten-year bands; paragraphs (b)–(d) are assigned the two-/four-year bands. Projection theorems and four regression groups cover all offence classes and both conviction-history branches, including the paragraph (a) repeat-conviction modality distinction. Exact-head CI pending.


## Lean comment delimiter correction

The first build of the new subsection (1) penalty selector found that the prose phrase `five-/ten-year` contained Lean's block-comment closing delimiter. Reworded the doc comment as `five-year and ten-year` (and likewise for the two-/four-year description) without changing the selector or penalty values. Corrected exact-head CI pending.


The regression examples had the same comment-delimiter collision as the model doc comment. Reworded the descriptive prose in Verification.lean; no propositions or expected penalty values changed. Corrected exact-head CI pending.


## Section 17(1) penalty selector verification — accepted

Exact-head full CI [51760269322](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760269322) passed for code head `c31b3652fbdf104b4840f074db2ee3d48b0398a2`, including the full Lean build and executable model inventory. This accepts the offence-class/conviction-history penalty selector and regressions for all four s 17(1) offence classes across first and repeat convictions.


## Section 17(4) adult-reporter identity composition

Added `Section17VersionedAdultReportingOffenceIdentityFacts`. It joins the 14 April 2023 commencement gate, the full s 2B(4) failure predicate, and the same identified adult reporter whose age meets the statutory threshold. Projection theorems expose both the complete failure predicate and the reporter identity. Regressions accept an adult reporter with a matching identity and reject both an identity mismatch and an under-18 reporter. Exact-head CI pending.


## Section 17(2) witness identity continuity

Added `Section17VersionedWitnessOffenceIdentityFacts`. The identity-complete route joins the 14 April 2023 commencement gate, the complete s 5A(3) witness offence, and equality of the charged witness, the person named by the subpoena or warning, and the person associated with the failure event. Regressions accept a same-witness route and reject both compulsion-subject and failure-event identity mismatches. The existing unjoined wrapper remains available for callers with only offence facts; the identity-complete wrapper is the stronger route. Exact-head CI pending.


## Section 17(4) adult-reporter identity route — accepted

Exact-head full CI [51761330427](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761330427) passed for code head `7d89cb1a07a09a66721bf9ee3197328ee0c40d85`, including the full Lean build and executable model inventory. The s 17(4) identity-complete route therefore has accepted positive same-identity, identity-mismatch and under-18 reporter regressions.


## Section 17(2) witness identity route — accepted

Exact-head full CI [51761518876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761518876) passed for code head `cccfb8338ac0920bd2a8c186005cf6baecf1c1e8`, including the full Lean build and executable model inventory. The identity-complete s 17(2) wrapper now has accepted positive same-witness and negative compulsion-subject/failure-event identity regressions.
