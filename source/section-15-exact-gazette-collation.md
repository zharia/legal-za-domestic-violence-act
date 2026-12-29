> **Binding scope correction — 29 December 2026:** This is a DVA text/source collation record. Any commencement date or interval below that depends on a proclamation or other non-amending instrument is superseded and must be treated as unresolved under `docs/DVA_SCOPE_MANDATE.md`. The permitted Act/amending-Act text operation remains in scope; external instruments and dates are not used. See `source/dva-provision-version-interval-register.md` for the controlling text-version treatment.

# DVA section 15 exact Gazette collation

**Status:** bounded whole-section substitution collation completed; A1 remains open.

## Source and version

- Principal Act: Domestic Violence Act 116 of 1998, section 15.
- Amendment: Domestic Violence Amendment Act 14 of 2021, GG 45824, section 20, printed folio 54.
- Commencement: effective interval not established within the permitted Act/amending-Act corpus. Proclamation R.117 is a non-amending commencement instrument excluded by the binding source mandate; no date derived from it is used.
- Operation: section 20 substitutes section 15 of the principal Act in full.

## Enacted replacement text

> **Orders as to costs of service and directions**
>
> **15.** (1) The court may, having regard to the conduct of the parties as far as it may be relevant, make an order as to costs against any party if it is satisfied that such party has acted frivolously, vexatiously or unreasonably.
>
> (2) Notwithstanding subsection (1), the court must where a final protection order is issued in terms of section 6, make an order as to costs against the respondent in respect of the—
>
> (a) service of any process or documents;
>
> (b) obtaining of information as contemplated in section 5B(1)(b);
>
> (c) providing of the information referred to in section 5B(6); or
>
> (d) removal of, or disabling of access to, electronic communication contemplated in section 5B(7).

## Amendment operations and legal-text distinctions

1. Section 15 is substituted in full; this is not merely an amendment to subsection (1).
2. The heading changes from “[Costs]” to “Orders as to costs of service and directions”.
3. In subsection (1), the word “only” is omitted. The operative text therefore reads “The court may, having regard to the conduct of the parties...”. The remaining stated threshold is that the court is satisfied that the party acted frivolously, vexatiously or unreasonably.
4. Subsection (2) imposes a mandatory costs order against the respondent where a final protection order is issued under section 6, in respect of the four enumerated categories: service of process/documents; obtaining information under section 5B(1)(b); providing information under section 5B(6); and removal of or disabling access to electronic communication under section 5B(7).
5. The mandatory subsection (2) rule is expressly introduced by “Notwithstanding subsection (1)”. It is not reducible to the discretionary, conduct-based rule in subsection (1).
6. The cross-references to section 5B are retained as enacted. This collation does not determine the factual application or recoverability/quantification of any particular cost.

## Working-text reconciliation

The working consolidated text in `source/domestic-violence-act-116-of-1998.md` contains the substituted heading and both subsections. It omits “[only]” from subsection (1), preserves the conduct-based threshold, and reproduces the mandatory respondent-cost order and all four section 5B/service categories in subsection (2). The operative wording matches the Gazette replacement in this bounded comparison. No transcription correction was required.

## Page-image evidence and limits

The A1 Gazette page-image coverage register already records printed folio 54 as visually inspected within the complete Act 14/2021 ss 9–18 sequence. This collation relies on that existing register entry and the official Gazette text; it does not claim a new screenshot or fresh image inspection.

This is a bounded whole-section substitution collation, not a complete token-level redline of every retained provision in the principal Act. It does not decide the exercise of the court's discretion under subsection (1), the application of mandatory subsection (2) to particular facts, or the assessment of costs.

## Authorities

- Act 14 of 2021, GG 45824, s 20, printed p. 54: https://www.justice.gov.za/legislation/acts/2021-014.pdf#page=27
- Proclamation R.117 of 2023, GG 48419, 14 April 2023: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf
- South African Government Act record: https://www.gov.za/documents/acts/domestic-violence-amendment-act-14-2021-english-afrikaans-28-jan-2022


## Section 15(2) respondent identity link — 23 December 2026

The mandatory respondent costs order is now correlated to the respondent named in the final protection order through `Section15MandatoryCostsRespondentLink`. When a final order is issued, the costs-order recipient identity must match. Positive, wrong-respondent and missing-identity regressions passed exact-head CI [51417201081](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51417201081). The four cost-head trigger/inclusion rules remain unchanged. Detailed note: `source/section-15-mandatory-costs-respondent-identity-link-2026-12-23.md`.


