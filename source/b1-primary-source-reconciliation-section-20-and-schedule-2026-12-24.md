# B1 primary-source reconciliation — section 20 and the Schedule

**Review date:** 24 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**Provisions:** DVA s 20, *Amendment of laws*, and the Schedule, *Laws Amended*  
**Amending instrument:** Domestic Violence Amendment Act 14 of 2021, s 27 and Schedule, GG 45824, 28 January 2022, printed folios 64 and 66  
**Commencement status under the binding source boundary:** unresolved. Act 14/2021 s 28(1) makes commencement proclamation-dependent; proclamations are excluded from the permitted DVA source corpus.  
**Existing collations:** `source/section-20-schedule-exact-gazette-collation.md`; `source/act14-2021-s20-schedule-audit.md`; `source/b1-preamble-and-schedule-source-units-2026-12-23.md`  
**Status:** B1 hierarchy and legal-effect classification reconciled for the s 20 operative sentence, Schedule heading, four parent enactment rows, five operative amendment units and four nested PHA outcome labels. External Acts' full histories remain outside scope.

## 1. Governing source and version boundary

Act 14/2021 s 27 substitutes DVA s 20 in full and inserts the Schedule. Act 14/2021 s 28(1) makes commencement proclamation-dependent; because the required proclamation is excluded by the binding source mandate, the actual commencement date for s 20 and the Schedule remains unresolved in this project. The current s 20 is a one-sentence cross-reference directing that the laws listed in the Schedule are amended to the extent shown in the third column.

This current s 20 must not be confused with **original DVA s 20**, which was a direct consequential amendment to Criminal Procedure Act 51 of 1977 s 40(1). The original provision was displaced by the 2021 whole-section substitution. The current DVA Schedule is a later insertion and is not part of the original 1998 Act.

The source hierarchy is grounded in Act 14/2021 s 27, the existing bounded collation and the provision-version register. The s 20 wording is located in the Gazette text layer at printed folio 64. The Schedule's printed folio 66 page image was visually inspected in the existing Act 14 s 20/Schedule audit; it confirms the four Schedule rows and the CPA target paragraph **(q)**. No new page-image inspection was performed in this tranche. The image evidence corrects an OCR/text-layer search result that displayed “(g)” for the CPA target; the enacted Gazette and current transcription identify “(q)”.

## 2. Section 20 — operative cross-reference

| Current B1 unit ID | Parent | Legal-effect class | Source disposition |
|---|---|---|---|
| `DVA:component:s-20` | Act | Component heading | Current heading; navigation only. |
| `DVA:s-20:operative-sentence:L2133` | s 20 | Operative Schedule-incorporation / cross-reference rule | The laws in the Schedule are amended to the extent stated in the third column. It is the current enabling connector to the five Schedule amendment units below. |

The one-sentence current s 20 is not merely a heading or descriptive note. It gives the Schedule its operative DVA context. The original s 20 CPA amendment is a distinct historical version, not an additional current s 20 rule.

## 3. Schedule hierarchy and legal-effect disposition

The Schedule heading and four table rows identify the amended enactments. The four parent rows are structural grouping units; the five child operations are the actual amendments. The Protection from Harassment Act row contains two separate amendment operations.

### Parent enactment groups

| Parent source-unit ID | DVA Schedule row | Amended enactment | Child operation(s) | Disposition |
|---|---|---|---|---|
| `DVA:schedule:group:CPA:L2159` | Row 1 | Criminal Procedure Act 51 of 1977 | CPA s 40(1)(q) | Parent target group; not a separate amendment beyond its child. |
| `DVA:schedule:group:FCA:L2170` | Row 2 | Firearms Control Act 60 of 2000 | FCA Schedule 2, Item 7(e) | Parent target group; not a separate amendment beyond its child. |
| `DVA:schedule:group:PHA:L2179` | Row 3 | Protection from Harassment Act 17 of 2011 | PHA s 1(2); PHA s 10(5)(a) | Parent target group containing two sibling amendment operations. |
| `DVA:schedule:group:SCA:L2209` | Row 4 | Superior Courts Act 10 of 2013 | SCA s 47(1) | Parent target group; not a separate amendment beyond its child. |

