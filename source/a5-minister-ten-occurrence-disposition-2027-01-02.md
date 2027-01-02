# A5 — Minister ten-occurrence disposition (U-301)

**Date:** 2 January 2027  
**Status:** source-first occurrence classification complete; documentation-synchronised CI pending  
**Scope:** DVA section 1 defined “Minister” and every literal occurrence in the current consolidated Act transcription.

## Source and counting method

The current consolidated Act text in `source/domestic-violence-act-116-of-1998.md` contains exactly ten capitalised literal occurrences of “Minister” at lines 456, 629, 1206, 1715, 1956, 2008, 2070, 2087, 2122 and 2127. This count is reproduced by a direct exact-string scan of that file. The secondary occurrence index `source/a5-secondary-consolidation-literal-occurrence-index-2027-01-02.md` independently records the same ten locations; it is a locator only, not authority.

The definition wording is collated against Act 14 of 2021, section 2, GG 45824, printed pages 14 and 16 in `source/section-1-new-definitions-minister-through-sexual-harassment-exact-collation.md`. Operative section text and amendment/source treatment are recorded in the section-specific primary-source notes referenced below. No external appointment law, Gazette instrument content, tariff amount, prosecution-policy instrument or regulation is imported.

## Per-occurrence disposition

| Current transcription line | Statutory location | Classification | Active DVA-only consumer / evidence |
|---:|---|---|---|
| 456 | s 1(1), definition of “Minister” | Definition occurrence; not an operative consumer | `DVASection1MinisterFacts` and `DVASection1MinisterQualifies` in `DVAActOnly/Minister.lean`; Cabinet-member status AND responsibility for administration of justice. Identity retained in the facts record. |
| 629 | s 2A(1) | Operative designation power; two statutory designation alternatives | `DVASection2A1MinisterDesignationLinkQualifies` in `DVAActOnly/Section2AMinisterDesignationLink.lean`; same defined/designating Minister identity, Gazette notice, same designated person and qualifying s 1 functionary route. |
| 1206 | s 5B(9) | Operative tariff-prescription duty | `DVASection5B9MinisterTariffNoticeQualifies` in `DVAActOnly/MinisterConsumers.lean`; same issuer identity, Gazette publication, DVA service-provider qualification and reasonable tariffs for all three statutory compensation purposes. Amounts and notice content remain opaque. |
| 1715 | s 9(3)(b)(i) | Operative weapon-value determination reference | `DVASection9MinisterWeaponValueReferenceQualifies`; same determination issuer, Gazette determination, qualifying weapon, same seized-weapon identity and court opinion about value. Amount and notice content remain opaque. |
| 1956 | s 18(2) | Operative consultation participant | `DVASection18MinisterConsultationQualifies` and `DVASection18CompleteConsultationFacts`; defined Minister and same consultee identity, with the DPP consultation set, policy determination and directive issuance conditions. NDPP qualification remains opaque. |
| 2008 | s 18A(2) | Operative parliamentary-submission duty for directives | `DVASection18ADirectiveEventCompliant` in `DVAActOnly/Section18ADirectives.lean`; defined Minister qualification and equality between the defined Minister identity and submitting Minister identity. Section 18A commencement remains a separate source hold. |
| 2070 | s 19(1), opening words | Operative discretionary regulation-making power | `DVASection19MinisterMayExerciseRegulationPower` in `DVAActOnly/MinisterConsumers.lean`; the exercising Minister must satisfy the definition and match the facts identity. The power remains discretionary. |
| 2087 | s 19(1)(e) | Operative residual subject-matter limb within the same regulation-making power | `DVASection19RegulationSubject.otherNecessaryOrExpedientMatter` in `DVAActOnly/Section19Regulations.lean` preserves the distinct statutory subject-matter limb. It is not a second officeholder or a separate regulation-making power; the same defined-Minister actor/identity applies. |
| 2122 | s 19A(2)(a) | Operative submission duty for necessary/required regulations | `DVASection19A2SubmissionDutySatisfied`; defined Minister and same reporting-Minister identity, conditional submission to Parliament within 12 months. The statutory necessity/requirement condition remains an explicit input. |
| 2127 | s 19A(2)(b) | Operative failure-and-reasons reporting duty | `DVASection19A2FailureReportingDutySatisfied`; same defined Minister identity, failure report by the end of the following month and subsequent reports only at Parliament-determined intervals. Failure reporting does not cure late submission; submission and failure-reporting duties remain separate. |

## Proof/test and core reachability

- The base predicate has one positive and two independent negative examples: failure of Cabinet-member status and failure of justice-administration responsibility are each rejected.
- The s 2A(1) bridge has positive and negative identity/qualification/Gazette/designated-person regressions.
- The s 5B(9), s 9(3)(b)(i), s 18(2), s 19(1) and s 19A(2) consumer wrappers expose extraction theorems and positive/negative examples in `MinisterConsumers.lean`; s 18A exposes the defined-Minister and same-submitter identity conditions in `Section18ADirectives.lean`.
- The s 19(1)(e) subject-matter alternative is separately included in the six-item `dvaSection19RegulationSubjects` inventory and duplicate-free/count proofs.
- The modules are integrated through `DomesticViolenceActCore.lean` and the executable inventory. Exact-head full CI [53298290000](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53298290000) passed at code head `3f2dc781afb837beecd9dca10f8b78e79c11e4f8`, including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory.

## Quantified disposition and limits

**10/10 literal occurrences classified (100% for this term); 9/9 operative occurrences linked to active DVA-only consumers (100% for this term).** This is one of 52 A5 candidate terms and does not establish a global A5 numerator or close Stage 1 across 720 source units. Source/version and effective-interval reconciliation remains under A1/B1; independent legal review remains separate.

## Related source records

- `source/dva-section1-minister-2026-12-28.md`
- `source/dva-section1-minister-consumers-2026-12-28.md`
- `source/dva-section2a1-minister-designation-link-2026-12-28.md`
- `source/dva-section18-2-dpp-consultation-coverage-2026-12-28.md`
- `source/dva-section18a-clerk-directives-2026-12-28.md`
- `source/dva-section19-regulations-2026-12-28.md`
- `source/dva-section19a-parliamentary-deadlines-2026-12-28.md`
- `source/dva-section5b8-10-provider-register-tariffs-costs-2026-12-28.md`
- `source/dva-section9-weapon-seizure-2026-12-28.md`

