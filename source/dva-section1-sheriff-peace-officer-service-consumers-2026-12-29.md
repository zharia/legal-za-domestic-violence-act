## U-303 — 2 January 2027 — peace-officer 14-occurrence audit and s 18B(2)(e) consumer repair

**Status:** implementation committed; exact-head full CI running.  
**Implementation head:** `b3dda585e5d91694cad278891fe0281f1d7db1e7`.

The current consolidated Act transcription contains 14 literal “peace officer” occurrences: 4 non-operative/definition/heading occurrences (Arrangement line 74, s 1 definition line 466 twice, s 3 heading line 696) and 10 operative occurrences (s 3(1) lines 698–699; s 3(2) line 702; s 3(3) line 707; s 5(3)(a) line 956; s 6(5) line 1390; s 7(2)(a)(ii) line 1514; s 13(1) line 1835; s 18B(2)(d) line 2045; s 18B(2)(e) line 2052).

The audit found a missing typed link for s 18B(2)(e): the public-education topic names institutions where complaints may be lodged against a peace officer, but the directive topic inventory previously treated that matter as an opaque Boolean. Added `DVASection18BPublicEducationPeaceOfficerComplaintFacts`, a predicate requiring the public-education topic and an institution-availability proposition for every DVA-qualified peace-officer subject. Added positive and negative regressions, an extraction theorem, active-core projection and executable inventory entry. Institution identity/procedure and the Criminal Procedure Act qualification remain opaque. Existing s 18B(2)(d) scene-assistance actor linking remains separate.

Source record: `source/a5-peace-officer-fourteen-occurrence-disposition-2027-01-02.md`. Do not mark accepted until exact-head full CI passes the complete Lean build and executable model inventory.

# DVA section 1 sheriff and peace-officer definition consumers — 29 December 2026

**A5 scope:** Act 116 of 1998 only, including the DVA's own definitions and operative provisions.  
**Source anchors:** s 1(1), definitions of “sheriff” and “peace officer”; ss 5(3)(a), 6(5)(a), 13(1)(a)–(b). Exact operative source records: `source/section-13-exact-gazette-collation.md`, `source/section-6-exact-gazette-collation.md`, and the s 5 collation/working-text records.

## Source-first consumer inventory

Direct Act-only consumer search identified:

- **s 5(3)(a):** the court may direct service of the interim-order packet on the respondent by the clerk, sheriff or peace officer identified by the court.
- **s 6(5)(a)–(b):** the final-order service actor alternatives likewise include the clerk, sheriff or peace officer identified by the court.
- **s 13(1)(a):** immediate prescribed service on the person affected by the document at the listed locations by the clerk, sheriff or peace officer.
- **s 13(1)(b):** the special shared-residence personal hand-service branches reuse the same s 13 service actor qualification through the common service predicate.

The DVA-defined sheriff is a sheriff appointed under Sheriffs Act s 2(1), or an acting sheriff appointed under s 5(1). The DVA-defined peace officer is a peace officer under Criminal Procedure Act s 1. Those external qualification tests remain opaque evidence inputs; this audit does not formalise either external Act.

## Act-only corrections

In `DVAActOnly/ClerkConsumersSections5And6.lean`, `DVASection5And6ServiceActorQualifies` now requires:

- clerk route: same-identity DVA-qualified clerk;
- sheriff route: evidence satisfying `IsDvaSheriff`;
- peace-officer route: both court identification and evidence satisfying `IsDvaPeaceOfficer`.

In `DVAActOnly/ClerkConsumersSections7To13.lean`, `DVASection13ServiceActorQualifies` now requires:

- clerk route: same-identity DVA-qualified clerk;
- sheriff route: evidence satisfying `IsDvaSheriff`;
- peace-officer route: evidence satisfying `IsDvaPeaceOfficer`.

The s 13 peace-officer route does not acquire the distinct court-identification condition that the text places on the s 5/s 6 service route. The ordinary, shared-residence and court-authorised alternative-service distinctions remain intact.

