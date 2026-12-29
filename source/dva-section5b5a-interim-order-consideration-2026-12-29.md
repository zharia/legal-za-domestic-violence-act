# DVA section 5B(5)(a) — interim-order consideration after provider affidavit

**Date:** 29 December 2026  
**Source:** DVA s 5B(5)(a), inserted with s 5B by Act 14 of 2021 s 10, GG 45824, printed pp. 32–38. Effective interval unresolved under the permitted-source boundary because Act 14/2021 s 28(1) requires an excluded proclamation. Exact enacted wording is collated in `source/section-5a-5c-gazette-page-image-collation.md` and the current working text.

## Audit finding

The B1 nested register contains three distinct operative nodes for s 5B(5), (a) and (b). The active model represented only s 5B(5)(b), under `DVASection5BInformationEvidenceLinked`, which records that information furnished under s 5B(1)(b) forms part of the evidence a court may consider under s 5(1). The distinct s 5B(5)(a) power was not formalised or attached to an AR row.

## Formalisation

Added `DVAActOnly.Section5BInterimOrderConsideration`, integrated into `DomesticViolenceActCore.lean`. The predicate requires receipt by the court of an affidavit from a DVA-defined electronic communications service provider containing s 5B(1)(b) information, identity continuity for the affidavit/provider/information, the same s 4 / s 5(1) application, adjourned proceeding and DVA-defined respondent, and the same qualified court. If the court elects to consider issuing an interim protection order under s 5(2), the consideration must occur on the date to which the proceedings were adjourned.

The model preserves the statutory discretion: the court is not compelled to consider the question or to issue an interim order. The identity of the affidavit received by the court is explicitly equated with the affidavit whose provider and information are modelled; a negative regression rejects substitution of a different received affidavit. The s 5B(5)(a) pathway does not import the separate s 5B(5)(b) evidentiary consequence as a mandatory condition.

Seven executable examples cover the permitted consideration event, the no-consideration branch, wrong date, missing affidavit, missing s 5B(1)(b) information and substituted respondent and substituted s 5(1) application.

## B1–B2 attachment

The three nested nodes `DVA:s-5b:L1129:5`, `DVA:s-5b:L1130:a` and `DVA:s-5b:L1136:b` are attached to AR-032, whose coverage is expanded from s 5B(2)–(4) to s 5B(2)–(5). The s 5B(5) attachment changed the output relation to 464 attached IDs and 229 unattached IDs. A subsequent bounded s 5B(12) host-definition attachment to AR-033 changes the current relation to 465 attached IDs and 228 unattached IDs; 693 total nodes, 19 multiply attached IDs and zero unknown IDs remain unchanged.

**Accepted:** exact-head full CI [52576567647](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576567647) passed at `bc33a3a58355db6168a79e183ff012eb3b7b86af`, including the full Lean build and executable model inventory. This increment does not close the wider s 5B source/version audit, s 5B(12) host-definition consumer links, Stage 1 or independent legal review.


## Verification correction

The first exact-head full CI attempt [52573786175](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52573786175) passed the DVA-only boundary, whitespace, proof-hole, Lake resolution and full workspace build, but failed while parsing the new module's record-update fixtures: Lean requires the updated record expression to be parenthesised as the predicate argument. All affected examples have been corrected with explicit parentheses. The failure is retained as a failed attempt; no acceptance is claimed until corrected exact-head full CI passes.


## Verification correction — explicit fixture constructor

The second exact-head attempt [52574258351](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52574258351) again failed during parsing: parenthesising the record-update expression did not resolve Lean's record-update parser issue. The regression cases now use a single explicit fixture constructor with parameters for each varied fact, avoiding record-update syntax entirely. The two failed attempts remain recorded; acceptance awaits corrected exact-head full CI.


## Verification acceptance

The corrected module passed exact-head full CI [52574779148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52574779148) at `7071a9ce9de20f4681d3c1b22d1d7bc7243ac4f3`, including the DVA-only boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Earlier failed parser attempts [52573786175](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52573786175), [52573918904](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52573918904) and [52574258351](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52574258351) are retained as failed runs; the final explicit-fixture correction is the accepted head.