## Internal cross-reference anomaly — section 15(2) to section 5B — 23 December 2026

The enacted text of DVA s 15(2), substituted by Act 14 of 2021 s 20, refers in paragraph (c) to “providing of the information referred to in section 5B(6)” and in paragraph (d) to removal/disabling access “contemplated in section 5B(7)”. The same amending Act, in s 10, inserts the section 5B sequence in which:
- s 5B(6) is the protection-order-triggered order to the provider to remove or disable access; and
- s 5B(7) is the provider's 48-hour electronic notification to the respondent.

The two s 15(2) references therefore appear inconsistent with the subject matter of the referenced s 5B subsections: paragraph (c)'s “providing information” appears to point to the s 5B(7) notification duty, while paragraph (d)'s removal/disabling description appears to point to s 5B(6)(a). Both cross-references are reproduced as enacted in Act 14/2021 s 20; the model retains the literal _6ReferencedCosts and _7ReferencedCosts fields and does not silently transpose them.

## Formalised literal-reference and enacted-operation map — 23 December 2026

The Lean model now represents the cost-head text, the literal enacted cross-reference and the enacted subject matter of each referenced s 5B subsection as separate typed values:
- s 15(2)(b) retains its s 5B(1)(b) reference and the information-provision operation matches;
- s 15(2)(c) retains its s 5B(6) reference and its textual description of providing information, while the enacted s 5B(6) operation is removal/disabling;
- s 15(2)(d) retains its s 5B(7) reference and its textual description of removal/disabling, while the enacted s 5B(7) operation is respondent notification.

Lean declarations: `Section15MandatoryCostHead`, `Section5BSubsectionReference`, `Section5BSubsectionOperation`, `Section15CostHeadLiteralCrossReference`, `Section15CostHeadDescribedOperation`, `Section5BSubsectionEnactedOperation`, and `Section15CostHeadReferenceMatchesDescribedOperation`. Positive/negative proofs establish the s 15(2)(b) match and the two s 15(2)(c)–(d) mismatches. The model records the anomaly without selecting a corrected cross-reference, inferring the intended legal effect, or altering the existing literal cost-head fields.

## Lean cross-reference map — 23 December 2026

The formalisation now separates:
- the four s 15(2) cost heads;
- the literal subsection reference enacted for each head; and
- the operation actually described by the referenced s 5B subsection.

The map records s 15(2)(b) → s 5B(1)(b) as information provision, s 15(2)(c) → s 5B(6) as a textual information-provision head pointing to the enacted removal/disabling operation, and s 15(2)(d) → s 5B(7) as a textual removal/disabling head pointing to the enacted respondent-notification operation. It does not decide whether the legislature intended the references to be transposed or whether any judicial interpretive correction is available.

Lean declarations: `Section15MandatoryCostHead`, `Section5BSubsectionReference`, `Section5BSubsectionOperation`, `Section15CostHeadLiteralCrossReference`, `Section15CostHeadDescribedOperation`, `Section5BSubsectionEnactedOperation`, `Section15CostHeadReferenceMatchesDescribedOperation`. Positive/negative theorem and Verification examples establish the literal references, the enacted s 5B operation mapping, the two mismatches and the s 15(2)(b) match. Verified code head: `61acc0186521cf6ff40fbd6fa0b7c892c19b89e6`; exact-head full CI [run 51440747392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51440747392) passed, including pinned Lean toolchain, full build, proof-hole scan and executable model inventory.

**Disposition:** source discrepancy recorded; legal interpretation/correction is unresolved. Do not alter the enacted transcription or assume that a court may correct the cross-reference without an authoritative legal basis. See U-076 in docs/UNRESOLVED_ISSUES.md.

**Primary sources:** Act 14 of 2021, s 10 (insertion of s 5B) and s 20 (substitution of s 15), Government Gazette 45824, printed pp. 34–38 and 54: https://www.justice.gov.za/legislation/acts/2021-014.pdf#page=19 and https://www.justice.gov.za/legislation/acts/2021-014.pdf#page=27. The current Justice consolidation reproduces the same s 15 references and the s 5B subsection sequence: https://www.justice.gov.za/legislation/acts/1998-116.pdf.


**Exact-head verification of section 15 source anomaly disposition:** the literal-reference preservation comment in `ProceedingsAndCosts.lean` passed the full exact-head workflow [51418489028](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51418489028). This verifies compilation and regressions; it does not resolve the legal interpretation in U-076.
