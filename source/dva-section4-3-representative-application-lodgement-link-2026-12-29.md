> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4(3) representative application → s 4(1)(b) lodgement — 29 December 2026

**Source:** Domestic Violence Act 116 of 1998, s 4(1)(a)–(b) and s 4(3), as substituted by Domestic Violence Amendment Act 14 of 2021 s 7, GG 45824, printed pp. 22–24; effective interval unresolved under the permitted-source boundary. Exact operative wording: `source/section-4-exact-gazette-collation.md`.

## Source-first finding

The existing `DVASection4ApplicationLodgementDefinitionLinked` composite used `DVASection4DirectApplicationFacts`, whose applicant identity must equal the DVA-defined complainant identity. That correctly models a complainant applying personally, but it does not model the distinct s 4(3) route where a functionary or another person with a material interest brings the application on behalf of the complainant.

The standalone s 4(3) model already represented applicant qualification, consent/exception and the DVA-defined complainant. The missing connection was from that representative application to the s 4(1)(b) lodgement and s 12 jurisdiction gateway.

## Act-only correction

Added `DVASection4RepresentativeApplicationLodgementLinked` in `DVAActOnly/Section4Applications.lean`. It composes the s 4(3) applicant/complainant definition link with the existing three s 4(1)(b) lodgement routes, the DVA s 12 jurisdiction predicate, same-date and same-court identity, same application/lodgement identity, and route-specific destination-court identity.

The original direct-applicant composite remains intact. The new representative composite does not impose applicant/complainant identity equality. It reuses the existing s 4(3) qualification and consent rules and does not import external court law or prescribed electronic-address requirements.

## Regression coverage

- Positive: a distinct materially interested representative, with written complainant consent, lodges electronically at the s 12 court for the same application.
- Negative: lodgement application identity differs from the application identity.
- Negative: destination court differs from the s 12 jurisdiction court.

## Remaining lifecycle connection

This is the representative s 4(1)(b) gateway. The separate s 4(7)(a) repository-capture and s 4(7)(b) immediate clerk-submission composites still consume the direct-applicant lodgement-link type. A follow-on audit must connect the representative lodgement type to those stages (or refactor the shared lifecycle around a unified applicant-route interface) before claiming end-to-end representative-route closure.

## Verification

Implementation commit: `eff11e5fc09a0925834e57cdfbd315dd9ee89f79`. Exact-head full CI has not yet been confirmed; **pending acceptance**.


## Verification correction

Exact-head run [52429985344](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52429985344) passed whitespace and proof-hole checks and Lake resolution, but failed the full Lean build. The new examples referenced private s 4 fixture definitions before their declaration, and the same build also exposed the s 4(2) projection defect recorded in the companion source note. The s 4(2) projection was corrected at `34baef52d9224702835749b8dc4194416a7bfd07`; the representative-lodgement block was moved after the shared fixture declarations at `6ad6b8abb85a3cd0bda1077d3d2f045bb2c0cae2`. Exact-head CI for the relocated block remains pending. No acceptance claim is made.


## Representative route carried through s 4(7)(a)–(b)

Added `DVASection4RepresentativeCaptureLifecycleCompliant` and `DVASection4RepresentativeClerkSubmissionApplicationLinked` in `DVAActOnly/Section4CaptureLifecycle.lean`. The representative route now carries the same application identity through integrated-repository capture, supporting-affidavit capture and the clerk's immediate submission to the same destination court. Capture requires the same qualified clerk and repository across the application, affidavits and prescribed-information records; the submission wrapper binds the same clerk, application and court. Positive end-to-end and negative application-identity regressions are included.

Implementation commit: `571673c4ccc5fe50a9ed4d99b69483aff3da5a85`. Exact-head full CI is pending; the section 4 representative route is not yet accepted. This completes the model-level connection for s 4(3) through s 4(7)(a)–(b), subject to successful CI and further audit of s 4(2), s 4(4) and s 4(5) joins.


## Acceptance of lodgement and capture/submission composites

Exact-head full CI [52430415731](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430415731) passed at code head `9224f32942f6d909c8437867589558ce32a0e764`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The s 4(3) → s 4(1)(b) → s 4(7)(a)–(b) model path is **accepted at this code head**. A subsequent refinement to bind the s 4(7)(b) submission affidavit inventory to the captured affidavit inventory is separately pending verification at `7f0d9cf04220413c68688e93ed6625182771618f`.


## Affidavit inventory equality — accepted

Added an explicit equality between the s 4(7)(b) submission's supporting-affidavit inventory and the supporting affidavits attached to the same representative application in the s 4(7)(a) capture lifecycle. The clerk's existing duty still requires every listed supporting affidavit to be submitted. A negative regression rejects omission of an affidavit from the submission list. Exact-head full CI [52430573080](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430573080) passed at code head `7f0d9cf04220413c68688e93ed6625182771618f`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**


## Direct-route capture/submission parity

Added `DVASection4DirectClerkSubmissionCaptureLinked` in `DVAActOnly/Section4CaptureLifecycle.lean`. It joins the existing direct s 4(1)(b) submission record to the same s 4(7)(a) capture lifecycle and identity-bound s 12 connection, requiring the same application, court and clerk and exact equality between the submitted supporting-affidavit inventory and the captured supporting-affidavit inventory. Positive and missing-affidavit negative regressions are included. Implementation commit: `972e0c469676e4c7cc505cd0c9344a70eb12ecb2`; the jurisdiction identity definitions were then moved before the s 4(5) consumer in `4c4fb8dd2a525a945571728e802b31005f58fe07`. Exact-head CI pending.


## Exact-head acceptance

Full CI [52431880757](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52431880757) passed at code head `8c27c702148b9fceb49741a0110a3f56c62a6424`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The direct and representative s 4(1)(b) routes now carry identity-bound s 12 jurisdiction into s 4(7)(a) capture and s 4(7)(b) clerk submission. Both require the same application, court and clerk and exact captured/submitted supporting-affidavit inventory equality. The s 4(5) consideration route is joined to the same direct s 4(1)(b) application, court and DVA complainant. **Accepted at this exact head.**


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
