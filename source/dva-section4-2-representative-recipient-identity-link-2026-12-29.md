> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4(2) — representative recipient identity joined to the actual s 4(3) application

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4(2)–(3), as substituted by Domestic Violence Amendment Act 14 of 2021 s 7, GG 45824, printed pp. 22–24; effective interval unresolved under the permitted-source boundary. Exact enacted and operative wording is recorded in `source/section-4-exact-gazette-collation.md`.

## Source-first finding

Section 4(2) directs the clerk to inform an unrepresented complainant or a person referred to in s 4(3). Section 4(3) identifies the latter recipient as the person who actually brings the application on behalf of the complainant, subject to the functionary/material-interest and written-consent/statutory-exception requirements.

The pre-existing `DVASection4ClerkInformationComplainantLinked` predicate checked the clerk-information recipient role and preserved evidence for the underlying complainant. In the subsection 3 applicant branch, however, the evidence constructor carried complainant evidence rather than the actual s 4(3) application facts. It therefore did not prove that the recipient identity was the applicant identity on a qualifying s 4(3) application.

## Act-only correction

Added `DVASection4ClerkInformationRepresentativeApplicationLinked` in `DVAActOnly/Section4Applications.lean`. The composite requires:

- the existing clerk-information duty and DVA complainant/relationship link;
- a qualifying s 4(3) application and DVA-defined complainant evidence;
- the clerk-information recipient role to be `subsection3Applicant`;
- recipient identity to equal the actual s 4(3) applicant identity;
- the application complainant identity to equal the clerk-information complainant identity; and
- the respondent relationship's primary-complainant identity to equal the same DVA-defined complainant's primary-person identity.

The representative remains distinct from the complainant. Existing s 4(3) applicant qualification, written-consent baseline and its two statutory exceptions are reused, not restated or weakened. The conditional nature of the s 4(2) information duty for an unrepresented recipient is preserved.

## Regression coverage

- Positive: a materially interested representative with written consent is the actual recipient of the s 4(2) explanation for the same complainant.
- Negative: recipient identity differs from the actual s 4(3) applicant.
- Negative: the s 4(3) application identifies a different complainant.

## Verification status

Implementation commit: `629c2794575f816daa9a46db096fbf51f70cc851`.

**Exact-head full CI has not yet been confirmed.** This increment is implemented but remains pending acceptance until whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory pass on the exact code head. No branch or pull request was created.


## Verification correction

The first exact-head run [52429853214](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52429853214) passed whitespace validation, proof-hole scan, Lake resolution and the full Lean build, but failed the executable model inventory while elaborating the new projection theorem: the proof selected a conjunction pair where a single equality was required. Corrected the projections in commit `34baef52d9224702835749b8dc4194416a7bfd07`. Exact-head CI for the corrected commit remains pending; acceptance is not claimed.


A subsequent exact-head run [52430184798](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430184798) passed the full Lean build but failed executable inventory on the second theorem's conjunction projection: the proof returned the complainant-identity equality where the applicant-recipient equality was required. Corrected the projection in `9224f32942f6d909c8437867589558ce32a0e764`. Exact-head CI for this corrected code is queued; acceptance remains pending.


## Acceptance

Exact-head full CI [52430415731](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430415731) passed at code head `9224f32942f6d909c8437867589558ce32a0e764`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
