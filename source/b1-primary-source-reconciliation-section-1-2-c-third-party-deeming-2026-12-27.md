# B1 primary-source reconciliation — DVA section 1(2)(c)

**DVA anchor:** s 1(2)(c)  
**Primary source:** Act 14 of 2021 s 2, substituting DVA s 1 in full  
**Status:** exact DVA text transcribed; Act-only typed attribution model accepted in exact-head full CI 52176561511.

## Source hierarchy

Subsection (2) is a parent with sibling paragraphs (a), (b) and (c). Paragraph (c) is a single operative sentence; it is not a child of paragraph (b).

## Operative conditions and consequence

The trigger is a respondent who uses a third-party actor to commit an act of domestic violence against a complainant. The statutory consequence is that, for DVA purposes, the respondent is regarded as having committed that same act personally.

The "respondent" and "third party actor" terms are governed by their separate DVA section 1 definitions. The model reuses those DVA-only predicates, preserves the respondent's domestic-relationship gateway, requires the "used" limb (not merely conspiracy/procurement), and binds the same respondent, complainant and actor throughout.

## Formalisation

See `DVAActOnly/ThirdPartyDeeming.lean` and `source/dva-section1-third-party-deeming-2026-12-27.md`. The output is a separate typed `DVASection1RespondentPersonalAttribution` proposition, representing the personal-attribution consequence in s 1(2)(c).


Exact-head full CI [52176561511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52176561511) passed at `69a586e3832c4a48b06de5625fdd5eca180bcab7`.
