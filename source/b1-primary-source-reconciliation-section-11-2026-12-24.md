# B1 primary-source reconciliation — section 11

**Review date:** 24 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**Provision:** Domestic Violence Act 116 of 1998, section 11  
**Original source:** GG 19537, 2 December 1998, printed p. 16  
**Amendment:** Domestic Violence Amendment Act 14 of 2021, s 17, GG 45824, printed p. 52  
**Commencement:** not established by permitted Act text; Act 14/2021 s 28(1) requires a proclamation, which is excluded by the binding source mandate.  
**Existing collations:** `section-11-exact-gazette-collation.md`; `sections-10-to-14-retained-text-collation.md`  
**Status:** B1 hierarchy and version-operation reconciliation complete for the current labelled units and the separately recorded unnumbered proviso. B2 semantic closure and independent legal review are not claimed.

## 1. Governing source and version boundary

The original Act's section 11 appears at printed p. 16 of GG 19537. The retained-text collation records s 11(1) as unchanged against that original provision. Act 14/2021 s 17 substitutes s 11(2) only; it does not amend s 11(1). Act 14/2021 s 28(1) makes commencement of substituted s 11(2) proclamation-dependent; the date is not established by permitted text.

Accordingly:
- s 11(1) is the original enacted text, retained through the bounded five-Act amendment corpus; its effective commencement date is not established by permitted text because Act 116 s 22 requires a proclamation.
- original s 11(2) applies through 13 April 2023; and
- substituted s 11(2) is a distinct text version; its effective interval is not established by permitted text.

The original Act's page-image inspection is recorded in `a1-gazette-page-image-coverage-register.md` and `original-act-gazette-reconciliation.md`. The Act 14/2021 printed p. 52 inspection is recorded in the same page-image register and the exact s 11(2) collation. This note reuses that evidence; it does not claim a fresh screenshot or a blanket line-by-line comparison.

## 2. Statutory hierarchy and legal-effect classification

The B1 ledger contains a section heading, subsection containers, labelled operative units and nested attendee-list entries. The repeated local labels in the attendee list are nested beneath s 11(1)(a); they are not siblings of the opening s 11(1)(a) paragraph or of s 11(1)(b).

| B1 unit / source locator | Statutory parent | Legal-effect class | Disposition |
|---|---|---|---|
| Section component, current-text line 1763 | s 11 | Component heading / navigation only | Not a separate operative rule. |
| s 11(1), line 1765 | s 11 | Parent/container | Its operative children are paragraphs (a) and (b); the blank marker itself adds no independent rule. |
| s 11(1)(a), line 1766 | s 11(1) | Prohibition subject to enumerated exceptions | Default rule: no person may be present during DVA proceedings except through the statutory attendee classes below or the court-permission route. |
| First attendee entry, line 1768 | s 11(1)(a) | Permitted-attendee class | Officers of the court. |
| Second attendee entry, line 1770 | s 11(1)(a) | Permitted-attendee class | Parties to the proceedings. |
| Third attendee entry, lines 1772–1773 | s 11(1)(a) | Permitted-attendee class | Person bringing an application on behalf of the complainant under s 4(3). |
| Fourth attendee entry, line 1775 | s 11(1)(a) | Permitted-attendee class | Legal representative representing any party. |
| Fifth attendee entry, line 1777 | s 11(1)(a) | Permitted-attendee class | Witnesses. |
| Sixth attendee entry, line 1779 | s 11(1)(a) | Limited permitted-attendee class / numerical condition | No more than three persons providing support to the complainant. |
| Seventh attendee entry, line 1781 | s 11(1)(a) | Limited permitted-attendee class / numerical condition | No more than three persons providing support to the respondent. The two party-specific caps are independent. |
| Eighth attendee entry, line 1783 | s 11(1)(a) | Discretionary permitted-attendee class | Any other person whom the court permits to be present. |
| Unnumbered proviso, lines 1785–1786 | Attached to s 11(1)(a), after the attendee list | Judicial discretion / conditional exclusion power | The court may exclude any person from any part of proceedings if satisfied that exclusion is in the interests of justice. This is not an additional attendee class and must not be lost because it has no separate paragraph label. |
| s 11(1)(b), lines 1788–1789 | s 11(1) | Non-derogation / preservation clause | Nothing in s 11(1) limits another power to hear proceedings in camera or exclude any person. It preserves other powers; it does not create or define their independent source or conditions. |
| s 11(2), line 1792 | s 11 | Parent/container | Its operative children are paragraphs (a) and (b). |
| s 11(2)(a), lines 1793–1794 | s 11(2) | Publication prohibition | No person may publish information which might directly or indirectly reveal the identity of any party to the proceedings. This rule is distinct from a discretionary non-publication direction. |
| s 11(2)(b), lines 1796 onward | s 11(2) | Judicial discretion/power, conditional exception | The court may direct that information relating to DVA proceedings not be published if satisfied that it is in the interests of justice. The proviso excludes a bona fide law report that neither mentions names nor reveals the identities of parties or witnesses from the reach of such a direction. |

