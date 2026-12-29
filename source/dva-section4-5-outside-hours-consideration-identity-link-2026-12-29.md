> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4(5) — out-of-hours consideration identity and lifecycle link

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4(5), as substituted by Domestic Violence Amendment Act 14 of 2021 s 7, GG 45824, printed pp. 22–24; effective interval unresolved under the permitted-source boundary. Exact wording is in `source/section-4-exact-gazette-collation.md`.

## Source-first finding

Section 4(5) is a discretionary court power to consider an application referred to in s 4(1) outside ordinary court hours or on a non-ordinary court day. The court must be satisfied, from information provided in the application, that a reasonable belief exists that the complainant is suffering or may suffer harm if the application is not dealt with immediately.

The prior predicate represented the information, belief, harm and timing conditions, and checked the qualified court and application court. It did not bind the court's assessment to a particular application identity, assessing court identity or the actual DVA complainant identity.

## Act-only correction

Extended `DVASection4OutsideHoursConsiderationFacts` and its gateway to require:

- the considered application identity to equal the application identity;
- the assessing court identity to equal the qualified application court; and
- the complainant assessed for harm to equal `DVASection1ComplainantPersonIdentity` from the same application facts.

The gateway remains confined to the s 4(1) application route. It does not silently extend s 4(5) to the independent s 4(4) child-application route. The court's discretion remains permissive; the model does not turn the power into a mandatory duty to consider every application outside ordinary hours.

## Regression coverage

- Positive: same application, qualified court and same DVA complainant; reasonable belief and immediate-harm conditions; outside ordinary hours.
- Negative: consideration identity substitution.
- Negative: assessment attributed to a different court.
- Negative: harm assessment targets the primary complainant rather than the child complainant identity in the child-in-care fixture.

## Verification

Implementation commit: `639c2e1164c9b152b09499938627bad198c13f05`. Exact-head full CI is pending; no acceptance claim is made.


## Same lodged application join

Added `DVASection4OutsideHoursApplicationLinked` to join the s 4(5) consideration record to the same identity-bound direct s 4(1)(b) lodgement, same application identity, same destination court and same DVA complainant. A positive urgent-direct-to-court route and negative application-identity and jurisdiction-party substitution regressions are included. Implementation commit: `45c531d42b6963ec06d7f21ea4046b17ade14e6e`. Exact-head CI pending.


## Verification corrections

Run [52431083203](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52431083203) exposed the same s 4 lodgement theorem projection correction and a fixture unfolding issue for the qualified court. The direct and representative theorem projections were corrected at `b9e08332deddec04b4f64b0f2872cc2ee62bdf65`; the s 4(5) fixtures now unfold the shared jurisdiction court facts at `72de5ab304b55220711b04c1ba59ce0adbcad7cd`. The representative capture fixture was then updated to carry the new jurisdiction party identity at `35fd6b55c394822b5f322bf9e8d156eacb108aed`. Exact-head CI remains pending.


## Exact-head acceptance

Full CI [52431880757](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52431880757) passed at code head `8c27c702148b9fceb49741a0110a3f56c62a6424`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The direct and representative s 4(1)(b) routes now carry identity-bound s 12 jurisdiction into s 4(7)(a) capture and s 4(7)(b) clerk submission. Both require the same application, court and clerk and exact captured/submitted supporting-affidavit inventory equality. The s 4(5) consideration route is joined to the same direct s 4(1)(b) application, court and DVA complainant. **Accepted at this exact head.**


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
