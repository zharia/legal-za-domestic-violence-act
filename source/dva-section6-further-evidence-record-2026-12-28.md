# DVA sections 6(1A)(b) and 6(2)(b) — further evidence record requirement — 28 December 2026

## Statutory requirement

Section 6(1A)(b) requires further affidavits or oral evidence directed by the court and adduced during the hearing to form part of the record of proceedings. Section 6(2)(b) imposes the same record requirement for further affidavits or oral evidence directed during the opposed hearing.

## Act-only implementation

Added `DVASection6HearingEvidenceRecordLinked` in `DVAActOnly/Section6CaptureLifecycle.lean`.

The model maps the three existing final-order routes to the relevant subsection: s 6(1) has no further-evidence record requirement; s 6(1A) and s 6(2) require any further evidence that is adduced to have been directed, considered and included in the proceedings record. The link preserves respondent identity with the existing final-order facts and now separately binds the identity recorded for the further evidence to that same respondent. A theorem exposes the statutory consequence for the s 6(1A) and s 6(2) routes: once further evidence is adduced, it must have been directed, considered and included in the proceedings record. The s 6(1) route is expressly excluded from that theorem.

## Regression coverage

- Positive: s 6(1A) further evidence is directed, adduced, considered and included in the record.
- Negative: adduced further evidence omitted from the record.
- Negative: final-order respondent identity substituted.
- Negative: further-evidence respondent identity substituted.
- Positive proof theorem: for either applicable further-evidence route, adduced evidence entails direction, consideration and inclusion in the record.

## Scope boundary

Only DVA ss 6(1A)(b) and 6(2)(b), linked to the existing DVA s 6 final-order routes and section 1 respondent definitions, are modelled. No regulations, prescribed forms or external evidence rules are imported.

## Verification

Code heads: `5ec8a2723355a7e743a27265a80dba5530681329` (initial record model), `a85577032f5e77c3bd36baf824c3bd38c0980522` (implication syntax correction), `f85c09af661cfb7815366004390dd2f153a644a5` (local fixture correction; exact-head CI [52368780754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52368780754) passed), and `86e31e548484dca45ceb7f528240460904b96121` (respondent identity continuity and route-specific consequence theorem). Initial exact-head CI [52370593837](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52370593837) built the Lean library but failed in the executable model inventory because the route-dependent match was not reduced before applying its implication. The proof now reduces the match explicitly in each applicable route. Corrected code head `6e5138314612500eb26c1f772611acd20fd59b53`; exact-head full CI [52370854785](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52370854785) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**