# Firearms Control Act s 102 — DVA interface and Registrar process

**Review date:** 19 December 2026  
**Scope:** the DVA s 9 firearm-seizure / Firearms Control Act (FCA) s 102 interface, and the narrower FCA s 102(1)(a)–(e) purposes referenced by SAPS National Instruction 7/1999 V04.00 topic 10(4).

## Primary sources and version boundary

- FCA 60 of 2000, official Government source page and published Act PDF: https://www.gov.za/documents/firearms-control-act
- Current consolidated FCA (SAFLII; updated to 14 April 2023): https://www.saflii.org/za/legis/consol_act/fca2000192/
- FCA s 102 current text: https://www.acts.co.za/Firearms/102__declaration_by_registrar_of_person_as_unfit_to_possess_firearm
- DVA 116 of 1998, s 9; SAPS National Instruction 7/1999 V04.00, topic 10(4).

The Government's Act page identifies the FCA's commencement history and lists the Domestic Violence Amendment Act 14 of 2021 among the amendments. The consolidated text contains s 102(1)(a) (final DVA protection order), the separate s 102(1)(aA) Protection from Harassment Act ground, paragraphs (b)–(e), and paragraph (f). National Instruction topic 10(4)'s express reference to s 102(1)(a)–(e) is therefore not silently expanded to (aA) or (f). The model's five-purpose structure represents the cited range, not an exhaustive representation of every current s 102(1) ground.

## Registrar decision safeguards — s 102(2)

A declaration is not automatic upon firearm seizure, a DVA protection order, or a referral. The Registrar's power is subject to procedural safeguards:
1. information contained in a statement under oath or affirmation;
2. written notice delivered by hand, calling on the person to appear at a specified time and place to advance reasons;
3. a reasonable opportunity to advance reasons;
4. due consideration of the person's sworn/affirmed reasons, submissions and evidence, or other sworn information/evidence available to the Registrar;
5. the Registrar being satisfied that the person is unfit on a subsection (1) ground; and
6. no reliance solely on the same conviction facts where a court has determined under s 103(1) or (2) that the person is not unfit.

Section 102(2A) separately permits the inquiry to proceed at the notified time upon proof that the notice was duly delivered or tendered, whether or not the person complies with it. This attendance rule does not remove the substantive decision safeguards in s 102(2).

## Formalisation

DomesticViolence/NationalInstruction.lean now contains:
- FCASection102RegistrarDecisionFacts and FCASection102RegistrarDecisionCompliant;
- FCASection102InquiryAttendanceFacts and FCASection102InquiryMayProceed;
- regression examples for notice, consideration, prior court determination, and non-attendance.

The existing NISection102PurposeGrounds remains deliberately limited to the five categories in the Instruction's stated s 102(1)(a)–(e) range. The DVA s 9 referral/custody boundary remains distinct from the Registrar's later decision.

## Limits

This is a typed procedural interface, not a model of the Registrar's full administrative process, appeal/review under the FCA, licence consequences, or every s 102(1) ground. The proposition that a person is unfit remains a Registrar-supplied determination, not a fact inferred by Lean. The official source version and all post-14-April-2023 amendments/commencements still require a complete currency audit before this dependency can be marked complete.


## Separate CPA s 20(d) ground and FCA s 102(1)(c) risk factors

FCA s 102(1)(c) includes mental condition, inclination to violence and dependence on an intoxicating/narcotic substance as grounds on which the Registrar may determine firearm possession not to be in the person's or another person's interests. That does not rewrite CPA s 20(d), as inserted for FCA s 110(2). The latter is narrower: a firearm or ammunition must be reasonably believed to be possessed/controlled by a person whose physical or mental condition makes the person incapable of proper control or presents a danger of harm. Inclination to violence or substance dependence alone is not the s 20(d) condition. A search/seizure may still be available on an independent CPA s 20(a)–(c) article ground, but not merely because an s 102(1)(c) risk factor exists.

The NI 10(4) phrase “any weapon” is also not treated as enlarging FCA s 110(1)'s listed articles. The topic 10(4) no-warrant search model requires the article to fall within that list and to satisfy a CPA s 20 article ground plus a distinct CPA s 22 or s 25(3) warrantless gateway, as applicable.

Two negative regressions were added: an s 102(1)(c) risk factor without a qualifying CPA s 20(a)–(d) article ground does not suffice; and an article outside the FCA s 110(1) scope is rejected even where consent is asserted. This resolves those model-construction questions, not the outstanding need for authoritative SAPS/legal review of the Instruction's wording.