### Five operative amendment units

| Current B1 unit ID | Parent | Legal-effect class | Source disposition |
|---|---|---|---|
| `DVA:schedule:CPA:s40(1)(q):L2159` | CPA row 1 | Substitution of an external statutory arrest ground | Replaces CPA s 40(1)(q) with the reasonable-suspicion ground for a person suspected of committing an act of domestic violence as contemplated in DVA s 1, where the conduct constitutes an offence in terms of any law. Deletes the former bracketed “in respect of which violence is an element” limitation. |
| `DVA:schedule:FCA:Sch2:item7(e):L2170` | FCA row 2 | Substitution of an external statutory offence-category reference | Replaces FCA Schedule 2, Item 7(e), removing the former narrow DVA s 18(1)(a) reference and referring to an order in terms of the DVA generally or the Protection from Harassment Act. |
| `DVA:schedule:PHA:s1(2):L2179` | PHA row 3 | Substitution of an alternative-remedy / non-exclusion provision | Replaces PHA s 1(2), removing the bracketed “[or stalking]” from the DVA relief cross-reference. This does not remove stalking conduct from DVA harassment, where it remains within the DVA definition. |
| `DVA:schedule:PHA:s10(5)(a):L2191` | PHA row 3 | Substitution of a conditional non-refusal safeguard | Replaces PHA s 10(5)(a). Subject to the stated proviso concerning an existing or pending DVA protection-order application against harassment, the court may not refuse relief merely because other legal remedies are available. The two protected outcomes are separately represented by child labels (i) and (ii) below. |
| `DVA:schedule:SCA:s47(1):L2209` | SCA row 4 | Substitution of a procedural exception and consent safeguard | Replaces SCA s 47(1), expressly excepting a DVA application from the general restriction on civil process against a Superior Court judge, while retaining the specified judicial-consent safeguard for civil subpoenas. |

### Nested PHA outcomes in the Schedule

The existing parenthesised locator rows are child outcomes under the substituted PHA s 10(5)(a) unit, not separate top-level Schedule enactments:

| Existing B1 locator | Parent | Legal-effect class | Source disposition |
|---|---|---|---|
| `DVA:schedule:L2182:(a)` | PHA Schedule row | Amendment child / PHA s 1(2) | Substitution of PHA s 1(2), as mapped to `DVA:schedule:PHA:s1(2):L2179`. |
| `DVA:schedule:L2192:(b)` | PHA Schedule row | Amendment child / PHA s 10(5)(a) | Substitution of PHA s 10(5)(a), as mapped to `DVA:schedule:PHA:s10(5)(a):L2191`. |
| `DVA:schedule:L2203:(i)` | PHA s 10(5)(a) replacement | Protected outcome | The court may not refuse to issue a protection order merely because other legal remedies are available, subject to the proviso. |
| `DVA:schedule:L2204:(ii)` | PHA s 10(5)(a) replacement | Protected outcome | The court may not refuse to impose a condition or make an order merely because other legal remedies are available, subject to the proviso. |

The five amendment units are siblings under the four Schedule parent rows. The two PHA amendment operations are siblings under the PHA row; the (i)/(ii) outcomes are nested under the s 10(5)(a) replacement. No sixth amendment operation is inferred from the nested outcome labels.

## 4. Existing Lean correspondence — source disposition is not external-law formalisation

Existing candidate anchors in the repository include:

- CPA s 40(1)(q): `ScheduleCPASection40Facts`, `ScheduleCPASection40Ground`;
- FCA Schedule 2 Item 7(e): `ScheduleFirearmsOffenceBasis`, `ScheduleFirearmsUnfitnessEnquiryFacts`, `ScheduleFirearmsUnfitnessEnquiryGround`;
- PHA s 1(2): `ScheduleProtectionFromHarassmentSection1Facts`;
- PHA s 10(5)(a): `ScheduleProtectionFromHarassmentSection10Facts`;
- SCA s 47(1): `ScheduleSuperiorCourtsActSection47Facts`, `ScheduleSuperiorCourtsActSection47Compliant`.

