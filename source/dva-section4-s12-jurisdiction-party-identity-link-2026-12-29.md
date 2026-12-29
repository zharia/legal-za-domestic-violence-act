> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4 — s 12 jurisdiction connection bound to the same party identity

**Date:** 29 December 2026  
**Sources:** Domestic Violence Act 116 of 1998, s 4(1)(b)(i) and s 12(1)–(3), as amended by Domestic Violence Amendment Act 14 of 2021 s 18, GG 45824, printed p. 54; effective interval unresolved under the permitted-source boundary. See `source/section-4-exact-gazette-collation.md`, `source/section-12-exact-gazette-collation.md` and `source/b1-primary-source-reconciliation-section-12-2026-12-24.md`.

## Source-first finding

The existing s 4 lodgement composites required a valid s 12 jurisdiction predicate, the application date, and the same destination/jurisdiction court. However, `DVASection12JurisdictionFacts.connectingBasisMatchesCourtArea` represented a selected geographic connection as a proposition without recording which complainant or respondent the party-based connection belonged to. Consequently, a court-area match for a different person's residence, study, business or employment could satisfy the composite without being joined to the parties in the application.

## Act-only correction

Added `DVASection4JurisdictionBasisPersonMatches` in `DVAActOnly/Section4Applications.lean`. It distinguishes complainant-based and respondent-based s 12 connections. A cause-of-action connection remains independent and does not falsely require either party's personal location.

For direct applications, `DVASection4DirectApplicationJurisdictionIdentityLinked` adds an identity-bearing selected-basis link to the existing s 4(1)(b)/s 12 composite. It binds the selected connecting person's identity to the DVA-defined complainant identity or the primary respondent identity derived from the same complainant evidence.

For s 4(3) representative applications, `DVASection4RepresentativeApplicationLodgementLinked` now carries the same selected basis and connecting-person identity. The representative remains the applicant; the underlying complainant and respondent identities are derived from the same s 4(3) complainant-definition evidence. The representative capture fixture carries the identity-bound route into s 4(7)(a)–(b).

## Regression coverage

- Positive direct application using the complainant's temporary-residence connection.
- Negative direct application where the connecting-person identity differs from the complainant.
- Negative representative application where the selected complainant connection is assigned to a different person.
- The cause-of-action basis remains an independent route and is not forced to equal either party identity.

## Verification

Implementation commits: `ca48fef6cb7bca9ed7ca2c1cadc94a1cc86e6a91`, `1846b4f69fdd7ee8d0457f3bd9a85812f35a993e`, `ba94f87de5887d32e2295293bd1c3a22f0ad90a6`. Exact-head full CI is pending; no acceptance claim is made.


## Verification correction history

Runs [52430724980](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430724980), [52430738516](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430738516) and [52430750490](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430750490) exposed fixture-field placement, helper declaration order and conjunction projection errors. The helper was moved ahead of its consumers, the new fields were confined to the representative-lodgement structure, and the theorem projections were corrected in `33bfe750deaecd333b93daec842f9edddae6d90e`. Additional respondent-basis and cause-of-action boundary regressions were added in `7d8b2b5f03153a1f43c9a5d26ca00f5d4fd36594`. Exact-head CI for the corrected/broadened cases remains pending.


The subsequent exact-head attempt [52430968634](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430968634) passed the Lean build but failed executable inventory on theorem projections and the s 4(5) fixture's court-definition unfolding. The selected-basis helper ordering, representative fixture field placement and direct/representative theorem projections were corrected; the s 4(5) fixture now unfolds the same court evidence. Respondent-basis and cause-of-action boundary tests were added. Corrected code heads: `33bfe750deaecd333b93daec842f9edddae6d90e`, `7d8b2b5f03153a1f43c9a5d26ca00f5d4fd36594`, `b9e08332deddec04b4f64b0f2872cc2ee62bdf65`, `72de5ab304b55220711b04c1ba59ce0adbcad7cd`. Exact-head CI remains pending.


The exact-head run [52431272795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52431272795) passed the Section4Applications build but failed the capture lifecycle examples because the representative capture fixture had not yet been extended with the newly required jurisdiction-basis and connecting-person fields. Added those fields to the representative capture fixture at `35fd6b55c394822b5f322bf9e8d156eacb108aed`. Exact-head CI for the fully corrected fixture and the subsequent s 4(5) same-lodgement wrapper is pending.


The exact-head run [52431701713](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52431701713) found that the direct capture base fixture had mistakenly been given the two identity fields that belong on the separate identity-link wrapper. Removed those fields from the base `DVASection4ApplicationLodgementDefinitionLinkFacts` fixture; the direct capture wrapper retains them in its `DVASection4DirectApplicationJurisdictionIdentityLinkFacts` value. Correction commit: `8c27c702148b9fceb49741a0110a3f56c62a6424`. Exact-head CI pending.


## Exact-head acceptance

Full CI [52431880757](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52431880757) passed at code head `8c27c702148b9fceb49741a0110a3f56c62a6424`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The direct and representative s 4(1)(b) routes now carry identity-bound s 12 jurisdiction into s 4(7)(a) capture and s 4(7)(b) clerk submission. Both require the same application, court and clerk and exact captured/submitted supporting-affidavit inventory equality. The s 4(5) consideration route is joined to the same direct s 4(1)(b) application, court and DVA complainant. **Accepted at this exact head.**


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
