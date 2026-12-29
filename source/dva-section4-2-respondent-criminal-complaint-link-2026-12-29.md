# DVA section 4(2)(b) — clerk information and defined respondent link

**Date:** 29 December 2026  
**DVA anchors:** s 1(1), definition of “respondent”; s 4(2)(b), as substituted by Act 14 of 2021, s 7, GG 45824, effective 14 April 2023. Enacted wording is recorded in `source/domestic-violence-act-116-of-1998.md` and the section 4 collation.

## Source-first finding

Section 4(2) requires the clerk, where the complainant or s 4(3) applicant is unrepresented, to inform that person of the available DVA relief and, if a criminal offence has been committed by the respondent, the right to lodge a criminal complaint against the respondent.

The prior clerk-information model represented the offence-trigger and information duty but did not carry the DVA-defined respondent. This left the criminal-offence proposition unbound to the respondent identity and complainant relationship in the application.

## Act-only correction

`DVAActOnly/ClerkConsumers.lean` now carries `respondentIdentity` and `respondentFacts` in `DVASection4ClerkInformationFacts`. The duty requires:

- the respondent facts to satisfy the DVA section 1 respondent definition;
- the respondent's identity to equal the respondent named in the clerk-information record; and
- the respondent's complainant identity to equal the complainant named in the same record.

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
