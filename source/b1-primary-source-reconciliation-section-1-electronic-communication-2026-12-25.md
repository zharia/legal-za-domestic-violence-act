# B1 primary-source reconciliation — section 1 “electronic communication” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “electronic communication”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 8  
**Status:** source hierarchy and non-exhaustive payload scope reconciled; service-instance linkage remains a separate consumer/interface obligation.

## 1. Source hierarchy

Act 14/2021 s 2 substitutes section 1 in full and introduces the current definition. “Electronic communication” is one unnumbered definition parent beneath s 1(1), with no enacted paragraph children.

The definition has three structural elements:
1. the subject is an electronic representation of information **in any form**;
2. the listed examples are introduced by **“includes without limitation”** and cover voice, sound, data, text, video, animation, visual images, moving images, real/simulated/manipulated pictures, and combinations or parts thereof; and
3. the representation must be disclosed by means of an electronic communications service.

The examples are illustrative, not a closed inventory. The “in any form” and “without limitation” wording must survive in the formal model.

## 2. Semantic disposition

`ElectronicPayload` retains the enumerated examples and now adds `otherElectronicRepresentation`. The open constructor requires the external proposition `otherPayloadIsElectronicRepresentation`; the model does not invent a further payload test. All payloads must still be disclosed by means of a qualifying DVA electronic communications service.

The service itself has separate statutory requirements: wholly-or-mainly conveyance over a qualifying electronic communications network, exclusion of broadcasting services, and provider licensing/exemption under ECA Chapter 3. Those service/network/provider predicates remain distinct and must not be collapsed into the payload classification.

## 3. Cross-reference and evidence boundaries

The current `ElectronicCommunicationQualification` records the disclosure-by-service condition as an external proposition. The service/network/provider definitions have their own typed predicates. A fully identity-bound service-instance join for each electronic disclosure event remains a separate B1/A5 consumer task; this note does not claim that every event is already joined to a particular qualifying service and provider.

The DVA's separate “communication” definition expressly excludes electronic communication. The two categories must remain disjoint in consumers that distinguish electronic from non-electronic communication.

## 4. Acceptance

- [x] Validate one unnumbered definition parent and no paragraph children.
- [x] Preserve “in any form” and “includes without limitation”.
- [x] Add an open payload constructor with positive/negative regressions.
- [x] Preserve the qualifying-service condition as a separate element.
- [ ] Complete service-instance and provider identity linkage across all disclosure consumers.
- [ ] Complete ECA version/licensing-source audit and independent legal review.

**This closes one bounded B1 source hierarchy and payload-openness increment only. It does not close A5, E1–E2 or the Act as a whole.**
