# Assistant corpus — independent legal-review protocol

**Workstream:** Optional browser-local Domestic Violence Act assistant  
**Applies to:** Candidate corpus records, source instruments and legal events  
**Current disposition:** Review pending; no independent sign-off is recorded.

## 1. Purpose and separation of duties

This protocol defines the legal acceptance step for a technically valid corpus. It does not itself certify any provision. The person who collated or implemented a record must not be the sole reviewer who approves it for operative-law use. A reviewer must be a suitably qualified South African legal practitioner or other reviewer whose relevant statutory expertise and independence are recorded.

Schema validation, exact-text comparison, Gazette page inspection, Lean proofs and green CI are evidence inputs; none is a substitute for independent legal judgment.

## 2. Review unit and required record

Review each immutable provision version and each legal event separately. The review record must contain:

| Field | Required content |
|---|---|
| Review ID | Stable unique identifier |
| Corpus/version ID | Exact corpus release and immutable provision-version ID |
| Logical provision | DVA section/subsection/paragraph |
| Reviewer | Name, professional qualification/role and relevant expertise |
| Independence | Confirmation that the reviewer did not prepare the record being approved; explain any relationship |
| Review date | ISO 8601 date |
| Sources inspected | Instrument title/number, Gazette number/date, printed page/paragraph and official URL |
| Text disposition | Exact text confirmed / discrepancy found / not reviewed |
| Instrument lineage | Enactment, amendment and substitution/insertion authority |
| Commencement | Authority, date, partial commencement rule, or explicit unknown/not established |
| Temporal interval | Effective-from/to and evidence for each boundary |
| Later history | Repeal, substitution, amendment, savings and transitional effects considered; unresolved search boundary stated |
| Interpretation notes | Material ambiguity, cross-reference, proviso, exception or dependency |
| Discrepancies | Description, source location, correction or unresolved disposition |
| Decision | approved, approved_with_limits, rejected or not_reviewed |
| Permitted use | Exact claims/queries the record may support; temporal and scope limits |
| Conditions | Required corrections, additional sources or follow-up date |
| Sign-off | Reviewer attestation and date |

A blank field is not a positive finding. Use unknown, not established or not applicable with a reason where appropriate.

## 3. Mandatory review sequence

1. Confirm the identity and authority of every source instrument from the official publication.
2. Inspect the relevant Gazette text and page image; do not rely solely on a transcription, search snippet or secondary consolidation.
3. Compare the provision wording, numbering, punctuation, provisos, exceptions and amendment markup with the candidate record.
4. Trace the provision from enactment through every identified amendment, substitution, insertion, repeal and transitional/savings rule.
5. Verify commencement from the actual commencement instrument. Publication of an amending Act is not proof that every provision commenced on publication.
6. Determine whether the effective interval is established. Do not infer an open-ended interval from a known start date.
7. Assess relevant later instruments and the stated search boundary. A bounded search must not be described as exhaustive.
8. Review cross-references and dependencies necessary to understand the provision, while keeping the initial assistant corpus within its approved DVA scope.
9. Record legal ambiguity and limits. Do not resolve an ambiguity by silently choosing a convenient interpretation.
10. Sign a decision for the exact immutable record reviewed. Any later text, source or temporal change invalidates that approval and requires re-review.

## 4. Decision semantics

- **approved:** source wording, authority and relevant temporal boundaries are sufficiently established for the explicitly stated permitted use.
- **approved_with_limits:** a narrow, explicit use is supported, but stated temporal, interpretive or source limitations prohibit broader claims.
- **rejected:** a material defect or unresolved conflict makes the record unsuitable for the proposed use.
- **not_reviewed:** no independent legal review has occurred. This is the current state of the seed tranche.

Approval of one provision does not certify the corpus as a whole. Corpus-level currentness requires review of the full relevant instrument history and an explicit verified-through date. If any effective boundary remains unknown, the corpus must not claim currentness for that record.

## 5. Candidate tranche register

The following are review queue entries, not completed reviews. The project-prepared [candidate provision history assessment](PROVISION_HISTORY_ASSESSMENT.md) assembles known instrument chronology and delegated-instrument dependencies; it is a research aid, not a review decision:

| Review ID | Candidate | Source-collation evidence | Commencement evidence | Current disposition |
|---|---|---|---|---|
| DVA-ASSIST-REV-2A | DVA s 2A | Act 14 of 2021, GG 45824, printed p. 18; source/sections-2a-2b-exact-gazette-collation.md | Proclamation R.117 of 2023, GG 48419; 14 April 2023 | not_reviewed; effective-to not established |
| DVA-ASSIST-REV-2B | DVA s 2B | Act 14 of 2021, GG 45824, printed p. 20; source/sections-2a-2b-exact-gazette-collation.md | Proclamation R.117 of 2023, GG 48419; 14 April 2023 | not_reviewed; effective-to not established |
| DVA-ASSIST-REV-3A | DVA s 3A | Act 14 of 2021, GG 45824, printed p. 22; source/section-3a-exact-gazette-collation.md | Proclamation R.117 of 2023, GG 48419; 14 April 2023 | not_reviewed; effective-to not established |

For each row, the source collation is evidence prepared by the project. It is not an independent review, a complete subsequent-amendment audit, or a currentness certificate.

## 6. Release gate

A candidate record may enter a public, operative-law corpus only after its review decision and permitted use are recorded and all required corrections are incorporated. A provisional educational/search fixture may be used for engineering tests only if its provisional status and temporal limits remain machine-visible and it cannot be mistaken for certified current law.

The initial seed currently declares currentness_certified=false and legal_review_status=not_independently_reviewed. Preserve those values until the relevant review and temporal evidence genuinely justify a change.

## 7. Reviewer record template

Copy this block once per immutable provision version:

~~~yaml
review_id:
corpus_version:
provision_version_id:
logical_provision:
reviewer_name:
reviewer_qualification:
relevant_expertise:
independence_confirmed: false
independence_notes:
review_date:
sources_inspected: []
text_disposition: not_reviewed
instrument_lineage:
commencement_finding:
effective_from_finding:
effective_to_finding:
later_history_and_search_boundary:
interpretation_notes:
discrepancies: []
decision: not_reviewed
permitted_use:
conditions: []
reviewer_attestation:
~~~
