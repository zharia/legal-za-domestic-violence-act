# Current Act section 7 — source-to-model unit matrix

**Review date:** 31 December 2026  
**Sole target:** the current amended wording of Act 116 of 1998, s 7.  
**Primary source record:** `source/section-7-exact-gazette-collation.md`.  
**Working current-text source:** `source/domestic-violence-act-116-of-1998.md`, lines 1477–1598.  
**Status:** all numbered current s 7 units mapped to active DVA-only modules; final AR-050 semantic/source/reverse-traceability acceptance remains open.

## Scope and temporal boundary

This matrix maps only the single current amended s 7 text. Act 14 of 2021, s 13, supplies the amendment operations for s 7(1), (2), (4A), (5) and (7). Subsections (3), (4) and (6) are retained in the current Act and are modelled as current text. Act 14, s 28(1), makes commencement proclamation-dependent; the excluded proclamation cannot establish an effective date under the scope mandate. The effective interval for the substituted/inserted units remains unresolved. No superseded s 7 wording or historical alternative model is a deliverable.

## Current-unit matrix

| Current statutory unit | Current source locator | Active DVA-only model | Principal obligations / semantic gates represented |
|---|---|---|---|
| s 7(1), opening chapeau | s 7(1), lines 1479–1480 | `DVASection7_1ProhibitionContextQualifies` in `Section7ProhibitionRoutes.lean` | Court qualification; protection-order source restricted to s 5 or s 6; complainant and respondent identities; direct complainant/respondent identity continuity. |
| s 7(1)(a) | line 1482 | `DVASection7_1AProhibitionPermitted` | Qualifying DVA domestic-violence evidence against the same complainant; supplied actor identity, where present, matches respondent; committing/attempting modes represented. |
| s 7(1)(b) | line 1484 | `DVASection7_1BProhibitionPermitted` | Helper is another person, respondent enlistment and helper intention are represented; evidence subject and any supplied actor identity are linked. |
| s 7(1)(c) | lines 1486–1488 | `DVASection7_1_CSharedResidenceProhibitionPermitted`; `DVASection7_1_CResidenceDefinitionLinked` | DVA-defined residence, same complainant/respondent pair, shared-residence identity, DVA-qualified court and the paragraph-specific complainant best-interests proviso. |
| s 7(1)(d) | line 1490 | `DVASection7_1DSpecifiedPartProhibitionPermitted`; `DVASection7_1_DResidenceDefinitionLinked` | Specified part belongs to the same shared residence; specified-part identity equals the order target; paragraph (c)'s best-interests proviso is not imported into this distinct route. |
| s 7(1)(e) | line 1492 | `DVASection7_1EComplainantResidenceProhibitionPermitted`; `DVASection7_1_EResidenceDefinitionLinked` | Complainant's residence is tied to the DVA s 1 residence definition; no shared-residence requirement is imported. |
| s 7(1)(f) | line 1494 | `DVASection7_1FPlaceProhibitionPermitted` | Target place identity equals the order's target; selected workplace or place-of-studies kind must satisfy its matching qualification. |
| s 7(1)(g) | lines 1496–1498 | `DVASection7_1GPreventionProhibitionPermitted`; `DVASection7_1_GResidenceDefinitionLinked` | Complainant ordinarily lives/lived in the shared residence; prevention is specified as prohibited; whole-residence and specified-part branches are coherent; specified-part identity matches order target and same residence. |
| s 7(1)(gA) | lines 1500–1501 | `DVASection7GAProtectionOrderTermQualifies` in `Section7ElectronicCommunicationOrderTerm.lean` | Typed electronic communication; same s 7(1) protection-order context; order and respondent identity continuity; electronic-communication definition is DVA-derived. |
| s 7(1)(h) | line 1503 | `DVASection7_1HOtherSpecifiedActProhibitionPermitted` | Other-act identity equals the act identity specified in the protection order. |
| s 7(2), opening and necessity | lines 1506–1508 | `DVASection7_2AdditionalConditionPermitted` in `Section7AdditionalConditions.lean` | Additional condition attaches to a qualifying s 7(1) order; same order/source/court/complainant/respondent; order-made fact; DVA-qualified court; reasonable necessity. |
| s 7(2)(a)(i) | lines 1509–1512 | `DVASection7_2WeaponSeizureTermCompliant` | Weapon evidence and respondent possession/control; DVA weapon qualification; s 9 remains an opaque internal DVA cross-reference. |
| s 7(2)(a)(ii) | lines 1509–1515 | `DVASection7_2PeaceOfficerAccompanimentTermCompliant` | DVA-qualified peace officer; same complainant; accompaniment to the specified place; destination identity matches specified-place identity; assistance with personal-property collection arrangements. |
| s 7(2)(a), conjunction | lines 1509–1515 | `DVASection7_2OrderTermsCompliant` | Both subparagraph (i) and (ii) terms are required when paragraph (a) is selected; separate negative regressions reject omission of either term. |
| s 7(2)(b) | lines 1517–1519 | `DVASection7_2PoliceStationRecommendationCompliant` | Recommendation binds the relevant station to the station the complainant is recommended to approach; prosecution-purpose investigation against respondent retained; it remains a recommendation, not a prosecution order. |
| s 7(3) | lines 1522–1524 | `DVASection7_3HousingPaymentPermitted` in `Section7SharedResidenceHousingPayments.lean` | Operates only with s 7(1)(c) prohibition; respondent payer and shared-residence identity; rent/mortgage alternatives; both parties' financial needs/resources. |
| s 7(4) | lines 1526–1528 | `DVASection7EmergencyMonetaryReliefOrderMayBeMade`, `...OrderIssued`, `...OrderHasEffect` in `Section7EmergencyMonetaryRelief.lean` | Emergency relief discretion; DVA-qualified court; same-party financial needs/resources; issued order has civil judgment effect of a magistrates' court. |
| s 7(4A)(a) | lines 1530–1537 | `DVASection7_4AAppearanceOrderCompliant` in `Section7SubstanceAbuseEnquiry.lean` | Section 6 hearing evidence; probable external s 33(1) gateway remains opaque; specified magistrates' court and jurisdiction; place/date/time; external s 35 purpose opaque; same hearing/order/respondent identities. |
| s 7(4A)(b) | lines 1539–1543 | `DVASection7_4AWarrantCompliant` | Discretionary warrant; failure at the exact ordered place/date/time; magistrate of relevant court; prosecutor request and attachment; apprehension/production direction; external s 33(3) reference opaque. |
| s 7(4A)(c) | lines 1545–1546 | `DVASection7_4AReportDutySatisfied` | Mandatory report acquisition; report-acquiring prosecutor is the same prosecutor attached to the relevant court. |
| s 7(4A)(d) | lines 1548–1553 | `DVASection7_4AContextualApplicationSatisfied` | External s 35 applies with necessary contextual changes to the respondent appearing under paragraph (a), and paragraph (c) report treated as external s 33(4) report; external content remains opaque. |
| s 7(4A)(e) | lines 1555–1559 | `DVASection7_4ARecordProductionCompliant` and `DVASection7_4ARecordCertificationQualifies` | Same section 6 hearing record; clerk or electronic transcriber certification; production subject to s 7(5) and any paragraph (a) court direction. |
| s 7(5)(a) | lines 1561–1565 | `DVASection7_5AddressOmissionCompliant` in `Section7AddressProtection.lean` | Five protected detail classes; omission is default; inclusion requires necessity from order terms; protected person identity and order links. |
| s 7(5)(b) | lines 1567–1570 | `DVASection7_5SafetyDirectionCompliant` | Court direction prevents disclosure in a manner endangering safety, health or wellbeing; same protected person and DVA-qualified court. |
| s 7(5)(c) | lines 1572–1574 | `DVASection7ChildAddressNonDisclosureCompliant` in `Section7ChildSafeguards.lean` | DVA child definition; same order and protected person; physical, home and work addresses withheld until children’s court inquiry has been held. |
| s 7(6)(a)–(b) | lines 1577–1581 | `DVASection7ChildContactPowerQualifies` | DVA child and same-child identity; DVA-qualified court; best-interests finding; refusal and contact-order branches; conditions belong to the contact branch and are court-specified when present. |
| s 7(7)(a) | lines 1583–1591 | `DVASection7_7RefusalCompliant` in `Section7OtherRemedies.lean` | Court may not refuse protection order, condition or other competent s 7 order merely because other legal remedies are available. |
| s 7(7)(b) | lines 1593–1597 | `DVASection7_7LimitedPeriodDutySatisfied` | Court opinion triggers mandatory limited-period provision to afford the party opportunity to seek relief under the same typed other-law reference; the named Maintenance Act, 1998, is represented as an opaque named reference, with a generic opaque constructor for other relevant laws. No external statute content or unsupported citation requirement is added. |

## Integration and verification

All listed modules are imported by `DomesticViolenceActCore.lean` under the DVA-only core. The section 7 source collation is `source/section-7-exact-gazette-collation.md`; the current-text source and permitted Act/amending-Act sources are controlled by `docs/CURRENT_ACT_BASELINE.md`, `docs/DVA_SCOPE_MANDATE.md` and `source/dva-provision-version-interval-register.md`.

Latest integrated current-Act code head: `9d7e0c6724bfa543efb0ddab6a02f98344cd0c8f`; exact-head full CI [52981098391](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52981098391) passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Individual bounded refinements and their negative regressions are separately recorded in `source/dva-section7-*.md` and the current checklist.

## Closure boundary

This matrix establishes current-unit routing, not final legal acceptance. AR-050 remains open until every row has a completed source-to-predicate/test and predicate-to-source review, all statutory provisos and discretionary/mandatory branches are independently checked against the permitted text, the current source transcription and exact Gazette collation are reconciled, and all outstanding findings are dispositioned. The effective interval remains unresolved where Act 14/2021 s 28(1) requires excluded proclamation evidence. No historical version model is included.
