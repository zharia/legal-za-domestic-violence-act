# DVA section 6(2)(c)(i)–(ii) — disputed-fact hearing lifecycle — 28 December 2026

## Statutory structure

Section 6(2)(c) has two distinct consequences when a dispute of fact arises during the opposed hearing:
- paragraph (i) gives the court discretion, on application by the complainant or respondent, to adjourn on appropriate terms to afford the applicant party an opportunity to adduce further evidence;
- paragraph (ii) requires extension of the interim protection order.

The two consequences must not be conflated: an adjournment is discretionary; the extension duty is mandatory when its existing DVA model's trigger is satisfied.

## Act-only implementation

Extended `DVASection6DisputedFactExtensionFacts` with hearing, complainant and respondent identities. Added `DVASection6DisputedFactHearingLifecycleFacts` and `DVASection6DisputedFactHearingLifecycleCompliant` to join the independently modelled paragraph (i) adjournment and paragraph (ii) extension to the same hearing, same complainant/respondent and same opposed/disputed-fact state.

The linked theorem derives the paragraph (ii) extension consequence from the existing extension-duty trigger. Separate regressions reject a substituted hearing and substituted respondent. The paragraph (i) model continues to preserve discretion not to adjourn.

## Verification

Code commit: `372ebbed1f7c75dbfca96a7983b586dde1426086`. Exact-head full CI [52371948327](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52371948327) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `372ebbed1f7c75dbfca96a7983b586dde1426086`. **Accepted.**

## Scope boundary

Only DVA s 6(2)(c)(i)–(ii) and their shared opposed-hearing facts are modelled. No content from the Magistrates' Courts Act, procedural rules or prescribed forms is imported.