## Regression coverage

For ss 5/6 and s 13 separately:

- positive appointed-sheriff and acting-sheriff routes;
- negative unappointed/non-acting sheriff;
- positive qualified peace-officer route;
- negative person who is not qualified as a peace officer.

Existing clerk route tests remain. No Sheriffs Act or Criminal Procedure Act provisions are imported.

## Verification

Implementation commits: `eaa79b96c9b7dc448a18aaa9cff3b2f9791b6109` and `301e42a6ff1b24094f989a901666933ec8ad4994`. Exact-head full CI is pending; no acceptance claim is made.


## DVA-only interface correction

The first implementation imported `DomesticViolence.Definitions`, which is not a configured module prefix in the Act-only Lake workspace; exact-head CI [52432348197](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52432348197) and [52432379817](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52432379817) rejected that import. The sheriff qualification interface is now in `DVAActOnly/Definitions.lean` as `DVASection1SheriffQualificationFacts` / `DVASection1SheriffQualifies`. The peace-officer route reuses the existing identity-bearing `DVASection1PeaceOfficerFacts` / `DVASection1PeaceOfficerQualifies` in `DVAActOnly/PeaceOfficer.lean`; no duplicate peace-officer definition was retained. The external statutory tests remain opaque propositions; no external Act is imported. The service modules now consume these DVA-only predicates. Corrected code heads include `fab7836b5d3093570d6f714d4ecd5588c7baafb9`, `04b287ac4aafad2a278ecb900004779179d64521`, `dc8d221fa5d14fa05537e2425b3fb6acb621b87a`, `69e6acc3b3c32bde1b070e5121a5b159111f1ae3`, `1ce3ce8959369bc5bd5ae63d166430d8af57de76`, `24b2edb635dcdb643e1fa0a819c80e16ed5b0cc1`, `c4c8bd366147b75dd0490e0e73e1f14fe02ab42e` and `b8bfaacbcaee42cdfc1d2ee69395adb998754459`. Exact-head CI pending.


## Identity and court-identification boundary regressions

The service actor evidence is person-bound: sheriff qualification evidence must identify the same actor as the selected sheriff route, and the existing DVA peace-officer facts must identify the same actor as the selected peace-officer route. Added negative identity-substitution regressions in both service modules. The s 5/s 6 peace-officer route also has a negative case rejecting a qualified peace officer who was not identified by the court. These prevent a qualified but unrelated person's status from authorising service. Latest test commits: `24b2edb635dcdb643e1fa0a819c80e16ed5b0cc1`, `c4c8bd366147b75dd0490e0e73e1f14fe02ab42e`. Exact-head CI pending.


## Sheriff actor-identity correction

Run [52433387878](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52433387878) passed the Lean build but failed the negative sheriff identity-substitution regression. The sheriff evidence predicate had not yet required its `personIdentity` to equal the selected service actor identity (the peace-officer route already did). Added that equality in both s 5/s 6 and s 13 actor predicates at `aaf5e7276662786c5dc53a69e306ff2ad3bf844b` and `ad200d973d82ed18a215e77ed519349490437759`. Exact-head full CI pending.


## Acting-sheriff and downstream-consumer propagation

Added positive acting-sheriff regressions for ss 5/6 and s 13, complementing the appointed-sheriff route. The next full build exposed downstream s 13 service actor records in `DVAActOnly/Section13ServiceAndFees.lean` and `DVAActOnly/Section13ResidenceDefinitionLink.lean` that also consume the shared actor facts. Their fixtures now carry the same DVA sheriff/peace-officer evidence fields; the Section13ServiceAndFees peace-officer records carry matching inner actor evidence as well as the existing outer identity link. Run [52433901048](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52433901048) failed on the residence-link fixture fields; propagated the new fields at `7b1642382aee5751d32b5270f280d226dc9580e4`. Exact-head CI pending.


## Section 5/6 peace-officer identifying-court continuity

