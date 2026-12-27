# DVA section 1 respondent and third-party actor — Act-only formalisation — 27 December 2026

## Enacted provisions

This increment covers the DVA section 1(1) definitions of "respondent" and "third party actor", as substituted by Act 14 of 2021, section 2, and their same-section attribution relationship.

The DVA's "third party actor" definition has cumulative paragraph (a) outsider status, paragraph (b) respondent nexus (conspired with OR was procured by OR used by the respondent), and paragraph (c) participation (committed/allegedly committed an act OR aided/allegedly aided the respondent). The actor must not be or have been in a domestic relationship with the complainant.

The "respondent" definition retains its own domestic-relationship gateway and two alternatives: the respondent committed/allegedly committed an act of domestic violence against the complainant, OR used/allegedly used a qualifying third-party actor.

## Formalisation

Added `DVAActOnly/RespondentAttribution.lean` and integrated it into the Act-only core. The model:
- uses the six-route DVA domestic-relationship predicate to test the third-party actor's outsider status;
- binds that evidence to the same complainant and actor;
- preserves all three respondent-nexus alternatives and both participation alternatives;
- binds the third-party actor to the same respondent and complainant;
- preserves the respondent's separate domestic-relationship gateway; and
- distinguishes direct respondent commission from use of a qualifying third-party actor.

Positive and negative regressions cover all route groups, outsider status, respondent/actor/complainant identity, direct and third-party respondent routes, and failure of the respondent's own relationship gateway.

## Scope boundary

No external enactment, instrument or legal doctrine is imported. All relationship evidence uses the DVA's own section 1 definition. The third-party actor is not treated as a respondent merely because they are used; the DVA's distinct respondent gateway remains required.

## Verification

Exact-head full CI [52175049149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175049149) passed at `97c624f2652471dd934037ba06188d65d1286325`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable inventory.
