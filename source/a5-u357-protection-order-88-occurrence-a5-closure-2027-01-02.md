# U-357 — protection order 88-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “protection order”; ss 3–10, 12, 15 and 19.

## 1. Exact occurrence accounting

The A5 locator records **88** singular/plural hits:

| Occurrence class | Hits | Disposition |
|---|---:|---|
| Front matter / table of contents | 8 | Non-operative headings. |
| Operative DVA section text | 79 | All assigned to section and typed consumer family below. |
| Schedule / Laws Amended | 1 | Non-operative amendment text. |
| **Total** | **88** | **All literal hits accounted for.** |

The 79 operative hits comprise five s 1 definition hits and 74 non-s 1 hits. Exact line locators, nearest statutory marker paths, singular/plural forms and per-line multiplicities are recorded in `source/a5-u336-high-volume-occurrence-locator-index-2027-01-02.md`.

## 2. Operative consumer classification

| Section | Hits | Disposition |
|---|---:|---|
| s 1 | 5 | Definition parent and context-sensitive qualification; covered by the accepted 184/184 semantic source-node audit. |
| s 3 | 2 | Arrest/assistance; order existence and peace-officer authority remain separate predicates. |
| s 4 | 4 | Application and order-issue lifecycle. |
| s 4A | 5 | Monitoring notice and residence conditions. |
| s 5 | 16 | Interim-order issue, terms and conditional duties; an s 5 interim order qualifies in general context. |
| s 5B | 3 | Provider-directed particulars; order identity remains distinct from provider direction. |
| s 5C | 5 | Existing/reciprocal-order inquiry, consolidation and order identity. |
| s 6 | 14 | Final-order route; s 6 context excludes an interim s 5 order and requires the final s 6 order identity. |
| s 6A | 2 | Repository record-purpose text; classified as statutory text without inferring commencement or operational availability. |
| s 7 | 7 | Prohibition/additional-condition and relief consumers; court power, order source and conditional terms remain separate. |
| s 8 | 6 | Warrant authorisation/suspension; same-order identity bound to warrant facts. |
| s 9 | 1 | Weapon seizure/custody/return; order and weapon identities remain distinct. |
| s 10 | 5 | Variation/set-aside; the varied order is the same order in the application facts. |
| s 12 | 2 | Territorial jurisdiction; court/district and order version are not conflated. |
| s 15 | 1 | Costs; mandatory final-order costs require the relevant final-order route. |
| s 19 | 1 | Regulation-making subject matter; no external regulation content is imported. |
| **Total** | **79** | **All operative hits classified.** |

## 3. Context-sensitive order semantics

“Protection order” is not a generic any-order predicate:
- an s 5 interim order qualifies in general statutory context;
- an interim s 5 order is excluded where s 6 uses “protection order”;
- an s 6 final order qualifies in the s 6 context; and
- same-order identity is required across the s 6 definition link and s 8(1) warrant authorisation.

The s 6A occurrences are classified as text in the current Act, not as proof that s 6A has commenced or that an integrated repository is operational. The separate s 6A commencement/effective-interval hold remains open.

## 4. Primary-source and consumer traceability

- Each operative section is cross-reconciled to its admitted B1 primary-source section collation, recorded in `source/a5-u336-high-volume-definition-consumer-classification-2027-01-02.md`.
- The exact line-level locator and 93-row ActRule/source-path crosswalk locate every transcription hit within its source-reconciled section and nearest statutory marker.
- The five s 1 hits are covered by the accepted 184/184 semantic source-node audit.
- The 74 operative non-s 1 hits are assigned to the section-specific consumer modules listed above.
- Eight TOC and one Schedule/Laws Amended hit are explicitly non-operative.

## 5. Verification and A5 acceptance

- [x] All 88 singular/plural hits line-indexed.
- [x] Eight TOC and one Schedule/Laws Amended hit classified as non-operative.
- [x] All 79 operative hits assigned to section and typed consumer family.
- [x] All operative sections cross-reconciled to admitted B1 source collations.
- [x] s 5 interim/general context and s 6 final-order/exclusion distinction preserved.
- [x] Same-order identity continuity retained in s 6 and s 8.
- [x] s 6A text distinguished from commencement and operational-availability status.
- [x] Latest full code-head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed full Lean build and executable model inventory.

**Accounting:** U-357 accepts the U-338 protection-order disposition. The accepted-term count advances from **40/52 to 41/52**, and the remaining queue decreases from **12/52 to 11/52**. The s 6A commencement/effective-interval hold and independent legal review remain separate.
