# B1 primary-source reconciliation — DVA section 1 "respondent" and "third party actor"

**DVA anchor:** s 1(1), definitions of "respondent" and "third party actor"  
**Primary source:** Act 14 of 2021 s 2, substituting s 1 in full  
**Exact-text source:** `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md` (third-party actor); current enacted-text transcription (respondent)  
**Status:** DVA-only semantic model accepted in exact-head full CI 52175049149.

## Source hierarchy and semantics

The third-party actor definition contains three cumulative levels:
1. outsider status: the actor is not or has not been in a domestic relationship with the complainant;
2. respondent nexus: conspired with OR was procured by OR used by the respondent;
3. actor participation: committed/allegedly committed an act of domestic violence against the complainant OR aided/allegedly aided the respondent in its commission.

The respondent definition has a distinct domestic-relationship gateway and two alternatives: direct commission/alleged commission, OR use/alleged use of a qualifying third-party actor.

## Formalisation boundary

`DVAActOnly/RespondentAttribution.lean` uses only the DVA's six-route domestic-relationship definition. It does not import external legal material. The actor's outsider status and respondent's relationship gateway are separate, identity-bound propositions.

## Verification

Exact-head full CI [52175049149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175049149) passed at `97c624f2652471dd934037ba06188d65d1286325`.


## U-269 source-unit mapping — 2 January 2027

The respondent definition parent has two alternative child routes: direct commission/alleged commission and use/alleged use of a third-party actor. The unnumbered common-object continuation (“an act of domestic violence against the complainant”) applies to both and is not a third route. Both alternatives retain the shared domestic-relationship gateway.

Implementation: `DVAActOnly/RespondentSourceUnits.lean`, route-kind mappings, exact-image theorem, shared-gateway projection and executable Main inventory. Exact-head full CI pending.


## U-270 source-unit mapping — 2 January 2027

The third-party-actor parent has three cumulative limbs: (a) the actor is not in a domestic relationship with the complainant; (b) the actor conspired with, was procured by, or was used by the respondent; and (c) the actor committed/allegedly committed an act or aided/allegedly aided the respondent. Paragraph (c) has two nested alternative source units.

Implementation: `DVAActOnly/ThirdPartyActorSourceUnits.lean`, explicit three-nexus and two-participation inventories, outsider-evidence theorem, active-core projection and executable Main inventory. Exact-head full CI pending.