These are DVA Schedule-interface anchors only. They do not formalise the full CPA arrest regime, FCA licensing/unfitness framework, PHA remedies/procedure or SCA judicial-process regime. The two PHA s 10(5)(a) outcomes and their same-complainant/proviso semantics remain subject to the existing targeted B2 audits; this B1 note does not replace them.

## 5. Source-ID and transcription controls

The current B1 locator ledger's parenthesised Schedule labels (a), (b), (i) and (ii) are not the five amendment operations by themselves. The four enactment groups and five operative amendment units are the separate unnumbered Schedule source units in `b1-preamble-and-schedule-source-units-2026-12-23.md`; they are now added to the B1 locator ledger with explicit IDs and legal-effect classifications.

The CPA target is paragraph (q), not (g). The existing Gazette page-image audit confirms the printed page; the OCR/text-layer variation is not enacted text. The working DVA Schedule transcription uses (q). The Schedule's table heading and column labels are structural transcription matters, not independent amendments.

## 6. Acceptance and remaining boundary

- [x] Confirm current s 20 whole-section substitution and Schedule insertion by Act 14/2021 s 27.
- [x] Preserve original DVA s 20's CPA amendment as a superseded historical provision, distinct from current s 20.
- [x] Reconcile the current s 20 operative sentence as a Schedule cross-reference.
- [x] Reconcile four Schedule parent enactment rows and five operative amendment units.
- [x] Reconcile the two nested PHA outcomes under the PHA s 10(5)(a) amendment.
- [x] Confirm that Act 14/2021 s 28(1) makes commencement proclamation-dependent; leave the actual commencement date for s 20 and the Schedule unresolved within the permitted source corpus.
- [x] Reuse the existing printed p. 66 image verification for the CPA paragraph (q) target; make no new image-inspection claim.
- [x] Map current source IDs to existing typed DVA Schedule-interface anchors.
- [ ] Complete B2 semantic review and adversarial regressions for the five Schedule amendment units and s 20 cross-reference.
- [ ] Complete current-version/temporal review of the four external enactments only to the extent required by DVA dependencies.
- [ ] Complete A1 global source-currency/discrepancy disposition and independent South African legal review.

**No Lean code changed and no Lean CI was run in this source-only increment.**

## 7. Primary authorities

- Domestic Violence Amendment Act 14 of 2021, s 27 and Schedule, GG 45824, printed folios 64 and 66: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Original DVA s 20, Act 116 of 1998, GG 19537, printed folio 20: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf
- Existing Gazette image audit: `source/act14-2021-s20-schedule-audit.md`.

## Active DVA-only implementation reconciliation — 29 December 2026

The active Lake targets are `DVAActOnly` and `DomesticViolenceActCore` (`lakefile.lean`). The legacy `DomesticViolence` aggregate is excluded from the Act-only build. Earlier references to legacy Schedule declarations therefore did not establish active-build coverage. The active `DVAActOnly.Schedule` module has now been extended with five provision-level DVA Schedule interfaces, imported by `DomesticViolenceActCore`:

- CPA s 40(1)(q): same suspected person and act, reasonable suspicion, DVA s 1 act and offence-under-law condition.
- FCA Schedule 2 item 7(e): DVA/PHA crime-or-offence class only. FCA conviction, s 103(1) exclusion and enquiry procedure remain external conditions and are deliberately not formalised as part of the DVA-only project.
- PHA s 1(2): same-person identity binding for the DVA-eligible applicant and PHA applicant.
- PHA s 10(5)(a): literal disjunctive proviso, both protected refusal outcomes, and competence only for the condition/other-order limb.
- SCA s 47(1): DVA summons/notice-of-motion exception and role-specific consent for civil subpoenas, with no DVA-application waiver of subpoena consent.

The module contains positive, negative and boundary theorems for these interfaces. The active core exposes the five-target inventory theorem. Exact-head full CI [52486463029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52486463029) passed, including the executable model inventory. This closes the active-code implementation gap for the five DVA Schedule contributions; it does not close the B2 element-by-element semantic acceptance or independent legal review. The FCA target Act is not formalised generally.
