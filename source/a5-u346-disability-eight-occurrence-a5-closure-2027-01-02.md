# U-346 — disability eight-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition of “disability”.

## 1. Exact occurrence inventory

The A5 secondary index records eight literal occurrences:

| Locator | Context | DVA-only disposition |
|---:|---|---|
| 119 | s 1 “care giver” definition | The care-recipient class includes a person with a disability; `DVASection1CareGiverQualifies` consumes the DVA protected-person status and same-recipient identity. |
| 190 | s 1 “disability” definition | The unnumbered definition parent; `DVASection1DisabilityQualifies` implements the three cumulative limbs. |
| 328 | s 7(4)(b) emergency monetary relief | A person with a disability is one permitted beneficiary class; `DVAActOnly/EmergencyMonetaryRelief.lean` binds the beneficiary identity and DVA protected-person evidence. |
| 637 | s 2A(2) functionary reporting | The protected-person class in the reporting trigger; `DVASection2AProtectedPersonEvidenceLinked` binds the subject identity and DVA status evidence. |
| 671 | s 2B(1)–(4) reporting | The disability variant is covered by the generic `DVASection2BProtectedPersonEvidenceLinked` union: it binds the protected-person identity and requires `DVASection1ProtectedPersonFactsQualifies`, whose `.personWithDisability` branch delegates to `DVASection1DisabilityQualifies`. This is not a separate disability-only field, but it is an operative consumer. |
| 2036 | s 18B(2)(a) minimum directive topic | Class-level service topic for a complainant who is a child, person with a disability or older person. The directive model requires the topic; it does not assert an individual clinical assessment. |
| 2040 | s 18B(2)(b) minimum directive topic | Class-level functionary-treatment topic for those protected-person classes; the directive requirement is distinct from individual disability evidence. |
| 2082 | s 19(1)(c) legal-aid regulation-making subject | A candidate-recipient class; `DVASection19LegalAidDisabilityRecipientQualifies` binds the recipient identity and requires the corrected DVA disability predicate. |

The line numbers are locators in the current consolidated transcription. The B1/B2 source reconciliation and exact Act 14/2021 s 2 collation establish the statutory wording.

## 2. Definition and predicate

The canonical parent source unit is `DVA:s1-def:L182:disability`. The definition is one unnumbered parent. Its six impairment domains—physical, sensory, communication, intellectual, mental and psychological—are alternatives, not invented paragraph children.

The active predicate is `DVASection1DisabilityQualifies` in `DVAActOnly/Definitions.lean`. It requires all three cumulative limbs:
1. limitation severity is moderate OR severe;
2. the person has a limitation of function or daily activities; and
3. the impairment causes that limitation.

No external disability classification or diagnosis is imported.

## 3. Consumer completeness

The eight literal occurrences are covered by individual-evidence consumers and class-level directive topics:

- **Individual, identity-bound consumers:** s 1 care-giver/care-recipient; s 2A reporting; s 2B reporting through the generic protected-person status union; s 7(4) emergency monetary relief; and s 19(1)(c) candidate legal-aid recipient.
- **Class-level directive consumers:** s 18B(2)(a) service provision and s 18B(2)(b) functionary treatment. These are aggregate minimum directive topics, not individual disability determinations.

The six impairment domains remain alternatives within the definition. The moderate/severe threshold, functional limitation and impairment causation are cumulative. Positive and negative regressions reject mild severity, absent functional limitation and absent causation. Identity-bound consumers reject mismatched status-evidence identities.

## 4. Primary-source and implementation evidence

- `source/b1-b2-primary-source-reconciliation-section-1-disability-2026-12-25.md`: current wording, hierarchy, semantic requirements and DVA-only consumers.
- `source/dva-section1-disability-act-only-consumer-2026-12-29.md`: corrected predicate and operative consumers.
- `source/stage1-section1-disability-source-unit-2027-01-02.md`: canonical parent source-unit mapping and exact six-domain image.
- `source/stage1-section1-complainant-court-director-general-disability-semantic-tranche-2027-01-02.md`: U-323 semantic acceptance.
- `DVAActOnly/Definitions.lean`, `CareGiver.lean`, `Reporting.lean`, `ReportingProtection.lean`, `EmergencyMonetaryRelief.lean`, `Section18BDirectives.lean` and `Section19Regulations.lean`: active consumer implementation.

Documentation-synchronised exact-head CI [53306979680](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306979680) passed for the U-320–U-323 semantic tranche, including full Lean build and executable model inventory. The latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) also passed.

## 5. A5 acceptance

- [x] All eight literal occurrences assigned to exact statutory contexts.
- [x] Definition parent and six impairment domains reconciled to the current DVA text.
- [x] Three cumulative qualification limbs formalised and tested.
- [x] Care-giver, s 2A, s 2B, s 7(4), s 18B and s 19 consumer paths classified.
- [x] s 2B generic protected-person union's disability branch made explicit in the A5 disposition.
- [x] s 18B class-level directive topics distinguished from individual disability evidence.
- [x] Positive/negative regressions and exact-head full CI evidence recorded.

**Accounting:** U-346 closes the bounded A5 “disability” term. The accepted-term count advances from **29/52 to 30/52**, and the remaining queue decreases from **23/52 to 22/52**. The global source/effective-interval ledger and independent Act-wide legal review remain separate.
