# DVA section 1 peace officer / member of SAPS — section 18B(2)(d) scene-assistance actor link — 28 December 2026

## Statutory consumer

Section 18B(2)(d) requires directives to address assistance to complainants and affected children by members of the South African Police Service or peace officers. These are alternative actor classes. The DVA section 1 definitions of member of SAPS and peace officer refer to external enactments; those external qualification tests remain opaque.

## Act-only implementation

Added `DVAActOnly/Section18BSceneAssistanceActorLink.lean` and integrated it into the Act-only core.

`DVASection18BSceneAssistanceActorLinked` composes the s 18B(2) directive-content model with a selected actor route:
- the SAPS route requires a DVA section 1 member-of-SAPS fact with the same actor identity; or
- the peace-officer route requires a DVA section 1 peace-officer fact with the same actor identity.

The two routes remain distinct. No Criminal Procedure Act or Police Service Act content is imported.

## Regression coverage

- Positive same-identity SAPS-member route.
- Positive same-identity peace-officer route.
- Negative substituted SAPS-member identity.
- Negative substituted peace-officer identity.
- Negative unqualified peace officer.

## Verification

Module commit: `5d558d352d0e4cb743694c8953a5667bf59c573e`. Core integration commit: `d1a56544cf12ec6f5044692ebddf13f915ce4f3f`. Exact-head full CI [52392132127](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52392132127) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**


## Active-core projection update — U-175 (1 January 2027)

Both s 18B(2)(d) scene-assistance actor alternatives are now exposed through the active core: DVA-defined member of SAPS and DVA-defined peace officer. Each preserves its typed actor identity and external qualification boundary. Exact-head full CI passed at `f2a822623b9b4cbda22a4004a12ce63306589c51` [53141973495](https://github.com/zharia/legal-za-domestic-violence-act).
