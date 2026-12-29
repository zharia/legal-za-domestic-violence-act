> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 1 “complainant” — section 4(2) clerk information recipient link — 28 December 2026

## Statutory consumer

Section 4(2) distinguishes two unrepresented recipients of the clerk's information duty: the complainant and the person who applies on the complainant's behalf under s 4(3). The defined complainant branch must consume the DVA section 1 complainant definition. The s 4(3) applicant branch must not be collapsed into complainant status, because the applicant may instead be a functionary or another person with a material interest.

## Act-only implementation

`DVASection4ClerkInformationRecipientEvidence` is a typed sum distinguishing a complainant recipient from a subsection (3) applicant. `DVASection4ClerkInformationComplainantLinked` composes the existing s 4(2) clerk-information duty with the s 1 complainant qualification and identity link only for the complainant branch. It preserves the distinct subsection (3) applicant branch without adding a complainant qualification requirement.

The complainant identity projection is `DVASection1ComplainantPersonIdentity`, so a child included by the child-in-care extension is the actual recipient identity; the primary complainant remains distinct.

## Regression coverage

- Positive: child-in-care complainant is the recipient and is linked to the same identity in the s 4(2) record.
- Negative: recipient identity differs from the child complainant identity.
- Positive: subsection (3) applicant branch remains available without imposing complainant status.

The clerk qualification remains the DVA's own s 1 definition with external appointment qualification opaque. Prescribed manner remains opaque. No external law or instrument content is imported.

## Verification

The first regression run [52339220745](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52339220745) caught two dependent-elimination proof errors in the projection theorems; the underlying model and examples built. The proofs were rewritten using explicit sum-branch cases. Corrected code commit: `c888b93f986b5b2cc67381bdc59b8bed49a34876`. Exact-head full CI [52339532083](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52339532083) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
