# DVA section 12 — jurisdiction and nationwide enforceability

**Date:** 28 December 2026  
**Provision:** DVA s 12(1)–(3); subsections (1) and (2) substituted by Domestic Violence Amendment Act 14 of 2021, s 18  
**Primary wording:** `source/domestic-violence-act-116-of-1998.md`, section 12. The transcription records the amendment note and effective date of 14 April 2023.

## Statutory structure

- **s 12(1)(a):** jurisdiction where the complainant permanently or temporarily resides, studies, carries on business or is employed within the court's area.
- **s 12(1)(b):** the corresponding five connecting factors for the respondent.
- **s 12(1)(c):** jurisdiction where the cause of action arose.
- **Original s 12(1)(a)–(b):** complainant permanent/temporary residence, business or employment; respondent residence, business or employment. Original s 12(2) expressly removed a specific minimum period only for paragraph (a).
- **Substituted s 12(1)(a)–(b):** adds study for each party and states the respondent's residence as permanent or temporary. Substituted s 12(2) removes a specific minimum-period requirement for both paragraphs (a) and (b), not merely residence.
- **s 12(3):** a DVA protection order is enforceable throughout the Republic.

## Lean implementation

Added `DVAActOnly/Section12Jurisdiction.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model enumerates the eleven geographic bases (five complainant, five respondent and cause of action). It requires a court qualifying under the DVA's section 1 definition and at least one matching geographic basis. It does not import the referenced Magistrates' Courts Act; that qualification remains opaque in the section 1 court definition.

Residence durations are explicit data but are not consumed by the jurisdiction predicate. A theorem proves that replacing either party's residence duration, including with zero, leaves an otherwise qualifying jurisdiction result unchanged. The enforceability model records nationwide enforceability separately from territorial jurisdiction.

## Scope boundary

No external court jurisdiction rules, regulations, prescribed forms, case law or other instruments are imported.

## Verification

The first full build exposed a missing projection of the existential basis's allowed-version conjunct and an omitted unfolding of `DVASection12BasisAllowed` in the current residence fixture. Both are corrected at code head `fcec9c94c596a9f4f965a019d53ae126d51f908b`. Exact-head full CI is pending; this increment is not yet accepted.


## Historical/current text boundary — 28 December 2026

The active module now carries the jurisdiction date and distinguishes the original
and substituted wording. Before 14 April 2023, study is not an available
s 12(1)(a) or (b) connecting factor. From 14 April 2023, both complainant
and respondent study connections are admitted. The cause-of-action gateway
is independent and remains available in both versions.

The no-specific-minimum-period rule is separately versioned: the original
s 12(2) referred to the complainant connection in paragraph (a); substituted
s 12(2) applies to both party-connection paragraphs (a) and (b). It is not
modelled as a new positive minimum-period requirement for any connection
outside the express rule. The residence-duration invariance theorem remains
a statement about the current substituted version.
