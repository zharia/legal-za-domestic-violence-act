# B1 primary-source reconciliation — section 6

**Review date:** 24 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**Coverage:** DVA s 6  
**Status:** bounded Gazette source and hierarchy tranche reconciled; B2 semantic acceptance remains open.

## 1. Governing authority and version

Act 14 of 2021 s 11, GG 45824, substitutes the whole of DVA s 6, printed pp. 40 and 42. Proclamation R.117/2023, GG 48419, commenced this substitution on 14 April 2023. The existing `section-6-exact-gazette-collation.md` records the full replacement, page-image inspection and current transcription comparison; the existing `section-6-final-protection-order.md` and associated Lean code provide the separate model audit. This tranche reuses the targeted source evidence and reconciles the B1 hierarchy.

## 2. B1 source-unit hierarchy

The B1 register now marks 42 labelled source units in s 6 as primary-source reconciled.

- **s 6(1):** non-appearance on the s 5(3) return-date track. Paragraphs (a) and (b) are cumulative conditions: proper service and prima facie evidence of domestic violence. If satisfied, the court must issue a final order.
- **s 6(1A):** a separate non-appearance route on the s 5(4) return-date track. The court must proceed to hear the matter after proper service, consider prior s 5(1) evidence and further directed evidence (paragraphs (a) and (b)), and apply the balance-of-probabilities standard. Do not merge this with s 6(1)'s prima facie route.
- **s 6(2):** respondent appears to oppose an order. Paragraphs (a) and (b) are evidence-consideration duties; paragraph (c) is conditional on a dispute of fact. Its subparagraphs (i) and (ii) are distinct: discretionary adjournment on application to allow further evidence, and mandatory extension of the interim order.
- **s 6(2A):** non-appearance of complainant, or both parties, on the s 5(3) return date. Paragraph (a) requires extension of interim order and return date, with clerk notification to the complainant or, if both absent, both parties. Paragraph (b) separately permits discharge if the complainant fails to appear on the extended date. The nested (i)/(ii) identify notification recipients.
- **s 6(2B):** the corresponding non-appearance track on the s 5(4) return date. After due consideration of prior evidence, paragraph (a) permits either a new oral-evidence return date or discharge. Paragraph (b) requires clerk notification to the parties only where the new-date option is selected.
- **s 6(3)(a):** Magistrates' Courts Act 1944 ss 51A and 51C apply to a hearing under s 6(2). Paragraph (b) is a residual route where paragraph (a) does not apply; it requires an interests-of-justice basis and permits a court order restricting direct cross-examination by an unrepresented respondent. The two inner labels printed as (a) and (b) are children of outer s 6(3)(b), not siblings of s 6(3)(a). The duplicate lettering is enacted and preserved.
- **s 6(4):** after a hearing under subsection (2), a balance-of-probabilities finding that the respondent committed or is committing domestic violence requires a final order. This is distinct from s 6(1)'s prima facie non-appearance test and s 6(1A)'s separate no-appearance hearing route.
- **s 6(5)(a)–(b):** on issue of a final order, the court must direct service of the original on the respondent within 48 hours or as soon as reasonably possible, and service of a certified copy plus original warrant on the complainant. These are distinct recipient/document routes.
- **s 6(6)(a):** clerk must immediately forward certified copies of any protection order and warrant to the complainant's chosen police station. **s 6(6)(b)(i)–(iii):** separate repository capture objects: final order, warrant, and returns of service; under (iii), (aa) and (bb) distinguish respondent's original-order return from the complainant's copy/order-and-warrant return.
- **s 6(7)(a)–(b):** subject to ss 5C(3)(c) and 7(7)(b), paragraph (a) governs when the final order takes effect (service of existence and content on respondent); paragraph (b) governs continuing force until set aside and confirms that appeal does not automatically suspend execution. The cross-referenced qualifications must remain attached to the subsection.

## 3. Source/model boundary and temporal controls

- The s 5(3) and s 5(4) return-date tracks must remain distinct across s 6(1), (1A), (2A) and (2B).
- The court's evidential standards differ: prima facie evidence in s 6(1), balance of probabilities in s 6(1A) and s 6(4).
- The repository-capture duty in s 6(6)(b) is recorded as enacted statutory text. This does not establish that the separate s 6A repository provision has commenced or that a production repository is operational.
- Existing s 6 model work includes distinct s 6(2A)/(2B) clerk-notice pathways and return-date track association. This B1 source validation does not itself certify complete semantic coverage of all s 6 units, including service identity, evidence conditions, cross-examination safeguards, repository objects and s 6(7) qualifications.
- No Lean source changed and no new Lean CI was run for this documentation/register-only increment.

## 4. Disposition boundary

The s 6 B1 source-unit hierarchy is reconciled for the 42 labelled units. A1 remains globally open; B1's other units and B2 semantics remain incomplete. No independent South African legal opinion is claimed.

## 5. Primary authorities

- [Domestic Violence Amendment Act 14 of 2021, GG 45824](https://www.justice.gov.za/legislation/acts/2021-014.pdf), s 11, printed pp. 40 and 42.
- [Proclamation R.117 of 2023, GG 48419](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf).
- Existing source collation: `source/section-6-exact-gazette-collation.md`.
