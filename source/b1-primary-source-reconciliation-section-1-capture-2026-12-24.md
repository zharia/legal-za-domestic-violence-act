# B1 primary-source reconciliation — section 1(1) “capture” definition

**Review date:** 24 December 2026  
**Checklist anchors:** A1 source authority; B1 definition parent/child hierarchy and legal-effect disposition  
**DVA anchor:** s 1(1), defined term “capture”, internal paragraphs (a) and (b)  
**Amending authority:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, 28 January 2022, printed folio 4  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419; s 6A was expressly excepted  
**Exact-text collation:** `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`  
**Status:** B1 hierarchy and legal-effect disposition reconciled for the first current s 1 definition and its two internal list limbs. No Lean code changed. The full s 1 definition audit and A5 consumer reconciliation remain open.

## 1. Source and version

Act 14 of 2021 s 2 substitutes s 1 of the principal Act, including the “capture” definition. The exact enacted wording appears in GG 45824, printed folio 4. The existing dedicated exact-text collation compares the complete wording and paragraph structure with the current transcription and records no discrepancy. It relies on the existing page-image coverage register; this note claims no fresh page-image inspection.

The substituted s 1 definition commenced on 14 April 2023 under Proclamation R.117/2023. The commencement proclamation expressly excepted s 6A. The definition is therefore part of the operative s 1 text from that date, but this does not prove that the s 6A repository or its contemplated directives have commenced or are operational. U-010/A3 remains the controlling commencement evidence boundary.

## 2. Hierarchy and legal effect

The source hierarchy is:

`s 1(1) lead-in` → `definition “capture”` → `(a) manner` and `(b) format` → shared repository/directive qualifier.

| Canonical source unit | Parent | Enacted unit | B1 classification |
|---|---|---|---|
| `DVA:s-1:L101:1` | s 1 | “In this Act, unless the context indicates otherwise—” | General interpretive qualifier governing the definitions; context may displace a defined meaning where the Act's context indicates otherwise. |
| `DVA:s1-def:L103:capture` | s 1(1) | “capture” means to store documents in the— | Definition parent; the term denotes a document-storage act in the defined repository under the stated manner/format conditions. It is not itself a duty to capture. |
| `DVA:s-1:L105:a` | definition “capture” | “manner; and” | First coordinate component of the definition; conjunctive with paragraph (b). |
| `DVA:s-1:L107:b` | definition “capture” | “format,” | Second coordinate component of the definition; conjunctive with paragraph (a). |
| unlabelled continuation | definition “capture” | “in the integrated electronic repository, as may be provided for in the directives contemplated in section 6A(3)(i);” | Shared qualifier applying to the manner and format of the storage act. It is not a third sibling list limb. |

The enacted “and” between (a) and (b) makes manner and format cumulative, not alternatives. The concluding phrase applies to both. The definition itself does not impose a universal obligation on every person to capture documents; the operative sections determine who must capture which records, when and in what circumstances.

## 3. Lean correspondence and semantic boundary

Existing candidate model:
- `CaptureQualification` in `DomesticViolence/Definitions.lean`;
- `IsDvaCapture`, requiring an established s 6A integrated repository, a prescribed manner, a prescribed format and storage in that repository.

The conjunction in `IsDvaCapture` corresponds to the definition's cumulative manner/format structure. The qualification record also carries a `DocumentId`.

**A5/B2 residual at initial audit:** repository-wide code search found no operative consumer of `CaptureQualification` or `IsDvaCapture` outside their definition and verification examples. Subsequent implementation progress is recorded in section 6 below: document-specific links now cover ss 4, 4A, 5 and 6, but exact-head CI and completeness review remain open. The presence of `DocumentId` in the qualification record does not by itself establish identity continuity; each event/document/actor join must be explicit. This is an A5 consumer/identity task, not a reason to add an extra element to the statutory definition.

The s 6A commencement exception remains separate. Do not infer from the s 1 definition's commencement that the repository or directives contemplated by s 6A(3)(i) are in force.

## 4. Locator-ledger reconciliation

The corrected nested register already contains the current canonical candidates at source lines 101, 103, 105 and 107. The earlier B1 locator ledger retains its original snapshot IDs and line references; those IDs are not silently rewritten. This note maps the old snapshot rows to the canonical current-source IDs:

- snapshot `DVA:1-definitions:L102:(1)` → canonical `DVA:s-1:L101:1`;
- snapshot `DVA:1-definitions:L106:(a)` → canonical `DVA:s-1:L105:a`;
- snapshot `DVA:1-definitions:L108:(b)` → canonical `DVA:s-1:L107:b`.

The missing definition-parent unit is added as `DVA:s1-def:L103:capture`. The B1 locator ledger increases by one row, from 662 to **663**. The section 1 component row count increases from 128 to 129. The ledger now has 39 manually registered units: 38 front-matter/unnumbered units plus this definition parent.

## 5. Acceptance and remaining work

