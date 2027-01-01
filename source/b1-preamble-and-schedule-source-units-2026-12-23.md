# B1 Preamble and Schedule source-unit register — 23 December 2026

**Source:** `source/domestic-violence-act-116-of-1998.md`, lines 34–57 and 2151–2229.  
**A1 authority:** original Act 116/1998, GG 19537 (Preamble/long title); Act 14/2021 s 27, GG 45824 (Schedule insertion).  
**Status:** Preamble, long title, enacting formula and Arrangement source units are now primary-source located and legally classified in `b1-primary-source-reconciliation-preamble-and-arrangement-2026-12-24.md`. The Preamble text collation reuses the existing page-image checked record; the Arrangement insertion is anchored to Act 14/2021 s 1. Act 14/2021 s 28(1) makes commencement proclamation-dependent, but proclamations are excluded by the binding DVA source mandate, so the actual commencement date remains unresolved. Schedule parent/child hierarchy is separately validated in `b1-primary-source-reconciliation-section-20-and-schedule-2026-12-24.md`. A1 and B1 remain globally open.

## 1. Long title, Preamble and enacting formula

| Source-unit ID | Locator | Source line(s) | Enacted content unit | Candidate legal-effect class | Lean anchor / disposition |
|---|---|---:|---|---|---|
| DVA:long-title:L34 | Long title | 34–35 | Purpose descriptor: issuing protection orders regarding domestic violence and connected matters. | Interpretive scope descriptor; not a standalone operative rule. | No separate predicate; retained as Act identity/context. |
| DVA:preamble:recognition:01:L39 | Preamble — Recognition 1 | 39–43 | Domestic violence is a serious social evil. | Interpretive recognition. | `PreambleRecognition.domesticViolenceIsSeriousSocialEvil` |
| DVA:preamble:recognition:02:L39 | Preamble — Recognition 2 | 39–43 | High incidence of domestic violence within South African society. | Interpretive recognition. | `PreambleRecognition.highIncidenceInSouthAfricanSociety` |
| DVA:preamble:recognition:03:L39 | Preamble — Recognition 3 | 39–43 | Victims are among the most vulnerable members of society. | Interpretive recognition. | `PreambleRecognition.victimsAmongMostVulnerable` |
| DVA:preamble:recognition:04:L39 | Preamble — Recognition 4 | 39–43 | Domestic violence takes many forms. | Interpretive recognition. | `PreambleRecognition.domesticViolenceTakesManyForms` |
| DVA:preamble:recognition:05:L39 | Preamble — Recognition 5 | 39–43 | Acts may be committed across a wide range of domestic relationships. | Interpretive recognition. | `PreambleRecognition.actsOccurAcrossWideRangeOfDomesticRelationships` |
| DVA:preamble:recognition:06:L39 | Preamble — Recognition 6 | 39–43 | Remedies previously available to victims proved ineffective. | Interpretive recognition. | `PreambleRecognition.existingRemediesProvedIneffective` |
| DVA:preamble:constitutional:01:L44 | Preamble — Constitutional regard 1 | 44–45 | Right to equality. | Constitutional interpretive regard. | `PreambleConstitutionalRegard.equality` |
| DVA:preamble:constitutional:02:L44 | Preamble — Constitutional regard 2 | 44–45 | Right to freedom and security of the person. | Constitutional interpretive regard. | `PreambleConstitutionalRegard.freedomAndSecurityOfPerson` |
| DVA:preamble:international:01:L45 | Preamble — International regard 1 | 45–48 | State commitments and obligations towards ending violence against women. | International interpretive regard. | `PreambleInternationalRegard.endingViolenceAgainstWomen` |
| DVA:preamble:international:02:L45 | Preamble — International regard 2 | 45–48 | State commitments and obligations towards ending violence against children. | International interpretive regard. | `PreambleInternationalRegard.endingViolenceAgainstChildren` |
| DVA:preamble:international:03:L46 | Preamble — International regard 3 | 46–48 | UN Convention on the Elimination of All Forms of Discrimination Against Women. | Treaty commitment named in Preamble. | `PreambleInternationalRegard.cedawCommitment` |
| DVA:preamble:international:04:L46 | Preamble — International regard 4 | 46–48 | UN Convention on the Rights of the Child. | Treaty commitment named in Preamble. | `PreambleInternationalRegard.conventionOnRightsOfChildCommitment` |
| DVA:preamble:purpose:01:L51 | Preamble — Purpose 1 | 51–54 | Afford victims maximum protection from domestic abuse that law can provide. | Statutory purpose; interpretive context, not a free-standing remedy. | `PreamblePurpose.maximumProtectionFromDomesticAbuse` |
| DVA:preamble:purpose:02:L51 | Preamble — Purpose 2 | 51–54 | Introduce measures ensuring relevant organs of State give full effect to the Act. | State-implementation purpose. | `PreamblePurpose.measuresForOrgansOfStateToGiveFullEffect` |
| DVA:preamble:purpose:03:L51 | Preamble — Purpose 3 | 51–54 | Convey State commitment to elimination of domestic violence. | Statutory purpose. | `PreamblePurpose.stateCommitmentToEliminationOfDomesticViolence` |
| DVA:enacting-formula:L56 | Enacting formula | 56 | Parliament enacts the Act. | Formal enactment formula; not an independent duty or offence. | No separate predicate. |

