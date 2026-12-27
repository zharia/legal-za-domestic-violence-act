# DVA section 1(2)(c) — third-party personal attribution — 27 December 2026

## Enacted text

Section 1(2)(c) states:

> A respondent who uses a third party actor to commit an act of domestic violence against a complainant, is for purposes of this Act regarded as having committed such act of domestic violence, personally.

This is a DVA-internal deeming rule. It must not be collapsed into the section 1(1) definitions of "respondent" and "third party actor": those definitions identify the parties and qualification routes; subsection (2)(c) states the personal-attribution consequence for the respondent.

## Formalisation

Added `DVAActOnly/ThirdPartyDeeming.lean`, importing the DVA-only respondent/third-party actor model. The facts bind:
- the qualifying respondent to the same respondent identity;
- the complainant to the same complainant identity;
- the actor to the same third-party actor identity;
- the respondent's stored third-party actor evidence to the very same actor evidence used by the deeming rule;
- the respondent's own DVA domestic-relationship gateway; and
- the specific "used by respondent" limb, not merely conspiracy or procurement.

The model then constructs a separate `DVASection1RespondentPersonalAttribution` proposition under section 1(2)(c). This typed consequence is distinct from the underlying third-party actor qualification.

## Regressions

A positive fixture covers a respondent with an established DVA domestic relationship who uses a qualifying outsider actor. Negative fixtures reject mismatched respondent, complainant or actor identities and an actor who is not used by the respondent.

## Scope boundary

No Protection from Harassment Act content or other external source is imported. Section 1(2)(a) and (b) are not expanded here; this increment covers only the DVA's own subsection (2)(c).

## Verification

Core theorem and executable marker are integrated. Exact-head full CI is pending.


## Verification acceptance

The model is integrated into `DomesticViolenceActCore`. Exact-head full CI [52176561511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52176561511) passed at code head `69a586e3832c4a48b06de5625fdd5eca180bcab7`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
