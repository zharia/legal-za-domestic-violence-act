> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4(2)(b) — clerk information and defined respondent link

**Date:** 29 December 2026  
**DVA anchors:** s 1(1), definition of “respondent”; s 4(2)(b), as substituted by Act 14 of 2021, s 7, GG 45824; effective interval unresolved under the permitted-source boundary. Enacted wording is recorded in `source/domestic-violence-act-116-of-1998.md` and the section 4 collation.

## Source-first finding

Section 4(2) requires the clerk, where the complainant or s 4(3) applicant is unrepresented, to inform that person of the available DVA relief and, if a criminal offence has been committed by the respondent, the right to lodge a criminal complaint against the respondent.

The prior clerk-information model represented the offence-trigger and information duty but did not carry the DVA-defined respondent. This left the criminal-offence proposition unbound to the respondent identity and complainant relationship in the application.

## Act-only correction

`DVAActOnly/ClerkConsumers.lean` now carries `respondentIdentity` and `respondentFacts` in `DVASection4ClerkInformationFacts`. The duty requires:

- the respondent facts to satisfy the DVA section 1 respondent definition;
- the respondent's identity to equal the respondent named in the clerk-information record; and
- the respondent's relationship complainant identity to equal the separately recorded primary complainant identity.

The actual complainant identity remains separately recorded. Where the complainant is a child in the care of a qualifying primary complainant, the respondent's domestic-relationship evidence remains tied to the primary complainant, while the child remains the actual complainant. The higher-level section 4(2) complainant-recipient bridge now binds both identities to the same DVA complainant evidence. The subsection 3 applicant branch also carries evidence for the underlying complainant, but does not treat the applicant as the complainant.

The clerk's recipient remains separately either the complainant or the s 4(3) applicant. The s 4(3) applicant is not thereby treated as the complainant.

The conditional criminal-complaint information rule remains conditional: if the respondent has committed a criminal offence, the right-to-complain information must be given; where that condition is false, the DVA does not require that information. No external criminal-offence definition, evidence rule or procedure is imported.

`DomesticViolenceActCore.lean` now exposes the respondent qualification and both identity equalities from the s 4(2) duty.

## Regression coverage

- Positive: qualified DVA respondent, same complainant/respondent identities, criminal-offence trigger true and required information given.
- Positive: same qualified respondent, criminal-offence trigger false and no criminal-complaint information required.
- Negative: respondent identity substitution is rejected.
- Existing negative: where the criminal-offence trigger is true, failure to inform of the right to lodge a criminal complaint is rejected.

## Verification

Code commits: `b7067c85948ebc568498d0e04bc3c4903b2d1fe8`, `8c26b6dcf5579b3de46e60244f64b884ae4a312b`, `b66e5e9ff4d08ecfc2c3c8024b0771956e311599`, `9ef5f6603ef6d1ec3b99f74b74f1cdd5799a2cd7`, `a96f91fa086a5f3bc75ea40bc087435b2291b193`, `5dc1dfbfeb700e452549e9ebe31a360f0fce8b3f`. Exact-head full CI pending for latest code head `5dc1dfbfeb700e452549e9ebe31a360f0fce8b3f`; not yet accepted.


## Child-in-care identity refinement — 29 December 2026

The first s 4(2) respondent link conflated the actual complainant identity with the identity used by the respondent's domestic-relationship evidence. That would incorrectly force the respondent relationship to the child in a child-in-care case. The accepted s 1 respondent/complainant bridge instead binds the respondent's relationship to the primary complainant while preserving the child as the actual complainant. The s 4(2) record now has a separate `respondentRelationshipComplainantIdentity`; the complainant bridge requires it to equal `DVASection1ComplainantPrimaryPersonIdentity` for both complainant-recipient and s 4(3)-applicant-recipient branches. The applicant remains distinct from the complainant, and the underlying complainant evidence is still DVA-qualified.

The child-in-care regression uses child identity 90, primary complainant identity 10 and respondent identity 20. It demonstrates the correct separation rather than collapsing the identities. The generic section 4(2) direct-complainant fixture continues to use one identity for actual and primary complainant.

Additional code commits: `2ad1da4909a93acc11f3e92e623ecbf76f00ed3b`, `383cfb101026e0a38acb53b9165a5da5b471da47`, `ce200c88955eb7ef41d4b4498779b02fbefef54b`, `89a88c385272f5ecee669da2521bab0df23839e5`, `ebd2400f6e7faf45328fd8771713418229bb8c3d`, `91e0f0fa4502796ce758d565a1e11df103ab4d7f`, `0cf1b80f876f042264dc3cf423024cc60858d855`. Exact-head full CI pending at the time of this update.


### Proof and fixture follow-through — 29 December 2026

The first identity-refined CI run [52422532397](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52422532397) passed the Lean build but found a missing unfolding of the primary-person identity function in the s 4(2) subsection (3) applicant regression, along with proof tuple arity/orientation issues in the new generic projection. The import, tuple decomposition and equality orientations are corrected; the applicant regression now explicitly unfolds `DVASection1ComplainantPrimaryPersonIdentity`. Corrected code head: `25a484c6c15d7ca196a03d422bffa03d28c62974`. Exact-head full CI [52423017228](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52423017228) is running; not accepted until it passes.


### Final child-in-care regression unfolding — 29 December 2026

Run [52423017228](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52423017228) passed the full Lean build and failed one model-inventory example because the applicant-branch regression had not unfolded the child-in-care fixture and its primary complainant facts. The regression now unfolds `section4ChildInCareEvidence` and `section4PrimaryComplainant`, in addition to the primary-person identity function. Corrected code head: `3195948586de3fd176dab0113abdca00ea2a08a2`; exact-head full CI [52423205294](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52423205294) is queued.


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
