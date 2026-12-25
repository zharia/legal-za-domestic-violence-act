# Section 17(1)(b) — identity-publication event occurrence regressions

**Date:** 25 December 2026  
**Code commit:** `82af57a44f2a5dbcf57e84ce6fbed333b7f755d5`

## Formalised relationship

The identity-publication offence requires an actual publication event, a publication capable of identifying a party, the section 11 prohibition, and continuity of publication and party identities between the offence allegation and the typed publication record.

## Regression extension

Added two negative cases:
- a section 11 publication record that is prohibited in kind but records no publication event; and
- a mismatch where the generic section 17 offence facts deny publication while the typed section 11 record says it occurred.

These tests prevent a category/prohibition assertion from being treated as proof that a publication actually happened.

## Legal boundary

This is an event-existence and identity-correlation model. It does not determine whether the material in fact identifies a party, whether a defence or statutory exception applies beyond the existing section 11 predicate, or whether the evidence proves the event to the applicable standard.

## Verification

Exact-head CI [51756903424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756903424) was running for the preceding section 17(1)(a) increment when this additional code was committed. The new exact-head run is to be checked after this commit; acceptance is pending a full Lean build and executable model inventory.