The B1 source-unit IDs retain their existing line-based locator identity. Those locators are not themselves statutory citations. The eight attendee entries are nested under s 11(1)(a); their local list labels are not to be flattened into eight sibling paragraphs of s 11(1). The unnumbered exclusion proviso is separately added to the B1 ledger so that operative prose is not omitted merely because it lacks its own paragraph number.

## 3. Amendment operation and exact legal boundary

Act 14/2021 s 17 substitutes subsection (2) only. The exact collation records:
- paragraph (a): “shall” is omitted and “may” inserted; the operative no-publication rule remains a prohibition;
- paragraph (b): “further” is omitted, extending the discretionary direction from “further information” to any information relating to DVA proceedings;
- paragraph (b): “shall” is omitted and “may” inserted for the discretionary direction; and
- the bona fide law-report proviso is retained in the substituted subsection.

The original s 11(2) wording is not projected forward into the post-14-April-2023 interval. Conversely, the removal of “further” is not backdated into the original interval. The offence cross-references in s 17(1)(b)–(c) are separately governed by s 17's own source/version record.

## 4. Existing Lean correspondence — not B2 closure

The current implementation pointers are:
- s 11(1)(a) attendance restriction and listed attendee categories: `Section11AttendanceFacts`, `Section11AttendancePermitted`;
- complainant/respondent support-person limits: `Section11SupportAttendancePermitted`;
- s 11(1)(b) preservation: `Section11OtherCourtPowerFacts`, `Section11OtherCourtPowerPreserved`;
- s 11(2) publication outcomes: `Section11PublicationFacts`, `Section11PublicationProhibited`;
- s 11(2)(b) interests-of-justice and defined-court gate: `Section11CourtRestrictionPermitted`, `Section11CourtRestrictionDefinitionLink`, `Section11CourtRestrictionDefinitionLinkedPermitted`;
- historical/current s 11(2)(b) scope: `Section11VersionedPublicationFacts`, `Section11VersionedPublicationProhibited` and the associated versioned court link.

These are candidate semantic consumers, not proof that all elements are faithfully represented. In particular, the existing attendance record aggregates several attendee classes in one proposition-valued field, and its interests-of-justice exclusion is represented as an asserted fact. The separate unnumbered proviso must be included in the subsequent B2 audit. The current source note and B1 hierarchy work do not resolve those semantic questions.

## 5. Acceptance and remaining boundary

- [x] Confirm original s 11(1) is retained and Act 14/2021 s 17 substitutes s 11(2) only.
- [x] Confirm the original/substituted text lineage; leave effective intervals unresolved where the permitted Act requires proclamation.
- [x] Reconcile the s 11(1) parent/child hierarchy, eight nested attendee entries, unnumbered exclusion proviso and sibling non-derogation clause.
- [x] Classify the s 11(2)(a) prohibition separately from the s 11(2)(b) discretionary direction and its law-report proviso.
- [x] Link labelled source units to existing Lean anchors without representing the pointers as semantic closure.
- [ ] Complete B2 AR-066 and AR-067 semantic assessment, including the unnumbered proviso, actor/fact attribution, version boundary and adversarial regressions.
- [ ] Complete remaining A1 source-currency/discrepancy work and the full B1 nested-unit register.
- [ ] Obtain independent South African legal review.

**No Lean code changed in this source tranche.** It is an A1/B1 source-structure and version-operation increment only.

## 6. Primary authorities

- Original Act 116 of 1998, GG 19537, 2 December 1998, printed p. 16: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf
- Act 14 of 2021, GG 45824, s 17, printed p. 52: https://www.justice.gov.za/legislation/acts/2021-014.pdf

- Original-text and version collation: `sections-10-to-14-retained-text-collation.md`; `section-11-exact-gazette-collation.md`.
