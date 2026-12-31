# Section 18(1) — prosecutorial authorisation identity continuity

**Date:** 23 December 2026  
**Provision:** DVA s 18(1).  
**Primary sources:** DVA 116/1998 s 18(1); Act 14 of 2021 s 23(a), GG 45824, printed pp. 57–58; effective interval unresolved under the permitted source boundary because Act 14 s 28(1) requires a proclamation, which is excluded.

## Statutory rule

The enacted authorisation words appear as the trailing qualifier in s 18(1)(b)(ii), after the weapon-threat branch. The source hierarchy therefore records the qualifier as part of that branch. Whether it legally extends to the s 17(1)(a) alternative and the grievous-harm/dangerous-wound branch is unresolved (U-096); this note does not decide that question. The legacy predicate applied the authorisation gate to all qualifying s 18(1) cases. The new Act-only module `DVAActOnly/Section18Prosecution.lean` now preserves both that broad reading and a weapon-threat-only reading as separate alternatives pending independent legal interpretation. On that reading, a prosecutor may not refuse to institute a prosecution or withdraw a charge in a protected s 18(1) case unless authorised by:
1. a Director of Public Prosecutions; or
2. a senior member of the prosecuting authority designated thereto in writing by a DPP.

The authority may be general or specific to the case. Act 14/2021 s 23(a) modernised the wording (including “shall” to “may” and removal of gendered pronouns) while retaining the two authorising routes and the written-designation requirement for the senior-member route. This increment formalises identity continuity; it does not import the external NPA Act's complete office/appointment regime.

## Lean refinement

`Section18Authorisation.Valid` retains:
- general or specific-case authority;
- DPP authorisation; or
- senior-member authorisation plus written designation by a DPP.

New `Section18AuthorisationIdentityLink` / `Section18AuthorisationIdentityLinkedValid` binds:
- the prosecutor taking the protected action to the DPP where the DPP route is used;
- the prosecutor to the designated senior member where the senior-member route is used; and
- the designating DPP to the same DPP whose authority is relied upon.

The link does not treat a designation of one senior member as authority for a different senior member, nor a designation by one DPP as a designation by another DPP. The Act-only module `DVAActOnly/Section18Prosecution.lean` now includes positive/negative DPP and senior-member identity regressions and preserves both U-096 readings without selecting one.

## Regression coverage

`Verification.lean` includes:
- positive DPP authorisation with same-prosecutor/DPP identity;
- positive senior-member authorisation with same prosecutor, designated member and DPP identities;
- rejection of a substituted designated senior member; and
- rejection of a substituted designating DPP.

## Verification

Exact-head full CI passed [run 51447621686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51447621686) against code head `99d7dcaf90b3903a93f9582ad9e8a6613ae1b7ed`, including the DPP and senior-member identity cases, wrong-designation regressions, full Lean build and executable model inventory.

## Limits

This is an identity-continuity refinement of s 18(1). It does not formalise the external NPA Act's complete definitions, appointment, designation or delegation framework, nor decide any criminal-law grounds for refusal/withdrawal outside this statutory gate. The precise reach of the trailing authorisation proviso remains open under U-096; no model change is made until that interpretation is resolved.