**Inventory reconciliation:** the existing `DomesticViolence/Preamble.lean` contains 6 recognitions, 2 constitutional regards, 4 international regards and 3 purposes, with cardinality proofs and a distinctness proof for the three purposes. The source-unit count now aligns with those typed inventories. The Preamble is not converted into independent arrest powers, offences, deadlines or remedies.

## 2. Arrangement of Sections — informational index

| Source-unit ID | Locator | Source line(s) | Disposition |
|---|---|---:|---|
| DVA:arrangement-of-sections:L59 | Arrangement of Sections | 58–95 | Inserted by Act 14/2021 s 1, GG 45824, printed folios 2 and 4. Act 14/2021 s 28(1) makes commencement proclamation-dependent; the actual commencement date is unresolved under the permitted source boundary. It is a navigation/arrangement index with 34 entries (33 numbered section headings and the Schedule). The Preamble is not listed; it is counted separately in the repository's 35-component inventory. The titles do not independently create duties, powers, offences or remedies. |

The arrangement list is kept separate from the operative source-unit count. The active `DVAActOnly/Arrangement.lean` enumerates 33 numbered section headings plus Schedule (34 entries) and proves length, uniqueness and Schedule-last. The Arrangement is navigation only, not 34 additional legal rules. Exact-head CI passed at `085000b6a33b2141c6a8e10bb1ba8db727d0f794` ([53111730949](https://github.com/zharia/legal-za-domestic-violence-act)).

**Preamble/Arrangement source-unit disposition:** all 18 non-Schedule units are mapped to active DVA-only modules and accepted; the nine Schedule parent/operative units are accepted in Batch 10. The 27-row Preamble/Schedule register is therefore mapped in full. A1 source-currency/effective-interval review remains globally open.

## 3. Schedule table — parent enactment groups

| Parent source-unit ID | DVA Schedule row | Source line(s) | Amended enactment | Amendment children |
|---|---|---:|---|---|
| DVA:schedule:group:CPA:L2159 | Schedule row 1 | 2159–2169 | Criminal Procedure Act 51 of 1977 | CPA s 40(1)(q) replacement |
| DVA:schedule:group:FCA:L2170 | Schedule row 2 | 2170–2178 | Firearms Control Act 60 of 2000 | Schedule 2 item 7(e) replacement |
| DVA:schedule:group:PHA:L2179 | Schedule row 3 | 2179–2208 | Protection from Harassment Act 17 of 2011 | PHA s 1(2) replacement; PHA s 10(5)(a) replacement |
| DVA:schedule:group:SCA:L2209 | Schedule row 4 | 2209–2228 | Superior Courts Act 10 of 2013 | SCA s 47(1) replacement |

## 4. Schedule operative amendment units

| Source-unit ID | Canonical candidate locator | Source line(s) | Operative amendment | Candidate legal-effect class | Lean anchor |
|---|---|---:|---|---|---|
| DVA:schedule:CPA:s40(1)(q):L2159 | Schedule / CPA s 40(1)(q) | 2159–2169 | Replaces CPA s 40(1)(q) with the domestic-violence reasonable-suspicion arrest ground. | External-statute amendment made by DVA s 20; DVA Schedule interface. | `ScheduleCPASection40Facts`, `ScheduleCPASection40Ground` |
| DVA:schedule:FCA:Sch2:item7(e):L2170 | Schedule / FCA Schedule 2 item 7(e) | 2170–2178 | Replaces item 7(e) so that the Schedule 2 class of crimes/offences includes offences in terms of the DVA or Protection from Harassment Act. | External-statute amendment made by DVA s 20; offence-category interface for s 103(2) unfitness enquiry. | `ScheduleFirearmsOffenceBasis`, `ScheduleFirearmsUnfitnessEnquiryFacts`, `ScheduleFirearmsUnfitnessEnquiryGround` |
| DVA:schedule:PHA:s1(2):L2179 | Schedule / PHA s 1(2) | 2179–2189 | Replaces the PHA provision so that a person who may apply for DVA relief is not prevented from applying under the PHA. | Non-exclusion / alternative-remedy interface. | `ScheduleProtectionFromHarassmentSection1Facts` |
| DVA:schedule:PHA:s10(5)(a):L2191 | Schedule / PHA s 10(5)(a) | 2191–2208 | Replaces the PHA refusal safeguard, preserving the two distinct outcomes: refusal to issue a protection order and refusal to impose a condition or make an order merely because other legal remedies are available. | Non-refusal safeguard with two distinct protected outcomes. | `ScheduleProtectionFromHarassmentSection10Facts` |
| DVA:schedule:SCA:s47(1):L2209 | Schedule / SCA s 47(1) | 2209–2228 | Replaces SCA s 47(1), excluding a DVA application from the general prohibition on civil process against a judge and preserving the specified consent requirement for civil subpoenas. | Procedural exception and consent interface. | `ScheduleSuperiorCourtsActSection47Facts`, `ScheduleSuperiorCourtsActSection47Compliant` |

**Schedule reconciliation:** four parent enactment rows contain five amendment units. The fifth unit is the second distinct Protection from Harassment Act amendment. The Schedule is an operative part of DVA s 20; the external Acts themselves remain outside this project's scope except for these exact DVA-created interfaces.

## 5. Acceptance and remaining work

- The Preamble's 6/2/4/3 inventories now have explicit primary-source locators, bounded legal-effect classes and matching Lean declaration names.
- The enacting formula and long title have explicit non-operative dispositions.
- The Arrangement of Sections is separated from substantive provisions.
- The Schedule's four parent enactment rows and five operative amendment units have explicit source-unit IDs and candidate Lean anchors.
- The Schedule source register is cross-linked to `section-20-schedule-formalisation-audit-2026-12-23.md` and the five Schedule regressions in `DomesticViolence/Verification.lean`.

This supplement closes the **structural identification** of the previously unnumbered Preamble and Schedule units. It does not itself establish that every Preamble recital has independent legal effect (it does not), that the Schedule's external statutory interfaces are fully modelled beyond the identified DVA amendment scope, or that the whole Act is complete. The Preamble/front-matter source units and Arrangement index are reconciled in `b1-primary-source-reconciliation-preamble-and-arrangement-2026-12-24.md`; this does not close A1, B1 or B2 globally.


## Schedule SCA s 47(1) semantic anchor update — 24 December 2026

The SCA s 47(1) interface now uses `ScheduleSuperiorCourtsActSection47Compliant` and typed judge-capacity/consent-authority mappings. The previous name `ScheduleSuperiorCourtsActProceedingPermitted` was withdrawn because it suggested that compliance with s 47(1) independently authorises a proceeding. The source-unit ID remains `DVA:schedule:SCA:s47(1):L2209`; source and tests are documented in `source/schedule-sca-s47-1-role-specific-consent-2026-12-24.md`. The B1 locator is still a candidate pending full A1/B1 authoritative reconciliation.


## PHA s 10(5)(a) semantic anchor update — 24 December 2026

The Schedule unit `DVA:schedule:PHA:s10(5)(a):L2191` now maps to `SchedulePHASection10Facts`, `SchedulePHASection10ComplainantLinked` and `SchedulePHARefusalProhibited`. The model distinguishes the condition/order competence qualifier from the protection-order limb and preserves same-complainant referential continuity. Detailed note: `source/schedule-pha-s10-5a-competence-and-identity-2026-12-24.md`. This is a semantic-anchor update; the B1 locator remains provisional pending authoritative source/version review.


## 6. Schedule primary-source and B1 validation — 24 December 2026

The Schedule's four parent enactment groups and five operative amendment units have now been reconciled against Act 14/2021 s 27 and the existing exact Gazette collation. Current canonical IDs are:

- `DVA:schedule:group:CPA:L2159` → `DVA:schedule:CPA:s40(1)(q):L2159`;
- `DVA:schedule:group:FCA:L2170` → `DVA:schedule:FCA:Sch2:item7(e):L2170`;
- `DVA:schedule:group:PHA:L2179` → `DVA:schedule:PHA:s1(2):L2179` and `DVA:schedule:PHA:s10(5)(a):L2191`;
- `DVA:schedule:group:SCA:L2209` → `DVA:schedule:SCA:s47(1):L2209`.

The current s 20 operative sentence is separately registered as `DVA:s-20:operative-sentence:L2133`. The two nested PHA outcomes (i) and (ii) remain children of the PHA s 10(5)(a) substitution. Existing printed p. 66 image evidence confirms the CPA target is paragraph (q), resolving the OCR “(g)” variation. The source note does not formalise the full external Acts or claim fresh image inspection: `source/b1-primary-source-reconciliation-section-20-and-schedule-2026-12-24.md`.


## 7. Preamble/front-matter primary-source reconciliation — 24 December 2026

The original long title, all three Preamble recitals and the enacting formula are anchored to Act 116/1998, GG 19537, printed folio 2. The existing page-image checked retained-text collation is reused; no fresh image inspection is claimed. The 15 typed Preamble items are classified as six recognitions, two constitutional regards, four international regards/named referents and three purposes. None is converted into an independent offence, remedy, deadline or actor-specific duty.

The Arrangement is separately anchored to Act 14/2021 s 1, GG 45824, printed folios 2 and 4. Its actual commencement date remains unresolved because Act 14/2021 s 28(1) requires a proclamation, which is excluded by the binding source mandate. It contains 34 entries (33 numbered sections plus Schedule), not 35; the Preamble is a separate component in the repository's 35-component inventory. See `b1-primary-source-reconciliation-preamble-and-arrangement-2026-12-24.md`.


## Batch 14 acceptance — 1 January 2027

All 18 front-matter/Arrangement units are accepted. The exact long title and enacting formula are retained as constants; all 15 Preamble items are typed and counted; the 34 Arrangement entries are typed, unique and ordered. Both modules are imported by the active core. Exact-head full CI passed at `085000b6a33b2141c6a8e10bb1ba8db727d0f794` ([53111730949](https://github.com/zharia/legal-za-domestic-violence-act)). Combined with Batch 10's nine Schedule units, the 27-row Preamble/Schedule register is fully mapped.