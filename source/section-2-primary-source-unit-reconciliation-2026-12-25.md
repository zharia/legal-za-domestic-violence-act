# Section 2 — primary-source unit and version reconciliation

**Date:** 25 December 2026  
**Status:** bounded source-unit reconciliation complete; semantic model already exists; independent legal review remains open.

## Controlling text and amendment operation

The principal Act is the Domestic Violence Act 116 of 1998, GG 19537. The exact original wording, Act 14/2021 substitution markup and current transcription have already been collated in `source/section-2-exact-gazette-collation.md`, using the original Gazette (GG 19537, printed p. 6) and amending Gazette (GG 45824, printed p. 18). This note is the B1 hierarchy/legal-effect disposition layered on that A1 collation; it does not repeat or supersede it. Section 2 is a single unnumbered operative opening clause followed by paragraphs (a), (b) and (c). The opening clause identifies the duty-holder and the temporal/incident trigger; it is not a separate subsection.

The later amendment operation is precisely limited. Section 3 of the Domestic Violence Amendment Act 14 of 2021 amends DVA section 2 **by substituting paragraph (c)**. It does not substitute the whole section and does not amend paragraphs (a) or (b). The amendment's general commencement is 14 April 2023 under Proclamation R.117 of 2023. The effective version is therefore:

- From commencement of the principal Act on 15 December 1999 until 13 April 2023: original section 2, including original paragraphs (a)–(c).
- From 14 April 2023: the retained opening clause and paragraphs (a)–(b), together with Act 14/2021's substituted paragraph (c).

The official Department of Justice consolidation identifies the paragraph (c) substitution and reproduces the current section 2. Act 14/2021, section 3, expressly identifies the operation as a substitution for paragraph (c), not a section-wide replacement.

## Operative unit hierarchy

| Stable B1 unit | Legal unit | Operative content | Source/version disposition |
|---|---|---|---|
| `DVA:s-2:trigger` | Unnumbered opening clause | Any SAPS member; at the scene or as soon thereafter as reasonably possible, or when the incident is reported | Retained principal-Act text; no later amendment to this clause identified in the bounded five-Act corpus |
| `DVA:s-2:a` | s 2(a) | Assistance required in the circumstances, expressly including shelter assistance/arrangements and medical treatment | Retained principal-Act text; no later amendment identified in the bounded corpus |
| `DVA:s-2:b` | s 2(b) | Where reasonably possible, hand the prescribed-information notice in the complainant's chosen official language | Retained principal-Act text; no later amendment identified in the bounded corpus |
| `DVA:s-2:c` | s 2(c) | Where reasonably possible, explain the notice in the prescribed manner, including Act remedies and the right to lodge a criminal complaint if applicable | Substituted by Act 14/2021 s 3; effective 14 April 2023 |

The three paragraphs are siblings under the opening clause. The two “reasonably possible” qualifications apply separately to paragraphs (b) and (c); they do not qualify or excuse the paragraph (a) assistance duty. The temporal phrase in the opening clause governs the response context for the section as a whole.

## Semantic crosswalk

The existing `Section2AssistanceAssessment` model in `DomesticViolence/Model.lean` represents the response-timing and assistance duties, the two independently qualified notice/explanation routes, and the content requirements for the notice and explanation. The reasonableness assessments are attributed to the competent SAPS member; `EvidenceBacked` is kept separate from the compliance predicate.

Existing proofs/regressions recorded for AR-001 include:
- `section2_compliance_requires_notice_assessment_made`;
- `section2_compliance_requires_explanation_assessment_made`;
- `section2_assistance_duty_is_not_excused_by_notice_impossibility`;
- `section2_notice_conditionally_requires_preferred_language`; and
- `section2_explanation_conditionally_covers_remedies_and_complaint_right`.

This reconciliation confirms source hierarchy and the paragraph (c) temporal overlay. It does not claim that a Lean predicate proves a real-world officer acted, that an assessment was reasonable as a matter of evidence, or that prescribed notice content/manner has been independently reconciled to every applicable regulation and form. Those remain separate evidence and delegated-instrument obligations.

## Primary authorities

- Domestic Violence Act 116 of 1998, GG 19537, printed p. 6: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf
- Existing exact source collation: `source/section-2-exact-gazette-collation.md`.
- Domestic Violence Amendment Act 14 of 2021, GG 45824, section 3, printed folio 18: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023, GG 48419, 14 April 2023: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf

## Remaining boundaries

- Reconcile the prescribed notice's current content and delivery manner against the operative regulations and form, rather than treating the statutory cross-reference as self-defining.
- Retain any issue about the objective/legal standard for “reasonably possible” for independent legal review; the model's attributed assessment is a representation, not a judicial conclusion.
- No whole-Act B1 or A1 closure is implied by this bounded section 2 result.
