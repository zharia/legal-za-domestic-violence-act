# U-352 — third-party actor five-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “third party actor”; s 1(2)(c) deeming and downstream typed consumers.

## 1. Exact occurrence inventory

The A5 secondary literal index records **five** occurrences, all in s 1:

| Locator | Context | Disposition |
|---:|---|---|
| 522 | s 1 definition parent | Defines the third-party actor and introduces the three cumulative limbs. |
| 571 | Paragraph (a) | Actor must be an outsider: not and never previously in a domestic relationship with the complainant. |
| 598 | Paragraph (b) | Respondent nexus: actor conspired with OR was procured by OR was used by the respondent. |
| 603 | Paragraph (c) | Actor conduct: committed/allegedly committed an act of domestic violence OR aided/allegedly aided the respondent. |
| 605 | Paragraph (c), nested continuation | The second participation alternative is separately mapped to the canonical nested source unit; it is not collapsed into the committed-act alternative. |

No literal occurrence of “third party actor” is recorded outside s 1 in the current comparison transcription. The five literal hits map to the six canonical source units (one parent, three top-level limbs and two nested paragraph-(c) alternatives).

## 2. Typed definition and source mapping

Canonical parent source unit: `DVA:s1-def:L563:third-party-actor`. Active predicate: `DVASection1ThirdPartyActorQualifies` in `DVAActOnly/RespondentAttribution.lean`. Source-unit mapping: `DVAActOnly/ThirdPartyActorSourceUnits.lean`.

The three top-level limbs are cumulative:
1. **Outsider:** absence of all six DVA domestic-relationship routes for the same complainant/actor pair.
2. **Respondent nexus:** conspired OR procured OR used.
3. **Actor conduct:** committed/allegedly committed OR aided/allegedly aided.

The paragraph-(c) nested source units preserve the two conduct alternatives. U-325 corrected the canonical paragraph (c)(i) source ID to `DVA:s-1:L572:i` against B1/B2.

## 3. Consumer and attribution completeness

The actor and complainant identities are preserved through:
- s 1(2)(c) third-party deeming and respondent attribution;
- child exposure;
- unauthorised entry;
- residual domestic-violence conduct; and
- third-party harassment relief.

The third-party actor is not conflated with the respondent. The respondent-nexus disjunction is separate from the actor-conduct disjunction. The outsider condition requires six route-specific, identity-bound relationship records for the same complainant and actor; it is not replaced by a bare “outsider” label.

## 4. Proof and verification evidence

- U-325 maps the six canonical source units and their exact source-unit image; documentation-synchronised exact-head full CI [53307508754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307508754) passed, including executable model inventory.
- `source/dva-section1-third-party-actor-six-route-outsider-evidence-2026-12-31.md` records the six-route outsider contract and same-party identity constraints.
- `source/section-1-complainant-respondent-third-party-definitions.md` records the respondent/third-party attribution composition.
- Positive and negative regressions cover each of the six relationship routes, route mismatch, complainant/actor mismatch, respondent-nexus alternatives, actor conduct alternatives and same-identity continuity.
- Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed.

## 5. A5 acceptance

- [x] All five literal occurrences located and assigned.
- [x] One parent, three top-level limbs and two nested paragraph-(c) units mapped.
- [x] Outsider, respondent-nexus and actor-conduct limbs preserved as cumulative.
- [x] Six domestic-relationship routes are party-bound and conjunctively absent for outsider status.
- [x] Direct actor and aiding alternatives remain disjunctive.
- [x] All identified DVA-only consumer/attribution paths preserve complainant, respondent and actor identity.
- [x] Positive/negative regressions and exact-head full CI evidence recorded.

**Accounting:** U-352 closes the bounded A5 “third party actor” term. The accepted-term count advances from **35/52 to 36/52**, and the remaining queue decreases from **17/52 to 16/52**. The separate U-083 close-relationship interpretation hold remains open; U-352 does not decide it.
