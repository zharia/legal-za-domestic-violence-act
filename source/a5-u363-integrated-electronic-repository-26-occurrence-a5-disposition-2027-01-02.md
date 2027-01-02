# U-363 — integrated electronic repository 26-occurrence A5 disposition

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “integrated electronic repository”; ss 5, 6 and 6A.

## 1. Exact occurrence accounting

The secondary literal index records **26** hits across **24 operative references and two non-operative headings**:

| Context | Hits | Exact line locators | Disposition |
|---|---:|---|---|
| Arrangement of Sections | 1 | 83 | Non-operative heading for s 6A. |
| s 1 definitions | 3 | 117, 431 (two hits on line 431) | The capture definition's internal s 6A(3)(i) reference and the repository definition parent/subject. |
| s 5 | 5 | 965, 979, 988, 996, 1011 | Interim-order, clerk-notice and return-of-service document capture/use contexts. |
| s 6 | 1 | 1409 | Final-order repository/capture context. |
| s 6A | 16 | 1421, 1423, 1429, 1431, 1446, 1450, 1452, 1454, 1455, 1458, 1460, 1462, 1464, 1468, 1470, 1473 | Section heading (1421) plus 15 operative repository duty, administrator and directive uses. |
| **Total** | **26** |  | **24 operative references and two headings classified.** |

The exact line locators, nearest subsection paths and per-line multiplicities are recorded in `source/a5-secondary-consolidation-literal-occurrence-index-2027-01-02.md` and the U-336 occurrence locator.

## 2. Definition and typed repository identity

The s 1 definition is one unnumbered parent with two cumulative elements:

1. the repository is for domestic-violence protection orders; and
2. it is established in terms of DVA s 6A.

The active predicate `DVASection1IntegratedElectronicRepositoryQualifies` in `DVAActOnly/IntegratedElectronicRepository.lean` requires both. It does not assert that a repository has in fact been established. The s 6A link in `DVAActOnly/Section6ARepositoryGovernance.lean` binds the definition facts and s 6A(1) duty to the **same repository identity** and aligns the definition's establishment proposition with the s 6A establishment fact.

## 3. Per-use consumer classification

| Line(s) | Statutory context | Active model / source disposition |
|---|---|---|
| 117 | s 1 “capture” definition | `DVAActOnly/Capture.lean` requires a qualifying DVA repository, the same stored-repository identity, actual document storage, and directive-specified manner AND format. The directive reference is s 6A(3)(i). |
| 431 (two hits) | s 1 repository definition | Both occurrences belong to the same definition parent: the defined repository is for domestic-violence protection orders and established under s 6A. They are not two different repositories or two independent qualification routes. |
| 965, 979, 988, 996, 1011 | s 5 interim-order lifecycle | `DVAActOnly/Section5And6ProtectionOrders.lean`, `Section4CaptureLifecycle.lean` and `CaptureConsumers.lean` bind interim-order, notice and return-of-service records to the repository/capture path; the clerk, order and document identities remain distinct. |
| 1409 | s 6 final-order lifecycle | `DVAActOnly/Section5And6ProtectionOrders.lean`, `Section6CaptureLifecycle.lean` and `CaptureConsumers.lean` bind final-order capture/forwarding records to the same final order, warrant, clerk and repository. |
| 1421 | s 6A heading | Component heading only; no independent repository duty. |
| 1423 | s 6A(1) | Director-General duty to develop, establish and maintain the repository; all three verbs are conjunctive. |
| 1429 | s 6A(2)(a) | Administrator appointment/designation and fit-and-proper/due-regard criteria. |
| 1431 | s 6A(2)(b) | Administrator duty parent; four nested duties remain separate and cumulative. |
| 1446 | s 6A(3) lead-in | Director-General directive duty after consultation with both administrator and Information Regulator. |
| 1450, 1452, 1454, 1455, 1458, 1460, 1462, 1464, 1468, 1470, 1473 | s 6A(3)(a)–(j) | Ten sibling directive subjects: functional requirements; technical specifications; authorised-party interface; access categories; information security; operation; processing; secure retention/production; document capture; and other necessary/expedient matters. |

The B1 hierarchy correction is preserved: s 6A(3)(i) document capture is a sibling of (h) secure retention and (j) residual matters, not nested beneath (h).

## 4. Primary-source and version boundary

- **s 1 definition:** Act 14 of 2021 s 2, GG 45824, printed p. 14; B1 record `source/b1-primary-source-reconciliation-section-1-integrated-electronic-repository-2026-12-28.md`.
- **s 5:** Act 14 of 2021 s 9, GG 45824, printed pp. 28–30; B1 record `source/b1-primary-source-reconciliation-sections-5-and-5a-2026-12-24.md`.
- **s 6:** Act 14 of 2021 s 11, GG 45824, printed pp. 40 and 42; B1 record `source/b1-primary-source-reconciliation-section-6-2026-12-24.md`.
- **s 6A:** Act 14 of 2021 s 12, GG 45824, printed pp. 42–44; B1 record `source/b1-primary-source-reconciliation-section-6a-2026-12-25.md`.

Act 14/2021 s 28(1) makes the relevant amendments proclamation-dependent. The permitted Act text does not establish the commencement date or present commencement status of ss 5, 6 or 6A; none is inferred here.

## 5. Separate unresolved matters

- The project does not assert that s 6A has commenced, that the Director-General has established a repository, that an administrator has been appointed, or that directives have been issued.
- Actual repository deployment, security/privacy compliance, access categories, operational data, retention practice and production capability are not evidenced by this term-level text audit.
- Directive content, manner and format remain opaque; no external or delegated instrument is imported.
- U-082 capture remains a separate A5 term hold; closing “integrated electronic repository” does not close the distinct “capture” term.
- Independent qualified South African legal review and global source/effective-interval assurance remain open.

## 6. A5 acceptance evidence

- [x] All 26 literal hits assigned to exact source sections and line locators.
- [x] Arrangement and s 6A headings classified as non-operative.
- [x] The two s 1 definition-line hits are distinguished from the separate capture-definition reference.
- [x] All s 5/s 6 capture consumers map to active DVA-only modules and retain document/order/clerk/repository identities.
- [x] All 15 operative s 6A references map to repository, administrator or directive duties.
- [x] s 6A(3)(i) capture remains a sibling of (h) retention; hierarchy correction retained.
- [x] Commencement and actual establishment remain explicitly unresolved.
- [x] Existing positive/negative model regressions and full Lean build evidence identified.
- [x] Exact-head documentation-synchronised full CI [53326690938](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53326690938) passed at head `8b0f79438f9d4a213e1b111f20368ee7abe899aa`, including DVA-only import boundary, whitespace/proof-hole checks, full Lean build and executable model inventory.

**Accounting:** U-363 closes the bounded A5 “integrated electronic repository” term. The accepted-term count would advance from **43/52 to 44/52**, and the remaining queue would decrease from **9/52 to 8/52**.
