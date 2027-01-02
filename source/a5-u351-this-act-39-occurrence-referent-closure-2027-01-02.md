# U-351 — “this Act” 39-occurrence referent closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**Scope:** All 39 literal “this Act” hits in the A5 secondary occurrence index.

## 1. Exact occurrence accounting

| Context | Line locators | Count | Referent/effect |
|---|---|---:|---|
| Repository transcription header | 19 | 1 | Editorial metadata (“date of last changes incorporated into this Act”), not operative statutory text. |
| Preamble | 59, 61 | 2 | Domestic Violence Act 116 of 1998 itself; purpose statements. |
| s 1 definitions | 109, 586, 597, 606 | 4 | DVA itself; line 586 defines “this Act” to include the regulations. |
| s 2 | 623 | 1 | DVA remedies available to complainant. |
| s 3 | 722 | 1 | DVA remedies and criminal-complaint explanation. |
| s 4 | 775 | 1 | Relief available under the DVA. |
| s 5A | 1024, 1035 | 2 | Proceedings under the DVA and witness attendance. |
| s 6A | 1443, 1467 | 2 | Duties under the DVA and records required for DVA purposes. |
| s 11 | 1773, 1804 | 2 | Proceedings and publication restrictions under the DVA. |
| s 12 | 1822 | 1 | Protection-order jurisdiction under the DVA. |
| s 13 | 1833, 1853 | 2 | DVA document service and service costs. |
| s 14 | 1857 | 1 | Representation in DVA proceedings. |
| s 16 | 1881 | 1 | Appeal/review provisions applied to DVA proceedings. |
| s 17 | 1895 | 1 | False statement in an application contemplated by the DVA. |
| s 18 | 1963, 1968, 1984 | 3 | National instructions, misconduct and commencement of DVA directives/regulations. |
| s 18A | 2005 | 1 | Clerk directives in execution of DVA functions. |
| s 18B | 2031, 2050 | 2 | DVA directive objectives and public education on DVA provisions. |
| s 19 | 2072, 2077, 2079, 2083, 2085, 2088 | 6 | DVA regulation-making subjects and objects. |
| s 19A | 2123 | 1 | DVA regulations for implementation and administration. |
| s 21 | 2151 | 1 | Transitional deeming into the current DVA. |
| s 22 | 2155 | 1 | DVA short title and commencement. |
| Laws Amended — Protection from Harassment Act text | 2191, 2197 | 2 | The referent is the Protection from Harassment Act being amended, not the DVA. |
| **Total** |  | **39** | **36 DVA referents + 2 external Protection from Harassment Act referents + 1 non-operative metadata hit.** |

## 2. Referent boundary

The 36 DVA referents include the Preamble and operative provisions. The s 1 definition at line 586 expressly includes the DVA regulations. The two Laws Amended occurrences at lines 2191 and 2197 sit inside inserted/substituted text of the Protection from Harassment Act; “this Act” there refers to that amended Act. The line 19 occurrence belongs to the repository's editorial consolidation header and is not part of the enacted text.

No “this Act” occurrence in the DVA operative sections is reinterpreted as an external statute. Conversely, the two Protection from Harassment Act references are not incorrectly rebound to the DVA merely because they appear in the DVA's appended Laws Amended material.

## 3. Source and evidence

- The literal occurrence list is the “this Act” row of `source/a5-secondary-consolidation-literal-occurrence-index-2027-01-02.md`.
- U-290/U-329 map the s 1 contextual “this Act” source unit and its inclusion of regulations; the U-329 semantic tranche also preserves the external-reference boundary.
- `source/stage1-section1-remaining-contextual-definitions-eleven-unit-semantic-tranche-2027-01-02.md` records the accepted source-unit/semantic mapping.
- The whole-Act B1/B2 source crosswalk and the relevant section collations identify the DVA provisions and the Protection from Harassment Act amendment text separately.
- Documentation-synchronised exact-head full CI for U-329 [53307727796](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307727796) passed, including executable model inventory. Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed.

## 4. A5 acceptance

- [x] All 39 literal hits accounted for by exact line locator.
- [x] 36 DVA referents classified by statutory context and operative effect.
- [x] Two Laws Amended hits correctly assigned to the Protection from Harassment Act, not the DVA.
- [x] One editorial transcription-header hit excluded from operative statutory text.
- [x] s 1 “this Act” inclusion of regulations preserved.
- [x] No DVA-only model predicate invented for a generic cross-reference phrase.
- [x] Source, referent and current-text boundaries recorded.

**Accounting:** U-351 closes the bounded A5 “this Act” term. The accepted-term count advances from **34/52 to 35/52**, and the remaining queue decreases from **18/52 to 17/52**. Global source/effective-interval reconciliation and independent Act-wide legal review remain separate.
