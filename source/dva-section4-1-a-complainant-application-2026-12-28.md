> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4(1)(a) — complainant application gateway — 28 December 2026

## Statutory requirement

Section 4(1)(a) permits any DVA-defined complainant to apply to the court for a protection order on an ex parte basis, in the prescribed form and manner. The prescribed form and manner are references in the DVA text; their external contents are not part of this formalisation.

## Act-only implementation

`DVASection4DirectApplicationFacts` and `DVASection4DirectApplicationPermitted` in `DVAActOnly/Section4Applications.lean` require:
- qualification under `DVASection1ComplainantQualifies`;
- equality between the applicant identity and the actual DVA-defined complainant identity;
- an application made on an ex parte basis;
- satisfaction of the statutory prescribed-form-and-manner condition, retained as an opaque input; and
- an application actually made.

`DVASection1ComplainantPersonIdentity` distinguishes a direct complainant from a child-in-care complainant: in the latter route the applicant identity is the child, not the primary complainant.

## Regression coverage

- Positive: child-in-care complainant applies in their own identity.
- Negative: applicant identity differs from the defined complainant.
- Negative: application is not made ex parte.

No prescribed form or manner content, regulations, external child-law test or other external instrument is imported.

## Verification

Code commit: `7cd57aee3f1e6f301b8707c7f9c60a1130197531`. Exact-head full CI [52338541562](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338541562) passed at code head `7cd57aee3f1e6f301b8707c7f9c60a1130197531`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
