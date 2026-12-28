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

Code commit: `480ca984762de9a23cf127bfe0e9c8b3b878b6c9`. Exact-head full CI [52339220745](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52339220745) was in progress at the time of this note. Acceptance is pending the full Lean build and executable model inventory.