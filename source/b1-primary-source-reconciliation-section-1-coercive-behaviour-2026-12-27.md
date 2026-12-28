# B1 primary-source reconciliation — DVA section 1 "coercive behaviour"

**DVA anchor:** s 1(1), definition of "coercive behaviour"  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed pp. 4 and 6  
**Commencement:** unresolved from permitted Act/amending-Act text. Act 14 of 2021 s 28(1) subjects commencement to proclamation; proclamations are outside the permitted corpus.  
**Status:** exact Gazette wording and current transcription match; Act-only model accepted in exact-head full CI 52171372965.

## Source hierarchy and operative structure

One unnumbered definition parent beneath s 1(1). The definition has two alternatives joined by "or":

1. compel or force the complainant to abstain from doing anything they have a lawful right to do;
2. compel or force the complainant to do anything they have a lawful right to abstain from doing.

## Semantic boundaries

The compulsion/force condition is common. The lawful-right condition is alternative-specific and must correspond to the selected compelled act/abstention. The definition does not state a pattern, repetition, course-of-conduct or separate effect requirement; none is added.

The legal-right status is represented as an opaque proposition. No external enactment, case-law gloss or general legal test is imported into the DVA-only model.

## Formalisation and tests

See `DVAActOnly/CoerciveBehaviour.lean` and `source/dva-section1-coercive-behaviour-2026-12-27.md`. Regressions cover both alternatives, their matching lawful-right conditions and missing compulsion. The definition itself does not identify an actor; actor/respondent attribution is handled separately by the DVA respondent definition and typed consumer bridge, without inventing an actor field in this form.


## Subsequent core-integration verification

Exact-head full CI [52174227555](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52174227555) passed at `766894e8e3cc51a5f287f56c7fefd9eb521f7f24`. The source hierarchy and two sentence-level alternatives remain unchanged.


## DVA-only actor-boundary correction — 28 December 2026

The DVA definition of “coercive behaviour” identifies what is done to the complainant and the corresponding lawful-right condition; it does not identify the actor or say that the actor must be the respondent personally. The previous `DVASection1CoerciveBehaviourFacts` therefore overreached by carrying `actorIdentity`/`respondentIdentity` and requiring equality. Those fields and that gate have been removed. The domestic-violence umbrella now returns no actor identity for this form, consistent with its rule not to invent actor fields where the constituent definition supplies none. Respondent qualification remains a separate DVA definition; the respondent link can therefore use its direct or third-party route independently. A positive third-party respondent-link regression now covers coercive behaviour. Exact-head full CI pending.
