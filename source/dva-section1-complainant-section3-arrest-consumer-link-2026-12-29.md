# DVA section 1 complainant — section 3 arrest consumer link

**Date:** 29 December 2026  
**A5 term:** “complainant”  
**DVA source:** Act 116/1998 s 1(1) definition of “complainant”; s 3(1)–(3), as substituted by Act 14/2021 s 5, GG 45824, printed pp. 20–22. Exact s 3 replacement and amendment markup: `source/section-3-exact-gazette-collation.md`.

## Source-first finding

Section 3(1) authorises arrest of a respondent reasonably suspected of committing an “act of domestic violence”, which is a defined s 1 category and is directed to a complainant. Section 3(2) expressly requires an offence containing an element of violence against a complainant. Section 3(3) provides medical arrangements, shelter/health information and notice/explanation assistance to the complainant. The arrest/assistance facts must therefore retain the DVA-defined complainant and the identity to which the act/violence/assistance relates.

The previous arrest model carried only a free-standing `complainantIdentity : Nat`. Its s 3(2) violence assessment was identity-bound, but the complainant's section 1 qualification was not represented.

## Act-only correction

`DVASection3ArrestFacts` now carries `DVASection1ComplainantEvidence`. Both s 3(1) and s 3(2) arrest predicates require:
- the evidence to satisfy the DVA section 1 complainant definition; and
- the defined complainant's person identity to equal the complainant identity used by the arrest facts.

The s 3(3) assistance predicate inherits this requirement through its s 3(1)/(2) arrest-route dependency. No Criminal Procedure Act definition or test is imported; the external offence/peace-officer qualifications remain explicit opaque inputs.

## Proof disposition

Added positive projections for the qualified complainant and same-person identity from both arrest routes, and negative theorems rejecting either arrest route when the complainant evidence does not qualify. Existing arrest-actor, respondent, act, violence and assistance identity joins remain intact.

## Verification

Code head: `37210dcd8874f06b949c222c4cef977a257e380f`. Exact-head full CI is pending. Do not accept this A5 consumer increment until whitespace validation, proof-hole rejection, Lake resolution, full Lean build and executable model inventory pass.

## A5 boundary

This closes the identified s 3(1)–(3) complainant-definition link only. It does not close the complete complainant consumer inventory or the whole-Act Stage 1 audit. Continue the source-first review of every DVA complainant use and ensure downstream orders/records preserve the same complainant identity.