- [x] Verify the enacted definition and internal list against Act 14/2021 s 2, GG 45824, printed folio 4, using the existing exact-text/page-image record.
- [x] Classify the s 1(1) contextual lead-in, capture parent, manner child and format child.
- [x] Preserve the cumulative “manner; and format” relationship and the shared s 6A(3)(i) qualifier.
- [x] Distinguish the definition from operative duties in ss 4, 4A, 5 and 6.
- [x] Record the s 6A commencement/operability boundary and the missing A5 consumer/identity links.
- [x] Implement and exact-head CI-verify document-specific links for ss 4, 4A, 5 and 6; full CI passed in run 51655691226 for code head `20c983461e9a83604d9fe38384dc367f8bdc2268`.
- [ ] Complete document-universe assurance, omission/duplication resistance, source provenance and the s 6A repository/directive availability evidence.
- [ ] Complete the remaining 51 current s 1 definition parent/child dispositions and their version/use boundaries.
- [ ] Resolve s 6A commencement evidence and independent legal review.

**This closes one bounded s 1 B1 source-unit tranche only. It does not close the capture A5 consumer links, A1, B1, B2 or the whole Act.**

## 6. Primary sources

- Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed folio 4: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023, GG 48419, 14 April 2023: https://www.gov.za/sites/default/files/gcis_document/202304/48419rg11571proc117.pdf
- Exact-text collation: `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`
- Corrected hierarchy extraction: `source/b1-nested-source-unit-register-2026-12-23.md`


## A5/B2 implementation progress — 24 December 2026

The original no-consumer gap has been reduced through document-specific
wrappers, while U-082 remains open pending exact-head acceptance and a
complete event/document inventory.

- **s 4(7)(a):** `DvaCaptureEventEvidence` binds section, actor, document
  identity and `CaptureQualification`; `Section4RepositoryCaptureEvidence`
  enumerates the application, each supplied affidavit and each prescribed-
  information item with explicit counts. The clerk wrapper now maps the
  existing aggregate application/affidavit/prescribed-information capture
  facts back to the corresponding document evidence, and composes with the
  existing clerk-definition link.
- **s 4A(9):** separate evidence is required for the application, notice,
  respondent return, station-commander return and other prescribed
  information. Conditional records are activated by the corresponding
  notice/return event; the lifecycle wrapper binds the same clerk identity
  and qualification.
- **ss 5(7)-(8):** respondent and complainant service returns are separate
  document events, each activated by its own service/return trigger and
  attributed to the same qualified clerk.
- **s 6(6)(b):** final order, warrant, respondent service return and each
  enumerated complainant service return are separate documents, bound to
  the final-order trigger and the same clerk identity as the forwarding
  record. The complainant-return inventory is count-checked and cannot be
  empty when the final-order capture obligation is active.

The capture qualification still requires an established integrated
repository, prescribed manner, prescribed format and storage. These
conditions are deliberately not inferred from s 1's commencement. Section
6A's commencement and directive availability remain unresolved under
U-010/A3. Model identity propositions are correlation inputs, not
real-world authentication. Full aggregate/document completeness and
operative legal acceptance remain open pending exact-head CI and review.


## A5 consumer disposition update — 27 December 2026

The older status text above predates the later document-specific links and should be read with this update. The identified statutory capture consumers in ss 4, 4A, 5 and 6 now use DvaCaptureEventEvidence / IsDvaCapture through their respective lifecycle wrappers. The s 5(3)(c), s 5(4)(c) and s 5(5)(b) triggers have separate order, no-interim service-return and anticipated-date notice links. The four-cluster implementation passed exact-head CI 51655691226; later s 5 links passed exact-head CI 51689552942, 51690043788 and 51689929455 respectively. The A5 model consumer layer is therefore implemented for the identified uses. U-082 remains open for the distinct external completeness/provenance/operability questions, and A3 still governs s 6A commencement. Do not treat those external questions as a reason to add a universal capture duty or to assume a live repository.


## Act-only formalisation acceptance — 28 December 2026

`DVAActOnly/Capture.lean` is integrated into `DomesticViolenceActCore` and the executable inventory. It requires a qualifying DVA integrated repository, actual document storage, and BOTH the manner and format provided for in DVA s 6A(3)(i) directives. Directive content remains opaque. Exact-head full CI [52192542592](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52192542592) passed at `fd38fcc291d58fa6ab4afb4949420040ab835d20`, including full DVA-only Lean build and executable inventory. This does not establish s 6A commencement or directive availability.


## U-288 source-unit mapping — 2 January 2027

`DVAActOnly.CaptureSourceUnits` now maps the parent `DVA:s1-def:L103:capture` to the two conjunctive children `DVA:s-1:L105:a` (manner) and `DVA:s-1:L107:b` (format). The shared integrated-repository/directive qualifier remains common to both. Directive content remains opaque; Proclamation R.117/2023 expressly excepted s 6A from commencement. Source record: `source/stage1-section1-capture-source-units-2027-01-02.md`. Implementation commit `4eec8124129aa82b5f0d0e33b26e8b791efe8a68`; implementation exact-head full CI [53282611492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282611492) and source-record CI [53282632474](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282632474) passed; project-wide documentation CI pending.