A further source-first check found that the s 5/s 6 model's earlier court-identification proposition did not record which court identified the peace officer. Replaced the bare proposition with `peaceOfficerIdentifyingCourtIdentity` and added `directingCourtIdentity` to the directed-service facts. A peace officer must be DVA-qualified, have the same actor identity, and be identified by the same court that directed service. Added a negative regression for a different identifying court. Commits: `0baf58e3c2d502d7ea86e4ab5385adc3bd940f03`, `accb4c04d14a8131e23987e12db75fb996decb8f`.

The s 13 shared-residence residence-link fixture was also updated to carry the new DVA service-actor evidence fields at `557cef1764b59d9cc3b2e10ef9f0a769aafe0491`. Exact-head full CI remains pending.


## Exact-head acceptance

Full CI [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685) passed at code head `557cef1764b59d9cc3b2e10ef9f0a769aafe0491`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

Accepted consumer chain:
- s 5(3)(a) and s 6(5)(a)–(b): clerk/sheriff/peace-officer service actor alternatives; sheriff evidence must identify the selected actor and satisfy either appointed-sheriff or acting-sheriff route; peace-officer evidence must identify the selected actor, satisfy the DVA definition, and be identified by the same court directing service.
- s 13(1)(a)–(b): ordinary and shared-residence service use the same DVA-qualified actor identities; sheriff and peace-officer alternatives are qualification-bound, with no court-identification condition invented for s 13.
- s 13 service-fee and residence-definition consumers now carry the same actor evidence fields and continue to bind the affected recipient and shared-residence parties.

The Sheriffs Act and Criminal Procedure Act substantive qualification tests remain opaque evidence inputs. **Accepted bounded A5 consumer increment; A5 remains open.**


## Batch 16A actor projection update — s 4A(7) and s 18B(2)(d) (1 January 2027)

The active core now exposes the s 4A(7) direction's typed DVA member qualification, member identity equality and same station-commander command identity; a negative member-identity mismatch theorem was added. The s 18B(2)(d) member-of-SAPS and peace-officer alternatives are also exposed through the active core, preserving both typed qualification routes. Exact-head full CI passed at `f2a822623b9b4cbda22a4004a12ce63306589c51` [53141973495](https://github.com/zharia/legal-za-domestic-violence-act).


## U-176 — s 6(5) final-order service actor definition correction (1 January 2027)

The final-order service model now consumes typed DVA section 1 sheriff and peace-officer evidence. The sheriff route requires an appointed or acting sheriff whose person identity equals the service actor identity. The peace-officer route requires the DVA peace-officer qualification and same actor identity, plus the court-identification flag and matching identifying/service court identity. Positive/negative regressions and active-core projections passed exact-head full CI at `3e6f7cb9fe53d073850d3d6838c1b889b9194d32` [53143737201](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53143737201).


## U-178 — shared s 5/s 6 directed-service actor projection (1 January 2027)

The active core now exposes all three actor alternatives for the shared s 5(3)(a)/s 6(5) directed-service model: clerk, sheriff and peace officer. U-178 adds the previously missing sheriff and peace-officer projections, preserving DVA section 1 actor qualification, exact actor identity and same directing-court identity for the peace-officer route. Positive/negative regressions and full CI passed at `47e8fc53ba73f450cd5e6e5ef0733f519464f55e` [53144326307](https://github.com/zharia/legal-za-domestic-violence-act).


## U-303 source-use and consumer closure — 2 January 2027

A direct current-text scan found 14 literal occurrences: arrangement, definition/self-reference and heading locators plus operative uses in ss 3, 5, 6, 7, 13 and 18B(2)(d)–(e). Existing typed consumers cover the arrest/assistance, court-directed interim/final-order service, accompaniment, ordinary service and s 18B(2)(d) scene-assistance routes. U-303 adds the missing s 18B(2)(e) public-education complaint-institution subject link to the DVA peace-officer definition. Implementation head `b3dda585e5d91694cad278891fe0281f1d7db1e7`; exact-head full CI pending.
