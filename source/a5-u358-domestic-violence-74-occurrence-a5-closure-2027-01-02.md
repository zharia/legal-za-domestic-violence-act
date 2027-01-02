# U-358 — domestic violence 74-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “domestic violence”; all current DVA uses and the Act-title references in the comparison transcription.

## 1. Exact occurrence accounting

The A5 secondary index records **74** literal hits:

| Context | Hits | Exact locators | Disposition |
|---|---:|---|---|
| Comparison-transcription header/title metadata | 6 | 1, 5, 9, 12, 35, 42 | Editorial/authority/title material; not operative uses of the s 1 defined term. |
| Preamble | 7 | 47, 48, 49 (two hits), 51, 59, 62 | Statutory purpose and recognition statements; concept-level references, not actor/event predicates. |
| Arrangement of Sections | 4 | 72, 73, 77, 83 | Non-operative headings. |
| s 1 definitions | 14 | 151, 214, 242, 312, 356, 358, 360, 431, 524, 576, 580, 599, 605, 607 | Definition parent and cross-definition uses; mapped to the accepted 184/184 semantic source-node audit and the 16-form umbrella composition. |
| Operative DVA concept uses | 32 | 612, 613, 627, 666, 669, 698, 700, 703, 704, 708, 734, 814, 824, 851, 854, 885, 891, 933, 935, 1151, 1214, 1285, 1300, 1314, 1380, 1421, 1424, 1482, 1958, 2031, 2046, 2050 | Typed DVA-only consumers across ss 2, 2A, 2B, 3, 3A, 4A, 5, 5B, 5C, 6, 6A, 7, 18 and 18B. |
| Act-title references in s 19A and s 22 | 6 | 2106, 2110, 2117, 2124, 2134, 2155 | Five references to the Domestic Violence Amendment Act, 2021, and one short-title reference to the Domestic Violence Act, 1998; not uses of the s 1 defined concept. |
| Laws Amended | 5 | 2174, 2183, 2195, 2207, 2222 | DVA title references within amendment text; not operative DVA-defined-term consumers. |
| **Total** | **74** |  | **All 74 literal hits classified.** |

## 2. Definition and component boundary

The s 1 definition parent at line 214 is composed by `DVAActOnly/DomesticViolenceUmbrella.lean` from the 16 typed evidence-form branches. The s 1 child-exposure parent and its two sub-branches are separately represented; the umbrella does not impose a universal actor or harm condition where the enacted form does not require one.

The 16-constructor inventory has length, duplicate-free and exhaustive-membership proofs. This proves internal enumeration completeness of the declared type only; it does **not** prove that the type is an exhaustive or legally correct transcription of the current s 1 definition, that each constituent predicate fully captures the statutory form, or that every consumer has complete reverse traceability. The residual controlling/abusive-conduct route remains open-textured. Those are U-157 and independent legal-review obligations, not claims made by U-358.

## 3. Operative consumer classification

The 32 operative concept uses are linked to the following DVA-only consumer families:
- ss 2, 2A and 2B: assistance, functionary reporting and mandatory reporting;
- ss 3 and 3A: arrest, assistance and private-residence evidence entry;
- s 4A: safety-monitoring notice and residence evidence;
- ss 5, 5B, 5C and 6: interim/final protection-order, provider-direction and existing/reciprocal-order contexts;
- ss 6A and 7: repository record-purpose text and court powers, with s 6A commencement/operational availability kept separate;
- s 18: prosecution safeguards; and
- s 18B: directive and scene-assistance subject matter.

The 14 s 1 occurrences are mapped to the accepted section 1 source-node audit, including complainant, child exposure, emergency relief, repository, third-party actor and respondent definitions. The 7 preamble uses and 4 Arrangement headings are not treated as operative predicate consumers. The 6 header/title and 5 Laws Amended hits are not treated as DVA-defined-term uses.

## 4. Source and verification evidence

- The 74 locators and section distribution are recorded in `source/a5-secondary-consolidation-literal-occurrence-index-2027-01-02.md`.
- The 14 s 1 occurrences are covered by the accepted 184/184 semantic source-node audit and the U-257/U-291 component route evidence.
- The 32 operative uses fall within B1-reconciled sections and are assigned to the DVA-only consumer modules above.
- U-237 proves the declared 16-form inventory's exact length, no duplicates and exhaustive membership; its stated limits are preserved in `source/b2-s1-domestic-violence-form-inventory-exhaustiveness-2027-01-02.md`.
- Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed full Lean build and executable model inventory.

## 5. A5 acceptance

- [x] All 74 literal hits classified by exact locator and context.
- [x] Six header/title metadata hits separated from statutory uses.
- [x] Seven preamble references and four Arrangement headings classified as non-operative predicate contexts.
- [x] Fourteen s 1 definition/cross-definition hits mapped to the accepted source-node audit.
- [x] Thirty-two operative concept uses mapped to DVA-only consumer families.
- [x] Six s 19A/s 22 Act-title references and five Laws Amended title references distinguished from defined-term use.
- [x] The 16-form inventory's internal proof scope and legal-completeness limitations explicitly preserved.
- [x] Exact-head full CI and executable model inventory passed.

**Accounting:** U-358 closes the bounded A5 “domestic violence” occurrence-disposition term. The accepted-term count advances from **41/52 to 42/52**, and the remaining queue decreases from **11/52 to 10/52**. U-157 substantive statutory correctness/reverse traceability and independent legal review remain open.
