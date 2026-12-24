# B1 primary-source reconciliation — section 15

**Review date:** 24 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**Provision:** Domestic Violence Act 116 of 1998, section 15, *Orders as to costs of service and directions*  
**Original source:** GG 19537, 2 December 1998, printed p. 18  
**Amendment:** Domestic Violence Amendment Act 14 of 2021, s 20, GG 45824, printed p. 54  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419  
**Existing collation:** `section-15-exact-gazette-collation.md`  
**Status:** B1 hierarchy and whole-section substitution reconciled for the current labelled units. The s 15(2)(c)–(d) internal cross-reference anomaly remains explicitly unresolved; B2 semantics and independent legal review are not closed.

## 1. Governing source and version boundary

Act 14/2021 s 20 substitutes s 15 in full, effective 14 April 2023. The current section's heading and both subsections belong to the substituted version. The prior original s 15 contained the discretionary conduct-based costs rule; the current section preserves a modified form of that rule in subsection (1) and adds the mandatory respondent-cost rule in subsection (2).

Accordingly, the original s 15 applies from 15 December 1999 through 13 April 2023; the substituted s 15 applies from 14 April 2023. No current subsection is to be treated as a retained fragment of the original s 15.

The exact Gazette collation records the omission of “only” from subsection (1), the complete new subsection (2), and the four enumerated cost categories. This note reuses that existing provision-level collation and its recorded page-image coverage; no fresh screenshot or blanket character-level comparison is claimed.

## 2. Statutory hierarchy and legal-effect classification

| B1 unit / source locator | Statutory parent | Legal-effect class | Disposition |
|---|---|---|---|
| Section component, current-text line 1852 | s 15 | Component heading / navigation only | Heading is changed by Act 14/2021 s 20; it is not a separate operative rule. |
| s 15(1), line 1854 | s 15 | Discretionary judicial power / costs order | Court may make a costs order against any party, having regard to relevant party conduct, if satisfied that the party acted frivolously, vexatiously or unreasonably. The word “only” from the original text is omitted in the substituted version. |
| s 15(2), line 1858 | s 15 | Mandatory judicial duty / costs order | Notwithstanding subsection (1), where a final protection order is issued under s 6, the court must order costs against the respondent in respect of the enumerated categories (a)–(d). |
| s 15(2)(a), line 1861 | s 15(2) | Mandatory cost head | Service of any process or documents. |
| s 15(2)(b), line 1863 | s 15(2) | Mandatory cost head / cross-reference | Obtaining information as contemplated in s 5B(1)(b). The literal reference and described operation align. |
| s 15(2)(c), line 1865 | s 15(2) | Mandatory cost head / anomalous cross-reference | Providing information referred to in s 5B(6). The literal enacted reference is preserved; s 5B(6)'s enacted subject matter is removal/disablement, not provision of information. |
| s 15(2)(d), line 1867 | s 15(2) | Mandatory cost head / anomalous cross-reference | Removal of, or disabling access to, electronic communication contemplated in s 5B(7). The literal enacted reference is preserved; s 5B(7)'s enacted subject matter is provider notification to the respondent. |

Paragraphs (a)–(d) are sibling cost heads beneath s 15(2). The “Notwithstanding subsection (1)” opening gives subsection (2) priority over the discretionary costs rule; the two subsections must not be merged into a single discretionary standard.

## 3. Amendment operation and anomaly boundary

Act 14/2021 s 20 substitutes the whole of s 15. It:
- changes the heading from the former generic costs heading to “Orders as to costs of service and directions”;
- omits “only” from the conduct-based discretionary rule in subsection (1); and
- adds a mandatory respondent-cost order triggered by the issue of a final protection order under s 6, covering four categories.

The enacted cross-references in s 15(2)(c) and (d) appear inconsistent with the subject matter of the referenced s 5B subsections:
- s 15(2)(c) refers to “providing” information under s 5B(6), while enacted s 5B(6) concerns removal/disablement orders; and
- s 15(2)(d) describes removal/disablement but refers to s 5B(7), whose enacted subject matter is respondent notification.

The exact collation and existing Lean source map preserve these literal references and record the mismatch. This B1 note does not transpose the references, infer legislative intent, or resolve the interpretive question. See U-076 and the anomaly record in `section-15-exact-gazette-collation.md`.

## 4. Existing Lean correspondence — not B2 closure

Existing model anchors include:
- discretionary s 15(1) costs rule: `Section15DiscretionaryCostsFacts` and its permission predicate;
- mandatory s 15(2) rule and four heads: `Section15MandatoryFinalOrderCosts`, `Section15MandatoryCostsDuty`, `Section15MandatoryCostHead` and associated predicates;
- respondent identity continuity: `Section15MandatoryCostsRespondentLink`;
- literal cross-reference and described-operation separation: `Section15CostHeadLiteralCrossReference`, `Section15CostHeadDescribedOperation`, `Section5BSubsectionEnactedOperation` and `Section15CostHeadReferenceMatchesDescribedOperation`.

These are candidate semantic consumers. The B1 source hierarchy does not settle the factual assessment of costs, the legal consequence of the anomalous cross-references, or all event/recipient identity conditions. The cross-reference anomaly must remain visible in both the source and model records.

## 5. Acceptance and remaining boundary

- [x] Confirm whole-section substitution by Act 14/2021 s 20.
- [x] Preserve the 14 April 2023 effective boundary.
- [x] Distinguish discretionary s 15(1) from mandatory s 15(2).
- [x] Reconcile the four sibling mandatory cost heads.
- [x] Preserve literal s 5B(6)/(7) references and record the subject-matter mismatch without correction.
- [x] Link B1 units to existing Lean candidates without claiming B2 closure.
- [ ] Resolve U-076 only through authoritative legal analysis; do not silently transpose references.
- [ ] Complete B2 semantic assessment of AR-071–074, including costs-event, final-order and recipient conditions.
- [ ] Complete remaining A1 source-currency/discrepancy work and the full B1 register.
- [ ] Obtain independent South African legal review.

**No Lean code changed in this source tranche.**

## 6. Primary authorities

- Original Act 116 of 1998, GG 19537, 2 December 1998, printed p. 18: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf
- Act 14 of 2021, GG 45824, s 20, printed p. 54: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023, GG 48419, 14 April 2023: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf
- Exact collation and discrepancy record: `section-15-exact-gazette-collation.md`.
