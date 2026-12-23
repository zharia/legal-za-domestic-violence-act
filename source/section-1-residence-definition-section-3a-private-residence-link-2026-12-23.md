# Section 1 “residence” — section 3A private-residence entry link

**Date:** 23 December 2026  
**Source:** DVA s 1(1) definition of “residence”; s 3A inserted by Domestic Violence Amendment Act 14 of 2021 s 6, Government Gazette 45824, 28 January 2022, printed p. 22; commencement 14 April 2023 under Proclamation R.117 of 2023, Government Gazette 48419. Exact enacted wording and provision-level analysis: `source/section-3a-exact-gazette-collation.md`.  
**Lean:** `ArrestAndEntry.lean` — `Section3APrivateResidenceEvidence`, `Section3APrivateResidenceEvidenceCompliant`, `Section3APrivateResidenceDefinitionLink`, `Section3APrivateResidenceDefinitionLinkedCompliant`; `Verification.lean` — positive, missing-evidence and non-private-place regressions.  
**Status:** exact-head CI passed in run [51413162856](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51413162856), tested commit `acf50d8bdafb639f3da43ac16dd9e19bc4af018a` (which includes code head `1feef6ca12de90a846d67357f8512138b882d2d4`).

## 1. Preserve the statutory distinction

Section 3A(1) authorises entry into “any private residence”. The section 1 definition is for “residence”, not a declaration that every defined residence is private. The model therefore does not collapse those expressions.

The evidence record requires three separate facts:
1. the place satisfies the section 1 definition — use as a place of residence by a natural person;
2. the place is, on the evidence, a private residence; and
3. the person who may furnish information about the alleged offence is at that same evidenced place.

The model intentionally does not derive private character from the residence category alone. It also does not turn the section 3A power into a general search or entry power.

## 2. Definition-linked gateway

`Section3APrivateResidenceEvidence` binds one `Residence` record to the private-character and information-holder facts. `Section3APrivateResidenceDefinitionLinkedCompliant` requires the existing conjunctive `Section3AMayEnter` gateway plus that evidence. The existing SAPS qualification/identity link and subsection (2) entry-procedure model remain separately operative.

## 3. Regression coverage

- Positive: a house used as a natural person's residence, established as private, with the potential information-holder at that place.
- Negative: no private-residence evidence, even where the base section 3A facts are otherwise satisfied.
- Negative: a defined residence is not enough where the separate private-residence fact is false.

This is a narrow definition/consumer join, not a replacement for the full section 3A model. The full statutory gateway remains: report received; alleged offence contains physical-violence element; incident is domestic violence; reasonable suspicion is by an SAPS member; information-holder may furnish information at a private residence; warrantless entry; and purpose confined to interrogation and obtaining a statement. Section 3A(2) continues to require audible demand and notice of purpose, and limits force to the statutory refusal/resistance and reasonable-necessity conditions.

## 4. Remaining work

This closes only the identified section 3A private-residence consumer join. The A5 definition-use reconciliation remains open for the other defined terms and all other uses. The B1 source-unit join, B2 element/exception/version reconciliation, A1/A3 source and commencement reconciliation, and independent South African legal review remain outstanding.
