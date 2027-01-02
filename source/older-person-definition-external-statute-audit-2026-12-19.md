> **SCOPE QUARANTINE — OUTSIDE THIS PROJECT'S LEGAL CORPUS.** This historical document discusses the Older Persons Act and external commencement material. It is retained only as provenance of an earlier out-of-scope investigation; none of its external legal propositions, thresholds, amendment dates or status claims may be used as DVA authority, model input, acceptance evidence or completion criteria. For this DVA-only project, the DVA reference to “older person” is represented as an opaque external qualification. No Older Persons Act definition or age threshold is imported.

# Older-person definition — external statutory dependency audit

**Audit date:** 19 December 2026  
**DVA dependency:** Domestic Violence Act 116 of 1998, s 1(1) and provisions using “older person”.  
**External source:** Older Persons Act 13 of 2006, s 1.

## Operative definition

The DVA does not restate an age threshold for “older person”. The current definition is supplied by s 1 of the Older Persons Act 13 of 2006:
- a male aged 65 years or older; or
- a female aged 60 years or older.

The threshold is inclusive at the specified age.

## 2025 amendment and commencement

The Older Persons Amendment Act 1 of 2025 was assented to on 3 November 2025 and published in GG 53641 on 6 November 2025. Section 1(h) of that amending Act substitutes the definition of “older person” with a gender-neutral threshold of 60 years or older.

The South African Government's official Act page lists the Older Persons Amendment Act 1 of 2025 as “To be proclaimed”. Accordingly, the amended definition is not applied in the DVA model until an actual commencement proclamation is verified. The operative age thresholds remain 65 for males and 60 for females as at this audit date.

Official sources:
- Older Persons Act 13 of 2006: https://www.justice.gov.za/legislation/acts/2006-013_olderpersons.pdf
- Older Persons Amendment Act 1 of 2025: https://www.gov.za/documents/acts/older-persons-amendment-act-1-2025-english-sesotho-06-nov-2025
- Government status page: https://www.gov.za/documents/older-persons-act

## Lean implementation

Model.lean defines OlderPersonStatutoryCategory and olderPersonAgeDetermination. It returns:
- true/false for the two categories addressed by the operative definition;
- none for a category not specified by that definition, rather than inventing an age rule.

The model includes threshold regressions:
- male 65 qualifies; male 64 does not;
- female 60 qualifies; female 59 does not;
- a category not specified by the current text remains undetermined.

The amendment's gender-neutral age-60 definition is not substituted into the current predicate because the official status page still lists the 2025 amendment as awaiting proclamation. This status must be rechecked against future Gazette commencement notices.

## Limits

The formal model preserves the text's male/female categories and deliberately does not resolve how the current statutory wording applies to persons outside those categories. That is a legal-interpretation issue, not a licence to invent a third threshold. The model also does not determine a person's age or the legally relevant date at which age is assessed; those are case facts.


## DVA elder-abuse incorporation update — 25 December 2026

The DVA s 1 definition of “elder abuse” expressly incorporates Older Persons Act s 30(2), and separately requires the abuse to occur within a domestic relationship. The model now decomposes s 30(2)'s conduct/omission, expected-trust and harm/distress-or-likely-harm elements. Older Persons Amendment Act 1 of 2025 s 18(a) substitutes s 30(3), but is not applied before commencement; the s 1(h) age-definition substitution is likewise not applied before commencement. See `source/b1-primary-source-reconciliation-section-1-elder-abuse-2026-12-25.md`.
