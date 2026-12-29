> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4(4) — representative child application identity

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4(4), as substituted by Domestic Violence Amendment Act 14 of 2021 s 7, GG 45824, printed pp. 22–24; effective interval unresolved under the permitted-source boundary. Exact enacted wording is recorded in `source/section-4-exact-gazette-collation.md`.

## Source-first finding

Section 4(4) provides two distinct routes: a child may apply personally, or any person may apply on behalf of a child. It is an independent route and must not inherit the s 4(3) applicant's functionary/material-interest restriction or the s 4(3) written-consent requirement. Nor may parental, guardian or other-person consent or assistance be introduced as a precondition.

The previous Act-only model correctly separated the two routes, required the DVA under-18 child definition, and bound the personal-applicant identity to the child. However, the representative route returned `True` without carrying a fact that the application was actually made on behalf of the child. This left the operative phrase “on behalf of a child” unrepresented.

## Act-only correction

`DVASection4ChildIndependentApplicationFacts` now carries `applicationMadeOnBehalfOfChildIdentity`. The `.personApplyingOnBehalfOfChild` branch requires this value to equal the same `childIdentity` recorded on the application. The personal route remains bound by equality of applicant and child identities; the representative route does not impose that identity equality.

Added:
- a negative regression rejecting a representative application whose child-reference identity differs from the application child;
- a theorem projecting the same-child identity equality;
- a core theorem exposing the requirement through `DomesticViolenceActCore.lean`.

The model still does not require parent/guardian consent, assistance, functionary status or material interest under s 4(4).

## Verification

Code commits: `d778587d2fc9e60e2c9e140325e199d80ba123c6`, `bfcb28f4c52be60f587f48107e37fdfecda4a0e3`, same-child identity refinement `a97825ebf7517526e3ad0257f5e4fbdeb1757e86`, core integration `5f19d35f61d7464f01b9fe6bc825e1d3ca2590e4`, and remaining-fixture correction `8e1dd01b36cc850a2aaa75b251a1a27ab8a8eef6`. Exact-head full CI [52426396908](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52426396908) passed at code head `8e1dd01b36cc850a2aaa75b251a1a27ab8a8eef6`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Accepted.


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
