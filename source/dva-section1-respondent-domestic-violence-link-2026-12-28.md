# DVA section 1 — respondent and typed domestic-violence evidence link — 28 December 2026

## Statutory anchors

- DVA s 1(1), definition of “respondent”: a person in or formerly in a domestic relationship with a complainant who has committed/allegedly committed an act of domestic violence against the complainant, or has used/allegedly used a third-party actor to commit/allegedly commit such an act.
- DVA s 1(1), definition of “third party actor”: no domestic relationship with the complainant; the actor conspired with, was procured by, or was used by the respondent; and the actor committed/allegedly committed an act or aided/allegedly aided the respondent in the commission of an act of domestic violence against the complainant.
- DVA s 1(2)(c): a respondent who uses a third-party actor to commit an act of domestic violence is regarded, for purposes of the DVA, as having committed that act personally.

## Act-only implementation

Added `DVAActOnly/RespondentDomesticViolenceEvidenceLink.lean`, importing the typed domestic-violence umbrella and the existing respondent-attribution model. The module is imported by `DomesticViolenceActCore.lean`.

`DVASection1RespondentDomesticViolenceEvidenceLinkQualifies` requires:
1. the respondent facts and selected typed domestic-violence evidence to name the same complainant;
2. the respondent facts to satisfy the DVA respondent definition, including the DVA domestic-relationship condition and direct/third-party route;
3. the selected typed domestic-violence evidence to qualify under its constituent form predicate; and
4. where that form's facts carry an actor identity, the actor to be the respondent (with the respondent's direct-act route) or the same qualifying third-party actor carried by the respondent facts.

Forms whose statutory facts do not supply an actor identity do not acquire an invented actor field. The typed link therefore preserves rather than universalises form-specific attribution. It does not invent an event-level act identifier where the statutory facts do not supply one.

The s 1(2)(c) personal-deeming consequence remains a distinct model in `ThirdPartyDeeming.lean`; this bridge does not automatically deem every third-party actor route to be a respondent's personal act. The specific “uses a third-party actor to commit” condition remains necessary for that consequence.

## Regressions

- Direct respondent route: respondent and complainant identities align with a qualifying physical-abuse evidence record.
- Third-party route: the typed child-exposure evidence names the same third-party actor carried by the respondent definition.
- Negative third-party actor mismatch: a different third-party actor cannot be substituted into the typed evidence.
- Negative complainant mismatch: typed evidence for another complainant cannot be linked to the respondent facts.

## Verification

Code commits: `93ad991656303103a77f590de48f335f379fa3e4` (form-specific actor identity projection), `15eae873d9a4c8024d41e96f3cb141140009ac6b` (typed respondent/evidence link), `7c521b34a87d3d046ba37188e006cb42921120aa` (core integration). Exact-head full CI [52210823441](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52210823441) was queued when this note was written. No acceptance is claimed until the full build and executable model inventory pass.


## Subsection 1(2)(c) personal-deeming composition — 28 December 2026

The respondent/evidence bridge now also has a distinct `DVASection1ThirdPartyDeemingEvidenceLinkFacts` composition. It requires the existing s 1(2)(c) third-party-deeming predicate, a qualifying typed domestic-violence evidence record, the same complainant, and (where the constituent form supplies an actor identity) the same actor as the deeming facts. Only then does the bridge yield `DVASection1RespondentPersonallyDeemedToHaveCommitted`.

This preserves the textual distinction: third-party actor status alone does not produce personal deeming. The separate deeming predicate still requires the respondent's use of the actor to commit the act. The typed bridge does not broaden that trigger.

Added positive evidence-linked personal-deeming coverage and negative cases for actor mismatch and absence of respondent use. Code commits: `593dd3f10cd8df3ae8997c957f1cdb9db2ba01d0` and core export `992852b8b31ea7567755915e6a90f39a59f0815b`. Exact-head full CI [52211120818](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52211120818) passed at code head `992852b8b31ea7567755915e6a90f39a59f0815b`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
