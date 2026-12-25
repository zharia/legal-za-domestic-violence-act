# Section 17(1)(b)–(c) — identified publication and court-direction breach events

**Date:** 25 December 2026  
**Sources:** DVA s 17(1)(b)–(c), substituted by Domestic Violence Amendment Act 14 of 2021, s 22, GG 45824, printed folio 56; DVA s 11(2)(a)–(b), as amended by Act 14 of 2021, s 17, GG 45824, printed folios 52–54. Commencement: 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Existing source notes: `source/section-17-exact-gazette-collation.md` and `source/section-11-versioned-publication-formalisation-2026-12-23.md`.

## Section 17(1)(b): publication event

The previous offence link correlated publication and party identity tokens but did not represent the alleged publication as a separately identified event. The model now uses `Section17IdentityPublicationEvent`, containing:
- an event identity;
- the publication identity;
- the affected party identity; and
- the versioned section 11 publication facts.

`Section17IdentityPublicationLink` binds the alleged event identity, publication identity and affected party to that record. It also requires the general s 17 offence facts and the event facts to agree on both publication occurrence and identity-revealing capacity.

Regressions reject event-ID, publication-ID and affected-party mismatches, non-identifying publication, non-occurrence and contradictory offence/event facts.

## Section 17(1)(c): direction-breach event

The model now uses `Section17CourtDirectionBreachEvent`, which identifies the actual event, the direction, the court and the actual failure-to-comply finding. The offence link correlates the alleged event ID, direction ID and court ID, and requires the event-level failure finding to agree with the general offence facts.

The existing s 11 direction qualification remains: the court must satisfy the DVA court definition and interests-of-justice gateway. The pre-/post-14-April-2023 scope boundary is preserved: the original provision requires information further to the identity-publication prohibition; the substituted provision removes that limitation.

Regressions reject event, direction and court mismatches, an unissued direction, absence of actual non-compliance, and the pre-commencement non-further-information case. The positive historical case remains.

## Boundary

These are offence-event and identity correlations. They do not determine common-law fault, evidential admissibility, proof standards, defences, constitutional validity or the adequacy of any particular direction. The s 11 direction's own legal gateways remain separate from the s 17 offence.

## Verification

**Accepted:** exact-head full CI [51757811280](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51757811280) passed for code head `b37b158c61ca6e03894da110fb2c7706f62826b2`, including the full Lean build and executable model inventory.

## Publisher and non-complying actor identity continuity

The s 17(1)(b) publication event now records the publisher identity, and the offence link requires the charged publisher identity to match it. The s 17(1)(c) breach event now records the non-complying person, and the offence link requires the charged actor to match that event identity. Positive fixtures retain the same actor; negative regressions reject publisher and non-complying-person substitutions. Exact-head CI pending.


## Section 17(1)(b)-(c) charged actor identity — accepted

Exact-head full CI [51761851311](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761851311) passed for code head `7a169f81bf902f1ff8ecf8a5fb9935787b62fdc3`, including the full Lean build and executable model inventory. The publication offence now binds the charged publisher to the publication event; the direction-breach offence binds the charged actor to the person recorded in the actual non-compliance event. Both identity-substitution regressions passed.
