> **Current amended Act completion status (31 December 2026):** The current-Act formalisation is substantial but **not complete**. Historical versions are not a deliverable; amendment provenance is retained only to establish the present wording and legal effect. See the [current Act baseline](docs/CURRENT_ACT_BASELINE.md), [current Act currency check](source/current-act-currency-check-2026-12-31.md) and [current-only completion checklist](docs/CURRENT_ACT_COMPLETION_CHECKLIST.md). Work continues directly on `main`; no branches or pull requests. The latest accepted current-law code head is `9d7e0c6724bfa543efb0ddab6a02f98344cd0c8f`, verified by exact-head full CI [52981098391](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52981098391), including executable model inventory, including the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The current-law scope and chronology cleanup are recorded in `docs/COMPLETION_PROGRESS.md`. Section 21(2) now follows the enacted three-class savings rule without adding a pending-at-commencement condition; U-081 is resolved. Section 22's actual commencement date remains unassigned because the permitted current-Act text does not provide proclamation evidence. The s 7(1)(d), (g), (gA), (2), (5)(a), (5)(c), (6) and (7) current-law context/identity corrections are accepted bounded increments; U-111–U-115 are resolved as bounded section 7 corrections; AR-050 remains open for complete nested-unit semantic/source/reverse-traceability acceptance. Section 7(2)(a) enforces both terms joined by the current text's “and”; U-108 is resolved and exact-head full CI [52953197705](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52953197705) passed. Section 7(3) has explicit payer and shared-residence identity regressions; exact-head full CI [52953675251](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52953675251) passed. Section 7(4A)(c) binds report acquisition to the attached prosecutor, and section 7(4A)(a) binds evidence to the same hearing/order/respondent; U-116 and U-117 are resolved with exact-head full CI [52955273333](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52955273333) passed. Section 16 now models only the current amended appeal/review cross-references to the Magistrates' Courts Act 1944 and Superior Courts Act 2013, without importing either Act's substantive rules; the latest core exposes only these current references. Section 7(1)(f) and (h) now bind the target place/act identity to the protection order, with kind-specific workplace/study-place qualification; U-118 is resolved by exact-head CI [52974413882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52974413882). Sections 7(1)(d) and (g) now also bind the specified-part identity to the same target in the protection order; exact-head CI [52976408661](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52976408661) passed and U-119 is resolved. Section 7(2)(b) now binds the recommendation to the relevant police station and expressly requires recommending that the complainant approach that station; U-120 is resolved by exact-head CI [52977027017](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52977027017). Section 7(2)(a)(ii) now binds the accompaniment destination to the specified place; U-121 is resolved by exact-head CI [52977533378](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52977533378). Section 7(7)(b) now explicitly represents the Maintenance Act, 1998, as the named example while keeping other laws opaque; U-122 is resolved. Unused order metadata has been removed from the s 7(7)(a) refusal facts; U-123 is resolved by exact-head CI [52980519095](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52980519095). The current Act transcription now removes all 38 excluded proclamation-derived 14 April 2023 commencement assertions and the Proclamation R.117 citation; those effective intervals are explicitly unresolved under the permitted source boundary. See `source/current-act-transcription-current-scope-cleanup-2026-12-31.md`. The current-only checklist supersedes the former broad-scope checklist. Section 9(1) enforces the mandatory seizure-order trigger and covers every statutory threat-target class, best-interests subject class and risk ground. Sections 9(2)–(3) cover same-weapon custody/return/forfeiture, all three forfeiture grounds, same-court retention/return/forfeiture identity and court-ordered forfeiture. Section 9(4)(a) tests both notification recipients, timing, prescribed manner and s 6 linkage (CI [52628831323](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52628831323)); section 9(4)(b) tests each conditional station-commander duty (CI [52627789628](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52627789628)). Section 10(2) now requires an actual s 10(1) application before a court order may issue, while preserving judicial discretion; exact-head CI [52630567423](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52630567423) passed. Section 11(1) adds non-qualifying-court attendance rejection; section 11(2) adds direct-identity, law-report safeguard and court-direction boundary tests; exact-head CI [52632484011](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52632484011) passed. Section 12 now proves the exact, duplicate-free original/substituted jurisdiction catalogues (eight original and eleven substituted bases), applies the no-specific-minimum-period rule only to the statutory party/basis combinations in s 12(2), excluding cause-of-action paragraph (c), and separately versions the s 1 court definition across the original, Act 31/2008 and Act 14/2021 texts; exact-head CI [52676418166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52676418166) passed. Its complainant bridge tests all four original and five substituted connections; its respondent bridge tests all three original and five substituted connections, with identity, version and court-area binding; exact-head CI [52650612999](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52650612999) passed. The original Act p. 16 and substituted Act 14/2021 p. 54 Gazette images were visually checked. Section 1's parent/parental-responsibility route now binds both parties to the same under-18 child and the exact relationship record used by the direct complainant; negative tests reject child mismatch, age 18 and either missing party link. The s 18B child-topic predicate is also recorded as consuming the DVA under-18 definition. AR-068 remains partial pending complete nested-unit/source/version/semantic/reverse-traceability review. Section 15(2) now has separate negative regressions for omission of each of its four mandatory cost categories; the four-category list is duplicate-free. Exact-head CI [52637414408](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52637414408) passed. U-076 remains open; the s 5B(6)/(7) references are preserved literally. The proclamation-based legacy s 10 version selector is quarantined and the active effective interval remains unresolved. The expanded s 10 application/opposition/court/notice regression suite passed exact-head CI [52631817958](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52631817958). Exact-head CI [52627084077](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52627084077) and [52627453283](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52627453283) also passed. Section 8(6) has a positive non-applicability boundary; section 8(4) rejects a missing notice in the insufficient-grounds branch and failure to forward the duplicate original immediately (CI [52621538096](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52621538096)); section 8(5) has separate negative regressions for omission of each of its four harm factors. Section 8(1) has explicit mandatory authorisation/suspension and s 7-compliance boundary regressions; section 8(2) positively covers both statutory warrant-termination routes. The latest additions also reject s 7(5)(b) directions bound to the wrong protection order or protected person (CI [52618769961](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52618769961)) and s 7(1)(gA) communication terms bound to the wrong respondent or not specified in the protection order. The latest accepted section 7 increments cover: s 7(4) DVA court qualification; s 7(1)(c)/(3) respondent identity and both-party finance conditions; s 7(1)(c) section 5/6 order-source and rent-only/mortgage-only routes; s 7(2) actual order/recommendation evidence and nested party/order identity checks; s 7(1)(a) committing/attempting modes and s 7(1)(b) helper-enlistment/intention boundaries; and s 7(4A)(a)–(d) appearance, warrant, report and contextual-application stages. Focused reviews: `source/b2-ar051-nested-unit-semantic-review-2026-12-29.md`, `source/b2-s7-2-conjunction-interpretation-2026-12-29.md`, and `source/b2-s7-4a-regression-review-2026-12-29.md`. U-108 remains open: the s 7(2)(a)(i)–(ii) printed-conjunction reading is parameterised pending independent legal construction review. AR-050/AR-051/AR-052 and the complete 693-unit Stage 1 semantic/source/version/reverse-traceability audit remain open. Proclamation-dependent effective intervals remain unresolved under the permitted-source boundary. The controlling aggregate report and ordered 11-stage completion plan are in [Whole-Act Aggregate Status and Completion Plan](docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md); the itemised checklist is in [Outstanding Work](docs/OUTSTANDING_WORK_CHECKLIST.md). A green build alone is not legal completion.
>
> **Current execution — Stage 1:** the B1 locator ledger has 720 rows, the nested register has 693 distinct nodes, and the separate Preamble/Schedule register has 27. The three-register crosswalk maps all 720 locator rows one-to-one and accepts all 720 source paths with 720 unique proposed canonical statutory IDs, zero unmatched rows and zero destination collisions. The 355 previously Unassessed locator entries now carry mapped B1 source/hierarchy dispositions. The historical 676-row B1–B2 input membership is reconstructed row-by-row from the exact 686-row historical register snapshot (35 component headings, 589 labelled candidates and 52 definition parents, excluding ten supplemental nodes). The regenerated output attachment manifest reconciles all 693 current nested-register IDs: 483 attached across 93 ActRule entries, 22 multiply attached, 210 unattached and zero unknown. All 483 attached IDs are mapped to the 93 ActRule rows; the 26 remaining unattached component roots are now classified as structural-only headings, leaving 184 section 1 definition nodes for A5. The s 4(6), all three s 5B(5), and s 5B(12) nodes are attached. The sole operative s 14 and s 16 sentences are now attached to AR-071 and AR-074 respectively. All 93/93 B2 ActRule rows now map to exact active DVA-only modules. Element-level semantic acceptance, per-unit proof/test coverage and reverse traceability remain outstanding. Stage 1 remains open.
>
# DVA-only formalisation — controlling scope and current execution

**Scope: South Africa's Domestic Violence Act 116 of 1998 and amendments to that Act only.**

**Binding authority:** [DVA Scope Mandate](docs/DVA_SCOPE_MANDATE.md), [AGENTS.md](AGENTS.md), and [Active Execution Handoff](docs/ACTIVE_EXECUTION_HANDOFF.md).

**Scope quarantine:** the legacy `DomesticViolence/` model tree and delegated-instrument/form/directive/National-Instruction/external-statute work are excluded from the active DVA completion denominator. Run `make check-scope` to verify active imports and reject proclamation-derived commencement dates. The active core is `DVAActOnly` plus `DomesticViolenceActCore`; see the [Out-of-Scope Quarantine Register](docs/OUT_OF_SCOPE_QUARANTINE_REGISTER_2026-12-29.md) and the directory-level [`DomesticViolence/README.md`](DomesticViolence/README.md). Proclamation-dependent commencement dates are unresolved except where the amending Act itself states the date (DVA s 19A).

No other statute, regulation, prescribed form, directive, National Instruction, Legal Aid rule/manual, case law, policy, administrative instrument or inferred obligation is within scope. Where the DVA itself cross-refers to an external source, retain only the literal uninterpreted qualification needed to represent that DVA clause; do not import the external source.

### Latest accepted substantive increment — DVA section 10 (28 December 2026)

Section 10's variation/setting-aside process is formalised in `DVAActOnly/Section10Variation.lean`: written application notice to the other party and court; ten-day opposition notice; material-change, good-cause and proper-service findings; the complainant's free-and-voluntary application condition; and clerk forwarding to both parties. Exact-head full CI [52299325433](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52299325433) passed at `89bfbd77cca7cf9f191846a5e8f7c2c88a3b25ef`.

### Accepted increment — DVA section 16

Original and substituted section 16 appeal/review references are modelled as opaque cross-references only. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. Source: `source/dva-section16-appeal-review-cross-reference-2026-12-28.md`.

### Accepted increment — DVA section 15

Original and substituted s 15 costs rules are versioned in `DVAActOnly/Section15Costs.lean`, including the mandatory respondent cost order on a final s 6 order. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. Source: `source/dva-section15-costs-2026-12-28.md`.

### Accepted increment — DVA section 14

The retained section 14 entitlement to legal representation is formalised in `DVAActOnly/Section14LegalRepresentation.lean`, with party and represented-party identity continuity. No external professional-regulation or Legal Aid content is imported. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. Source: `source/dva-section14-legal-representation-2026-12-28.md`.

### Accepted increment — DVA section 13

The s 13(1)(c) alternative-service power is represented in `DVAActOnly/Section13AlternativeService.lean`. `DVAActOnly/Section13ServiceAndFees.lean` now binds the actual person served to the affected person, binds peace-officer status to the same actor under the DVA section 1 definition, and models the retained s 13(2) State fee-assistance scheme for both complainants and respondents without means. Prescribed manner and regulation content remain opaque. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. Sources: `source/dva-section13-alternative-service-2026-12-28.md`; `source/dva-section13-service-and-fees-2026-12-28.md`.

### Accepted increment — DVA section 12

Section 12 is modelled in `DVAActOnly/Section12Jurisdiction.lean`: eleven current connecting factors, the original/current version boundary (including the study connection and respondent-residence text), the date-sensitive no-specific-minimum-period rule, and Republic-wide enforceability. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. Source: `source/dva-section12-jurisdiction-2026-12-28.md`.

### Accepted increment — DVA section 11

Attendance and publication are implemented in `DVAActOnly/Section11AttendancePublication.lean` and integrated into the Act-only core. The model preserves the separate support-person caps, court-permission and exclusion rules, the direct/indirect identity-publication prohibition, and the 14 April 2023 version boundary for the paragraph (b) direction. The bona fide law-report proviso is modelled as an exception to application of that direction, not as a condition that all directed publications must be law reports. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. Source: `source/dva-section11-attendance-publication-2026-12-28.md`.


### Current increment — DVA sections 18A, 19 and 19A (verification pending)

Added `DVAActOnly/Section18ADirectives.lean`, `DVAActOnly/Section19Regulations.lean` and `DVAActOnly/Section19AParliamentaryDeadlines.lean`, integrated into the Act-only core. Section 18A covers Director-General issuance, Gazette publication, Minister's prior parliamentary submission, clerk-function scope and adequate disciplinary provision, including amendment/withdrawal in like manner. Section 19 preserves the discretionary regulation power and the six subject categories, with the parliamentary submission, finance-consultation and optional offence-penalty constraints. Section 19A records the 28 January 2023 12-month deadline, the 28 February 2023 failure-report deadline, instrument-specific reporting authority, the limited s 19 regulation deadline and late-submission validity preservation.

Sources: `source/dva-section18a-clerk-directives-2026-12-28.md`; `source/dva-section19-regulations-2026-12-28.md`; `source/dva-section19a-parliamentary-deadlines-2026-12-28.md`.

## Active formalisation path

The active Lake build is limited to `DVAActOnly` and `DomesticViolenceActCore`. The mixed-scope legacy `DomesticViolence` library is excluded from the active build and completion denominator. Continue directly on `main`; do not create branches or pull requests without explicit authorisation.

### Latest accepted execution increment — DVA section 9 weapon seizure and firearm follow-up (28 December 2026)

Added `DVAActOnly/Section9WeaponSeizure.lean` and integrated it into `DomesticViolenceActCore.lean`. The model covers the complete substituted s 9(1)–(4):

- **(1):** mandatory SAPS seizure order for a DVA-defined weapon in the respondent's possession/control, on either the threat ground or the best-interests ground. Threat targets and best-interests subjects are typed; all three respondent-risk grounds are enumerated. The threat route deliberately does not require use of the seized weapon.
- **(2):** paragraph (a) weapon classes are retained by SAPS; the clerk's evidence-record referral is joined to the relevant station commander, National Commissioner and same record-copy identity.
- **(3):** paragraph (b) objects are distinctly marked and held for the court-determined period. Return is controlled by court order, conditions and ownership. Forfeiture to the State requires one of the three statutory grounds.
- **(4)(a)–(b):** clerk notification after a final s 6 order is identity-bound to the court and recipients; the station commander determines firearm-authorisation status and fitness and reports the same fitness decision to the National Commissioner.

The DVA's external Firearms Control Act references and the Minister's Gazette value threshold remain opaque.

Source: [Section 9 exact Gazette collation](source/section-9-exact-gazette-collation.md) and [Section 9 formalisation record](source/dva-section9-weapon-seizure-2026-12-28.md).

**Accepted:** exact-head full CI [52298320494](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52298320494) passed at code head `aa4db53af9e4726824d415ce4bf829b328dfd546`.

### Latest accepted execution increment — DVA section 8(1)–(6) warrants and police breach response (28 December 2026)

The full section 8 sequence is now integrated through `DVAActOnly/Section8WarrantLifecycle.lean` and `DVAActOnly/Section8BreachResponse.lean`.

- **(1):** a protection order under s 5(2) or s 6 requires both the warrant-authorisation order and the suspension order. If issued, warrant execution suspension tracks compliance with s 7 terms.
- **(2):** warrant validity continues unless the protection order is set aside or the warrant is cancelled after execution.
- **(3):** a prescribed-form complainant affidavit and either an executed-and-cancelled or lost/destroyed existing warrant trigger the further-warrant duty. The new warrant is bound to the same complainant, respondent and protection order, and to the clerk/court concerned.
- **(4):** warrant/affidavit handover is bound to a live s 8 warrant. Reasonable grounds require immediate arrest; insufficient grounds require immediate written notice, respondent particulars, court/date/time, s 17(1)(a) charge, signed handover/explanation certificate and immediate duplicate-original forwarding. Duplicate production carries the statutory prima facie effect.
- **(5):** all four harm-assessment factors are mandatory; risk and prior-harm subjects are the complainant or a DVA-defined related person.
- **(6):** the member must explain the simultaneous-charge right and how to lay the charge where applicable.

Prescribed forms, SAPS-member status and s 17(1)(a) remain opaque DVA references.

Source records: [Warrant lifecycle](source/dva-section8-warrant-lifecycle-2026-12-28.md) and [Police breach response](source/dva-section8-police-breach-response-2026-12-28.md).

**Accepted:** exact-head full CI [52297023445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52297023445) passed at code head `7813146e117cd4f75d47577f4252fa50c9542529`.

### Latest accepted execution increment — remaining DVA section 7(1) prohibitions (28 December 2026)

Added `DVAActOnly/Section7ProhibitionRoutes.lean` and integrated it into `DomesticViolenceActCore.lean`, covering paragraphs (a), (b), (d), (e), (f), (g) and (h). Paragraphs (c) and (gA) remain in their dedicated modules.

- **(a):** committing or attempting a DVA-defined act of domestic violence. Where the selected DVA evidence supplies an actor identity, it must match the respondent.
- **(b):** enlisting another person to commit such an act. The helper must be distinct from the respondent; where evidence supplies an actor identity, it must match the helper.
- **(d):** entering a specified part of a residence shared by complainant and respondent. The paragraph (c) best-interests proviso is not imported into (d).
- **(e)–(f):** complainant's residence, workplace and place of studies are separate typed targets.
- **(g):** the complainant must ordinarily live or have lived in the shared residence; the prohibition targets respondent prevention of entry or remaining in the residence or a specified part.
- **(h):** the residual act remains open-ended but must be specified in the protection order.

Source record: [Remaining section 7(1) prohibition routes](source/dva-section7-remaining-prohibition-routes-2026-12-28.md).

**Accepted:** exact-head full CI [52294959911](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52294959911) passed at code head `61e7b7b6caea34317c8c13b6e70e5fc563fdab14`.

### Latest accepted execution increment — DVA section 7(4A)(a)–(e) substance-abuse enquiry (28 December 2026)

The Act-only model now covers the complete DVA s 7(4A) sequence across `DVAActOnly/Section7SubstanceAbuseEnquiry.lean` and `DVAActOnly/ClerkConsumersSections7To13.lean`.

- **(a):** the discretionary appearance order requires evidence from the s 6 hearing, the court's probability satisfaction under the DVA's external s 33(1) reference, a specified magistrates' court with jurisdiction, a specified place/date/time and the s 35 enquiry purpose.
- **(b):** a warrant, if issued, is bound to the same respondent and the exact place/date/time missed; it requires a magistrate of the relevant court and a request by a prosecutor attached to that court. The external s 33(3) warrant reference remains opaque.
- **(c):** the relevant-court prosecutor's report duty is mandatory once the paragraph (a) referral exists; the external s 33(4) report remains opaque.
- **(d):** when the respondent appears pursuant to the order, s 35's contextual application and both statutory deeming relationships are linked to the same respondent, referral, court and report.
- **(e):** the certification routes distinguish a copy actually certified as true from one purporting to be certified as true. Record production binds the same s 6 hearing and record identities, complies with s 7(5)(a)–(c), and observes any paragraph (a) direction. The child branch is activated by the DVA's under-18 definition.

No PTSAA substantive law is imported.

Source record: [Section 7(4A) substance-abuse enquiry](source/dva-section7-substance-abuse-enquiry-2026-12-28.md).

**Accepted:** exact-head full CI [52293810752](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52293810752) passed at code head `5cfeaebf5bf08cd76bee87c49b51f93dc0dfd557`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

### Latest accepted execution increment — DVA section 7(7) other-remedy rules (28 December 2026)

Added `DVAActOnly/Section7OtherRemedies.lean` and integrated it into `DomesticViolenceActCore.lean`.

- **s 7(7)(a):** separately tracks refusal to issue a protection order and refusal to impose a condition or make another order competent under section 7. A refusal merely because other legal remedies are available is prohibited; refusal on other grounds remains distinct.
- **s 7(7)(b):** when the court forms both statutory opinion elements (further dealing under other relevant law, and interests of justice), the court must order the same protection-order provision to remain in force for a court-determined limited period.
- The period identity, protection-order/provision identity and party receiving the opportunity are linked. The party concerned must receive the opportunity to seek appropriate relief under the other law.
- External laws and the content of other remedies remain opaque DVA cross-references.

Source record: [Section 7(7) other-remedy duties](source/dva-section7-other-remedies-2026-12-28.md).

**Accepted:** exact-head full CI [52291724798](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291724798) passed at code head `b47ccebf4ac342f482ca4c7d29acb282f317957f`. The source-note commit also passed full CI in [52291748310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291748310).

### Latest accepted execution increment — DVA section 7(5)(a)–(b) address protection (28 December 2026)

Added `DVAActOnly/Section7AddressProtection.lean` and integrated it into `DomesticViolenceActCore.lean`.

- **s 7(5)(a):** the five protected detail classes (physical, home, study and work addresses, and contact details) are omitted by default. Inclusion is permitted only where the nature of the protection-order terms necessitates it.
- **s 7(5)(b):** the court's direction power remains discretionary. When exercised, the direction is linked to the same protection order, complainant and protected person; the court must satisfy the DVA section 1 court definition; at least one protected detail class and one statutory endangerment interest (safety, health or wellbeing) must be specified.
- The protected person is either the complainant or a related person satisfying the DVA section 1 definition, with same-complainant and same-person identity joins.
- **s 7(5)(c)** remains separately formalised in `Section7ChildSafeguards.lean`; the general rule does not weaken the child-specific prohibition.

Source record: [Section 7 address and contact-detail protection](source/dva-section7-address-protection-2026-12-28.md).

**Accepted:** exact-head full CI [52291286726](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291286726) passed at code head `686c9964c2761905bf65eae3067cbf537346f1c8`. The source-note commit also passed full CI in [52291328767](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291328767).

### Latest accepted execution increment — DVA section 7(2) additional conditions (28 December 2026)

Added `DVAActOnly/Section7AdditionalConditions.lean` and integrated it into `DomesticViolenceActCore.lean`.

- The general discretionary power requires every imposed condition to be reasonably necessary to protect and provide for the complainant's safety, health or wellbeing.
- **s 7(2)(a)(i):** weapon-seizure term requires a DVA-defined weapon, possession/control by the same respondent, matching weapon identity at the DVA s 9 interface, and the opaque s 9 condition.
- **s 7(2)(a)(ii):** peace-officer accompaniment requires the DVA-defined peace-officer qualification, the same officer identity in the accompaniment, the same complainant, a specified place and assistance with personal-property collection arrangements.
- **s 7(2)(b):** the police-station recommendation is a separate route, bound to the same complainant/respondent and the investigation/criminal-prosecution purpose.
- The open-ended "including" language is retained through an other-condition route.
- The printed conjunction between (a)(i) and (a)(ii) is not silently resolved. The model exposes both-terms-required and either-term-may-be-selected readings as an explicit B2 interpretation parameter.

The DVA's external weapon and peace-officer qualifications remain opaque. The s 9 reference is internal to the DVA and remains an interface pending the dedicated s 9 model. No external enactment or instrument is imported.

Source record: [Section 7(2) additional conditions](source/dva-section7-additional-conditions-2026-12-28.md).

**Accepted:** exact-head full CI [52290842172](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52290842172) passed at code head `851640722677d7bd2fccb1c83f5619f9375e9416`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The source-note commit also passed full CI in [52290861230](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52290861230).

### Latest accepted execution increment — DVA sections 7(1)(c) and 7(3) (28 December 2026)

Added `DVAActOnly/Section7SharedResidenceHousingPayments.lean` and integrated it into `DomesticViolenceActCore.lean`.

- **s 7(1)(c):** a shared-residence entry prohibition is available only through a s 5 or s 6 protection order, where the residence is shared by complainant and respondent, the DVA-defined court is linked to the order, and the court is satisfied that the prohibition is in the complainant's best interests.
- **s 7(3):** rent/mortgage obligations are conditional on the same s 7(1)(c) prohibition, protection order, complainant, respondent and residence. The respondent is bound as the obligation-bearer, at least one statutory payment kind must be specified, and the court must have regard to both parties' financial needs and resources.
- The court's discretion and the no-obligation boundary are preserved. The model does not invent payment amounts or external housing/property rules.

The source reconciliation confirms that s 7(1)(c) forms part of the text substituted by Act 14 of 2021 s 13(a), while s 7(3) is retained original Act 116 text (GG 19537, printed folio 12).

Source record: [Section 7 shared-residence and housing-payment formalisation](source/dva-section7-shared-residence-housing-payments-2026-12-28.md).

**Accepted:** exact-head full CI [52290204158](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52290204158) passed at code head `1f42348d5e5bca91e258d388513683cce2a3fc79`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Earlier regressions exposed a missing unfolding in the respondent-mismatch case and a malformed/overcomplicated no-obligation fixture; the final fixture and proof passed on the accepted head.

### Latest accepted execution increment — DVA section 6A repository governance (28 December 2026)

Added `DVAActOnly/Section6ARepositoryGovernance.lean` and integrated it into `DomesticViolenceActCore.lean`.

- **s 6A(1):** Director-General development, establishment and maintenance duties, linked to the section 1 integrated-repository definition by the same repository identity, statutory purpose and aligned establishment condition.
- **s 6A(2)(a):** appointment/designation alternatives, actual appointment/designation, fit-and-proper status and due regard to expertise, experience, conscientiousness and integrity.
- **s 6A(2)(b)(i)–(iv):** all four administrator duties.
- **s 6A(3):** the Director-General's issuance duty and consultation with the same appointed administrator and an opaque Information Regulator identity. Actual directives, their contents and technical specifications are excluded.
- Commencement is an opaque input; no proclamation or external commencement instrument is modelled. The duties activate only on the operative branch.
- Regressions cover inactive status, missing maintenance/appointment, administrator and consultation identity mismatches, and missing Information Regulator consultation.

Source record: [DVA section 6A repository governance](source/dva-section6a-repository-governance-2026-12-28.md).

**Accepted:** exact-head full CI [52289466526](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52289466526) passed at code head `fff1754da2c4aaf2377bbb310d1a2596bcf37e56`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Earlier runs exposed incorrect conjunction projections and a repository-definition fixture that did not unfold the section 1 qualification predicate; these were corrected before the accepted run.

### Latest execution increment — sections 5 and 6 domestic-violence evidence consumers (28 December 2026)

Added `DVAActOnly/Section5And6ProtectionOrders.lean` and integrated it into the core.

- Section 5(1): prompt consideration after receipt of a section 4(1)(b) application.
- Section 5(2): the interim-order duty is bound to the section 1 respondent/domestic-violence evidence link, prima facie satisfaction, harm and immediate necessity. No notice-to-respondent prerequisite is invented.
- Section 6(1), (1A) and (4): separate final-order routes preserve the different service, evidence and proof thresholds for absence after the respective section 5 routes and appearance/opposition at hearing.
- Coercive behaviour and controlling behaviour both have typed fixtures through the common domestic-violence evidence link.
- Section 6(2)(c)(i): where the respondent appears and opposes and there is no dispute of fact, the paper-decision route is represented as permitted.
- Section 6(2)(c)(ii): where the respondent appears and opposes, a dispute of fact exists and an interim order is in force, the compliance predicate requires extension of the interim order.
- Sections 6(2A) and 6(2B): separate return-date non-attendance routes distinguish mandatory extension and party-specific notification after a s 5(3) return date from the discretionary new-date/discharge alternatives after a s 5(4) return date.
- Section 6(3)(b): the cross-examination restriction route is modelled with the unrepresented-respondent and interests-of-justice conditions, DVA-defined domestic-relationship witness route, and court-mediated questioning; the external s 51A/s 51C reference remains opaque. The module and core projection passed exact-head full CI [52285156474](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52285156474) and [52285211387](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52285211387).
- Sections 6(5)–(7): final-order service, forwarding to the complainant-chosen police station, capture of the order/warrant/returns on the DVA section 1 integrated repository, service-time commencement and non-automatic appeal suspension are now represented. The section 6A governance model now binds the same repository identity to the section 1 definition; see the accepted section 6A increment above.

The section 5/6 source audit records remaining procedural gaps, including the dispute-of-fact extension route and every possible final-order condition: [sections 5 and 6 typed domestic-violence evidence consumers](source/dva-section5-6-domestic-violence-evidence-consumer-audit-2026-12-28.md).

**Verification:** the section 5/6 module, core integration, coercive/controlling behaviour fixtures and respondent-notice independence regressions passed exact-head full CI [52283983668](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52283983668) and [52284194195](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284194195). The section 6(2)(c)(ii) dispute-of-fact extension module and core projection also passed exact-head full CI [52284273552](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284273552) and [52284296452](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284296452), including the executable model inventory. The no-dispute paper-decision route in s 6(2)(c)(i) and its core projection also passed [52284590587](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284590587) and [52284613541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284613541). The s 6(2A)/(2B) no-show routes, party-specific notifications and core projection also passed [52284884572](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284884572) and [52284950448](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284950448).

### Latest execution increment — section 5B(8)–(10) register, tariffs and costs (28 December 2026)

Added `DVAActOnly/Section5BProviderRegisterAndCosts.lean` and integrated it into the core.

- **s 5B(8):** provider register entries carry the provider qualification and every statutory particular; change notifications preserve prescribed manner as opaque; the Director-General's all-courts availability duty is represented.
- **s 5B(9):** the DVA-defined Minister, Gazette notice, reasonable tariffs and all three enacted compensation categories are represented. Tariff amounts and Gazette contents remain outside the model.
- **s 5B(10):** complainant cost liability, discretionary ability-to-pay inquiry, consideration of means and other court-identified relevant circumstances, and State payment subject to s 15 and available resources are represented.

The internal cross-references to s 5B(6)(a) and s 5B(7) are preserved as printed. Section 5B(10)(c) now models the general court-deemed-fit payment order after conclusion of the inquiry, with the s 15 and available-resources conditions applying specifically to a State-payment order. Detailed audit: [section 5B(8)–(10) provider register, tariffs and costs](source/dva-section5b8-10-provider-register-tariffs-costs-2026-12-28.md).

**Verification:** the expanded module, provider-change and all-courts availability regressions, cost-inquiry regressions, general payment-order refinement and core projections passed exact-head full CI [52282599473](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52282599473), including the executable model inventory. Earlier module/core runs [52281871483](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52281871483) and [52281924997](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52281924997) also passed.

### Latest execution increment — section 15 costs (28 December 2026)

Added `DVAActOnly/Section15Costs.lean` and integrated it into the core. Section 15(1)'s discretionary costs route is separate from section 15(2)'s mandatory costs order where a final protection order is issued. The mandatory route enumerates all four enacted cost categories and binds the order to the respondent.

The fourth category preserves the literal reference to section 5B(7); it is not silently rewritten to section 5B(6)(a). The internal cross-reference discrepancy is documented separately. Positive and negative regressions cover the discretionary conduct condition, final-order condition, respondent identity and completeness of the four categories.

**Verification:** the standalone module and its regressions passed exact-head full CI [52279406413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279406413); the core-level projection theorem also passed exact-head full CI [52279421317](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279421317).

### Source reconciliation finding — section 15(2)(d) cross-reference anomaly (28 December 2026)

The same Act's s 5B(6)(a) concerns removal/disabling access, while s 5B(7) concerns the provider's 48-hour electronic notification to the respondent. Yet s 15(2)(d) refers to removal/disabling access to an electronic communication “contemplated in section 5B(7)”. The official Act 14 of 2021 Gazette text confirms that this mismatch is present in the primary amending Act itself, not introduced by consolidation transcription. The reference remains literal; its legal effect is not inferred.

Detailed record: [section 15(2)(d) / section 5B cross-reference anomaly](source/section-15-2-d-s5b-cross-reference-anomaly-2026-12-28.md).

### Latest execution increment — section 5B(7) typed respondent notification (28 December 2026)

The provider's respondent-notification duty now consumes a typed section 1 electronic communication rather than relying on the bare `electronicCommunicationUsed` proposition alone. The notification record binds the recipient identity to the respondent and separately records disclosure to the respondent. It carries a qualified DVA service-provider record and binds that identity to the provider who furnished the information to court. The section 17(3) notification-failure actor route binds the provider/employee actor to that same provider identity, including the employing-provider identity for an employee. The 48-hour period and required information, direction reference number and issuing-court address remain separate conditions.

The existing 49-hour failure and 48-hour success fixtures now both carry valid typed communication evidence; new negative regressions reject missing typed evidence and a recipient-identity mismatch. Added a module-level theorem and a core-level projection theorem. Detailed audit: [section 5B(7) respondent notification](source/dva-section5b7-respondent-notification-electronic-communication-2026-12-28.md).

**Verification:** exact-head full CI passed in [run 52279084204](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279084204) at code head `5ee7b82f7ac7c283703b9ffe54314ec523719017`, including the full Lean build and executable model inventory.

### Latest execution increment — section 1 “communication” definition consumer audit (28 December 2026)

The section 1 definition is expressly limited to the harassment definition and excludes electronic communication. Its harassment consumers are paragraphs (c), (d)'s non-electronic access alternative, (h)'s communication-receipt alternative and (i)'s make-available alternative. The model keeps non-electronic communication and electronic communication in disjoint constructors, with event identity continuity. New negative regressions reject cross-class substitution.

Section 7(1)(gA)'s “communication” alternative remains opaque because the section 1 definition is expressly scoped to harassment; no definition is imported beyond its stated boundary. Detailed audit: [section 1 communication definition consumer audit](source/dva-section1-communication-definition-consumer-audit-2026-12-28.md).

**Verification:** the new non-electronic/electronic cross-class regressions, harassment model and section 7 consumer passed exact-head full CI [52283035544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52283035544), including the executable model inventory.

### Latest execution increment — section 7(1)(gA) protection-order communication term (28 December 2026)

Added `DVAActOnly/Section7ElectronicCommunicationOrderTerm.lean` and integrated it into the core. The two statutory alternatives remain distinct: disclosure of an electronic communication, and making available a communication. The electronic branch requires a typed section 1 electronic-communication record, the three-route disclosure/service predicate and identity equality with the communication specified in the protection order. The second branch carries only an opaque communication identity; no harassment-specific communication definition or electronic-service condition is imported into it.

Positive and negative regressions cover both alternatives, protection-order identity mismatch and electronic-communication identity mismatch. Detailed audit: [section 7(1)(gA) electronic communication order term](source/dva-section7-1-ga-electronic-communication-order-term-2026-12-28.md).

**Verification:** the module and core integration, including the invalid-service negative regression, passed exact-head full CI [52279084204](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279084204), including the full Lean build and executable model inventory.

### Latest execution increment — section 5B(6)(a) removal-order target link (28 December 2026)

Added `DVAActOnly/Section5BRemovalOrderLink.lean` and integrated it into the active core. The target record binds the protection order, simultaneous removal/disabling order, provider identity and communication identity. It requires typed section 1 electronic-communication evidence and a qualified DVA service provider.

The provider-use alternatives are distinct: a disclosure-provider route joins the provider service identity to the communication's disclosure service; a host-provider route joins the same communication to a qualifying DVA network, view/copy/download accessibility and the fact that the network is used to provide that provider's service. A host provider need not be the provider whose service disclosed the communication.

Positive and negative regressions cover disclosure and hosting targets, provider/communication identity mismatch and inaccessible hosting. Detailed audit: [section 5B removal-order target link](source/section-1-electronic-disclosure-section-5b-infrastructure-link-2026-12-25.md).

**Verification:** the typed notification, qualified provider identity, section 17(3) provider/employee actor link and executable model inventory passed exact-head full CI [52281107443](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52281107443). The additional equality binding the information-furnishing provider to the notification provider, the section 17 actor link and the core projection passed exact-head full CI [52281378731](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52281378731) and [52281399135](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52281399135). The s 7(1)(gA) protection-order electronic-communication term is now separately formalised; its exact-head verification is pending.

### Latest execution increment — intimidation paragraph (d) electronic communication link (28 December 2026)

The two electronic-threat routes in the DVA intimidation definition now require typed section 1 electronic-communication evidence. The typed record composes the three-route disclosure/service predicate. The “causing a complainant to receive a threat” mode additionally requires the distinct complainant-receipt fact; “conveying a threat” does not inherit that recipient condition. The existing fear and section-wide compulsion-intent/lawful-right conditions remain separate. Non-electronic intimidation routes are unaffected.

Updated the paragraph (d) positive and negative fixtures and added a projection theorem for typed evidence. Detailed audit: [intimidation electronic communication link](source/dva-section1-intimidation-electronic-communication-link-2026-12-28.md).

**Verification:** the intimidation typed-evidence predicate, paragraph (d) regressions and module-level projection theorem passed exact-head full CI [52277751662](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277751662). The core-level projection theorem in `c49dc3a` was subsequently included in the later successful exact-head run [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723).

### Latest execution increment — sexual-harassment electronic disclosure link (28 December 2026)

The DVA sexual-harassment definition's paragraph (b) expressly includes electronic communications disclosed to the complainant. That route now consumes typed `DVASection1ElectronicCommunicationFacts`, and therefore the section 1 three-route disclosure/service predicate, plus a distinct fact that the communication was disclosed to the complainant. The ordinary communication-sent-or-delivered route is not forced through the electronic predicate.

Added positive and negative regressions for qualifying typed electronic disclosure, missing typed evidence and missing disclosure-to-complainant fact. Detailed source and model record: [sexual-harassment electronic communication link](source/dva-section1-sexual-harassment-electronic-communication-link-2026-12-28.md).

**Verification:** exact-head full CI passed in [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723) at code head `bb90ecd9e38f8d732d7359100ef5c97feb1be212`, including the Lean build and executable model inventory. The next electronic-communication consumer gaps are s 5B(6)(a)'s host/disclose provider order link and s 7(1)(gA)'s electronic-communication protection-order term.

### Latest execution increment — section 5B electronic-disclosure origin identity join (28 December 2026)

The active DVA-only section 5B direction gateway consumes the typed section 1 electronic-communication predicate, which in turn requires a qualifying disclosure under one of the three section 1 routes. Section 5B(1)(b)(i) separately asks for the electronic communications identity number from where the communication originated. The directed-particulars model selects the origin role, binds its label to the assigned-person particulars and binds the origin number to the communication in the direction gateway. The complainant destination number is likewise bound to the complainant identity and now explicitly to that same communication identity.

Added `originatingIdentityNumberCommunicationIdentity` and `complainantDestinationIdentityNumberCommunicationIdentity` to `DVASection5BDirectedParticularsFacts`, each requiring equality with the direction gateway's electronic-communication identity. Added projection theorems and a negative regression rejecting a destination number associated with a different communication. This does not authenticate external records or import ECA content.

Detailed update: [section 1 → section 5B origin identity join](source/section-1-electronic-disclosure-section-5b-infrastructure-link-2026-12-25.md).

**Verification:** the origin-number join passed exact-head full CI [52277138358](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277138358), with its core projection passing [52277262855](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277262855). The destination-number-to-communication join and its core projection passed exact-head full CI [52279780464](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279780464) and [52279797184](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279797184).

### Latest execution increment — section 1 electronic disclosure integration audit (28 December 2026)

Audited the existing three-route section 1 disclosure model against its two consumers. The disclosure predicate requires a qualifying DVA electronic communications service for every route; storage and link routes additionally require a qualifying DVA electronic communications network and at least one of view/copy/download capability. Ordinary sending is not subjected to those storage conditions. Link disclosure is identity-bound to the stored communication.

The electronic-communication model composes the disclosure predicate and preserves communication identity. The harassment evidence model consumes the typed electronic-communication record for electronic disclosure events rather than relying on a free-standing disclosure flag. The service's singular network condition remains distinct from the plural DVA network condition used by storage/link; no unsupported same-network identity requirement is introduced.

Detailed audit: [section 1 electronic disclosure integration](source/section-1-electronic-disclosure-integration-audit-2026-12-28.md).

**Verification repair:** the current main-line CI build was successful, but the executable model inventory exposed a contradictory negative regression in `DVAActOnly/CoerciveBehaviour.lean`: the final test asserted non-qualification while setting both compulsion and the applicable lawful-right condition to true. Corrected the fixture to set compulsion to false. Full exact-head CI is pending.

**Next:** finish the source-first consumer inventory for this definition, then continue the section 1 A5 definition-to-operative-use audit in enacted order. Keep the scope strictly to Act 116 and provisions of amending Acts that amend it.

### Latest execution increment — close-relationship five-criterion correction

The section 1 definition-to-operative-use audit has been reopened under the binding Act-only scope. The historical 52-term candidate matrix contained legacy consumer references to regulations, prescribed forms, directives, National Instructions, Legal Aid and external instruments. Those references do not count as DVA formalisation. The matrix now carries an explicit scope warning; its “this Act” entry treats the literal regulations cross-reference as an opaque symbol only.

Added `DVAActOnly/Section2AMinisterDesignationLink.lean` and integrated it into the Act-only core. The new s 2A(1) link requires the section 1 defined Minister, the same designating identity, the Gazette-notice condition, the same designated-person identity and the matching section 1 functionary evidence. Positive and negative regressions cover each identity/qualification boundary.

The 52-term active denominator and per-term scope status are recorded in `source/a5-act-only-definition-consumer-audit-2026-12-28.md`. A5 remains partial: a term declaration is not treated as proof that every operative DVA consumer is linked.

**Accepted verification:** exact-head CI [52214835334](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52214835334) passed at code head `64272c6a1b24b022c25fd50d845419243e6cb862` after retrying an initial installer HTTP 503. The negative identity regression had been corrected.

**Next:** complete the source-first audit of the section 1 “child” definition across in-scope DVA provisions. Exclude s 18B directive content and s 19(1)(c) Legal Aid material. Then proceed to the next unresolved section 1 definition in enacted order.

### A5 accepted increment — capture, care giver and section 4 child applications

The capture definition now binds each stored document to the identity of the qualified DVA integrated electronic repository. A typed consumer bridge covers 17 named document kinds in ss 4, 4A, 5 and 6, binding the same document and DVA-defined clerk. Directive manner/format and prescribed “other information” remain opaque.

The care-giver definition is linked through the section 1 functionary definition to the same reporter in s 2A(2) and the same functionary applicant in s 4(3)(a).

Added `DVAActOnly/Section4Applications.lean`. Section 4(3) models the functionary/material-interest applicant routes and written-consent exceptions. Section 4(4) separately models child self-application and application by any person on behalf of a child without a parent/guardian/other-person consent or assistance prerequisite. Child age and complainant identity are bound to the DVA definition.

Exact-head full CI [52217169903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217169903) passed at code head `0e4ce947798db8012212a5af6002e004b0d4537e`. The care-giver consumer path is closed. The child consumer audit remains partial; s 5(1A) remains outstanding.

### A5 accepted increment — complainant and parent/parental-responsibility child routes

The section 1 complainant definition now has a direct route binding the same person across DVA domestic-relationship and typed domestic-violence evidence, including the statutory subjected/allegedly-subjected condition. Its child-in-care extension requires an under-18 child in the care of a qualifying primary complainant, without inventing separate domestic-relationship or domestic-violence evidence for the child.

The parent/parental-responsibility domestic-relationship route now binds the same DVA child identity for both parties, with each party's parental link represented as evidence. It is composed with the respondent definition. The respondent/complainant link binds the same primary complainant, respondent and relationship evidence, including the child-in-care route.

Exact-head full CI [52219483645](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52219483645) passed at code head `389c5f9eeb421f7fa2ba8f3551fc5b661f358e9b`.

Child A5 remains partial pending the full in-scope consumer inventory. Directive content under s 18B and Legal Aid under s 19(1)(c) are excluded.

### A5 child-consumer tranche — sections 4, 5(1A) and 7

The section 1 child definition is now composed with the s 4(3)(b)(i) best-interests consent exception and s 4(4) independent child/person-on-behalf application routes; both s 5(1A) investigation routes; and s 7(5)(c) child address protection and s 7(6) child-contact discretion.

The s 5(1A) model preserves court discretion and treats Family Advocate and designated-social-worker qualifications under the named external Acts as opaque. The s 7(5)(c) model protects only the physical, home and work addresses named in that paragraph, until the children's court inquiry is held. Section 7(6) binds the same child and respondent to the court's best-interests finding and the two permitted contact outcomes.

Exact-head full CI passed: [s 5 run 52217572453](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217572453) and [s 7 run 52217987472](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217987472).

Child A5 remains partial. The s 1 complainant/child-in-care extension, parental-responsibility relationship identity and s 7(4) beneficiary projection are now represented. The complete in-scope source-first consumer audit remains open; s 18B directive content and s 19(1)(c) Legal Aid material are excluded.

### Close relationship — five-criterion model correction

The DVA-only model now represents the five enacted criteria (paragraph (b) as one combined dependence-and-commitment criterion), records evidence separately, and uses a provisional non-empty consideration selection plus the court's evaluative conclusion. It no longer requires every criterion to be considered cumulatively. The s 1(1)(f) domestic-relationship route separately requires shared/former-shared residence; the related-person route does not. U-083 remains open for legal review. Exact-head full CI [52227809782](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227809782) passed at `80da50a78da224a1a2af8b9eab8ee598f556ef81`.

### Clerk A5 — in-scope consumers across sections 4–13

`DVAActOnly/ClerkConsumers.lean`, `ClerkConsumersSections5And6.lean` and `ClerkConsumersSections7To13.lean` now link the section 1 clerk definition to all identified operative in-scope uses in ss 4, 4A, 5, 6, 7(4A)(e), 8, 9, 10 and 13. These include application lodgement, information, submission, service, certification, warrant issue, referrals, notifications and forwarding. `DVAActOnly/CaptureConsumers.lean` binds the same qualified clerk for the capture duties. The source-first text-hit audit is `source/dva-section1-clerk-in-scope-consumer-audit-2026-12-28.md`. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed at `5e3f8d04a9ee7a7f098676aa5dc2092840138ea3`. Prescribed manner/form and the external appointment qualification remain opaque. Section 18A directive content is excluded. The consumer-link inventory is complete for the current text; A5 remains Partial pending permitted-source version/effective-interval reconciliation and independent review.

### Child A5 — emergency-maintenance beneficiary age projection

The section 1 emergency-maintenance beneficiary route now explicitly projects the child class to DVA child evidence and the under-18 threshold. Age 18 is rejected. Corrected code head `8147b92f70e75cf57fd56e28ead60650d8365ca7`; exact-head full CI [52225648242](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52225648242) passed.

### Section 1 “Minister” consumer tranche — verification pending

Added `DVAActOnly/MinisterConsumers.lean` and integrated ss 5B(9), 9(3)(b)(i), 18(2), 19(1) and 19A(2) with the section 1 Minister definition. Together with the accepted s 2A(1) link, the Minister's identified DVA consumers in the current consolidated text are now represented in the Act-only core.

The model leaves tariff amounts, Gazette determination contents, regulations, prosecution-policy instruments and the external NDPP qualification opaque. Section 19A(2) distinguishes the 12-month submission duty from the separate failure-reporting duty; a late report does not cure late submission.

The first executable regression exposed that distinction: the late case must not satisfy full compliance even when the failure report is timely. The predicates and tests have been corrected. Exact-head full CI [52215733573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215733573) passed at code head `cd02732de34c00d1cb701198bc331eb9566942b3`.

### Latest accepted increment — respondent attribution and personal deeming

The section 1 respondent definition is now linked to the typed domestic-violence umbrella. The bridge requires the same complainant, a qualifying respondent, qualifying typed form evidence, and matching actor identity where the selected form supplies one. A direct actor must be the respondent; a different actor must be the same qualifying third-party actor carried by the respondent facts.

Section 1(2)(c) is now also composed with that typed evidence. Personal deeming requires the distinct third-party-deeming predicate, the same complainant and the same actor where the form supplies one. The respondent's use of the third-party actor to commit the act remains a necessary trigger. Third-party status alone does not produce personal deeming.

The umbrella retains all sixteen typed form constructors and delegates to each form's own predicate. Paragraph (j)'s harm/reasonable-belief threshold remains local; it is not imposed on paragraphs (a)–(i).

This follows the accepted electronic-disclosure/harassment, provider/s 5B/s 17(3), and emergency monetary relief/s 7(4) integrations described below.

**Accepted verification:** exact-head full CI [52211120818](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52211120818) passed at code head `992852b8b31ea7567755915e6a90f39a59f0815b`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable model inventory.

### Current statutory coverage

- **Section 1:** all 52 current definitions have candidate declarations/models or explicit opaque interfaces; this is not A5 consumer closure; all 16 domestic-violence forms have separate predicates and typed umbrella composition. Respondent/third-party actor and s 1(2)(c) personal-deeming links now consume the typed evidence. The A5 definition-to-operative-use audit remains open.
- **Sections 2A and 2B:** reporting triggers, recipient/procedure requirements, protected-person classes, immunity and confidentiality.
- **Sections 5A and 5B:** witness gateways; provider direction/particulars; provider response, extension, affidavit, removal/disablement and notification routes.
- **Section 7:** s 7(4) emergency monetary relief order model.
- **Section 17:** versioned offence text and offence classes, including s 17(3) composition with s 5B(11) and provider/employee identity.
- **Section 18B:** statutory issuer, consultation, Gazette publication, minimum topics, disciplinary coverage and Parliament-before-effect requirements. Actual directives and National Instructions remain outside the model.

### Current execution target

Complete the section 1 A5 definition-to-operative-use audit in enacted order. For each of the 52 definitions, record the exact DVA consumer, same-person/actor/provider identity joins, and whether the consumer predicate composes the definition or leaves it as an opaque reference. Prioritise concrete missing links; do not broaden the project beyond Act 116 and its amending Acts.

> **Historical material warning:** Everything below this current status section is retained as a record of prior repository work. Any item concerning regulations, prescribed forms, Legal Aid, other statutes, National Instructions, case law, manuals, policies or delegated instruments is outside the project's scope and is not an active task or DVA progress. The binding rule is docs/DVA_SCOPE_MANDATE.md.




---

## Current DVA formalisation status — 27 December 2026

Primary subject: Domestic Violence Act 116 of 1998. Legal Aid Regulations/Manual material remains a separately attributed external dependency and does not count as DVA text or DVA completion.

Recent DVA work on main: section 1(2)(a)–(b) composes the third-party actor definition, same respondent/actor/complainant attribution, issued respondent protection-order status, same-complainant section 4 application and simultaneity. Close-relationship judicial assessments are bound to the exact parties assessed. The DVA Schedule now has five active DVA-only provision interfaces; s 3(1)–(3) has active discretionary/mandatory arrest and non-SAPS assistance predicates; and ss 21–22 have active repeal/savings and short-title/commencement predicates. The latest exact-head full CI [52490058852](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52490058852) passed with the full Lean build and executable model inventory. The s 21 model correctly has no pending-at-commencement gate because the enacted text does not state one. The amendment chronology records commencement rules stated by permitted Acts without importing proclamation dates.

Verification: full legacy verification at code head c7c1a4cfc8ce594af38ccd88b4673c3bc84294cd passed workflow 52157767061. Current Act-only core head 023856e469b5cad89837f538abffd9e6a64388fe passed workflow 52158046272, including full Lean build and executable model inventory. Remaining work includes provision-version reconciliation, source/commencement evidence and the outstanding A5/A1/A2/A3/B2 ledger items. Continue on main; no branches or PRs.



## Amendment chronology corrected to permitted Act text — 27 December 2026

Rewrote `DomesticViolence/AmendmentChronology.lean` so commencement dates are recorded only where the relevant Act or amending Act states them. The prior dates for the original Act, Acts 55/2003, 31/2008, 1/2011, most of Act 14/2021, and Act 15/2023 depended on proclamations or commencement material outside the permitted corpus; those dates are now absent. The statutory proclamation requirement is retained as a rule, not converted into an external date. The former special assertion that Act 14 s 12 / DVA s 6A remains uncommenced has been removed: Act 14 s 28(1) places it under the general proclamation rule, and the Act text alone does not establish its actual status. The sole explicit effective date retained is DVA s 19A on publication under Act 14 s 28(2), 28 January 2022.

The 26-section Act 14 amendment map and 30 principal-Act target links are retained. The 17 provision-level amendment links now carry optional effective dates and explicit commencement status. The corrected chronology is imported into `DomesticViolenceActCore`.

**Verified:** exact-head workflow [52157956884](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157956884) passed at code head `0d60fcefcdcd789fbad861e305613f80a3fa4659`, including whitespace, proof-hole scan, Lake resolution, full Lean build and executable inventory. Later executable-output and documentation commits have separate workflows pending. Source audit: `source/dva-amendment-commencement-permitted-text-2026-12-27.md`.

## DVA Schedule formalisation — five active DVA-only interfaces (29 December 2026)

**Supersedes the 27 December text-only interim state.** The active `DVAActOnly.Schedule` module retains the four amendment-instruction groups and now formalises the five provision-level contributions made by the DVA Schedule: CPA s 40(1)(q), FCA Schedule 2 item 7(e), PHA ss 1(2) and 10(5)(a), and SCA s 47(1). It preserves the DVA-only boundary: the FCA conviction/enquiry conditions and the target Acts generally remain opaque external dependencies. The active `DomesticViolenceActCore` exposes a five-target inventory theorem.

Positive, negative and boundary regressions cover same-person/act suspicion, DVA/PHA offence class, same-person PHA non-exclusion, the PHA disjunctive proviso and both refusal outcomes, and the SCA DVA summons exception versus role-specific subpoena consent. Exact-head full CI [52490058852](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52490058852) passed, including the executable model inventory. Source audit: [DVA Schedule formalisation audit](source/section-20-schedule-formalisation-audit-2026-12-23.md).

## Act-only executable/build boundary — 27 December 2026

`Main.lean` now imports only `DomesticViolenceActCore`; `make build` builds the executable dependency graph, not the legacy aggregate. The broad `DomesticViolence.lean` and broad verification suite are excluded from the executable path and retained as legacy material. The dedicated `make build-act-only` target is available. The core remains partial pending per-unit B2 semantic acceptance and reverse traceability; the Schedule's five DVA-only interfaces are now included in the active build. No successful compilation or exact-head CI is yet recorded.

## Current Act-only work — isolated core target created (27 December 2026)

Created `DomesticViolenceActCore.lean`, a separate Lean library importing the Act preamble and whole-Act core without importing the legacy aggregate of regulations, forms, directives, National Instructions or external-statute bail modules. `make build-act-only` is now available. The target is deliberately partial: Schedule and amendment chronology modules remain excluded pending their own scope corrections. The target has **not yet been compiled or CI-verified**. See [the Act-only repository audit](source/act-only-repository-audit-2026-12-27.md).

> **ACT-ONLY EXECUTION STATUS — 27 DECEMBER 2026:** The sole deliverable is a faithful formalisation of Act 116 of 1998 and provisions of amending Acts that amend Act 116. All regulation, form, directive, Legal Aid, National Instruction, external-statute, case-law and policy work is excluded and is not DVA progress. The current task is to isolate the Act-only build/import path and quarantine mixed or external-only legacy modules before further provision work. Initial audit: [Act-only repository audit](source/act-only-repository-audit-2026-12-27.md). This is an active cleanup target, not a claim that isolation is complete.

> **BINDING SCOPE NOTICE — 27 DECEMBER 2026:** This repository formalises only the South African Domestic Violence Act 116 of 1998 and the provisions of amending Acts that amend that Act. Nothing else is in scope. Regulations, prescribed forms, directives, Legal Aid rules/manuals, National Instructions, other statutes, case law, policy, guidance, commentary, inferred duties and best practices are excluded. The [DVA Scope Mandate](docs/DVA_SCOPE_MANDATE.md) controls over every inconsistent historical entry below. Legacy external-law work is not DVA progress and must be quarantined from the Act-only completion path.  
>  
## Latest DVA A5 increment — close-relationship court assessment identity — 27 December 2026

The nested close-relationship judicial assessment is now bound to the exact parties whose relationship is being assessed. The domestic-relationship route requires the same complainant/respondent identities plus shared/formerly-shared residence; the related-person route requires the same complainant/related-person identities but no shared-residence condition. Positive fixtures and same-party boundaries were updated across s 1, s 4 respondent qualification, s 7 and s 9 consumers.

Code head: `1aaf9401f9552405f61864eeb10ac6abccd18017`. Exact-head full CI [52156748150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52156748150) is in progress. U-083 remains open for independent interpretation of the statutory close-relationship criteria; this change does not impose a cumulative-factor test.

## Latest DVA statutory increment — sections 1(2)(a)–(b) — 27 December 2026

The DVA remains the primary legal subject. Legal Aid Regulations/Manual work is separately attributed external dependency work, not text of the DVA and not DVA completion progress.

**s 1(2)(a):** replaced the bare third-party actor qualification Boolean with the canonical `ThirdPartyActorOutsiderDefinitionLink`. The remedy now requires the same actor and complainant identities, the actor assessment and all six outsider-route exclusions, plus the counterfactual DVA-conduct and external PHA-harassment conditions. Added positive, identity-mismatch, absent-link and six individual missing-route regressions.

**s 1(2)(b):** replaced the bare paragraph (a) qualification and separate s 4 Boolean with a composition over the actual paragraph (a) remedy facts, the s 4 application, simultaneous filing and same-complainant identity. Added positive and negative regressions for each gateway. No unsupported same-actor/respondent condition has been introduced.

**Latest code head:** `d70bcc009274d6ef2ee165bc6a89c6dd8c676338`. Exact-head full CI [52155708593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52155708593) is queued. The previous run [52155153097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52155153097) passed the full Lean build but failed in two unrelated existing Regulation 35 Legal Aid fixtures during executable inventory. The current DVA increment remains unaccepted until its exact-head workflow completes.



### Regulation 35 — Legal Aid Manual Version 7 provenance — 27 December 2026

The civil refusal-appeal process now binds Manual Version 7 to its publication instrument as well as its implementation date: Gazette identity, GG 48429, publication date 14 April 2023, effective date 14 June 2023, section locator §§3.5.1–3.5.4 and official source URL. A negative regression rejects a substituted Gazette number. Source audit update: `85531cf8137ac79043211c161096e5a2fc47d486`; semantics: `04c3bdfa69d1ae6a4c5d20ebafea10d6438e5fee`; fixture: `dadc917c922b62a40cc04e83b99553c8269676bd`; regression: `d6201baa0caa24ab167fabfcf9ca9db1bbf40688`. Exact-head full CI is pending.



### Regulation 35 — Legal Aid Regulation 34(1) civil refusal appeals — 27 December 2026

Added a two-tier civil refusal-appeal model under Legal Aid Regulation 34(1) and Legal Aid Manual Version 7 §§3.5.1–3.5.4. It records Head of Office refusal → Provincial Executive appeal, then (after PE refusal) Provincial Executive refusal → Chief Legal Executive appeal. Each stage links notice of appeal rights, refusal reasons, written grounds, the application-document bundle, refusal-authority comments, appeal decision identity and outcome. An unsuccessful CLE appeal exhausts internal remedies; no further internal appeal is permitted, while external judicial relief remains available. The model does not compel an applicant to appeal and does not invent an appeal deadline. It is scoped to civil DVA matters, so the criminal-only Regulation 34(2) section 22 notice is not imposed. Manual Version 7 is source-identified by version, effective date, section locator and official source URL. Audit: `source/regulation-35-legal-aid-refusal-appeal-audit-2026-12-27.md`. Semantics commit `07b9ae82ca13c26bd4925d8f607920c68070bead`; fixtures/regressions commit `67f3d3352141645d306fa473c2c0a378d5354ddc`. Exact-head full CI [52330056198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52330056198) passed; accepted.



### Regulation 35 — child legal-aid grant fixture and Regulation 23(5) verification — 27 December 2026

The Regulation 22(4)(c) model now records the actual grant separately from the statutory permission to provide aid. The positive parent/guardian means fixture initially omitted the new grant field; failed runs [52151935606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52151935606) and [52151970787](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52151970787) exposed it. The fixture was corrected in `8660e0c8a79d9a5d8bad2d40b9650d92bc39241c`. A considered refusal is now positively tested; recovery can follow only an actual grant. Regulation 23(5) best-interests and substantial-injustice assessments also have distinct source-identified evidence records and child identity joins. The earlier run [52152261060](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52152261060) was against a pre-correction fixture head and is not counted as acceptance. The complete current code head is undergoing exact-head full CI in [run 52152530565](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52152530565); executable model inventory remains the acceptance gate.



### Regulation 35 — Regulation 23(5) assessment provenance — 27 December 2026

The child-specific domestic-violence aid ground now requires separate, source-identified best-interests and substantial-injustice assessment records. Each record has a positive evidence identity, identifies the exact child applicant, carries a source locator, and records origin and authenticity assessment. A grant still requires both statutory findings; a considered refusal remains valid. Regressions reject a substituted child identity, missing injustice-assessment identity and empty source locator. Semantics commit `3b66cd10c4973da085cd6239b64307e6234a9b85`; fixture/regressions commit `3e36ecd63a9944e76a0b0c3fde3f2c2abf4416a4`; source-audit update `a76532859d51b0e2edc3888a9ab18c39658777ad`. Exact-head full CI [52331266365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52331266365) passed; accepted.



### Regulation 35 — Regulation 22(4)(c) discretionary grant and recovery sequencing — 27 December 2026

The child/guardian exception now distinguishes eligibility to be considered from an actual grant. A record may satisfy the Regulation 22(4)(c) conditions while Legal Aid South Africa declines to grant aid; this preserves the statutory "may be provided" discretion. A grant can occur only through the parent/guardian-exceeds-means, can-afford, but-fails/refuses/neglects route. Recovery proceedings against that adult can follow only an actual grant and remain optional; if instituted they require a positive proceeding identity. Added positive refusal and negative recovery-without-grant regressions. Semantics commit `41d1c5945122876e9b182ff0ec040fcfb0697933`; regression commit `f14abccbca3d4bb7a55312e02404f9e6772a8428`; source audit update `a19ee81dca2f3109c25ce05b39d28ed648ecba30`. Exact-head full CI is pending.



### Regulation 35 — child Legal Aid proof and identity corrections — 27 December 2026

Further tightened the child means-test evidence chain. The means assessment now requires the income and asset calculation artefacts to identify the same means-subject person, and assisted-child routes require a positive, source-located parent/guardian relationship record with origin/authenticity assessment. Regressions reject substituted income or asset subjects, a mismatched guardian identity, a missing relationship-evidence identity and an empty relationship locator. The child-specific assessment evidence link also preserves the Regulation 27(6) Legal Aid SA residence-exception decision provenance. The means-test pass/fail result is constrained by the actual schedule thresholds; the Regulation 22(4)(c) route cannot be marked as a pass while the linked values exceed the schedule. Semantics: `a6b3231d0471d5e4c74d93553515cf3521632730`; first identity/provenance regressions: `7093d5c9945b2cc59ec2da1bf9348881a9d7cd9e`; additional regressions: `d53fb226fc3f91f5ad394d7559b1f4ebfc8740ce`. The proof simplification was corrected to unfold both the child consultation application and its base general-policy fixture in commit `d30af00427b0687764e674a68b8d94a520716b56`. Exact-head full CI is pending.

The intermediate failed Actions runs are retained, not erased or counted as acceptance: 52149977682, 52149997798, 52150041984, 52150114431, 52150139047, 52150326094, 52150370121, 52150403412, 52150681514, 52150710694, 52150751621, 52150854356, 52150890410, 52150911716, 52151001263, 52151035545, 52151074353, 52151209319, 52151269799 and 52151301578. Their root causes and corrections are recorded in the child-routes source audit. The initial placeholder/source-fixture errors, incomplete fixture fields, threshold-predicate overreach and proof-unfolding omissions were corrected incrementally; no failed run is represented as a passing verification.



### Regulation 35 — incorporated Legal Aid child routes — 27 December 2026

Formalised Legal Aid Regulations 22(1)–(4) and 23(5), which were not captured by the prior generic child-family means-test Boolean and DVA child-protection merits exception. Regulation 22 now distinguishes a child bringing civil proceedings (all four statutory factors considered; merits and prospects considered) from a child respondent/defendant (merits irrelevant). Regulation 22(4) now has three separate means routes: child's own means when not assisted; identified parent/guardian's means when assisted; and the parent/guardian who exceeds the means test, can afford representation, but fails/refuses/neglects to provide it. The last route permits aid to the child and optional recovery proceedings against the adult. Regulation 23(5) is a separate DVA-child grant ground requiring both protection of the child's best interests and substantial injustice. The child, case, application, means-subject, assessment, calculation artefacts, schedule and source records are identity-linked. The child-specific assessment evidence predicate deliberately does not require a threshold pass, because Regulation 22(4)(c) expressly addresses an assisting adult who exceeds the means test; the recorded pass/fail outcome is instead tied to the actual assessment values. Source audit: `source/regulation-35-legal-aid-child-routes-audit-2026-12-27.md`. Exact-head full CI remains pending.



### Regulation 35 — 2026 means-test application chronology acceptance — 27 December 2026

The complete application-receipt chronology implementation and evidence regressions passed exact-head full CI at code head `f065b5c7920ee7c342674800d63aff58782d1928`, Actions run [52149084350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52149084350). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The subsequent audit/crosswalk documentation head passed in [52149178038](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52149178038). The 2026 means-test effective-date chronology increment is accepted.



The corrected application-receipt chronology implementation passed exact-head full CI at `a32415de066bfdfc53419304e6260cec707c564c`, run [52148682784](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52148682784), including executable model inventory. The additional missing-evidence-identity and empty-source-locator regressions in `f065b5c7920ee7c342674800d63aff58782d1928` are undergoing exact-head full CI in [52149084350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52149084350); final acceptance of the extended test set remains pending.



The application-receipt evidence regression set now also rejects a missing evidence identity and an empty source locator. Added in commit `f065b5c7920ee7c342674800d63aff58782d1928`; exact-head full CI pending.



The chronology predicate was corrected to remove one stale reference to the former `assessmentOnOrAfterScheduleEffectiveDate` field. Failed intermediate runs 52148347224, 52148423058, 52148462365, 52148481995 and 52148523628 exposed that stale reference; it was removed in commit `a32415de066bfdfc53419304e6260cec707c564c`. The corrected run [52148682784](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52148682784) has passed patch checks, proof-hole scan and pinned Lean build; executable model inventory remains in progress. Exact-head acceptance is pending.



### Regulation 35 — 2026 means-test application-receipt chronology — 27 December 2026

Corrected the effective-date trigger for the 2026 Legal Aid means-test schedule. The official 1 April 2026 announcement applies the revised limits to new applications received from that date, not simply to assessments performed after it. The application now carries a source-identified, ISO-verified receipt date; the means-test assessment carries a separately verified assessment date. The link requires the schedule effective date ≤ application receipt date ≤ assessment date. Removed the former free-standing `assessmentOnOrAfterScheduleEffectiveDate` Boolean. Regressions accept the exact 1 April boundary and reject a pre-effective-date application assessed later, an assessment predating its application, and an unverified receipt date. Audit: `source/regulation-35-legal-aid-means-test-application-chronology-audit-2026-12-27.md`. Semantics commit `82dca20a9ab19e3b8927b251c91f7d0b3459f410`; fixture `11b449f39cb7b2d6c87245d000ecc6edb0764220`; regressions `ac242a0bd344e585cb5f61f13d625314718f4932`. Exact-head full CI [52332553136](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52332553136) passed; accepted.



### Regulation 35 — Regulation 27(6) residence exception acceptance — 27 December 2026

The complete property-residence exception increment passed exact-head full CI at crosswalk head `2967269211357a81d3ce6a1a55c1313178e42a36`, Actions run [52147875043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147875043). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The ordinary residence route, sourced contrary-decision exception, and negative no-decision/no-authority/no-locator cases are accepted.



### Regulation 35 — Regulation 27(6) residence exception verification history — 27 December 2026

The first semantics-only run [52147451962](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147451962) failed because the existing means-test fixture lacked the new residence-exception decision fields. The corrected fixture passed full CI in [52147497452](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147497452), and the initial positive/negative exception regressions passed in [52147544423](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147544423). The added ordinary-residence and non-resident/no-exception regressions are undergoing exact-head full CI in [52147875043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147875043); final acceptance awaits its executable model inventory.



The ordinary property-owner residence route also retains a positive regression, and a non-resident property owner without a recorded exception is explicitly rejected. Additional fixture commit `06e072735900c0ffcb2cd8a94eef3d3cd102794c`; regression commit `9273ae4c5d869382b27da43da8e23f161363f7be`. Exact-head full CI remains pending.



### Regulation 35 — Regulation 27(6) property-residence exception provenance — 27 December 2026

Closed a provenance gap in the property-owning means-test route. A non-resident property owner could previously assert `legalAidSAResidenceException` without identifying a contrary decision by Legal Aid South Africa. The assessment now requires a positive decision identity, recorded decision, Legal Aid SA authority, source locator, origin record and authenticity assessment whenever the exception is used. The ordinary residence route and non-property-owner route are unchanged. Positive coverage accepts a property owner with a recorded contrary decision; negative regressions reject missing decision identity, wrong decision-maker and missing source locator. Source: Legal Aid Regulation 27(6), as substituted by GN R.498/2019. Audit: `source/regulation-35-legal-aid-property-residence-exception-audit-2026-12-27.md`. Semantics commit `fc95c4cad73c91ae66f1cc18ff65af61bbb266ec`; fixture `4d47f45e5279c59ea808ef922af58ea41652c0d2`; regressions `1342ba2516d7e6a9f5f0c5184aaedf485046692d`. Exact-head full CI [52334439444](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52334439444) passed; accepted.



### Regulation 35 — Legal Aid age/disability applicant identity acceptance — 27 December 2026

The final applicant-identity model passed exact-head full CI at documentation head `7f8647e2c8b2d6e7e7e96f61c3b41e50c805c8d4`, Actions run [52146842771](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52146842771). Patch checks, proof-hole scan, pinned Lean build and executable model inventory passed. The corrected one-way assertion semantics passed at [run 52146762991](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52146762991). Earlier equivalence-based iterations were rejected as over-restrictive and remain visible in runs 52146284300, 52146310528, 52146352146 and 52146416272; the final model does not force age/disability declarations when those gateways are not relied upon.



The applicant age/disability assertions are one-way checks, not mandatory equivalence: if an application relies on the over-60 or disability gateway, the same person record must support that assertion. The model does not force those declarations when the represented-opposing-party route suffices, or for an initial consultation. This avoids turning an evidential identity check into an additional eligibility condition. Corrective semantics commit `78a359c86e9d7dea7529e54612d14f6873c24bbe`; final CI pending.



The age/disability identity check is scoped to court-hearing representation, where Regulation 13(2)'s alternative gateways apply. It does not impose hearing-specific age/disability conditions on an initial consultation. The refinement is in semantics commit `5aa1646559c66fe6fbc4d9a192109ea329e479de` and positive initial-consultation regression `53ee07a075e34d4cf1c15d116bf5815f8313deee`. Final exact-head CI for this applicant-identity refinement remains pending.



### Regulation 35 — Legal Aid age/disability applicant identity — 27 December 2026

Bound the Regulation 13(2) age-over-60 and disability alternatives to the same applicant identity in the Regulation 35 case scope. Added a distinct `personOver60` attribute to the person record and required it to agree with `applicantOver60`; the applicant's disability assertion must likewise agree with the same person's disability classification. The positive age case deliberately has `personOver60 = True` while `isOlderPerson = False`, preserving the distinction between Legal Aid's over-60 threshold and the DVA older-person class. Negative regressions reject unsupported age and disability claims. The source rule is Regulation 13(2) as substituted by GN R.680/2021. Audit: `source/regulation-35-legal-aid-applicant-qualification-identity-audit-2026-12-27.md`. Semantics commit `aec9ace75da2615fb5e4a5814f0b2866d3c6237d`; fixture `20f1d4628a5fb1cd9f4657b2640245eb57ed694d`; regressions `0cdcf6118f6c96ff9e79b2add1af322d39e4227d`. Exact-head full CI [52338297511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338297511) passed; accepted as an Act-only model. U-096 remains open for legal interpretation.



### Regulation 35 — Legal Aid matter-type continuity acceptance — 27 December 2026

The matter-type continuity refinement passed exact-head full CI at code head `3e98c5f0befd797f3388ca928565c3d4a4405890`, Actions run [52145716017](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145716017). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The initial semantics-only run [52145644371](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145644371) failed because the positive application fixture had not yet been populated with the new classification field; the corrected fixture passed in [52145670862](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145670862). A later documentation-only run [52145818173](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145818173) failed before toolchain installation due to an HTTP 503 from the elan bootstrap endpoint; it is retained as an infrastructure failure and does not supersede the successful exact-head code run.



### Regulation 35 — Regulation 30(2) exact-head acceptance — 27 December 2026

The exceptional/other-circumstances route, source reconciliation, and final source-locator/interpretation/sympathetic-consideration regressions passed exact-head full CI at code head `5178d162fd4045552ced7c9fd02cb995e324f928`, Actions run [52145397018](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145397018). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The formalisation increment is accepted; the interpretation of the Regulations 3(1)/10(1) cross-reference remains an explicit independent legal-review question.



### Regulation 35 — Legal Aid matter-type continuity — 27 December 2026

Added `proceedingIsCivilMatter` to the Regulation 35 legal-aid application and bound it across the downstream gateway records. The Regulation 2 general-policy classification must match the application; Regulation 9 civil merits assessment and civil-only exclusions/concurrent-matter decisions require a civil application; Regulation 31 partial-aid classification must match the application; and the Regulation 32 contribution event's civil/criminal classification must match the partial-aid assessment. A genuinely non-civil application remains able to use the non-civil general-policy branch. Regressions reject a civil/non-civil general-policy mismatch, a non-civil application paired with a civil merits assessment, a mismatched partial-aid classification, and a civil partial-aid assessment paired with a criminal contribution lifecycle; a positive non-civil branch is retained. This is an internal cross-record consistency control, not a determination of the legal classification of a real proceeding. Audit: `source/regulation-35-legal-aid-matter-type-continuity-audit-2026-12-27.md`. Semantics commit `acca4774e1b249b4618b95ce58982b466fa7010e`; fixture `b73d5e873d96f1d21cea9096a01ae067a7158328`; regressions `3e98c5f0befd797f3388ca928565c3d4a4405890`. Exact-head full CI pending.



### Regulation 35 — Regulation 30(2) verification history — 27 December 2026

The first semantics-only run [52145035270](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145035270) failed because the imported-source fixture lacked the newly required Regulation 30(2) reconciliation fields. The corrected source fixture passed exact-head full CI, including executable inventory, in [52145061062](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145061062). The initial exceptional-route regressions passed in [52145101998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145101998), and the subsequent source-audit/crosswalk documentation head passed in [52145122512](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145122512). Additional negative regressions for a missing source locator, missing recorded interpretation and absent sympathetic-consideration finding are undergoing exact-head full CI in [52145397018](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145397018). Final acceptance remains pending.



### Regulation 35 — Regulation 30(1) discretion and evidence-link acceptance — 27 December 2026

The Regulation 30(1) discretionary-outcome correction and its linked means-test evidence provenance passed exact-head full CI, including patch checks, proof-hole scan, pinned Lean build and executable model inventory. The complete evidence-link implementation passed at code head `54018cc4e599c43ea15d7d9df36d46ba86d28003`, Actions run [52144610657](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144610657); the subsequent audit/documentation head passed in [52144856477](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144856477). The earlier standalone discretion correction passed at exact code head `10dd82fcf34b4817a4535f2111600193b6ecdf54`, run [52144390026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144390026).



### Regulation 35 — Legal Aid Regulation 30(2) exceptional gateway — 27 December 2026

Added a separate model for Legal Aid Regulation 30(2), which was absent from the prior Regulation 30(1) numerical-excess model. The new route records non-qualification under the referenced Regulation 27(1) and (2) provisions, subjective indigence, deserving sympathetic consideration, exceptional OR other circumstances, the interpretation and assessment of the Regulation 3(1)/10(1) cross-reference, consideration of the application, and any grant. The model is joined to the same Regulation 35 case scope, DVA application and applicant. The imported source evidence now records a distinct Regulation 30(2) reconciliation and locator. The statutory cross-reference is deliberately left as an assessed legal-interpretation issue; the model does not decide whether it is conjunctive or operates by applicable matter type. A considered application may be refused; a grant cannot bypass the represented gateway. Source audit: `source/regulation-35-legal-aid-regulation-30-2-audit-2026-12-27.md`. Semantics commit `31ec193952a6bc89f3269c61982ad3cac9f97e9b`; source fixture `ba3675edef8b7cb63c4fa5b61054e71fc84a238f`; regressions `14aa84e7c0f22720ba9c3414ba88793720cea3d2`. Exact-head full CI pending.



### Regulation 35 — Regulation 30 verification record — 27 December 2026

The discretionary-outcome correction and refusal regression passed the full pipeline at exact code head `10dd82fcf34b4817a4535f2111600193b6ecdf54`, run [52144390026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144390026). The full combined assessment/evidence-link refinement is not yet accepted: exact-head runs [52144571561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144571561) and [52144610657](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52144610657) are undergoing executable model inventory. Earlier failed parser runs 52144077022, 52144101649, 52144122212 and 52144148726 remain visible in Actions history; the dangling conjunction and comment-placement defects were corrected. Run 52144215144 passed the complete pipeline for the corrected discretion semantics before the subsequent evidence-link refinement.



### Regulation 35 — Regulation 30 means-test evidence identity — 27 December 2026

Extended the discretionary fully subsidised aid record to identify the exact means-test assessment. New `Regulation35MeansTestDiscretionSourceEvidence` joins the decision's case/applicant/assessment identities to the assessment's income and asset calculation artefacts, and requires the recorded excess amounts to equal those used by the decision. The source evidence also carries a positive identity, locator, origin and authenticity assessment. Five negative regressions reject a substituted assessment identity, applicant, income artefact, net-assets excess, or missing income calculation artefact. The link requires positive income and asset calculation artefact identities. This is a traceability control; it does not independently validate the calculations or authenticate the external record. Audit: `source/regulation-35-means-test-discretion-audit-2026-12-27.md`. Semantics commit `6800bc86ac7444e4bd2d9099084dc0caccd55d6f`; positive fixture `c334c686c933d85a55ae1395a46bd31e95ac0bb3`; initial negative regressions `1178d2c5c1adc7b1cc5794f7e430319727c07132`; positive artefact-identity refinement `18b56f5031e3d28dc13300eeef0a1197ec2f2fcc`; missing-artefact regression `f2ab3bb6937643bcfe8568e983160789ebef34ca`. Exact-head full CI pending.



### Regulation 35 — Legal Aid Regulation 30 discretionary refusal — 27 December 2026

Corrected an over-strong converse in `Regulation35MeansTestDiscretionCompliant`. The previous predicate required every exercise of discretion to result in a fully subsidised grant. Regulation 30(1)'s permission is discretionary: the R3,000 gross-monthly-income and R100,000 net-assets margins constrain an authorisation, but do not compel one. The model now requires the thresholds and exercise of discretion only when a grant is authorised. Added a positive regression for an exercised discretion that declines authorisation within both margins; existing regressions continue to reject authorisation beyond either margin and authorisation without an exercise of discretion. This does not decide whether a real refusal is rational, fair or lawful. Source audit: `source/regulation-35-means-test-discretion-audit-2026-12-27.md`. Semantics commit `b0a1bd763891ec4cf9fd50c990ea78a58869dd30`; regression commit `28bbb4920dd01729f31be24fcaf5aa52a548818c`. Exact-head full CI pending.


## Latest formalisation increments — 25 December 2026

Three further bounded links have been completed directly on `main`:

- **CPA/DVA s 5A(3)(d):** the alleged non-production event is tied to the specific book, document or object identified in the s 5A(1) subpoena, preserving same-person and same-subpoena-event continuity. [Source note](source/section-5a-subpoenaed-material-offence-link-2026-12-25.md); exact-head full CI [51823679810](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51823679810).
- **DVA s 18A / R.3282 directive 2(2):** an individual clerk's annual-training record is bound to the same identity as the DVA-defined clerk/assistant-clerk qualification. [Source note](source/section-18a-r3282-clerk-training-identity-link-2026-12-25.md); exact-head full CI [51824841247](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51824841247).
- **DVA s 4A:** the application-receiving court and any issued-notice decision court are bound to the same qualified DVA court; a no-notice outcome does not create a fictitious decision event. [Source note](source/section-1-court-definition-section-4a-monitoring-link-2026-12-25.md); exact-head full CI [51825814800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51825814800).

These increments passed the full Lean build and executable model inventory. They close only their stated identity/definition links; they do not establish real-world identity, evidential truth, external-law currency or independent legal interpretation.

## Latest B1 section 1 “weapon” source hierarchy — 25 December 2026

Validated the definition's two alternative routes: six incorporated Firearms Control Act categories, or a residual object likely to inflict grievous bodily harm or a dangerous wound if used to commit an assault. The residual route excludes paragraph (a) objects. The FCA classification remains external evidence; the existing typed weapon predicate and section 18 consumer are retained. The B1 nested register and locator ledger now record the parent hierarchy. No new Lean code or CI claim is made. See [the B1 source reconciliation](source/b1-primary-source-reconciliation-section-1-weapon-2026-12-25.md).


## Latest B1 section 1 “this Act” source hierarchy — 25 December 2026

Validated the retained definition as one unnumbered parent: “this Act” includes the regulations. The 2021 semicolon and trailing “and” are list-structure punctuation before the new “weapon” definition, not extra substantive conditions. The nested register, locator ledger and exact collation now record that distinction. No new Lean code or CI claim is made. See [the exact collation](source/section-1-this-act-and-subsection-2-exact-collation.md).


## Latest B1 section 1 “third party actor” source hierarchy — 25 December 2026

Validated the definition's nested hierarchy: three cumulative conditions (outsider status, respondent connection and qualifying actor conduct), with commission and aiding as alternative subparagraphs under the conduct condition. Conspiracy, procurement and use are alternatives within the respondent-connection limb. The nested register and Gazette collation now preserve the parent/child structure; the locator ledger already recorded it. No new Lean code or CI claim is made. See [the B1 source reconciliation](source/b1-primary-source-reconciliation-section-1-third-party-actor-2026-12-25.md).


## Latest B1 section 1 “social worker” source hierarchy — 25 December 2026

Validated the inserted definition as one unnumbered parent requiring registration under s 17 of the Social Service Professions Act 1978. The external registration regime remains an evidence dependency, not a DVA subparagraph or an assumed personal fact. Updated the nested source-unit register, locator ledger and exact Gazette collation. No new Lean code or CI claim is made. See [the exact collation](source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md).


## Latest B1 section 1 “sexual abuse” source hierarchy — 25 December 2026

Validated the retained definition as a single unnumbered parent. Its 2021 clarification makes clear that DVA sexual abuse need not constitute a criminal sexual offence; the complainant's sexual-integrity nexus remains. The clarification is not a separate paragraph or route. Updated the nested source-unit register, locator ledger, exact collation and identity crosswalk. This is a documentation/source-hierarchy increment, not new Lean code or CI acceptance. See [the source collation](source/section-1-residence-respondent-sexual-abuse-exact-collation.md).


## Latest B1 section 1 “respondent” source hierarchy — 25 December 2026

Validated the respondent definition's complete source hierarchy: one shared domestic-relationship gateway, two sibling alternatives (direct commission or third-party use), and a trailing common object applying to both. The third-party actor remains a separate defined identity; s 1(2)(c) governs attribution. The B1 nested register, locator ledger and exact collation now preserve this structure. No new Lean code or CI claim is made in this documentation increment. See [the source collation](source/section-1-residence-respondent-sexual-abuse-exact-collation.md) and [completion progress](docs/COMPLETION_PROGRESS.md).


## Latest B1 section 1 “residence” source hierarchy — 25 December 2026

Validated the materially revised definition as one unnumbered parent with two internal units: a non-exhaustive examples list and the final natural-person-use condition. The enacted “irrespective of whether” wording is retained; the Justice consolidation variant remains tracked under U-053. The definition is not limited to the original institutional examples or to exclusive occupancy. This is a B1 source-structure milestone, not a new Lean implementation. See the [source reconciliation](source/b1-primary-source-reconciliation-section-1-residence-2026-12-25.md) and [completion progress](docs/COMPLETION_PROGRESS.md).

## Latest CPA s 60(11B) full disclosure refinement — 25 December 2026

The earlier bail disclosure record covered only DVA protection orders and was not a complete representation of CPA s 60(11B). A new `DomesticViolence/BailDisclosure.lean` module now models the four statutory disclosure categories, including DVA, Protection from Harassment and similar orders; all four correctional-supervision/parole statuses; conditional bail-status disclosure only where charges are pending; counsel-submitted information; the trial-record rule; the warning/admissibility consequence when the accused testifies; and the wilful non-disclosure/false-information offence, preserving the fine-or-imprisonment alternatives and the two-year imprisonment maximum without inventing a fine ceiling. The expanded facts are joined to the section 3 arrest execution and existing bail path by accused identity.

**Accepted:** exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489) passed for code head `4ce238c4716e03617c3e097795e844bfed23ccac`, including whitespace, proof-hole, Lake, full Lean build and executable model inventory. Ten positive/negative/boundary regressions cover the expanded interface. The legacy DVA-only record remains for compatibility but is guarded by `CPASection60_11B_LegacyRecordConsistent`. See [source note](source/cpa-section-60-dva-bail-safeguards-2026-12-25.md), [progress ledger](docs/COMPLETION_PROGRESS.md) and [traceability](docs/TRACEABILITY.md).

## Latest section 3(3)(c) / section 18B cross-section link — 25 December 2026

The event-level record that further assistance was provided is now distinct from the section 18B directive-content model. A new composite link requires both, joins the event to its applicable directive-set correlation token, and requires the directive to specify the section 18B(2)(d) peace-officer/complainant assistance route. This prevents either directive content or an event assertion from being treated as proof of the other. The correlation token is internal traceability, not a statutory formality or authentication.

Implementation: `DomesticViolence/DepartmentalDirectives.lean`. The event record now identifies the recipient class (complainant or affected child), and binds the event to the same peace officer and incident as the s 3 assistance record. The directive must specify the peace-officer route for that recipient. The base bridge passed exact-head full CI [51776486409](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51776486409). The recipient-bound refinement and expanded regressions passed exact-head full CI [51789088439](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51789088439) for code head `bcb0c16f2a27cc20b161b824067baf05cf4dc7a1`, including the executable model inventory. See the [source note](source/section-3-3c-further-assistance-section-18b-link-2026-12-25.md).

## Latest section 3(3)(b) trigger correction — statutory disjunction (25 December 2026)

The prescribed shelter/health list and conditional rights-notice duties now activate where no protection order has been issued **or** where no application is pending. The former predicate incorrectly required both conditions to be absent. Regressions cover both single-absence branches and the case where an order exists and an application is pending.

Source note: [section 3 assistance/arrest actor and incident continuity](source/section-3-assistance-arrest-actor-continuity-2026-12-25.md). Exact-head full CI passed at code head `1dbccb481849e01c9ba4af7944a64ec79c43046e` ([run 51775598641](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775598641)).


## Latest section 3 arrest-threshold audit — supported grounds (25 December 2026)

Both section 3 arrest routes now require a supported evidential basis in addition to the statutory positive assessment and correct peace-officer decision-maker. Unsupported positive suspicion or belief assertions are rejected. The discretionary and mandatory routes remain distinct; no separate duty to record reasons is inferred.

Source note: [section 3 assistance/arrest actor and incident continuity](source/section-3-assistance-arrest-actor-continuity-2026-12-25.md). Exact-head full CI passed for the incident-continuity and supported-assessment implementation at code head `5de82047ea8e3a49839bee660bc175081b8dde2c` ([run 51775102401](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775102401)); explicit missing-token regressions passed exact-head full CI at code head `322588f1fc90410ee4b5b4ac26e3242e0946ddbf` ([run 51775213373](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775213373)).



## Latest section 3 cross-record audit — incident continuity (25 December 2026)

The section 3(3) assistance join now requires more than a matching peace-officer identity: the arrest and assistance records must also carry the same present incident-correlation token. This prevents one officer's separate incident records from being joined merely because the officer identity matches. The linked s 3(1)/(2) predicates describe the statutory arrest circumstances, not proof that an arrest actually occurred. The token is a model traceability device, not a statutory identifier requirement or proof of real-world event accuracy.

Source note: [section 3 assistance/arrest actor and incident continuity](source/section-3-assistance-arrest-actor-continuity-2026-12-25.md). Exact-head full CI pending.


## Latest B1 source-to-semantics tranche — section 1 definitions (25 December 2026)

Continued the element-level reconciliation of section 1 definitions. The current tranche advances six definition areas:

- **Emergency monetary relief:** compensation and maintenance remain separate limbs; the compensation categories preserve the statutory non-exhaustive “including” construction; child, disability and older-person maintenance beneficiaries carry distinct statutory status evidence.
- **Child exposure:** seeing or hearing domestic violence, and experiencing its effects, remain alternatives under the common intentionality and under-18 requirements; the exposed child is linked to the incident target.
- **Emotional/verbal/psychological abuse:** all eight illustrative examples now have typed optional evidence annotations; individual statutory qualifiers and complainant links are retained without converting “including” into an exhaustive gateway.
- **Intimidation:** all four statutory alternatives are represented; paragraph (d)'s electronic-conveyance and complainant-fear requirements remain confined to that route; the concluding compulsion intent applies to all four.
- **Physical abuse:** all four inclusive limbs and the three paragraph (c) substance classes remain distinct; the non-consent condition is confined to paragraph (c); physical-abuse evidence is linked to the incident target.
- **Related-person abuse:** all four routes now carry route-specific event facts, preserving statutory violence/property-damage disjunctions and the separate complainant-harm capability condition.

The B1 nested-source register and source-unit locator ledger have been updated for the affected source units. Reconciliation notes are recorded in the `source/` directory.

**Verification:** the Lean module build passed on the last full workflow attempt, but the executable model inventory exposed a syntax issue in the new related-person route comment. That comment was corrected in commit `b148dadc347e361b50040197fb8beba3c8c06ee7`. Exact-head full CI, including the executable model inventory, is pending; no acceptance claim is made.

**Remaining boundaries:** external facts and instruments remain evidence obligations; open statutory interpretation questions are not resolved by code; independent South African legal review remains separate. This is a bounded B1 increment, not closure of B1 or the Act.

## Latest source-to-semantics reconciliation — section 2 (25 December 2026)

Completed a bounded B1 source-unit reconciliation for DVA section 2. The hierarchy is now explicit: one unnumbered opening clause establishes the SAPS-member duty-holder and incident/timing trigger; paragraphs (a), (b) and (c) are sibling operative units. The historical version is also explicit: Act 14/2021 s 3 substitutes **paragraph (c) only**, effective 14 April 2023; the opening clause and paragraphs (a)–(b) remain in force without that substitution.

The B1 locator and nested registers now record the opening trigger and all three paragraph units against the existing `Section2AssistanceAssessment` model. AR-001 has been updated to include the opening clause rather than representing the rule as paragraphs alone. Existing proof and regression coverage is retained; no statutory predicate was weakened or changed.

Source note: [section 2 primary-source unit and version reconciliation](source/section-2-primary-source-unit-reconciliation-2026-12-25.md). The B1 locator ledger now contains 664 rows; the original 589 labelled candidates remain unchanged.

**Boundary still open:** prescribed notice content and delivery manner require delegated-instrument reconciliation; “reasonably possible” remains an attributed assessment rather than an automated legal conclusion; independent legal review remains separate.

## Latest formalisation increment — section 17(1)(d) declaration occurrence evidence (25 December 2026)

Added negative regressions rejecting an unissued direction even when its identifiers match, and rejecting a valid issued direction where actual failure to comply is absent. Existing tests retain court-identity and versioned statutory-scope checks. Exact-head CI pending.

Source note: [section 17(1)(c) court-direction breach regressions](source/section-17-1-c-court-direction-breach-regressions-2026-12-25.md).

## Latest formalisation increment — section 17(1)(b) actual publication event (25 December 2026)

Added negative regressions to ensure a prohibited publication category does not suffice without an actual event, and that generic offence facts cannot contradict the typed section 11 publication record. Exact-head CI pending.

Source note: [section 17(1)(b) publication event regressions](source/section-17-1-b-publication-event-regressions-2026-12-25.md).

## Latest formalisation increment — section 17(1)(a) order-breach event continuity (25 December 2026)

Extended the section 17(1)(a) regression suite to reject order terms not included in the issued protection order, inconsistent generic-versus-event contravention findings, and respondent identity disagreement between the order term and breach event. Existing tests cover order, term, event and respondent continuity. Exact-head CI [51756903424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756903424) was queued at documentation time; acceptance pending.

Source note: [section 17(1)(a) order-breach event regressions](source/section-17-1-a-order-breach-event-regressions-2026-12-25.md).

## Latest formalisation increment — section 18B(2)(h) risk-assessment route semantics (25 December 2026)

Added explicit positive and negative regressions for the disjunctive further-services limb: direct provision alone, referral alone, and both routes are accepted; omission of the assessment manner or complainant-specific scope is rejected. The tests do not invent clinical protocols, risk scores, time limits or referral destinations. Exact-head CI for code head `85b18755255c279fce2001ec87ab34426a3230ad` is [51755782170](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51755782170), queued at documentation time.

Source note: [section 18B(2)(h) risk-assessment route regressions](source/section-18b-2-h-risk-assessment-route-regressions-2026-12-25.md).

## Latest formalisation increment — section 18B(2)(f)–(g) shelter identity linkage and regression repair (25 December 2026)

The shelter model binds every service scope to a designated-accredited shelter identity, and binds standards and minimum conditions to the same shelter/scope pair. A follow-on regression correction replaced a failing `decide` proof over unreduced record projections with simplification over the explicit predicates. The preceding implementation commit also made non-empty scope coverage explicit. The first exact-head CI exposed the proof issue after the Lean module build succeeded; the corrected exact-head workflow is pending. No CI pass is claimed yet.

Source notes: [shelter identity linkage](source/section-18b-2-f-g-shelter-designated-identity-link-2026-12-25.md); [regression correction](source/section-18b-shelter-governance-regression-correction-2026-12-25.md).

## Latest formalisation increment — section 18B(2)(f)–(g) shelter identity linkage (25 December 2026)

Every shelter service scope is now attached to a shelter identity within the directive's designated-accredited-shelter class. Service-standard and minimum-condition records carry the same shelter/scope pair, preventing one shelter's records from satisfying another's. Accreditation criteria remain an external qualification input; no substantive standards are invented. Exact-head full CI pending.

Source note: [section 18B(2)(f)–(g) shelter identity linkage](source/section-18b-2-f-g-shelter-designated-identity-link-2026-12-25.md).

## Latest formalisation increment — section 18B(2)(e) public communication (2026-12-25)

The public-education model now distinguishes explanation of the Act's provisions from public communication about the Act. Both are mandatory. The model does not invent channels, campaign formats, publication frequency or audience segmentation.

**Accepted:** exact-head full CI passed in [run 51749484781](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51749484781) for code head `71a57a7eda3cecdcbf4ba45c6a8c252c8a5c04b4`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

Source note: [section 18B(2)(e) public communication](source/section-18b-2-e-public-communication-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(e) public communication (25 December 2026)

The public-education model now distinguishes explanation of the Act's provisions from public communication about the Act. Both are mandatory. The model does not invent channels, campaign formats, publication frequency or audience segmentation. Exact-head full CI pending.

Source note: [section 18B(2)(e) public communication](source/section-18b-2-e-public-communication-2026-12-25.md).

## Latest formalisation increment — section 18A(3) R.3282 disciplinary implementation (25 December 2026)

The Act-level clerk disciplinary safeguard is now linked to R.3282 directive 9's concrete clerk route. The model binds the defined clerk class, failure-to-comply consequence, Public Service Regulations/Resolution 2 framework and same-instrument identity. It separately requires an explicit adequacy assessment: misconduct classification is not automatically treated as proof of statutory adequacy. Exact-head full CI pending.

Source note: [section 18A(3) R.3282 disciplinary implementation](source/section-18a-3-r3282-clerk-discipline-link-2026-12-25.md).

## Latest formalisation increment — section 18A(4) amendment/withdrawal process (25 December 2026)

The section 18A change-lifecycle model now represents amendment or withdrawal as an optional typed event, with an explicit amendment/withdrawal discriminator. If a change occurs, its procedure must match the original Director-General issuance, Gazette publication, Ministerial parliamentary submission and pre-effect submission sequence. The model does not require the same officeholders to remain in place. No change event is required where no change occurred. The interpretation of "in like manner" remains subject to independent legal review. Exact-head full CI pending.

Source note: [section 18A(4) amendment/withdrawal process](source/section-18a-4-amendment-withdrawal-like-manner-2026-12-25.md).

## Latest formalisation increment — section 18A(3) defined clerk disciplinary class (25 December 2026)

The section 18A(3) disciplinary coverage class is now required to be equivalent to the DVA's defined "clerk of the court" class, including an assistant clerk appointed under Magistrates' Courts Act s 13. This is a class-level definition link, not a claim that any clerk has committed non-compliance. Disciplinary adequacy remains an open-textured evaluation; no sanctions or procedures are invented.

**Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

Source note: [section 18A(3) defined clerk disciplinary class](source/section-18a-3-defined-clerk-discipline-class-2026-12-25.md).

## Previous formalisation increment — section 18A(3) defined clerk disciplinary class (25 December 2026)

The section 18A(3) disciplinary coverage class is now required to be equivalent to the DVA's defined "clerk of the court" class, including an assistant clerk appointed under Magistrates' Courts Act s 13. This is a class-level definition link, not a claim that any clerk has committed non-compliance. Disciplinary adequacy remains an open-textured evaluation; no sanctions or procedures are invented. Exact-head full CI pending.

Source note: [section 18A(3) defined clerk disciplinary class](source/section-18a-3-defined-clerk-discipline-class-2026-12-25.md).

## Latest formalisation increment — section 18B(1) directive-purpose boundary (25 December 2026)

The integrated directive model now requires the four cumulative s 18B(1) scope/purpose components: reasonable necessity or expediency; relevance to functionaries or other relevant persons; dealing with domestic-violence incidents; and alignment with the Act's objects. Purpose evidence is bound to the same joint directive-set identity as issuance, consultation and operational content. Open-textured assessments remain explicit inputs.

**Accepted:** exact-head full CI passed in [run 51747169571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747169571) for code head `f571bc586dcd8b828f8ae839b2cddcccc3fc367f`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

Source note: [section 18B(1) directive-purpose boundary](source/section-18b-1-directive-purpose-boundary-2026-12-25.md).

## Latest formalisation increment — section 18B(1) directive-purpose boundary (25 December 2026)

The integrated directive model now requires the four cumulative s 18B(1) scope/purpose components: reasonable necessity or expediency; relevance to functionaries or other relevant persons; dealing with domestic-violence incidents; and alignment with the Act's objects. Purpose evidence is bound to the same joint directive-set identity as issuance, consultation and operational content. Open-textured assessments remain explicit inputs. Exact-head full CI pending.

Source note: [section 18B(1) directive-purpose boundary](source/section-18b-1-directive-purpose-boundary-2026-12-25.md).

## Previous formalisation increment — section 18B(3) disciplinary actor coverage (25 December 2026)

Replaced the two opaque disciplinary propositions with a typed route inventory. Both the functionary and person labels must be covered, with omission, duplication and unspecified-step regressions. The labels are not treated as mutually exclusive, and the model does not invent sanctions or procedures. Exact-head full CI pending.

Source note: [section 18B(3) disciplinary actor coverage](source/section-18b-3-disciplinary-actor-coverage-2026-12-25.md).

## Previous accepted formalisation increment — section 18B(2)(e) and (f)–(g) (25 December 2026)

Public education now requires exact coverage of the six SAPS-member duty anchors currently registered in WholeAct. Shelter governance now uses typed service-scope, service-standard and minimum-condition records, with separate designation, complete per-scope coverage and no orphan records. The functionary-duty components remain separately linked to the s 2A(2) mandatory report facts.

**Accepted:** [Exact-head full CI — 51701502455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51701502455), code head `b411ce4b8a91927aa9070852107365b5c223d246`.

The SAPS register currently contains ss 2(a)–(c), 3A(2), 4A(7)/(10), 8(4), 8(5)–(6), and 9(2)–(3). This is register-relative; the Whole-Act catalogue remains explicitly non-exhaustive. Shelter identities are correlation keys only; no real-world accreditation or service adequacy is inferred.

Source notes: [SAPS duty coverage](source/section-18b-2-e-saps-obligation-coverage-2026-12-25.md); [shelter service-scope coverage](source/section-18b-2-f-g-shelter-service-scope-coverage-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(e) registered SAPS duty coverage (25 December 2026)

Public education now includes exact coverage of the six SAPS-member duty anchors currently registered in the Whole-Act catalogue: ss 2(a)–(c), 3A(2), 4A(7)/(10), 8(4), 8(5)–(6), and 9(2)–(3). Positive and omission/duplication regressions added. This remains register-relative; the Whole-Act catalogue is not yet exhaustive. Exact-head full CI pending.

Source note: [section 18B(2)(e) registered SAPS duty coverage](source/section-18b-2-e-saps-obligation-coverage-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(f)–(g) shelter service-scope coverage (25 December 2026)

Replaced the opaque shelter-governance booleans with typed service-scope records. Every service scope named in the directive must have at least one specified standard and one specified minimum condition; records cannot be attached to unrelated scopes. Designation remains a separate limb. No accreditation threshold or substantive service criterion is invented. Positive and adversarial regressions added. Exact-head full CI pending.

Source note: [section 18B(2)(f)–(g) shelter service-scope coverage](source/section-18b-2-f-g-shelter-service-scope-coverage-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(e) functionary-duty components (25 December 2026)

The registered s 2A(2) functionary duty is now decomposed into nine education topics, each mapped to the corresponding Section2AReportFacts field. A theorem establishes that s 2A compliance entails every listed mandatory component. The discretionary further-services limb is deliberately excluded from the mandatory-duty list. Exact-head full CI pending.

Source note: [section 18B(2)(e) functionary-duty components](source/section-18b-2-e-functionary-duty-components-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(e) registered functionary duties (25 December 2026)

Public education now includes the anchors of all functionary-duty rules currently registered in the Whole-Act catalogue. The current register contains s 2A(2). Coverage is exact relative to that register, while the broader Act-wide functionary-obligations requirement remains a separate open proposition because the Whole-Act catalogue is not yet exhaustive. Exact-head full CI pending.

Source note: [section 18B(2)(e) registered functionary-obligation coverage](source/section-18b-2-e-functionary-obligation-coverage-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(d) affected-child boundary (25 December 2026)

The affected-child recipient class is linked to the DVA under-18 child predicate plus a separate factual affectedness input. The model does not invent a closed definition of what counts as affected. The scene-assistance content must use that same class boundary. Positive and negative regressions cover age and affectedness.

**Accepted:** [Exact-head full CI — 51697992305](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697992305), code head `770f74bb971478c71ec8063e68f441713205607e`.

## Previous formalisation increment — section 18B(2)(d) affected-child boundary (25 December 2026)

The affected-child recipient class is now linked to the DVA under-18 child predicate plus a separate factual affectedness input. The model does not invent a closed definition of what counts as affected. The scene-assistance content must use that same class boundary. Positive and negative regressions cover age and affectedness. Exact-head full CI pending.

Source note: [section 18B(2)(d) affected-child recipient boundary](source/section-18b-2-d-affected-child-recipient-definition-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(e) complaint-subject definitions (25 December 2026)

The three complaint-subject labels are now bound to their controlling qualification predicates: functionary, SAPS member and peace officer. Exact equivalences prevent a route label from silently expanding or contracting its legal class. The model does not assume the three classes are mutually exclusive. Positive and negative regressions cover all three. Exact-head full CI pending.

Source note: [section 18B(2)(e) complaint-subject definition links](source/section-18b-2-e-complaint-subject-definition-links-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(c) adult service-class boundary (25 December 2026)

The adult service class now has an explicit definition link. Because the DVA separately defines a child as under 18 but does not separately define "adult" in this subsection, the model uses the complement of the child class and makes that interpretive step visible for review. Tests establish the age-18 boundary and exclude age 17. Exact-head full CI pending.

Source note: [section 18B(2)(c) adult service-class definition](source/section-18b-2-c-adult-service-class-definition-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(a)–(b) class-specific protection (25 December 2026)

The vulnerable-person service model now distinguishes the three service categories from the three corresponding protective-handling requirements. Directives must address children, complainants with disabilities and older complainants in both dimensions. A common policy may cover multiple classes; the model does not demand different procedures. Negative regressions reject omission of any class's protective-handling coverage. Exact-head full CI pending.

Source note: [section 18B(2)(a)–(b) class-specific protection coverage](source/section-18b-2-a-b-vulnerable-protection-coverage-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(a) protected-class definitions (25 December 2026)

The child and older-person service categories are now linked to their controlling legal definitions, complementing the previously accepted disability-class link. Child status uses the DVA under-18 definition; older-person status remains imported from the Older Persons Act without inventing an age threshold. Class-level equivalence is preserved; no individual status record is required to define the aggregate directive category. Exact-head full CI pending.

Source note: [section 18B(2)(a) protected-class definition links](source/section-18b-2-a-protected-class-definition-links-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(h) risk-assessment outcome (25 December 2026)

The risk-assessment content now distinguishes the two enacted further-service outcomes: direct provision and referral. A directive's risk-assessment method must concern a complainant and specify at least one of those routes; both are permitted. Regressions accept each route independently and reject a method with neither. No clinical instrument, score, threshold or service level has been invented. Exact-head full CI pending.

Source note: [section 18B(2)(h) risk-assessment service/referral alternative](source/section-18b-2-h-risk-assessment-service-alternative-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(d) scene-assistance coverage (25 December 2026)

The four scene-assistance categories are now represented as a typed responder/recipient inventory: SAPS member or peace officer, assisting complainant or affected child. The model requires all four combinations, rejects omissions and duplicate substitutions, and rejects a route with no assistance specified. It does not invent assistance protocols or service levels. Exact-head full CI pending.

Source note: [section 18B(2)(d) typed scene-assistance coverage](source/section-18b-2-d-scene-assistance-coverage-2026-12-25.md).

## Latest formalisation increment — section 18B directive-set continuity (25 December 2026)

The integrated section 18B predicate now binds the operational-content record to the same joint directive-set identity as the five departmental issuers and consultation records. This closes a cross-set substitution gap: complete content from an unrelated directive set can no longer be paired with valid issuer and consultation evidence. A negative regression rejects a mismatched content-set identity. Identity remains a correlation token, not authentication. Exact-head full CI pending.

Source note: [section 18B operational-content directive-set identity](source/section-18b-operational-content-directive-set-identity-2026-12-25.md).

## Previous formalisation increment — section 18B(2)(e) complaint-institution coverage (25 December 2026)

Section18BPublicEducation no longer treats the three complaint-institution categories as unrelated Boolean assertions. A typed route inventory now requires coverage of complaints against functionaries, SAPS members and peace officers. Exact subject coverage prevents omission and duplicate substitution; each route must identify an institution and represent it as a place where the relevant complaint may be lodged. The same institution may serve multiple categories; no unsupported distinct-institution requirement is imposed.

Positive and negative regressions cover complete coverage, omission, duplicate substitution and an institution that cannot receive the relevant complaint. The identity token is correlation evidence, not authentication. Exact-head full CI pending.

Source note: [section 18B(2)(e) typed complaint-institution coverage](source/section-18b-2-e-complaint-institution-coverage-2026-12-25.md).

## Previous A5 increment — disability definition and statutory consumers (25 December 2026)

The section 1 disability definition now requires a moderate-to-severe limitation of functioning or daily activities caused by one of the six enumerated impairment domains. The typed predicate is consumed by the s 2A/s 2B protected-complainant qualification and the s 7(4) emergency-maintenance beneficiary route. Section 18B(2)(a)–(b)'s aggregate disability-service category is linked to the same definition by pointwise class equivalence, without requiring an individual medical record to define the directive class.

The s 5 capture definition is linked separately to three events: s 5(3)(c) interim-order capture, s 5(4)(c) no-interim return-of-service capture and s 5(5)(b) anticipated-return notice capture. Four B1 source-parent reconciliations were recorded for “clerk of the court”, “damage to property”, electronic disclosure and “Director-General”.

Exact-head full CI passed in [run 51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816) for code head `a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f`, including the full Lean build, proof-hole/workspace checks and executable model inventory. A5 remains open for other defined-term consumers and source/version gates; U-094 remains open for remaining disability consumers. The concrete departmental service catalogues, responsible actors, consultation, publication and operational directives under s 18B remain unfinished.

## Previous formalisation increment — sections 4–6 evidence continuity (25 December 2026)

Two further Act-level links have been implemented directly on `main`:

- Section 5(1) additional evidence now remains the same selected item when considered as prior evidence at the section 6 hearing, across both the section 6(1A) no-interim route and section 6(2) opposed hearing. The link activates only when additional evidence was actually received and considered.
- Section 4(7)(b) ordinary-route submission now correlates the complete set of captured supporting affidavits with the set submitted to court. The urgent direct route does not acquire the ordinary submission duty.

Source note: [section 4–6 evidence continuity](source/section-4-to-6-evidence-continuity-2026-12-25.md). Exact-head full CI for code head `24900931046ddc8f01f6598b1bcc483faad31411` is [workflow 51675242674](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675242674); its result is pending. These increments do not close U-082 or U-087. Formalisation remains incomplete.

# Lean formalisation application

## Latest Act-level identity tranche — section 5B(6) and section 17(3) (24 December 2026)

Two further identity joins have been added directly on main. Section 5B(6) now composes the hosting/disclosing provider → removal-order recipient → served provider → challenge applicant chain, with the challenge identity conditions remaining inactive unless an application is made. Section 17(3) now distinguishes the employee's own identity from the employing service provider and binds the offence actor class to the identity/penalty actor class. Positive and negative regressions were added. Implementation record: [section 5B provider chain and section 17 actor identity](source/section-5b-provider-chain-and-section-17-actor-identity-2026-12-24.md). Exact-head CI for this newest code increment is pending; the previous accepted baseline is workflow [51673705126](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51673705126). The s 5B(6)(c) evidence-record identity condition is also now conditional on both an actual challenge application and receipt of the further affidavit; a dormant challenge with unrelated evidence identities is accepted. This avoids imposing a challenge-specific record obligation outside the challenge route. The latest code head is c0b70b9c3bf4ec370339ee71091ae2eccd91e25b; exact-head workflow [51674380051](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51674380051) completed successfully for code head c0b70b9c3bf4ec370339ee71091ae2eccd91e25b; whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. The formalisation remains incomplete.

## Latest A1/B1 source increment — section 1 “care giver” definition hierarchy (24 December 2026)

The second current s 1 definition is reconciled against Act 14/2021 s 2, GG 45824, printed p. 4, reusing the existing exact-text collation. The canonical parent `DVA:s1-def:L111:care-giver` is validated as one unnumbered definition sentence; no internal B1 child units are invented. Its semantic conditions are strict age greater than 18, relation to one of the three stated protected-person classes, and either daily-needs responsibility or substantial contact. This is a defined-person/status rule, not an independent duty or remedy. The existing A5 functionary consumer linkage in ss 2A(2) and 4(3) remains separately documented. No locator row was added; the ledger remains 663 rows. No Lean code changed and no CI run was required. Source note: [section 1 “care giver” B1 reconciliation](source/b1-primary-source-reconciliation-section-1-care-giver-2026-12-24.md).


This repository contains a developing Lean 4 formalisation of the South African **Domestic Violence Act 116 of 1998**, using the supplied consolidated text, delegated instruments and repository ontology as its source corpus. Its present status is partially complete.

## Controlling scope and gold path

**The primary deliverable is a faithful, source-grounded formalisation of the Domestic Violence Act 116 of 1998 as enacted and amended.** This repository is not a general-purpose formalisation of every statute or operational instrument connected to domestic violence.

Execution is dependency-ordered: **(A) reconstruct the authoritative, effective-dated Act → (B) formalise every operative Act provision → (C/D) reconcile only the delegated instruments and forms needed to implement or understand those provisions → (E) model only the minimum external-law interfaces required by a specific Act dependency → (F) verify, document and obtain independent legal review.**

The next task must be selected from the [controlling checklist](docs/OUTSTANDING_WORK_CHECKLIST.md) in that order. No adjacent statute or instrument may become a parallel project merely because it is referenced in the repository. External-law work is in scope only where its exact dependency on a Domestic Violence Act provision is identified and necessary to complete that provision. Existing code and prior work do not authorise scope expansion. See the mandatory [agent scope lock](AGENTS.md#scope-lock--mandatory-not-optional).



## Latest A1/B1 source increment — section 1 “capture” definition hierarchy (24 December 2026)

The first current s 1 definition is reconciled against Act 14/2021 s 2, GG 45824, printed p. 4. The contextual s 1(1) lead-in, “capture” definition parent, conjunctive (a) manner/(b) format children and shared repository/directive continuation are classified. The B1 locator ledger now has 663 rows. The existing `IsDvaCapture` qualification is not yet linked to operative capture duties in ss 4, 4A, 5 and 6; same-document identity remains open under U-082. Source note: [section 1 capture B1 reconciliation](source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md). No Lean code changed.

## Previous A1/B1 source increment — long title, Preamble and Arrangement (24 December 2026)


The original long title, 15 Preamble propositions and enacting formula are anchored to Act 116/1998, GG 19537, printed folio 2. The existing page-image checked collation is reused; no fresh image inspection is claimed. The Preamble's six recognitions, two constitutional regards, four international regards/named referents and three purposes are classified without turning them into free-standing duties, offences or remedies. The Arrangement was inserted by Act 14/2021 s 1, GG 45824, printed folios 2 and 4, and commenced 14 April 2023 under Proclamation R.117/2023. It contains 34 entries (33 numbered headings plus Schedule), not 35; the Preamble is separately included in the 35-component inventory. Source note: [front-matter and Arrangement B1 reconciliation](source/b1-primary-source-reconciliation-preamble-and-arrangement-2026-12-24.md). No Lean code changed.

## Previous A1/B1 source increment — sections 21 and 22 hierarchy (24 December 2026)


Section 21's limited repeal of five PFVA provisions is distinguished from its three-class deeming/savings rule. Section 22's single sentence is split into the short-title designation and proclamation-based commencement mechanism; Proclamation R.97 fixed the actual commencement at 15 December 1999. The s 21 model now follows the enacted text: predecessor-Act origin is the trigger for the three-class deeming rule; pending-at-commencement remains contextual evidence, not an extra statutory prerequisite. U-081 is closed as a model-boundary defect, while case-specific consequences remain reserved for legal review. Source note: [sections 21 and 22 B1 reconciliation](source/b1-primary-source-reconciliation-sections-21-and-22-2026-12-24.md). No Lean code changed in this source-only tranche.

## Previous A1/B1 source increment — section 20 and Schedule hierarchy (24 December 2026)


Current s 20's operative sentence is separately classified as the cross-reference that gives effect to the Schedule; original s 20's former CPA amendment remains a superseded historical version. The Schedule's four parent enactment groups and five operative amendment units are reconciled, with the two PHA s 10(5)(a) outcomes retained as nested children. Existing printed p. 66 image evidence confirms the CPA target is paragraph (q), not OCR (g). The five DVA Schedule interfaces are identified without formalising the complete external Acts. Source note: [section 20 and Schedule B1 reconciliation](source/b1-primary-source-reconciliation-section-20-and-schedule-2026-12-24.md). No Lean code changed in this source-only tranche; B2 and external-statute currency work remain open.

## Previous A1/B1 source increment — sections 19 and 19A hierarchy (24 December 2026)


Section 19's whole-section substitution and 12 labelled units, and section 19A's insertion and eight labelled units, are now classified by hierarchy and legal-effect class. The note distinguishes State assistance/legal aid, conditional finance consultation, pre-Gazette Parliamentary submission, delegated offence-making, assent-based 12-month submission/reporting and late-validity savings. Section 19 commenced 14 April 2023; s 19A commenced on publication, 28 January 2022. The 12-month periods run from assent on 25 January 2022. The separate s 18A/s 18B prior-effect submission requirements remain distinct. Source note: [sections 19 and 19A B1 reconciliation](source/b1-primary-source-reconciliation-sections-19-and-19a-2026-12-24.md). No Lean code changed in this source-only tranche; B2 and actual instrument/report evidence remain open.

## Previous A1/B1 source increment — section 18B hierarchy (24 December 2026)

Section 18B's inserted heading and all 14 labelled source units are reconciled by parent-child hierarchy and legal-effect class. The source record preserves the two separate consultation limbs, Gazette publication, the non-exhaustive but mandatory eight subject areas, disciplinary safeguard and prior Parliamentary submission. It also maps current canonical B1 IDs to older locator-ledger snapshot IDs and records the s 18B(2)(e) singular “Service” correction. The 14 April 2023 commencement remains distinct from s 19A's 28 January 2022 commencement and 12-month reporting framework. Source note: [section 18B B1 source reconciliation](source/b1-primary-source-reconciliation-section-18b-2026-12-24.md). No Lean code changed in this source-only tranche; B2 and U-003 remain open.

## Previous A1/B1 source increment — section 18A hierarchy (24 December 2026)

Section 18A's four inserted subsections are reconciled: Director-General directive issuance and Gazette publication, Ministerial prior Parliamentary submission, disciplinary-content requirement, and like-manner amendment/withdrawal. Its 14 April 2023 commencement remains distinct from s 19A's earlier commencement and 12-month deadline. Source note: [section 18A B1 source reconciliation](source/b1-primary-source-reconciliation-section-18a-2026-12-24.md). No Lean code changed in this source tranche.

## Previous A1/B1 source increment — section 18 hierarchy (24 December 2026)

The B1 ledger now reconciles s 18's component-specific history across Act 1/2011 and Act 14/2021. It distinguishes the current 2021 text in s 18(1), (2) and (4)(a), retained 2011 text in s 18(4)(b) and s 18(5)(c)–(d), and original text in s 18(3) and s 18(5)(a)–(b). The two unnumbered s 18(1) scope and authorisation clauses are separate B1 units. The enacted s 18(5)(d)(iii)-only text is preserved against the later display variance. Source note: [section 18 B1 source reconciliation](source/b1-primary-source-reconciliation-section-18-2026-12-24.md). No Lean code changed in this source tranche.

## Previous formalisation correction — section 17(3) cross-reference (24 December 2026)

The official Act 14/2021 Gazette and Department of Justice consolidation both confirm that s 17(3) cites s 5B(11)(a)–(d), matching the four offence paragraphs. The former U-077 discrepancy was a source-note/model error. `Offences.lean` and `Verification.lean` now encode and prove the exact correspondence. Source record: [U-077 correction](source/section-17-s5b-cross-reference-verification-correction-2026-12-24.md). Exact-head full CI [51634289768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51634289768) passed, including the full Lean build and executable model inventory; a preceding s 5B verification-proof defect was corrected before this accepted head.

## Previous A1/B1 source increment — section 16 disposition (24 December 2026)

Section 16's sole unnumbered sentence is now a distinct B1 source unit, classified as a versioned external-law incorporation rule. Act 14/2021 s 21 substitutes the whole section, replacing the original Supreme Court Act 1959 reference with the Superior Courts Act 2013 reference while retaining the Magistrates' Courts Act reference. The Gazette's “Act 32 of 1944” citation is preserved and its omission in the Department of Justice consolidation recorded. Source note: [section 16 B1 source reconciliation](source/b1-primary-source-reconciliation-section-16-2026-12-24.md). B2 AR-074 remains partial; no Lean code changed and no CI pass is claimed.

## Previous A1/B1 source increment — section 15 hierarchy (24 December 2026)

The B1 source ledger now reconciles the whole-section substitution of s 15 by Act 14/2021 s 20. It distinguishes discretionary conduct-based costs under s 15(1) from mandatory respondent costs following a final s 6 order under s 15(2), with four sibling cost heads. The apparent s 5B(6)/(7) cross-reference mismatch in heads (c) and (d) remains recorded without correction under U-076. Source note: [section 15 B1 source reconciliation](source/b1-primary-source-reconciliation-section-15-2026-12-24.md). B2 AR-072–073 remain partial; no Lean code changed and no CI pass is claimed.

## Previous A1/B1 source increment — section 14 disposition (24 December 2026)

Section 14's sole unnumbered sentence is now a distinct B1 source unit, classified as a permissive entitlement for any party to DVA proceedings. The bounded five-instrument amendment map identifies no amendment to s 14; the sentence does not compel retention of counsel or itself create public funding. Source note: [section 14 B1 source reconciliation](source/b1-primary-source-reconciliation-section-14-2026-12-24.md). B1 ledger total: 630 rows, including six manually identified unnumbered operative units. No Lean code changed in the s 14 source tranche; later s 17 model corrections are documented separately.

## Previous A1/B1 source increment — section 13 hierarchy (24 December 2026)

The B1 source ledger now reconciles s 13(1) and retained s 13(2) against the original Act, Act 14/2021 s 19 and Proclamation R.117/2023. It distinguishes ordinary immediate service, the shared-residence trigger with nested respondent/complainant personal-hand-service branches, the conditional judicial alternative-service power, and the retained regulation-making duty for State fee assistance. Source note: [section 13 B1 source reconciliation](source/b1-primary-source-reconciliation-section-13-2026-12-24.md). B2 AR-069–070 remain partial; no Lean code changed and no CI pass is claimed.

## Previous A1/B1 source increment — section 12 hierarchy (24 December 2026)

The B1 source ledger now reconciles s 12(1)–(3) against the original Act, Act 14/2021 s 18 and Proclamation R.117/2023. It distinguishes the three alternative territorial connections, the unnumbered conclusion that a court in any qualifying area has jurisdiction to grant a DVA protection order, the no-specific-minimum-period rule and the retained nationwide-enforceability rule. The unnumbered conclusion is now a separate B1 ledger row. Source note: [section 12 B1 source reconciliation](source/b1-primary-source-reconciliation-section-12-2026-12-24.md). B2 AR-068 remains partial; no Lean code changed and no CI pass is claimed.

## Previous A1/B1 source increment — section 11 hierarchy (24 December 2026)

The B1 source ledger now reconciles the retained s 11(1) and substituted s 11(2) hierarchy against the original Act and Act 14/2021 s 17. It distinguishes the s 11(1)(a) attendance prohibition, eight nested attendee classes, the unnumbered interests-of-justice exclusion proviso, and the sibling s 11(1)(b) non-derogation clause. The s 11(2)(a) identity-publication prohibition remains distinct from the s 11(2)(b) discretionary non-publication power and its bona fide law-report proviso. The previously unrecorded unnumbered proviso is now a separate B1 ledger row. Source note: [section 11 B1 source reconciliation](source/b1-primary-source-reconciliation-section-11-2026-12-24.md). B2 AR-066–067 remain partial; A1 remains the active source gate. No Lean code changed and no CI run is claimed.

## Previous A5 increment — section 1 “court” definition consumed by section 5B(1) (24 December 2026)

`Section5BCourtDefinitionLink` now binds the proceedings court, judicial actor and qualification record to the same defined DVA court. The link governs the distinct s 5B(1)(a) adjournment and s 5B(1)(b) provider-direction powers. The adjournment remains discretionary and activates qualification only when exercised; it preserves the full shared gateway: a s 4 application, an electronic communication used to commit domestic violence, and necessity to determine whether the respondent disclosed it. The direction retains the same gateway plus the separate provider-belief condition. Positive and negative regressions cover a qualified court, a non-Magistrates’ Court, identity mismatch and the no-adjournment boundary. Provider qualification remains a separate predicate. Source note: [section 5B court-definition consumer link](source/section-1-court-definition-section-5b-judicial-powers-link-2026-12-24.md). Model commit `540ed5017d711f2f2449224848260cd07b313327`; final regression head `a7d277af402c1d0fd36ce38bcb2d7864cc737610`; exact-head CI [51630188035](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51630188035) queued at documentation time. The preceding run passed Lean build but exposed two regression-proof defects; both were corrected in the final head. The corrected executable inventory remains pending. An earlier CI attempt exposed a module-dependency/proof issue; it was corrected, and a further trigger regression was added to ensure the adjournment route preserves the electronic-communication statutory condition. A5 remains partial; A1/A2/A3 and independent legal review remain open.

## Previous A5 definition-use increment — section 5A(1)–(2)(b) witness-power court qualification (24 December 2026)

The section 1 “court” definition now governs both s 5A(1) subpoena issuance and the distinct s 5A(2)(b) warning-to-remain route through `Section5ACourtDefinitionLink`. The proceedings court, decision-maker and qualification record must identify the same qualified DVA magistrates’ court. Existing subpoena conditions are preserved; the warning route requires an attendee who was not subpoenaed as a witness. No-subpoena/no-warning boundaries remain explicit. Source note: [section 5A court-definition consumer link](source/section-1-court-definition-section-5a-witness-powers-link-2026-12-24.md). Corrected regression head `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`; Exact-head full CI [51628222792](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51628222792) passed for corrected regression head `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Previous A5 definition-use increment — section 5(1)–(2) interim-order court qualification (24 December 2026)

The section 1 “court” definition is linked to the s 5(1) consideration and s 5(2) interim-order process through `Section5CourtDefinitionLink`. The court considering the application and exercising the interim-order power must be the same qualified DVA magistrates’ court. The existing three statutory findings remain unchanged; no territorial-jurisdiction or notice condition is added. Regressions reject a non-Magistrates’ Court, identity mismatch, non-district court and court outside the Magistrates’ Courts Act framework. Source note: [section 5 court-definition consumer link](source/section-1-court-definition-section-5-interim-process-link-2026-12-24.md). Exact-head full CI [51627021422](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51627021422) passed for regression head `bc3cbda855fb0093bfdab45e143591522e8b6705`.

## Previous A5 definition-use increment — section 4(1) application court qualification (24 December 2026)

The section 1 “court” definition now feeds the s 4(1) application gateway through `Section4CourtDefinitionLink`. The application court must match the qualified DVA magistrates' court and district; the separate jurisdiction assessment remains independent. Negative regressions reject a non-Magistrates' Court, court/district mismatch and missing jurisdiction. Source note: [section 4 court-definition consumer link](source/section-1-court-definition-section-4-application-link-2026-12-24.md). Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. A5 remains partial.

## Previous A5 definition-use increment — section 7(2)(a)(i) weapon seizure condition (24 December 2026)

The section 1 “weapon” definition now feeds the discretionary s 7(2)(a)(i) seizure condition through `Section7WeaponDefinitionLink`. When imposed, the condition requires reasonable necessity, respondent possession/control and matching respondent/item identities. Both the FCA-referenced and residual-object definition branches are tested; the no-condition boundary remains inactive. The prospective order is kept distinct from actual seizure and s 9 custody. Source note: [section 7 weapon-definition consumer link](source/section-1-weapon-definition-section-7-seizure-condition-link-2026-12-24.md). Code head `d5d58a7a91e0bcae77bdea579c082637c1328d98`; Exact-head full CI [51624614987](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51624614987) passed for code head `d5d58a7a91e0bcae77bdea579c082637c1328d98`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. A5 remains partial.

## Latest A1/B1 source increment — section 10 (24 December 2026)

The B1 source hierarchy for section 10 is reconciled: Act 14/2021 s 16 substitutes subsections (1)–(2) from 14 April 2023, while subsection (3) is retained. All eight labelled source units are mapped to their parent hierarchy and existing Lean anchors. This is source-structure progress, not a claim of complete section 10 semantics. B2 AR-062–065 and A1 remain open. See [the section 10 B1 reconciliation](source/b1-primary-source-reconciliation-section-10-2026-12-24.md).

## Latest model increment — section 6A commencement evidence gate (24 December 2026)

The section 6A evidence-derived commencement status now requires all five evidence locators to be non-empty before returning `commenced`. Regressions reject records missing the Gazette source or express commencement date. This is structural completeness validation, not document authentication or date validation. Corrected exact-head full CI [51612370815](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51612370815), run 4856, passed the whitespace check, proof-hole scan, Lake resolution, full Lean build and executable model inventory. See [the formalisation note](source/section-6a-proclamation-evidence-completeness-formalisation-2026-12-24.md). A1/A2 remain open source dependencies to be resolved before A5 closure; this A3 increment is dependency-independent commencement hardening and does not resolve the separate s 6A commencement evidence gap.

## Latest execution — A1 / U-053 official-source refresh (24 December 2026)

The bounded official-copy/corrigendum check for Act 14 of 2021 s 2 was repeated against the Justice and OCJ Gazette-hosted copies and the South African Government Act entry/index. No separate official correction notice surfaced. The enacted Gazette wording remains controlling: “stalking” remains within harassment despite deletion as a standalone definition; “education psychological services”, singular “electronic communication”, “irrespective of whether” and “a directive” are preserved. The working transcription and corresponding Lean anchors were checked and remain aligned. Source note: [Act 14 s 2 official-copy/corrigendum check](source/act14-section-1-official-copy-corrigendum-check.md); [U-053 operative-text disposition](source/u-053-stalking-harassment-disposition-2026-12-24.md).

U-053 is resolved for operative-text selection: the signed Act 14/2021 Gazette retains “stalking” within harassment para (a)(i), while deleting the standalone definition and separate domestic-violence list item. The DOJ consolidated omission remains tracked as a secondary-publication variance; a later promulgated correction would trigger review. A1 remains open for B1 nested-unit reconciliation and independent legal review. A1 remains an open source dependency, while the user-directed active priority is A5 definition-use reconciliation. The latest supplementary verified code increment is [Regulations 30–34](source/regulations-30-34-variation-appeal-assistance-2026-12-24.md), exact-head CI [51610978458](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51610978458), at code head `5bbda98a6ccbf8960b637ba1062cea9940415a05`. This delegated-instrument progress does not change the execution order: A1 remains the earliest incomplete gate and the next controlling task.

## Whole-Act completion status — 23 December 2026

A repository-wide coverage audit has confirmed that the structural inventories and definition anchors are not equivalent to complete paragraph-level legal formalisation. **The Act is not yet fully formalised.** A1 and B1/B2 remain open; A3/A5 and B3–B10 remain partial. A1 remains an open source prerequisite to A5 closure; current user-directed work proceeds on bounded A5 definition-use links where operative wording and commencement are already established. See [the whole-Act formalisation gap audit](source/whole-act-formalisation-gap-audit-2026-12-23.md) and [the controlling checklist](docs/OUTSTANDING_WORK_CHECKLIST.md).

## Latest execution — B1/B2 ledgers and Schedule verification (23 December 2026)

The section 21 consolidation is now verified by exact-head CI, including the executable model inventory: [run 51392034655](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51392034655). A first B1 structural locator ledger has been created with 624 rows from the repository's 3 April 2024 comparison transcription (35 whole-provision headings and 589 parenthesised-label candidates); every row remains unassessed. A B2 crosswalk now assigns stable IDs and statutory anchors to all 93 `wholeActRules` records; every row remains catalogue-only pending semantic reconciliation. These are worklists, not closure evidence: [B1 locator ledger](source/b1-source-unit-locator-ledger-2026-12-23.md), [B2 rule crosswalk](source/b2-actrule-93-row-crosswalk-2026-12-23.md).

The Schedule model now distinguishes four amended enactments from five amended statutory provisions, proves the five provision targets are distinct, and adds negative/boundary regressions for CPA actor/subject gates, FCA order-source scope and the Superior Courts Act DVA exception. The broader inventory/test increment passed in [run 51392936563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51392936563). The additional negative-regression revision has now also passed exact-head CI, including the executable model inventory, in [run 51393151162](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51393151162) for code head `ff2954cd57b791a18e808423f328cefe6d664e51`. B1/B2 and whole-Act completion remain open.

### Section 21 savings correction — verified

A further semantic review found and corrected a missing condition in s 21(2): a predecessor-Act application, instituted proceeding or granted interdict must also have been **pending when the DVA commenced**. The rule now requires both predecessor-Act origin and pending-at-commencement status; regressions cover all three saved classes and reject non-pending matters. Section 22 tests now cover the short title and all commencement gateway limbs. The corrected code passed exact-head CI, including executable model inventory, in [run 51394740990](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51394740990) for code head `453ef51d753d3fab57f4875a773ac75e8c5f2542`. This closes only the bounded s 21/22 code increment, not whole-Act formalisation.

## Active execution priority — whole-Act completion

The controlling user-directed execution priority is **A5: definitions and interpretive provisions**, ahead of further B8 work. Continue only bounded definition-use increments whose operative wording and commencement are already established from the primary Gazette. A1/A2 source reconstruction remains a dependency to be completed before A5 can close; maintain A3's section 6A commencement state as awaiting verified evidence. Do not undertake blanket character-by-character redlines, token-level transcription passes, adjacent-statute expansion or further B8 implementation. See [AGENTS.md](AGENTS.md#scope-lock--mandatory-not-optional) and the [controlling checklist](docs/OUTSTANDING_WORK_CHECKLIST.md). The 24 December U-053 refresh confirms the existing Gazette-based transcription but leaves formal clarification outstanding. A2's source chronology/index is complete within the identified five-amending-Act corpus; A3 remains open for s 6A commencement evidence. B1/B2 provision-by-provision legal disposition and substantive semantic formalisation follow A in the mandatory checklist order; C/D delegated-instrument work, including further Regulations 30–31 expansion, remains downstream. Do not undertake blanket character-by-character redlines or token-level transcription passes. See the [whole-Act gap audit](source/whole-act-formalisation-gap-audit-2026-12-23.md), [controlling checklist](docs/OUTSTANDING_WORK_CHECKLIST.md) and [A1 discrepancy register](source/a1-consolidated-discrepancy-and-publication-variance-register-2026-12-23.md).
**A5 definition-use increment (23 December 2026):** the s 1 “emergency monetary relief” definition is now consumed by s 7(4) through Section7EmergencyReliefDefinitionLink. Ordered relief must satisfy the typed compensation or maintenance branch; the no-order boundary remains discretionary. Positive and negative regressions passed exact-head Lean CI in [run 51377000145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377000145) for code head 35de430956d93198f1e84fd9e703c9bd6a352ca1. A5 remains partial. See the section 1 emergency-relief source audit and the A5 checklist/progress records.



**A5 definition-use increment (23 December 2026):** section 1 "related person" is now connected to harassment following/loitering and all four related-person-abuse routes, as well as s 7(5), s 8(5)(a)/(d), s 9(1), and s 18(1). Exact-head CI passed in [run 51386327020](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51386327020) for code head `f7d7e6af14a99ac5efe661036111ffb515c9550a`; A5 remains partial. Exact-head CI passed in [run 51384355264](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51384355264) for code head `a83c616cb154d3ae1ca37b556475b00e094f8ef1`; A5 remains partial. The s 9(1)(a) threat and s 9(1)(b) best-interests routes carry separate typed evidence for the same proceeding complainant; other target categories remain independent. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. A5 remains partial.

**A5 definition-use increment (23 December 2026):** section 1 "related person" is now consumed by the s 7(5) address-protection route. A related-person address subject must satisfy one of the statutory family, household or court-assessed close-relationship alternatives for the same complainant/person pair; the complainant route remains separate. The link composes with the child-age safeguard and adds no shared-residence condition. Exact-head CI passed in [run 51381773487](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51381773487) for code head `c44ec080f12dcfc21c2a6bcf2ee4ea6a97c3b1f9`. A5 remains partial.

**A5 definition-use increment (23 December 2026):** the section 1 child threshold is now connected to the section 7(5)(c) address-protection safeguard. Where the child route is asserted, the model requires under-eighteen age evidence for the same protected subject; the existing inquiry and non-disclosure rules remain intact. Exact-head Lean CI passed in [run 51378048701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51378048701) for code head 55b1ba173dda7b2d43233b5328dcc182c8ce19aa; A5 remains partial. See the child-definition/section 7 source record and checklist.

**Prior section 5B implementation work (B8; not the active priority, 23 December 2026):** the provider response clock is linked to completed prescribed or court-authorised alternative service; extension/cancellation predicates require the relevant application/grant state; and the s 5B(11)(a) failure-to-furnish route projects into the existing s 17(3) provider/employee offence model. The s 5B(4) provider-outcome predicate requires both prescribed form and prescribed manner. Scenario regressions cover the five-day and extended ten-day boundaries, invalid extension, cancellation, furnishing and deficient outcome-notice manner. Exact-head Lean CI passed in [run 51316065504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316065504) for code head 68cacad131def7e2afe794b5484cd82f6a2ced74; the subsequent documentation head passed in [run 51316208005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316208005). This code remains in the repository, but it is not the active execution target. The controlling priority is A5; do not extend section 5B/B8 without user redirection. Its remaining items are tracked in U-028 and the checklist. See the [section 5B source/model audit](source/sections-5b-5c-electronic-communications.md), [checklist](docs/OUTSTANDING_WORK_CHECKLIST.md) and [progress ledger](docs/COMPLETION_PROGRESS.md). The A5 first pass classifies all 52 defined-term labels and the subset with no exact literal hit outside s 1. Four previously category-only violence forms now have dedicated qualification predicates: physical abuse, economic abuse, harassment and spiritual abuse. `DomesticViolenceFormEvidence` maps all sixteen statutory forms to `ViolenceForm`; `DomesticViolenceDefinitionQualifies` requires matching classification and the selected constituent predicate; paragraph (j)'s harm/reasonable-belief condition remains internal to residual conduct only. Exact-head CI passed in run 50562262392; U-057 is resolved for this bounded tranche. Functionary qualification is linked to both the s 2A reporter-status consumer and the s 4(3) representative-applicant route; clerk qualification is linked to the identified duties in ss 4, 5, 6(6)(a), 8, 9, 10 and 13; electronic disclosure is linked to s 5B; and the s 13 sheriff and peace-officer actor routes are linked to their statutory qualifications. The section 1 peace-officer qualification is also linked to the s 7(2)(a)(ii) discretionary personal-property accompaniment condition. The section 1 social-worker definition is linked to the s 5(1A)(b) designated investigation route, preserving both Social Service Professions Act registration and Children's Act s 47 designation; the s 2A individual recipient and s 2B prescribed-submission recipient have typed social-worker/SAPS-member qualification links; s 2B's initial recipient is separately modelled as a social worker or the South African Police Service institution, with no invented member qualification and no same-person requirement across stages. The s 3A(1) warrantless-entry actor, s 4A(6)–(7) monitoring member and s 9(1) weapon-seizure actor are linked to the section 1 SAPS-member qualification; s 4A(10) requires the executing member to match the member assigned in the notice. Sections 8(4)–(6) and 18(4) have separate actor links. The section 1 functionary definition is linked both to the s 2A reporting route and the s 4(3) representative-applicant route, without collapsing the separate material-interest alternative. The s 18(1) weapon-threat aggravator now consumes typed section 1 weapon evidence, preserving the external FCA classification and residual-object likelihood routes. Section 18B(2)(d)–(e) remains a class-level directive-content use rather than an individual event actor. The section 1 Minister is linked to the identified literal-use consumers in ss 2A(1), 5B(9), 9(3)(b)(i), 18(2), 18A(2), 19(1) and 19A(2). The R.3281 tariff issuer, R.3283 weapon-value determination-maker and s 19(1) regulation-maker have typed qualification, same-identity and effective-dated portfolio links. Section 19(1) remains discretionary; section 19(2) submission/finance-consultation conditions remain separate. A5 remains partial: the paragraph-level 52-term definition-use reconciliation, incorporated-definition version intervals, historical versions and other unlinked non-Minister consumers remain open. A further 23 December 2026 increment links the s 1 weapon definition to the two s 9(2)–(3) custody routes, preserving the FCA-category versus residual-object distinction and same-item identity; see `source/section-1-weapon-definition-section-9-consumer-link.md`. The s 1 electronic-communication and non-electronic communication definitions are also linked to the distinct s 7(1)(gA) prohibition alternatives, with order specification and same-item identity gates; see `source/section-1-communication-definition-section-7-consumer-link.md`. Exact-head Lean CI passed in [run 51367606350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51367606350) for regression head `05792992103152b655c55ac837314307dd71b885`. Exact-head Lean CI passed in [run 51359391528](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51359391528) for regression commit `740fe15b37cf8b8bde154da9e3bf03579b4a4d96`, including pinned Lean 4.19.0 installation, whitespace and proof-hole checks, the full formalisation build and executable model inventory. Do not repeat completed links or add further B8 work unless the user redirects the priority. The mandatory live-repository preflight and controlling task register are in [AGENTS.md](AGENTS.md) and the [checklist](docs/OUTSTANDING_WORK_CHECKLIST.md).


The section 1 definition of “Minister” is now linked to the s 2A(1) Gazette-designation power through `Section2AMinisterialDesignationDefinitionLink`. The model checks the effective-dated portfolio and commencement, preserves the person-class and employment-class alternatives, and requires same-Minister/same-person evidence; it does not claim an actual designation notice has been found. Exact-head Lean CI passed in [run 51043351530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51043351530) for code commit `f65b8c4600791b33176727c8120deab721062064`; the added negative Gazette-publication regression also passes. A5 remains partial.

A further A5 consumer-link increment connects the section 1 clerk, sheriff and peace-officer qualifications to the section 5 interim-service and section 6 final-order service events. Section 6 administration now makes its authorised-service-actor condition mandatory. The links preserve separate respondent/complainant service events and require court identification when a peace officer is selected. Exact-head Lean CI passed in run 51036752145 for code commit fabf7cbbc623cb5597c67b7ace2f31667f456106; A5 remains partial.


The A5 defined-term consumer audit has also linked the section 1 peace-officer definition to section 3(1) discretionary arrest, section 3(2) mandatory arrest and section 3(3) non-SAPS assistance. The two arrest thresholds remain separate; the section 3 assistance route retains its responding/non-SAPS conditions. Initial CI attempts exposed a duplicated Lean documentation-comment opener; it was corrected in commit 477a4bde49641df934e74ec792cfab76c4f1e171. Exact-head CI passed in run 51037319113. A5 remains partial.

A further A5 increment connects the section 1 clerk qualification to both section 9 firearm-administration duties: the court-directed evidentiary referral under s 9(2), and post-final-order notification under s 9(4)(a). The model now distinguishes the court's direction from the clerk's referral, and requires the final-order notice to be both timely and in the prescribed manner. The clerk gate applies only to the relevant weapon class / final-order trigger. The first exact-head run (51038602339) passed the Lean build but exposed a proof-script error in the section 9 qualification projection. The projection proof was corrected in commit 8ede00ef3653f2b9d4fdc83c1c3578dbce841fd0; exact-head CI then passed in run 51038885052. A5 remains partial.

Requirements: Lean 4 and Lake, pinned by `lean-toolchain`.

```sh
make setup
make verify
```

Equivalent direct commands are `lake update`, `lake build`, and `lake exe dvaFormalisation`.

No Mathlib dependency is required. The model uses Lean's standard library and is intended to remain reproducible with the pinned toolchain.

## Project structure

- `DomesticViolence/Model.lean` — core actors, roles, domestic relationships, violence forms, harm basis, allegations/findings, order kinds and terms, warrants, reporting, arrest thresholds, ECSP deadlines, repository records, offences, privacy constraints and proved invariants, including the 2024 section 17(1)(d) false-declaration offence elements.
- `DomesticViolence/Definitions.lean` — semantic declarations for the section 1 defined-term inventory (52 identities across the model; see the identity crosswalk), including functionaries, related persons, disability, communication, disclosure, residence, property, weapons and conduct mechanisms. The term-by-term crosswalk is in `source/section-1-definitions-coverage-matrix.md`.
- `DomesticViolence/Procedure.lean` — case-stage transition relation, final-order routes, service/effectiveness, return-date constraints, variation, appeal and costs. `DomesticViolence/ProceedingsAndCosts.lean` models the separate three-person support-person caps for each party under s 11(1)(a), and s 11(1)(b)'s preservation of other in-camera and exclusion powers without claiming to create those powers.
- `DomesticViolence/Institutions.lean` — institutional actors, normative-rule records, and a section / inserted-section coverage index.
- `DomesticViolence/WholeAct.lean` — 35-component Preamble/Act/Schedule inventory, subsection inventory, 93 anchored statutory rules, typed section 12 jurisdiction connections and nationwide-enforceability predicate, four Schedule amendment groups, amendment history, and 25 unique typed external-dependency interfaces with explicit version gaps.
- `DomesticViolence/AmendmentChronology.lean` — amendment/commencement chronology, including a provision-level map of all 26 operative sections of the 2021 Amendment Act to 30 principal-Act provisions, with compile-time count and grouped-insertion assertions.
- `DomesticViolence/Regulations.lean` — all 37 regulation headings and regulation 1 definitions; R.5966 Form 6A amendment and non-service invariant; 53 Form 6A fields with group, data type, applicability, office-use privacy, fixed-row multiplicity and printed-page locators; electronic service/document rules and regulatory age thresholds. R.7372's “sign” definition requires affixing/appending plus either an intended initial/name or an ECTA advanced electronic signature; see [the R.7372 source/model record](source/regulation-7372-2026-signature-definition.md).
- `DomesticViolence/RegulationSemantics.lean` — substantive typed predicates for regulations 2–37, including reporting/forms, repository capture, safety-monitoring notices, subpoenas, ECSP procedures, final orders, warrants, breach, service/returns, alternative service, appeals, financial assistance, legal aid and transitional/commencement rules. All 37 regulations have model coverage; paragraph-level legal reconciliation and independent review remain open.
- `DomesticViolence/NationalInstructionFrontMatter.lean` — paragraph-level topic 1 background and topic 2 purpose predicates (context kept distinct from duties), SAPS-member/reservist scope, all 15 duplicate-free regulatory-framework references and all 23 topic 5 definitions with source-page locators and canonical semantic anchors, including executable care-giver and educator definition predicates, canonical care-giver equivalence and reuse of the Act disability model, with the educator's special therapy/educational-psychology inclusion restricted to schools and exclusive extracurricular appointments expressly retained.
- `DomesticViolence/NationalInstruction.lean` — selected typed operational clusters for SAPS National Instruction 7/1999 V04.00, including expanded topics 6–8 station readiness, support directories and complaint intake; topics 9–10 scene attendance, safety, arrest and weapon-seizure paths; topic 11 general assistance/docket registration; topics 12–13 shelter/medical assistance and recording; topic 14 Form 1 language and acknowledgement routes; topic 15(1) safety-monitoring assignment, interactions and filing controls; topic 15(2) court-ordered weapon seizure and custody; topics 15(3)–(4) warrant-breach and protection-order service routes; topic 15(5) property-collection accompaniment and conditional entry powers; topic 16 incident registers, clerk-copy routing and inspection controls; topic 19 fourteen-category monthly incident returns and consolidation deadlines; topic 20 member-involved incident reporting, firearm and confidentiality safeguards; topic 21 implementation oversight and permissive SOP powers; and topics 17–18 member-misconduct, disciplinary-exemption and SAPS 508(e)/(f)/monthly reporting controls: station support, report dispatch, Forms 2/3, shelter/medical assistance, safety-monitoring returns, incident records, monthly reporting and provincial oversight; paragraph-level coverage and three source discrepancies remain open. FCA s 102(2)–(2A) Registrar-decision and notice/inquiry safeguards are also modelled, separately from DVA s 9 seizure/referral
- `DomesticViolence/FormSchemas.lean` — structured field/content inventories and compile-time count checks for Forms 1–42. These are not yet complete executable schemas with all exact field types, requiredness, validation and end-to-end flows.
- `source/r3289-regulations-full-formalisation.md` — Gazette source map and substantive model crosswalk for regulations 1–37.
- `source/act14-2021-provision-amendment-map.md` — provision-level amendment map for Act 14 of 2021.
- `source/transitional-and-savings-effects-register.md` — DVA s 21 legacy saving, Act 31/2008 court transition, Act 1/2011 institutional handover, DVA s 5C existing-order/pending-application coordination and later amendment-version questions.
- `source/section-1-defined-term-textual-use-inventory.md` and `source/section-1-zero-hit-definition-use-disposition.md` — 52-term discovery inventory and first-pass classification of terms whose exact labels do not recur outside s 1; not a complete cross-section reconciliation.
- `source/external-dependency-interface-register.md` — typed 25-enactment dependency register and explicit version/crosswalk gaps.
- `DomesticViolence/Sanctions.lean` — Preamble principles, statutory penalty ceilings, exact section 19A calendar deadlines and late-instrument validity, and dangerous-weapon forfeiture/return predicates.
- `DomesticViolence/ArrestAndEntry.lean` — sections 3(1) and 3(2) distinct warrantless-arrest thresholds attributed to the attending peace officer, section 3(3) non-SAPS assistance duties and section 3A private-residence evidence-entry safeguards. 
- `DomesticViolence/Reporting.lean` — separate typed section 2A functionary and section 2B adult reporting routes, with role-specific reasonable-grounds belief/suspicion gates (functionary for s 2A; adult reporter for s 2B); prescribed-report requirements, risk assessment, good-faith immunity, confidentiality exception and section 2B offence trigger.
- `DomesticViolence/Prosecution.lean` — typed section 18(1) restriction on refusal/withdrawal of protected prosecutions, including aggravating alternatives and DPP authorisation.
- `DomesticViolence/DepartmentalDirectives.lean` — section 18B operational acceptance criteria for vulnerable-person and adult services, scene assistance, public education, designation of accredited shelters, shelter-service standards/minimum conditions, risk assessment, discipline and instrument lifecycle; actual final instrument evidence remains unverified.
- `DomesticViolence/Instruments.lean` — selected formal models of R.3281 ECSP tariffs, R.3282 section 18A directives, R.3283 weapon value determination, R.3364 National Instruction 7 revision, section 18(5) six-month submissions and recurring reports, and section 18B consultation and subject-coverage requirements.
- `source/regulations-and-commencement-supplement.md` — official Gazette sources for R.3289, R.5966 (2025), R.7372 (2026) and the 2023 commencement proclamation, with unresolved instrument/effect boundaries.
- `source/forms-index-2026-12-19.md` — dated official index of prescribed-form availability and issuer class.
- `Main.lean` — executable inventory entry point.
- `DomesticViolence.lean` — aggregate import for the full library.
- `DomesticViolence/Verification.lean` — compile-time regression examples.
- `docs/FORMALISATION.md` — detailed coverage, invariant inventory and formalisation limits.
- `docs/OUTSTANDING_WORK_CHECKLIST.md` — controlling, itemised execution checklist with acceptance/closure criteria for all known remaining legislative, delegated-instrument, form, semantic, traceability, verification and review work.
- `source/section-18b-departmental-directives.md` — section 18B statutory source, bounded search findings, lifecycle evidence requirements and model boundaries.
- `source/section-18a-r3282-clerk-directives.md` — Gazette source and paragraph-level disposition of all nine R.3282 directives, with parliamentary-submission evidence boundary.
- `source/national-instruction-7-1999-r3364.md` — official R.3364 and V04.00 National Instruction source record and contents index.
- `source/sections-3-3a-arrest-and-entry.md` — primary-source record and formalisation boundary for sections 3 and 3A. 
- `source/sections-2a-2b-reporting.md` — primary-source record and formalisation boundary for sections 2A and 2B.
- `source/prosecutorial-directives-and-18b-status-2026-12-19.md` — section 18/18B instrument evidence, formalisation scope and unresolved primary-source gaps.
- `docs/COMPLETION_SPECIFICATION.md` — controlling specification for the remaining source audit, semantic formalisation, corrections, verification, traceability and documentation work.
- `docs/BROWSER_BASED_LEGAL_ASSISTANT_SPECIFICATION.md` — specification for an optional browser-local, retrieval-grounded DVA assistant; architecture only, not yet implemented.
- `assistant/README.md` — versioned search exchange contracts, deterministic corpus/index build commands, manifest semantics and legal-status promotion boundary.
- `assistant/contracts/` — JSON Schema contracts for search requests, search responses and the generated lexical index.
- `assistant/corpus/build_corpus.py` — deterministic canonical corpus, text-hash, lexical index and integrity-manifest builder.
- `assistant/search/` — deterministic exact-reference and lexical search engine, labelled retrieval regression fixture and benchmark evaluator.
- `assistant/browser/search-client.mjs` — framework-neutral browser-local retrieval client with Web Crypto corpus/index integrity checks.
- `docs/BROWSER_BASED_LEGAL_ASSISTANT_IMPLEMENTATION_PLAN.md` — dependency-ordered sprint plan, deliverables, acceptance gates and initial status for implementing the browser-local assistant.
- `docs/assistant/REPOSITORY_BASELINE.md` — bounded repository/deployment reconnaissance, source-readiness inventory and initial corpus tranche rationale.
- `docs/assistant/LEGAL_REVIEW_PROTOCOL.md` — independent reviewer criteria, provision-level review record, decision semantics and the open review queue for the candidate seed.
- `assistant/corpus/seed/PROVISION_HISTORY_ASSESSMENT.md` — preliminary source-based instrument chronology and delegated-instrument dependency assessment for candidate ss 2A, 2B and 3A; not an independent legal review.
- `assistant/corpus/schema/corpus.schema.json` — initial versioned corpus contract; schema validity is not legal verification.
- `assistant/corpus/validate_corpus.py` and `assistant/corpus/tests/` — schema and cross-record integrity validator with negative tests.
- `assistant/corpus/requirements.txt` — pinned build-time JSON Schema validation dependency.
- `.github/workflows/assistant-corpus.yml` — independent CI validation for assistant corpus changes.
- `assistant/corpus/seed/dva-full-act-comparison.json` — default full-Act corpus (54 searchable provision-version units): 13 comparison-only records, 12 insertion records, 20 substitution records and 12 separately represented original-enactment provisions/subsections, with temporal status and provenance carried on each unit.
- `docs/COMPLETION_PROGRESS.md` — living completion ledger separating implemented, verified, partially complete and outstanding work.
- `Makefile` — convenient setup, build, run and verification targets.
- `.github/workflows/lean.yml` — build and executable smoke check on relevant changes.

## Formalisation principles

1. **Allegation is not a finding.** The model has separate structures for allegations and findings.
2. **Interim and final thresholds differ.** Interim relief requires prima facie domestic violence, harm suffered or likely, and immediate necessity. The opposed final-hearing route uses a balance-of-probabilities finding.
3. **Modal force is retained.** `must`, `may`, and `mustNot` are distinct constructors. A discretionary arrest threshold is not conflated with the mandatory arrest threshold.
4. **Issuance is not service.** An order's effectiveness predicate requires both issue and service of its existence and content on the respondent.
5. **Protection-order enforcement is not criminal conviction.** The application, order, breach response and criminal complaint remain distinct.
6. **Delegated implementation is not invented.** Repository schema, access, security and capture-format details are left to directives where the Act delegates them.
7. **Statutory labels are anchored.** Inserted sections (2A, 2B, 3A, 4A, 5A–5C, 6A, 18A, 18B and 19A) are separately indexed.

## Scope and legal-status caveats

This is a formal model of the repository's source text, not a legal opinion or a certification that the consolidation is current. The supplied consolidated Act text is dated **3 April 2024**; a separate source-currency audit was updated **19 December 2026** and includes later Gazette instruments R.5966 (2025) and R.7372 (2026). The source conversion itself says the wording has not been independently legally verified and apparent source-text errors have been retained. Section 6A remains at its last verified status as not commenced; a bounded later-proclamation search is not proof that no instrument exists.

**Completion status: partially complete.** The repository contains a broad index of the supplied Act and Schedule, typed legal concepts, selected operative predicates, procedural models, a register of all 37 regulations and 43 form entries, and selected delegated-instrument models. These layers are not equivalent: an indexed subsection, descriptive rule record, typed placeholder or form title is not proof that the provision or form has been fully formalised. In particular, the 93-entry whole-Act rule catalogue remains partly descriptive; Forms 1–42 have inventories but not complete typed/validated executable schemas; Form 6A now has a typed invariant requiring any compliant respondent-service bundle to contain no Form 6A fields, although integration with the actual bundle assembler remains open; R.3364 and final section 18B instruments remain unresolved; and the source corpus has not yet been reconciled page-by-page against all primary sources. The project must not be described as a complete formalisation until the acceptance criteria in the completion specification are met. Where the Act uses open-textured standards (for example, reasonable belief, suspicion, best interests, good cause, close relationship, or reasonable necessity), the substantive determination remains an explicit input. Selected paths now attribute that determination to the legally competent actor and separately record evidence provenance; this does not automate fact-finding or impose provenance as an extra statutory element.

A Lean theorem proves only the proposition encoded in the formal model. It does not prove that the model is a correct interpretation of South African law. Every rule should retain its statutory anchor and be reviewed against authoritative legislation and commencement notices before operational use.

## Outstanding work — execution register

**Overall status: INCOMPLETE.** The repository is not a complete legal formalisation. This section is the public-facing task map; the linked [controlling checklist](docs/OUTSTANDING_WORK_CHECKLIST.md) contains the detailed acceptance criteria, evidence boundaries, partial implementation notes and closure record. Work must be completed against that checklist, not by treating an index entry, a source citation, a descriptive catalogue row or a successful build as substantive completion.

### Remaining work by workstream

| ID | Workstream | Outstanding deliverable |
|---|---|---|
| A1–A3 | Primary Act and commencement | Reconstruct the authoritative consolidated Act from Gazette texts; produce provision-level amendment redlines and transitional/savings analysis; finish commencement evidence and section 6A status verification. |
| A5 | Definitions | All 52 section 1 terms now have model anchors; verify incorporated enactment versions/effective intervals and reconcile every cross-section use. |
| B1–B2 | Whole-Act semantics | Classify every operative paragraph in sections 1–22 and the Schedule; replace all descriptive-only ActRule rows with typed semantics or a reasoned non-mechanisable disposition. |
| B3–B10 | Operative provisions | Complete paragraph-level semantics, exceptions, external interfaces and adversarial cases across sections 2–22. Selected evidence-backed, actor-attributed standards now cover ss 2, 2A, 2B, 3, 3A, 4A(6), 4(3), 4(5), 8 breach response, 10(2), 5B(6), 15(1) costs, R.3289 regs 4–5 and 32(15), Schedule CPA s 40 and selected National Instruction thresholds and whole-Act entry paths. B10 remains partial: complete cross-module actor/evidence audit, paragraph-level source reconciliation, and resolution of the recorded National Instruction conflicts remain. See [B10 source/model audit](source/open-textured-standards-audit.md). |
| C1 | Regulations | Formalise every operative subregulation of R.3289, including branches, actors, deadlines, exceptions and current amendment overlays. |
| C4–C8 | Directives and operational instruments | Verify legal effect and current versions of R.3282 / s 18A; obtain and reconcile all five s 18B departmental directives; obtain s 19A reports and parliamentary records; obtain and formalise prosecutorial directives; complete the paragraph-level SAPS National Instruction model and resolve conflicts with the Act through authoritative review. |
| C11 | Other delegated instruments | Complete the Gazette, designation, notice and parliamentary-instrument search; acquire and map each located instrument. |
| D1–D6 | Forms and information flows | Complete typed field schemas for Forms 1–42 (inventory coverage now exists) and the separate Form 6A; add exact field types, conditionality, validation, privacy, records, electronic procedure and failure/alternative routes. |
| E1–E4 | External enactments | Validate all 25 dependencies, define provision-level interfaces and effective intervals, complete Schedule amendment interactions and formalise the relevant ECTA signature rules. |
| F1–F9 | Verification and release governance | Build bidirectional source traceability; audit vacuity and assumptions; complete adversarial/scenario and cross-section tests; strengthen CI gates; reconcile all documentation; obtain independent South African legal review; and make a release decision only after acceptance criteria are met. |

### Execution order and control

1. **Source authority first:** finish A1–A3 and A5. No downstream model is closed while its source text, amendment history or commencement is unresolved.
2. **Semantic coverage second:** complete B1–B10 provision by provision. Every source paragraph receives a disposition; every modelled rule has a source anchor.
3. **Delegated law and forms third:** complete C1–C11 and D1–D6 against the exact operative instrument/form versions. Drafts, questions, announcements and search absences are not proof of final publication, tabling or legal effect.
4. **External interfaces fourth:** complete E1–E4, including effective dates and later amendments.
5. **Verification and release last:** complete F1–F9, including independent legal review. A green CI run proves only that the encoded code passed those checks; it does not establish legal completeness or correctness.

### Item status convention

- **Closed** means the stated increment has met its evidence and implementation acceptance criteria and has a recorded reviewer/date and exact-code CI evidence where code changed.
- **Partial** means some substantive work exists but at least one acceptance criterion remains unmet. Partial items stay open.
- **Blocked** means a required primary source, official record or qualified legal determination has not been obtained. The blocker and bounded search must be recorded; do not invent the missing content.
- **Open** means work remains to be done. No item is closed merely because it appears in a register.

The detailed checklist is the single source of truth for item-level status. Update it and the [completion progress ledger](docs/COMPLETION_PROGRESS.md) whenever a task changes state. Keep the [unresolved issues register](docs/UNRESOLVED_ISSUES.md), [traceability register](docs/TRACEABILITY.md), [formalisation guide](docs/FORMALISATION.md), [ontology](ontology/domestic-violence-act-ontology.md) and source notes synchronised. Record the exact commit and CI run for every verified code increment.

---

## Project governance and audit records

- [Completion specification](docs/COMPLETION_SPECIFICATION.md)
- [Completion progress ledger](docs/COMPLETION_PROGRESS.md)
- [Unresolved issues register](docs/UNRESOLVED_ISSUES.md)
- [Formalisation decisions log](docs/DECISIONS.md)
- [Source-to-Lean traceability status](docs/TRACEABILITY.md)

## Source mapping

- Primary text: [Domestic Violence Act 116 of 1998](source/domestic-violence-act-116-of-1998.md)
- Delegated legislation and commencement: [Regulations and commencement supplement](source/regulations-and-commencement-supplement.md)
- Conceptual ontology: [Ontology](ontology/domestic-violence-act-ontology.md)


## Source-currency note (19 December 2026)

A targeted official-source audit identified Proclamation 199 of 2024 (GG 51368, 11 October 2024), transferring administration and powers/functions for the Act to the Minister of Justice and Constitutional Development. This is an executive responsibility transfer, not an amendment to the Act's substantive text. The source and remaining modelling work are recorded in [source currency audit](source/SOURCE_CURRENCY_AUDIT_2026-12-19.md).


## Section 4 application procedure

The Lean formalisation now includes a dedicated section 4 module covering ex parte applications, prescribed filing, ordinary and urgent filing channels, the clerk's information duties to unrepresented applicants, the urgent out-of-hours consideration gateway, supporting affidavits, repository capture and immediate submission to court. The pre-existing representative-consent and child-application predicates are reused. See [the section 4 source and model note](source/section-4-application.md).

This is a partial section 4/4A increment, not completion of the full application lifecycle. Detailed prescribed-form validation, complete SAPS operational instructions, jurisdictional adjudication, semantic coverage and other outstanding checklist items remain open. A successful Lean build verifies the encoded propositions compile; it does not certify statutory completeness or legal correctness.


## Sections 5 and 5A — interim orders and witnesses

A dedicated Lean module now formalises key section 5 interim-protection-order thresholds, service and administrative consequences, return-date rules and service-based effectiveness, together with section 5A subpoena essentiality and witness non-compliance offence trigger. See [the source and model note](source/sections-5-5a-interim-orders.md).

This increment does not complete section 6, sections 5B/5C, all service protocols, prescribed-form schemas or the wider procedural lifecycle. The controlling outstanding-work checklist remains authoritative.


## Section 6 — final protection orders

A dedicated module now distinguishes the final-order routes after non-appearance with and without an interim order, contested hearings, adjournment and extension, separate complainant non-appearance rules, the final evidentiary threshold, service and repository consequences, effectiveness and appeal/stay treatment. See [the section 6 source and model note](source/section-6-final-protection-order.md).

The model is a partial statutory formalisation. It does not complete the wider sections 7–22, detailed court-service workflows, all external procedural interfaces or independent legal review.


## Sections 7–9 — order terms, warrants and weapons

The formalisation now includes principal section 7 protection-order prohibitions and ancillary relief, section 8 arrest-warrant and breach-response safeguards, and section 9 weapon seizure, custody, forfeiture and firearm-review duties. Section 8(4)(b)–(c) now uses one mutually exclusive SAPS-member assessment outcome to select mandatory arrest or the insufficient-grounds notice route. See [the source/model note](source/sections-7-9-protection-orders-warrants-weapons.md).

This is partial coverage. External statutory interfaces, full prescribed-form and operational detail, sections 10–16 and independent legal review remain outstanding.


## Sections 10–16 — procedure, service, costs and review

A dedicated module models the principal variation/set-aside gates, hearing attendance and publication restrictions, service rules, legal-representation entitlement, costs and external appeal/review interfaces. The existing jurisdiction model is reused. See [the source/model note](source/sections-10-16-procedure-service-costs.md).

These provisions remain partial pending detailed forms, external statutory procedure, complete scenarios and independent review.


## Sections 17, 19 and 21 — offences, regulations and savings

A dedicated module models principal offence classes and statutory penalty maxima, regulation-making process constraints and the savings treatment of legacy applications/proceedings/interdicts. See [the source/model note](source/sections-17-19-21-offences-regulations-savings.md).

This is partial coverage; full fault/defence analysis, Schedule reconciliation, commencement chronology and independent review remain open.


## 2024 amendment reconciliation

The repository records the additional section 17(1)(d) false-declaration offence introduced by section 19 of the Judicial Matters Amendment Act 15 of 2023, effective 3 April 2024. The offence now covers a wilfully false material statement in either the specified affidavit or a declaration relating to any application under the Act. See [the amendment source note](source/judicial-matters-amendment-act-15-2023-domestic-violence.md).

The Justice-hosted principal Act consolidation still identifies its update date as 14 April 2023 and omits this amendment. Full Act reconstruction and amendment-by-amendment reconciliation therefore remain outstanding.


## Sections 5B and 5C — electronic communications and reciprocal orders

The model now covers the principal electronic communications service-provider disclosure/removal process, response/challenge deadlines, notification and cost duties, together with existing-order inquiry, consolidation of reciprocal applications and limited-period urgent relief. See [the source/model note](source/sections-5b-5c-electronic-communications.md).

The implementation remains partial pending live provider records, complete prescribed forms, detailed evidentiary provenance, exhaustive scenarios and legal review.


## Section 6A — integrated electronic repository

The statutory governance model now covers the Director-General, fit-and-proper administrator, accountability, Information Regulator consultation and ten directive subject areas. Its duties are activated only when section 6A is proclaimed into force. The current model status remains awaiting proclamation. See [the section 6A source and status note](source/section-6a-repository-governance.md).

The final appointment, directives, regulations, parliamentary submission and commencement evidence remain outstanding; the repository must not be described as operational on the strength of the model alone.


**Topic 7(2)–(3) semantic refinement:** the receiving official's duty to endeavour to obtain sufficient information is distinct from the dispatch duty; successful acquisition is not a precondition to dispatch. The model separately requires dispatch without unreasonable delay and the three prescribed crew-briefing particulars. Positive/negative regressions and the source audit are recorded in the completion ledger.

## SAPS National Instruction 7/1999 V04.00

Selected operational duties are now modelled for station-command support directories, complaint reception, private-premises entry, assistance, safety-monitoring, firearms, breach response, service, records, misconduct reporting and member-involved incidents. See [the National Instruction formalisation note](source/national-instruction-7-1999-formalisation.md).

This is not yet a complete paragraph-level model of the 57-page instruction. The remaining detailed operational clauses and cross-referenced National Instructions remain on the outstanding-work checklist.


## Prescribed-form field inventories

Typed content/field inventories now cover Forms 1–4, 6, 11, 18 and 19. Form 6 is kept separate from the office-use-only Form 6A attachment, whose 53-entry inventory remains in the regulations module. See [the official-PDF form inventory note](source/prescribed-form-field-schemas-2026-12-19.md).

These are partial field inventories, not fully validated schemas. The remaining forms and field types, conditionality, repeatability, recipients, privacy classes and procedural stages remain outstanding.


## Schedule — consequential amendments

The four target enactments in the Schedule are now represented in a dedicated Lean module: Criminal Procedure Act, Firearms Control Act, Protection from Harassment Act and Superior Courts Act. See [the Schedule source/model note](source/schedule-consequential-amendments.md).

The external Acts' complete current semantics and later amendments are not yet imported or audited.


## Section 18B — five departmental directives

The statutory framework now has an explicit five-Director-General inventory, seven Cabinet consultation portfolios, three institutional consultees, eight mandatory subject areas and the section 18B(3) disciplinary safeguard. A separate evidence model distinguishes development statements and approved drafts from final text, Gazette publication and pre-effect parliamentary submission. The 2024/25 Basic Education Annual Report records approval of draft directives; a Department of Health presentation in October 2025 says Health directives were developed. Neither establishes final publication or tabling. A March 2026 parliamentary question asks Health and Communications and Digital Technologies about tabling, but the question is not an answer. No final five-department directive text has yet been obtained. The model does not invent clinical protocols, accreditation criteria or service levels beyond the enacted text. C5 remains open. See [the source and evidence audit](source/section-18b-departmental-directives.md) and [the dated supplemental search record](source/section-18b-five-department-directives-status-2026-12-19.md).


## Section 19A reporting

The statutory deadline and responsible-office model is in `DomesticViolence/Sanctions.lean`. The six directive-reporting offices and the Ministerial regulations branch are distinguished; the initial failure report and later Parliament-determined intervals are conditional, and the statutory late-submission validity provisions are not confused with compliance with the earlier reporting duty. The primary evidence search and outstanding parliamentary records are documented in `source/section-19a-reporting-status-2026-12-19.md`. The actual failure reports and ministerial answers remain unverified.


## Section 18(2) prosecutorial policy directives

The statutory issuance/consultation duty and instrument evidence gates are in `DomesticViolence/Prosecution.lean`. The Minister confirmed in the National Assembly on 3 December 2025 that the National Policy Directives had been tabled during 2025. The full Part 28 text, exact tabling record/date, NDPP issue record and consultation evidence remain outstanding; see `source/section-18-prosecution-policy-directives-status-2026-12-19.md`.


## SAPS National Instruction 7/1999

The official V04.00 source audit, 21-topic page map and known textual conflicts with the Act are recorded in source/national-instruction-7-1999-v04-source-audit.md. Selected operational models remain in DomesticViolence/NationalInstruction.lean; DomesticViolence/NationalInstructionAudit.lean records discrepancies without treating the National Instruction as capable of amending the Act. Full paragraph-level formalisation remains in progress.


## R.3281 and R.3283 delegated instruments

The R.3281 tariff schedule and cost-allocation rules, and the dated R.3283 R200 weapon-value determination, are formally represented in DomesticViolence/Instruments.lean and DomesticViolence/Sanctions.lean. Official source and currency audits: source/r3281-ecsp-tariff-source-audit.md and source/r3283-weapon-value-source-audit.md.


## Delegated instrument register

DomesticViolence/DelegatedInstrumentRegister.lean records the status of identified Domestic Violence Act notices, directives, regulations, commencement instruments and source gaps. The corresponding official-source/evidence register is source/delegated-instrument-register-2026-12-19.md. It is a discovery index, not a claim that all subordinate instruments have been found or fully formalised.


## Prescribed forms

DomesticViolence/PrescribedFormRegister.lean inventories Forms 1–42 and separate Form 6A, with the R.5966 replacement/version boundary. Source crosswalk and current Justice forms page reconciliation are documented in source/prescribed-forms-inventory-r3289-r5966-2026-12-19.md. Field-level form schemas remain a separate outstanding workstream.


## Domestic Violence Regulations R.3289

DomesticViolence/RegulationRegister.lean inventories all 37 regulation headings. The official Gazette source and special Finance/Legal Aid consultation conditions are recorded in source/r3289-regulation-heading-inventory.md. Full operative subregulation formalisation remains in progress.


## R.5966 amendment

The R.5966 publication/effective date, regulation 7 amendment, replacement Form 6 and separate Form 6A are modelled in DomesticViolence/Regulations.lean. Form 6A is separately inventoried, classified office-use-only and prohibited from respondent service by a typed bundle-boundary invariant; actual service-bundle assembler integration remains open. Full form-field validation remains tracked under D2/D4.


## Amendment chronology

`DomesticViolence/AmendmentChronology.lean` records the original Act and amendments by Acts 55 of 2003, 31 of 2008, 1 of 2011, 14 of 2021 and 15 of 2023, distinguishing assent, publication and commencement. Source locators and the 2024 overlay required because the official consolidation is updated only to April 2023 are in `source/primary-act-amendment-chronology.md`. Full paragraph-level redline remains outstanding.


**Source title fidelity:** Form and regulation titles in the two typed registers have been cross-checked against the official R.3289 Gazette arrangement and corrected to match the printed wording. The Arrangement of Regulations is at printed pages 266–267; the Arrangement of Forms is at printed pages 267–268. These arrangement pages are not represented as the page boundaries of the individual form templates.


**Exact-source regression:** The R.3289 form and regulation registers have been reconciled to the official Gazette's Arrangement of Forms and Arrangement of Regulations. Selected title assertions are part of the Lean verification module. The amendment chronology distinguishes s 19A's immediate commencement from the later general commencement and does not assign a commencement date to uncommenced s 6A.


## Current Form 6 schema

`DomesticViolence/Form6CurrentVersion.lean` adds a detailed section/field-group schema for the 7 March 2025 Form 6 replacement, with explicit repeatability, annexure handling and compiled section/printed-page locators for every field group. It distinguishes source-explicit representative-application conditionality, respondent-particular availability qualifiers, urgency context, applicant-selected relief, repeatable content, fixed annexure slots and oath-option deletion instructions without inventing requiredness. See `source/form6-current-field-schema-r5966.md`. Exact PDF coordinates, full field validation and end-to-end information-flow tests remain tracked separately.


**Section 18(5) timing:** The first policy/directive and SAPS instruction submission deadline is modelled as 15 June 2000, six months after commencement of the principal Act, not six months after the 2021 amendment's 2023 general commencement. See source/section18-reporting-obligations.md.


**National Instruction 7/1999 V04.00:** The 21 numbered topics now have a typed page-located index with compile-time title, numbering and page-range checks. Selected operational models remain partial; see `source/national-instruction-7-1999-v04-source-audit.md` for discrepancies and closure requirements.


**Section 18(5) evidence and reporting:** The model now requires evidence for the first NDPP and SAPS submissions, including consultation/publication and parliamentary records, and distinguishes six-monthly Secretariat and National Commissioner report contents. See `source/section18-reporting-obligations.md`.


**R.7372 parliamentary status:** The corrected 21 April 2026 ATC entry identifies the 12 March tabling as amended Domestic Violence Regulations, and the 8 May ATC refers R.7372 to the Justice Committee. The underlying submission paper and s 19A(2) failure-report evidence remain outstanding. The 12 March ATC's original description as NPA directives was replaced and is not treated as NPA tabling proof.


**Section 6A commencement:** The section remains modelled as awaiting an express Presidential proclamation. The 19 December 2026 source audit and evidence-gated Lean status are in `source/section-6a-commencement-audit-2026-12-19.md` and `DomesticViolence/Repository.lean`.


## Repository SOP and milestone execution

**Contributor and agent instructions:** read [`AGENTS.md`](AGENTS.md) before making changes. It defines source authority, legal-modelling constraints, the required implementation and verification workflow, change control, documentation synchronisation and release boundaries.

### Controlling task and milestone references

The [Outstanding Work Checklist](docs/OUTSTANDING_WORK_CHECKLIST.md) is the controlling item-by-item register. Its A–F groups are the project milestones; each sub-item retains its own status and acceptance criteria.

| Milestone | Scope | Controlling reference |
|---|---|---|
| **A — Source authority and currency** | A1–A5: authoritative Act reconstruction, amendments, commencement, institutional responsibility and definitions | [Checklist § A](docs/OUTSTANDING_WORK_CHECKLIST.md#a-primary-legislation-currency-and-commencement) |
| **B — Operative statutory semantics** | B1–B10: paragraph-level disposition and substantive modelling of sections 1–22 and Schedule | [Checklist § B](docs/OUTSTANDING_WORK_CHECKLIST.md#b-operative-statutory-semantics) |
| **C — Delegated law and operational instruments** | C1–C11: regulations, directives, National Instruction and other instruments | [Checklist § C](docs/OUTSTANDING_WORK_CHECKLIST.md#c-delegated-and-operational-instruments) |
| **D — Forms and information flows** | D1–D6: current prescribed forms, typed schemas, validation, privacy and service/data flows | [Checklist § D](docs/OUTSTANDING_WORK_CHECKLIST.md#d-forms-records-and-information-flows) |
| **E — External enactments** | E1–E4: incorporated statutes, effective versions, interfaces and Schedule amendments | [Checklist § E](docs/OUTSTANDING_WORK_CHECKLIST.md#e-external-enactments-and-cross-statute-interfaces) |
| **F — Verification and release governance** | F1–F9: traceability, semantic audit, adversarial tests, CI, documentation, independent legal review and release decision | [Checklist § F](docs/OUTSTANDING_WORK_CHECKLIST.md#f-formal-verification-tests-and-governance) |

### Required operating sequence

1. Resolve source authority and commencement before closing dependent semantics.
2. Give every operative provision a substantive model or an explicit, reasoned non-mechanisable disposition.
3. Reconcile delegated instruments and actual prescribed forms against their current official versions.
4. Version and model external statutory dependencies.
5. Complete bidirectional traceability, adversarial verification, documentation reconciliation and independent South African legal review.
6. Make a release decision only when the acceptance criteria are evidenced.

### Living governance records

- [Completion specification](docs/COMPLETION_SPECIFICATION.md) — target state and acceptance standard.
- [Completion progress ledger](docs/COMPLETION_PROGRESS.md) — dated work, exact commits and CI evidence.
- [Unresolved issues](docs/UNRESOLVED_ISSUES.md) — blockers and required closure evidence.
- [Source-to-Lean traceability](docs/TRACEABILITY.md) — source, ontology, Lean and regression mapping.
- [Formalisation decisions](docs/DECISIONS.md) — durable interpretive decisions.
- [Formalisation architecture and limits](docs/FORMALISATION.md).
- [Ontology](ontology/domestic-violence-act-ontology.md).

**Completion rule:** inventory coverage, documentation, a passing Lean build or a successful CI run does not by itself close a task. Use the checklist's acceptance criteria and status convention. Keep the overall project status **PARTIALLY COMPLETE** until every required milestone and independent legal review is genuinely closed.


**Verification status (19 December 2026):** topic 7 endeavour/dispatch correction passed exact-head CI [run 50510847015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50510847015) for commit 5d2891d51b56c475b8e91455b6edaf863c3454a8. A further topic 8(4)–(5) route refinement is now on main in commits 3cf65e8e2823e1763ecde2e7fa53d52076c892ab and e781acdeb98ed54e2b42f4a514d4f393b3e65a3d; exact-head CI is pending. Do not claim the current head is green until that run completes.


**Topic 8(4)–(5) refinement:** Form 2 and Form 3 implementation models now distinguish all four permitted submission routes: hand or electronic delivery to a social worker or police official. The statutory s 2A/s 2B trigger models remain canonical. The five-year penalty statement in NI paragraph 8(5)(b) remains explicitly in conflict with Act s 17(4)'s three-month maximum; it is not treated as an amendment to the Act. Exact-head CI for the new code commits is pending.


**Implementation correction:** the initial route refinement did not successfully attach the route field to the Form 2/Form 3 structures, and its first Verification edit contained escaped newline text. Both defects were corrected in code commits `4a7545a45814c89175ad1b20272dfea42e5232d2` and `234ac5dce86006efb2b818c821f0c57afb2368f5`. The current model records the typed route on both implementation records; the four-case inventory is checked in Verification. Exact-head CI passed in [run 51348678237](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51348678237) for code head `1b58ef011673e77f141e7aff381e39823e984d5e`.


## Topic 8(6)–(10) — reception, dispatch and complainant-at-CSC branches

The source audit now separates topic 8(6) reception safeguards (serious treatment, no turning away, action under paragraph 8) from topic 8(7) professional treatment/reassurance and the conditional dispatch route in topics 7(2)–(3)/8(8)–(9). Topic 8(10) remains a separate branch: where the complainant personally reports at the CSC, the commander ensures paragraph 9(2)(a)–(d) steps. The detailed intake predicate retains the source's 'endeavour' standard and the 'without unreasonable delay' dispatch standard with all three crew particulars.

Removed the earlier NIComplaintDispatchCompliant summary predicate. It used 'without delay' and a generic incident-information record, which could be read as stricter than the source and did not preserve the three distinct crew-briefing particulars or correct source routing. The remaining NIComplaintReceptionCompliant predicate is now narrowly scoped to paragraph 8(6), with criminal-charge/docket duties left to topic 11. Added positive/negative reception regressions. Code commits: 669576319940e93cd0c337c63159a7a506d0c740, a44713dc5e44620b5590f76e7fd74fead8d3ab0d, 526f5c140209ec7973fb8bca4b9e8521dba467b5, f64644b3e4ff36615604db0d3fe324a3b4650ea5, 518d4275e2424e67aa98ed002aa4e570040f4336. Exact-head CI passed in [run 51354414540](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354414540) for code head `b55dd85c8074430a0b5010a9c43a9c48e9d9cfb8`.


**Verification corrections and current source state:** the first route-field regressions exposed two Lean issues: constructor notation was ambiguous in the record literals, and removal of the obsolete dispatch summary block also removed the route type declaration. Both were corrected by fully qualifying all four constructors in Verification and restoring the closed `NIReportingSubmissionRoute` declaration/list/theorem in `NationalInstruction.lean`. Current corrective code commit: `9981cc85b4feb8888e35c2e04972e464cd6251b0`; preceding Verification correction: `6c6e08af22d74544ccf27e60608f2b5233d1da98`. The restored route definition subsequently passed the full workflow, including executable inventory, in run 50511600913. Earlier intermediate failures are retained as genuine failures, not hidden.


**Route closure refinement:** exact code commit `9981cc85b4feb8888e35c2e04972e464cd6251b0` passed the full pinned Lean workflow, including executable model inventory, in [CI run 50511600913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511600913). Added constructive theorems proving that every Form 2 and Form 3 record's route belongs to the four permitted route set, with Verification projections, in commits `a25c7c25e78d09071cb47347475be94c515b1324` and `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`. The additional route-membership proofs passed the full workflow, including executable inventory, in [run 50511724762](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511724762). Latest main head `850eeb5561ac2979b2f065994215b9f19b9bb1f0` contains only documentation changes after verified code commit `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`; no workflow run is associated with that exact README head.


**National Instruction 7/1999 paragraph 10(2) refinement (19 December 2026):** the private-residence entry model now distinguishes the two cumulative source gateways from permissive exercise, preserves the information-holder purpose, audible demand and purpose notice, and constrains force to refusal plus member-determined necessity. Positive and negative regressions cover exercise, non-exercise, wrong actor and unnecessary force. The SAPS V04.00 wording remains separately distinguished from Act s 3A; C8 remains open and exact-code CI passed for code commit `338f572d499c451891c2cef5bf8a6c5e90ab88cf` in [run 50512153108](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50512153108). See the [source audit](source/national-instruction-7-1999-v04-source-audit.md), [traceability](docs/TRACEABILITY.md) and [ontology](ontology/domestic-violence-act-ontology.md).

**National Instruction paragraph 10(3)(c) refinement (19 December 2026):** mandatory arrest now explicitly requires respondent/domestic-relationship status and an offence against the complainant, as well as scene presence, a violence-element offence and member-attributed reasonable suspicion. Regressions reject violence unconnected to the complainant. The separate Act s 3(2) reasonable-grounds-belief conflict remains open; Code commit fec49d37da130c8640e6ad282c8817298bea74ae passed full pinned Lean CI, including executable model inventory, in [run 50514405795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50514405795).
**National Instruction paragraph 10(4) refinement (19 December 2026):** warrantless search and seizure are now separate modelled actions. A search-only exercise does not imply a weapon was found or seized; an actual firearm seizure triggers licence checking and a docket charge if unlicensed. The model retains the two alternative member reason-to-believe grounds and Firearms Control Act s 102 purpose. Exact-code CI pending.

**National Instruction topics 11–13 (19 December 2026):** refined complainant-laid charge docket triggers, station-order assistance, the conditional NI 2/2012 referral, CSC/Pocket Book recording, shelter and medical duties, and injury-record requirements. Added positive/negative regressions. External NI 2/2012 procedure remains a source dependency; C8 remains open. Code commit: 0fc01e8260c39958e2071b5ae614f8142844a5b3; Exact code commit `0fc01e8260c39958e2071b5ae614f8142844a5b3` passed the full pinned Lean workflow, including the executable model inventory, in [CI run 50513295319](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50513295319).


**National Instruction topic 14 (19 December 2026):** added Form 1 conditional-handover and language-search acknowledgement regressions, preserving official/non-official language routes, recording and witness requirements. Exact-code CI pending for commit e65f0fb1e57d3ab2b787e477340d940f4c101ef8; C8 remains open.


**National Instruction topic 16 (19 December 2026):** expanded incident-record formalisation to distinguish SAPS 508(a)/(b), municipal-police transfers, no-charge/no-arrest reasons, SAPS 264, protection-order files, inspections and disposal. Added positive/negative regressions. External prescripts remain identified dependencies; C8 remains open.


**Topic 16 verification correction:** the regression suite now uses canonical repository predicates rather than duplicate definitions. The topic 16 test commit passed full CI (run 50513779425). A subsequent correction removed an overbroad unconditional inspection requirement; exact-code CI for that correction is pending.


**Topic 16 final trigger refinement:** removed the obsolete generic incident-record predicate in favour of the event-specific register, attendance, transfer and file-control models. The preceding conditional-inspection correction passed full CI (run 50513883686); exact-code CI for the legacy predicate removal is pending.


**National Instruction topic 17 (19 December 2026):** linked the default disciplinary duty to the exceptional Civilian Secretariat exemption. Only an actually granted exemption can displace disciplinary proceedings; the required commander/district/provincial chain is modelled and regression-tested. Code commit 8f2f3abdff495bc960daa0fa37a64140a1cafda7 passed full pinned Lean CI, including executable model inventory, in run 50514184852.


**National Instruction topic 20:** tightened the SAPS 508(c) reporting trigger so the attending-member report must result in commander notification before the 48-hour form clock is treated as active. Added a negative regression; exact-code CI pending.

## Act 14 of 2021 — sections 9–18 source tranche (20 December 2026)

The primary-source audit source/act14-2021-sections-9-to-18-amendment-audit.md now covers Act 14 ss 9–18 and DVA ss 5–12, including inserted ss 5A–5C and 6A. The enacted Gazette text and page images were checked for printed folios 28, 40, 42, 44, 46, 48, 50, 52 and 54. The audit records the revised interim/final order procedures, ECSP and witness processes, reciprocal-order coordination, protection-order conditions, breach-arrest rules, weapon seizure, variation, publication and jurisdiction amendments.

**Commencement qualification:** Act 14 s 12 inserts DVA s 6A, but Proclamation R.117/2023 expressly excepts Act s 6A from the 14 April 2023 commencement. Its commencement remains unverified and is tracked as U-055; do not represent DVA s 6A as operative from that date. This does not suspend repository-capture duties in other commenced DVA sections.

This is a bounded source tranche, not a complete Act redline or model-coverage certification. No Lean code or tests changed; A1/A2 remain open.


### Latest source increment — Act 14 of 2021 ss 19–26

The source audit `source/act14-2021-sections-19-to-26-amendment-audit.md` now records the 2021 changes to DVA ss 13, 15–19A. It distinguishes immediate and personal service, discretionary/mandatory costs, offence elements and penalty bands, prosecution rules, the separate ss 18A/18B directive regimes, regulation powers and s 19A parliamentary deadlines. Section 19A commenced on publication (28 January 2022); ss 19–25 commenced on 14 April 2023. This remains a bounded source audit: Gazette page-image verification and the whole-Act redline are outstanding, and A1/A2 remain open.


### Latest source increment — sections 4–6 page-image verification

The audit `source/sections-4-to-6-historical-text-lineage-audit.md` now records visual inspection of original Act 116/1998 GG 19537 folios 8 and 10, Act 55/2003 GG 26206 folio 16, and selected Act 14/2021 GG 45824 folios 22, 24, 28, 30, 32, 40 and 42. This verifies the cited original procedural text, the former s 5(1A) insertion and the 2021 whole-section substitutions of ss 4–6. It is targeted page-image verification, not a complete token-level redline; A1/A2 remain open. No Lean code or tests changed.


### Latest source increment — sections 2–3 page-image verification

The audit `source/sections-2-and-3-historical-text-lineage-audit.md` now records visual inspection of original Act 116/1998 GG 19537 folio 6 and Act 14/2021 GG 45824 folios 18, 20 and 22. This confirms the original s 2–3 structure, the limited s 2(c) substitution, the whole-s 3 substitution and the s 3A insertion. It is targeted page-image verification, not a complete token-level redline; A1/A2 remain open. No Lean code or tests changed.


Section 16's appeal/review incorporation is represented as applying the provisions contemplated in both the Magistrates' Courts Act 1944 and Superior Courts Act 2013 to proceedings under the DVA. The external procedural content remains a bounded dependency; see the B8 checklist and progress ledger.


**Latest A5 increment (20 December 2026):** section 1 clerk qualification is now linked to the operative clerk duties in ss 4, 4A, 5, 10 and 13. See the [institutional definitions audit](source/section-1-institutional-repository-definitions.md), [zero-hit definition-use disposition](source/section-1-zero-hit-definition-use-disposition.md), and [traceability](docs/TRACEABILITY.md). A5 remains partial; this bounded link does not close the complete definition-to-use reconciliation.


**Additional A5 cross-reference:** the section 1 electronic-disclosure definition is now linked to the section 5B(1) provider-direction gateway. The [electronic-disclosure audit](source/section-1-electronic-disclosure-emergency-relief-audit.md) and [traceability record](docs/TRACEABILITY.md) describe the bounded link and its remaining limits. A5 remains partial.


A further A5 increment connects the section 1 clerk qualification to s 8(3)'s second/further warrant issuance. The qualification gate activates only when the prescribed affidavit, protective-need statement and existing-warrant execution/cancellation or loss/destruction condition are satisfied; the appointed assistant-clerk route is preserved. Exact-head Lean CI passed in run 51039456107 for code commit 3dfefb00904531092db38c6a732a2645361632c5; A5 remains partial.


A5 consumer-link increment: the section 1 “clerk of the court” qualification is now connected to R.3282 directive 9's clerk-specific disciplinary route. The link applies only when the directive 9 actor is the clerk; court-manager, office-manager and supervisor routes remain separate. It preserves the appointed assistant-clerk alternative and records same-person identity as an evidence input. Exact-head Lean CI passed in run 51040302207 for code commit f60009a1e60442c1f3d381ee99bd57646a553c0f; A5 remains partial.


A further A5 increment connects the section 1 “Director-General” definition to the issuer named in s 18A(1) and R.3282. `R3282IssuerDefinitionLink` ties the represented issuer to the Justice and Constitutional Development Director-General qualification, with same-office-holder identity explicit as evidence. A negative regression rejects an unqualified issuer. Exact-head Lean CI passed in run 51040846452 for code commit 1438832d55e781bf833d71ce5b0b2382ff78f1bc; A5 remains partial.


**Additional A5 SAPS-member actor links (23 December 2026):** section 9(1)'s mandatory weapon-seizure actor and section 3A(1)'s warrantless-entry actor are now linked to the section 1 SAPS-member qualification and same-actor identity. Section 3A retains its narrow evidence-gathering purpose and procedural/force limits. Exact-head Lean CI passed in [run 51331689330](https://github.com/zharia/legal-za-domestic-violence-act). The s 4A(6)–(7) monitoring member and s 4A(10) executing member are now linked through qualification and same-member continuity; ss 8(4)–(5) and 18(4) have their own individual actor links. Section 18B(2)(d)–(e) is correctly classified as a class-level directive-content requirement, not an individual event actor; s 18B(3)'s functionary disciplinary subject is now explicit in the nine-part subject register (exact-head CI run 51338783174). The regulation 4(1) Form 2 functionary actor is also linked to the section 1 qualification and same identity (exact-head CI run 51338117126). The remaining A5 work is the full 52-term paragraph-level definition-use reconciliation, incorporated-definition version intervals, historical definitions and any further unlinked consumers.


**Further A5 SAPS-member actor links (23 December 2026):** the s 8(4)–(5) breach-response member and the s 4A(6)–(7) monitoring member are now linked to the section 1 SAPS-member qualification and same-actor identity. The arrest/notice alternatives, four risk factors, station-command relationship and monitoring/force conditions remain intact. Exact-head Lean CI passed in runs 51332388061 and 51332682491. B5 and A5 remain partial.


**Additional A5 peace-officer actor link (23 December 2026):** sections 3(1)–(2) now link either warrantless-arrest route to the section 1 peace-officer qualification and same-actor identity. Section 3(3)'s non-SAPS assistance actor was already linked in `WholeAct.lean`; no duplicate was retained. Exact-head Lean CI passed in [run 51333904162](https://github.com/zharia/legal-za-domestic-violence-act). A5 remains partial.


**A5 actor-link status correction (23 December 2026):** the previously listed remaining SAPS-member consumers have now been dispositioned. Section 4A(6)–(7) monitoring qualification and s 4A(10) execution continuity are linked; ss 8(4)–(5) and 18(4) have individual actor links; s 18B(2)(d)–(e) is a class-level directive-content requirement rather than an individual actor event. Exact-head CI passed for the s 4A(10) continuity link in [run 51336319599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51336319599) and the s 18(4) misconduct-subject link in [run 51335217245](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51335217245). A5 remains partial; the 52-term paragraph-level reconciliation, incorporated-definition version intervals, historical definitions and other unlinked consumers remain open.


## A5 definition-use increment — section 18(1) related-person target (23 December 2026)

The section 1 “related person” definition is now connected to the s 18(1) aggravated-prosecution targets for grievous bodily harm, dangerous wound and weapon threat. Each related-person target is checked against the statutory family/household/court-assessed relationship routes and tied to the same complainant identity; complainant-targeted alternatives remain independent. Positive, invalid-target and wrong-complainant regressions are recorded in `DomesticViolence/Verification.lean`. This closes only the identified s 18(1) definition-use gap. A5 remains partial pending the wider 52-term consumer reconciliation and incorporated/historical version work. Dedicated positive regressions exercise all three related-person aggravator routes. Exact-head CI passed in [run 51349118350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51349118350) for code head `3a6fd479f63ed3a0e0b5566ed4023c9e831bbf14`.


### A5 increment — complainant and child definition in s 4(1)(a) (23 December 2026)

The s 1 “complainant” definition is now consumed by the s 4(1)(a) applicant route. The child-in-care alternative explicitly applies the under-eighteen threshold, and the identified applicant must match the person whose complainant status is assessed. Positive and negative regressions cover the principal complainant, a child in care, identity mismatch, age 18 and the principal complainant's qualifying status. A5 remains partial; s 4(3) and wider definition-use/version reconciliation remain open. The s 4(1)(a) code passed in run 51354414540, and the synchronized documentation head passed in run 51355428580.


### A5 increment — s 4(4) independent child-application capacity (23 December 2026)

The s 1 under-eighteen child definition is now consumed by the s 4(4) route: the child may apply personally, or another person may act on the child's behalf, without parental/guardian/other-person consent or assistance being a prerequisite. This is distinct from the s 4(1)(a) complainant route and s 4(3) representative route. Positive and negative regressions cover applicant capacity and the age boundary. Exact-head CI passed in [run 51354970097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354970097) for code head `04df62a5ab808621a7ee9e07f18f90ce2d430a25`; A5 remains partial.


### A5 increment — medical-practitioner functionary route (23 December 2026)

The s 1 “medical practitioner” definition is now connected to the direct medical-practitioner branch of “functionary” wherever that route is used in ss 2A(2) and 4(3). The route requires the typed Health Professions Act registration qualification; an unsupported registration assertion is rejected. The s 4(3) material-interest alternative and other functionary routes remain independent. Regressions and source mapping are recorded in `source/section-1-medical-practitioner-functionary-consumer-link.md`. Exact-head CI passed for corrected code head `4149c0e8eea8491f93d6d745e4d88a77c5005f8d` in [run 51371084253](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371084253); A5 remains partial.


### A5 increment — social-worker functionary route (23 December 2026)

The s 1 “social worker” definition is now connected to the direct social-worker branch of “functionary” wherever that route is used in ss 2A(2) and 4(3). The route requires registration under s 17 of the Social Service Professions Act; an unsupported registration assertion is rejected. The s 4(3) material-interest alternative and other functionary routes remain independent. Regressions and source mapping are recorded in `source/section-1-social-worker-functionary-consumer-link.md`. Exact-head CI passed for regression head `ec2764228e05c3aea83db557c8242898647a89d1` in [run 51371759766](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371759766); A5 remains partial.


### A5 increment — educator functionary route (23 December 2026)

The s 1 “educator” definition is now connected to the direct educator branch of “functionary” wherever that route is used in ss 2A(2) and 4(3). The route must satisfy the typed institutional and educational-activity qualification, including the enacted professional-therapy and educational-psychological-services inclusions. The s 4(3) material-interest alternative and other functionary routes remain independent. Regressions and source mapping are recorded in `source/section-1-educator-functionary-consumer-link.md`. Exact-head CI passed for regression head `d1fad4796ff381c25c55c4a8ea4fc7699c0166c4` in [run 51372258609](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372258609); A5 remains partial.


### A5 increment — care-giver functionary route (23 December 2026)

The s 1 “care giver” definition is now connected to the direct care-giver branch of “functionary” wherever that route is used in ss 2A(2) and 4(3). The typed qualification preserves the strict over-eighteen threshold and alternative daily-needs/substantial-contact limbs. The s 4(3) material-interest alternative and other functionary routes remain independent. Regressions and source mapping are recorded in `source/section-1-care-giver-functionary-consumer-link.md`. Exact-head CI passed for regression head `8b6c17f351b38eacceb480e3088dd51f77a3ca70` in [run 51372834955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372834955); A5 remains partial.


### A5 increment — canonical functionary routes require typed evidence (23 December 2026)

The medical-practitioner, social-worker, educator and care-giver branches of `IsFunctionary` now require matching typed section 1 qualification evidence; a bare route flag is insufficient. This is enforced in the canonical predicate used by the existing s 2A, s 4(3) and regulation 4 consumers, not merely by optional wrappers. Four negative regressions reject unsupported direct-route flags. The NHA / DG Health, public-health-official and Ministerial designation routes remain distinct. Source: `source/section-1-functionary-canonical-typed-route-evidence.md`. Exact-head CI passed in [run 51374992843](https://github.com/zharia/legal-za-domestic-violence-act) for code head `16c27471103dae5d06d6c647de7bb99a224b1ca3`; A5 remains partial.


**A1 source crosswalk increment (23 December 2026):** 35/35 current Act components are now mapped to source-operation, version and collation records in [the current Act-to-source crosswalk](source/a1-current-act-to-source-register-crosswalk-2026-12-23.md). This is a navigation milestone only; A1/B1/B2 remain open.


**A1 source-control increment:** 35/35 current Act components now have source-operation/version crosswalk entries. Known defects and publication variances are consolidated in the [A1 discrepancy register](source/a1-consolidated-discrepancy-and-publication-variance-register-2026-12-23.md). A1 remains open for the explicitly listed unresolved source/currency items.


**Official source refresh (23 December 2026):** the Government's DVA Act record still lists the same five principal-Act amending Acts; the 2026 R.7372 notice is a Regulations amendment, and s 6A still lacks verified commencement evidence. See [currency review](source/primary-act-currency-review-2026-12-23.md). A1/A3 remain open for the listed unresolved matters.


**B1 structural extraction:** the updated nested source-unit register now contains 35 components, 52 section 1 definition parents and 590 labelled candidates, with repeated paths and count delta explicitly flagged. See [nested B1 register](source/b1-nested-source-unit-register-2026-12-23.md). B1 remains open.

**B1/B2 candidate source-unit join:** all 93 ActRule entries now have explicit candidate links to 460 distinct B1 snapshot IDs (19 shared across AR entries). This is a navigation join, not Gazette/legal-effect validation or semantic closure. See [candidate source-unit join](source/b1-b2-candidate-source-unit-id-join-2026-12-23.md).


**B1 hierarchy correction:** the provisional register now reconciles to 589 labelled candidates, 52 section 1 definition parents and 35 components; four cross-reference continuations are excluded and no duplicate candidate paths remain. Primary-source/legal disposition is still outstanding. See [nested B1 register](source/b1-nested-source-unit-register-2026-12-23.md).


**Source transcription correction:** removed the standalone “S” between the Preamble and purpose clause; original Gazette image confirms it was the marginal line number 5, not statutory text. B1 line locators have been regenerated.


**B1 Preamble/Schedule structural increment:** the long title, Preamble units, Arrangement of Sections index and five Schedule amendment limbs now have explicit source-unit IDs and candidate Lean anchors. The spurious “S” OCR character was removed after image confirmation as marginal line number 5. See [Preamble and Schedule source-unit register](source/b1-preamble-and-schedule-source-units-2026-12-23.md). Gazette/legal-effect review remains open.


**B2 first semantic tranche:** AR-001–AR-007 have declaration/test mappings; s 17(4) reuses the full s 2B failure predicate. AR-004/AR-006 have since been closed at the identity-link level, with exact-head CI and mismatch regressions (run 51407503998).


**B2 crosswalk progress:** all 93 ActRule entries now have declaration/proof mappings. AR-004/006 are linked to their originating report and reporter identities and passed exact-head CI [51407503998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51407503998). The exact B1 source-unit join and per-unit legal-effect review remain open. See [B2 crosswalk](source/b2-actrule-93-row-crosswalk-2026-12-23.md).


**New verified models:** s 18(3)–(5) national instructions, SAPS accountability and parliamentary reporting, plus s 18A clerk-directive lifecycle, are now modelled and exact-head CI-verified (runs [51402859086](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51402859086) and [51403008586](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51403008586)). See [s 18(3)–(5) formalisation](source/sections-18-3-to-5-formalisation-2026-12-23.md) and [s 18A formalisation](source/section-18a-act-level-formalisation-2026-12-23.md).


**B2 declaration map:** all 93 ActRule entries have candidate Lean declaration/proof mappings. AR-004 and AR-006 now require matching report and reporter identities and passed exact-head CI with negative mismatch tests (51407503998). Exact B1 source-unit joins, per-unit element/exception/version review and independent legal review remain open. See [B2 crosswalk](source/b2-actrule-93-row-crosswalk-2026-12-23.md).


**Further operative formalisation:** section 12 now has an area-specific jurisdiction model and separate national-enforcement consequence, with positive/negative regressions and a dedicated source record. Sections 2A(3) and 2B(3) now bind confidentiality/immunity protection to the same report and reporter identity; their B2 crosswalk entries have been updated. Section 12 passed exact-head CI at commit `070d2243d39b24f9ab3c3dfdc4369097337e6328` (run 51407180087). The base report/protection identity links also passed that build; added reporter-mismatch regressions await a fresh exact-head run.


**Current B1 structural position:** 589 labelled units across 35 components and 52 section 1 defined-term parents; four compound cross-reference continuations excluded; zero duplicate candidate paths after explicit nesting for ss 6, 11 and 17. Preamble and Schedule unnumbered units are separately inventoried. These remain provisional source locators pending Gazette canonicalisation and source-unit-to-rule joins. The Act is not yet fully formalised.


**Source discrepancy under review:** DVA s 15(2)(c)–(d) appears to transpose the subject-matter references to s 5B(6) and (7). The enacted text and model labels are preserved verbatim pending authoritative legal interpretation. See U-076 and the section 15 source collation.


## Latest source-versioned increments — 23 December 2026

- [Section 10 source-versioned formalisation](source/section-10-versioned-formalisation-2026-12-23.md): original 1998 text versus Act 14/2021 s 16, including the corrected court notice recipient, commencement-sensitive opposition procedure, final-order identity linkage and versioned merits conditions. Exact-head CI: [51437413227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51437413227).
- [Section 11(2) source-versioned formalisation](source/section-11-versioned-publication-formalisation-2026-12-23.md): original “further information” limit versus the amended “any information” direction power, retaining the identity prohibition and law-report exception. Exact-head CI: [51438255005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51438255005).

- [Section 13(2) fee-charged trigger refinement](source/section-13-2-fee-charged-trigger-2026-12-23.md): State fee-bearing is triggered only where an Act service has a fee and the complainant/respondent lacks means. Exact-head CI: [51439291558](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51439291558).

## Latest verified formalisation increments — 23 December 2026

- [Section 17 versioned offences and penalties](source/section-17-versioned-offence-penalties-2026-12-23.md) — original/amended penalty bands and offence-date versioning; exact-head CI [51446739659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51446739659).
- [Section 17 B1 hierarchy validation](source/section-17-b1-hierarchy-validation-2026-12-23.md) — 16 nested source-unit locators checked against primary Gazette folios.
- [Section 17 exact Gazette collation](source/section-17-exact-gazette-collation.md) — includes the 24 December 2026 correction of U-077: s 17(3) correctly refers to s 5B(11)(a)–(d); the former anomaly was a repository source-note/model error. See [the correction record](source/section-17-s5b-cross-reference-verification-correction-2026-12-24.md).
- [Section 18(4) same-member/same-failure linkage](source/section-18-4-saps-failure-identity-link-2026-12-23.md) — actual-failure reporting and alleged-failure discipline are distinct; exact-head CI [51447120248](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51447120248).

- [Section 18(1) authorisation identity linkage](source/section-18-1-authorisation-identity-link-2026-12-23.md) — same-prosecutor/DPP or designated-senior/DPP identity continuity; exact-head CI [51447621686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51447621686).

- [Section 18(2) complete DPP consultation coverage](source/section-18-2-dpp-consultation-coverage-2026-12-23.md) — requires every DPP in a source-backed required set to be consulted; exact-head CI [51448206935](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51448206935).

- [Section 18(3) national-instruction identity linkage](source/section-18-3-national-instruction-identity-link-2026-12-23.md) — same issuer/instruction/Gazette/member continuity with SAPS-member qualification; exact-head CI [51448795951](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51448795951).

- [Section 18B joint departmental issuer identity](source/section-18b-joint-issuer-identity-2026-12-23.md) — exact five-department coverage, qualified same-identity issuers and shared directive-set identity; 14 B1 units validated; exact-head CI [51450095499](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51450095499). U-003 remains open for actual directive evidence.

- [Section 18B integrated directive compliance](source/section-18b-integrated-directive-compliance-2026-12-24.md) — same issuer set, same consultation set and lifecycle evidence, all required s 18B(2) content and s 18B(3) discipline; lifecycle/audit boundary corrected. Exact-head CI [51465165670](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51465165670). U-003 actual directive evidence remains open.

- [Section 19 versioned regulation-making formalisation](source/section-19-versioned-regulation-power-2026-12-24.md) — original 1998 power versus Act 14/2021 s 25 substituted scope, assistance/legal-aid recipient classes, same-regulation procedural linkage, and offence ceiling. Exact-head CI [51466728868](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51466728868). AR-089 remains partial pending delegated-instrument semantic audit.

## Latest verified increment — 24 December 2026

- [Regulation 7(1A) integrated Form 6A information flow](source/regulation-7-form6a-integrated-information-flow-2026-12-24.md) — links the application, office-use record and respondent-service bundle to the same application identity; prohibits Form 6A fields in the respondent-facing bundle from 7 March 2025. Exact-head full CI [51479331611](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51479331611) passed. R.5966/D4 remains partial pending field semantics and actual service integration.

## Latest verified increment — DVA Schedule CPA s 40(1)(q), 24 December 2026

- [CPA s 40(1)(q) suspicion/person/act identity link](source/schedule-cpa-s40-person-act-identity-link-2026-12-24.md) — ties the peace officer's reasonable-suspicion assessment to the same person and alleged act classified under the DVA and offence law; positive/negative regressions passed exact-head full CI [51480026364](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480026364). The remaining four Schedule amendment limbs remain partial.

## Latest verified correction — FCA Schedule 2 item 7(e), 24 December 2026

- [FCA Schedule 2 item 7(e) offence-class correction](source/schedule-fca-item-7e-offence-class-correction-2026-12-24.md) — corrects a prior misclassification: item 7(e) covers DVA/PHA crimes or offences in the FCA s 103(2) unfitness-enquiry list, not protection orders. Exact-head full CI [51480728687](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480728687) passed. The former order-based model is superseded.

## Latest FCA Schedule 2 item 7(e) refinement — 24 December 2026

- The corrected offence-class model now includes the FCA s 103(2)(a) conviction gateway, the exclusion for offences already contemplated in s 103(1), and identity continuity between convicted person and enquiry subject. Exact-head full CI [51481440044](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51481440044) passed. See [the correction and formalisation note](source/schedule-fca-item-7e-offence-class-correction-2026-12-24.md).

## Latest Schedule increment — PHA s 1(2) same-person link, 24 December 2026

- [PHA s 1(2) same-person concurrent-remedy formalisation](source/schedule-pha-s1-2-same-person-link-2026-12-24.md) — binds DVA eligibility to the same PHA applicant without compelling a second application. Exact-head full CI [51482184601](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51482184601) passed.

## Latest Schedule increment — Superior Courts Act s 47(1), 24 December 2026

- [SCA s 47(1) role-specific subpoena consent formalisation](source/schedule-sca-s47-1-role-specific-consent-2026-12-24.md) — distinguishes the DVA summons/notice-of-motion exception from the separate subpoena-consent requirement and models the three statutory consent authorities. Positive/negative regressions passed exact-head full CI [51553349213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51553349213) against semantic code head `0c23db3777bcb43a0ddbd16c33298b08109b7959`. PHA s 10(5)(a) is now substantively modelled; full Schedule source/version reconciliation remains open.

## Latest Schedule increment — PHA s 10(5)(a), 24 December 2026

- [PHA s 10(5)(a) competence and complainant-identity formalisation](source/schedule-pha-s10-5a-competence-and-identity-2026-12-24.md) — preserves the separate protection-order and competent-condition/order outcomes, both disjunctive DVA-order gateway alternatives, and same-complainant identity continuity. Exact-head full CI [51554013413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51554013413) passed against code head `4edf9bb1b87485235fa51356fdac7fa6b21e97c8`. All five Schedule limbs now have bounded Lean interfaces; complete source/version and legal-effect reconciliation remains open.

## Latest Regulations increment — Regulation 10 safety monitoring, 24 December 2026

- [Regulation 10 safety-monitoring identity and Form 11 audit](source/regulation-10-safety-monitoring-identity-and-report-2026-12-24.md) — distinguishes initial inability to serve from inability persisting despite complainant assistance; links the assigned member, complainant and notice; records whether the complainant or a related person appeared hurt or threatened; includes the prescribed Form 10 court-order conditions, six-hour return, validity/expiry dates and station-commander/delegate expiry report; and models Form 11 content, its separate 48-hour filing period, one-form-per-contact rule and ICMS capture. Exact-head full CI [51562142803](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51562142803) passed against code head `e8dddca73914344f82846f0e09e5df6852ab0c70`.

**Regulations status:** typed models exist for regulations 1–37, including regulations 9 and 32; full source-to-model reconciliation and cross-regulation integration remain incomplete. The R.3289 formalisation note has been corrected to remove stale claims that regulations 9–37 are unmodelled.

## Latest verified Regulation 9–10 increment — return-record identity join, 24 December 2026

The Reg 9–10 repository join now covers the safety-monitoring application, issued notice, respondent service/non-service return and station-commander service return. All four records are linked to the same non-empty case/unique reference and safety-monitoring notice identity; the respondent return outcome must match the service/non-service branch. Exact-head full CI [51563386198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51563386198) passed against `7620ca804fa5246aa9c776ea24a84f70838cd9a9`.

**Reg 9–10 repository linkage:** Form 11/ICMS capture is now linked to the same case, notice, complainant and assigned-member identities. Exact-head full CI [51564262344](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51564262344) passed against `df7b8c2d1a1aeb11132e5fd0dad391f9e3373c52`. This remains a model-level assertion, not proof of deployed ICMS behaviour.

**Next:** integrate Regulations 11–31 with Regulation 32 service authority, return and electronic-proof predicates, beginning with interim-order service.

## Latest verified Regulation 11–32 service integration — 24 December 2026

- [Regulation 11 interim-order service joined to Regulation 32](source/regulation-11-regulation-32-interim-order-service-join-2026-12-24.md) — binds the intended respondent across the order, application, affidavit and service return; joins in-person/electronic service mode, authority and proof. Exact-head full CI [51565390070](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51565390070) passed against `742dd553ff488190c1295684b52b372bf7dbff90`.

**Remaining regulations:** Regulations 12–31 still require their provision-specific joins to Regulation 32 and complete source-to-model reconciliation.

## Active execution handoff

The authoritative continuation instructions, exact current commit/CI state, completed increments, unresolved source issues, operating constraints and immediate next tasks are maintained in [`docs/ACTIVE_EXECUTION_HANDOFF.md`](docs/ACTIVE_EXECUTION_HANDOFF.md). **Read that file first before continuing work.** The Act is not complete.


## Latest verified execution — Regulations 12 and 13 (24 December 2026)

Regulation 12's Form 13 notice, certified application/supporting-affidavit copies, respondent service, conditional complainant notifications and identity/date continuity are joined to Regulation 32. Regulation 13's certified interim-order copy and original warrant are separately joined to Regulation 32 service on the complainant. Both joins bind case, intended recipient, service event, return and electronic proof where applicable.

- [Regulation 12–13 source-to-model and service-join note](`source/regulation-12-13-regulation-32-service-join-2026-12-24.md`)
- [R.3289 subregulation source-unit ledger](`source/r3289-subregulation-unit-ledger-2026-12-24.md`)

Exact-head full CI [51574376115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51574376115) passed against `75de44263ed939f1d359ef82ca79a7a6a8a0530b`, including Lean build, proof-hole checks and executable model inventory. The Act remains incomplete; Regulations 14–31 and whole-Act source/semantic reconciliation remain outstanding.

**Next:** join Regulation 14 subpoena service to Regulation 32, then continue Regulations 15–31 in source order.


## Latest verified execution — Regulation 14 (24 December 2026)

Regulation 14 subpoenas are now joined to Regulation 32 service authority, return, electronic proof and capture. The join binds the subpoena, duplicate return, affected person, case reference, ICMS/repository capture and service event. It preserves the original-subpoena-plus-copy hand-service requirement, the ten-day hearing interval and the separate 24-hour Regulation 32 return deadline. Production, objection and audio-visual branches are covered.

- [Regulation 14 source-to-model and service-join note](`source/regulation-14-regulation-32-subpoena-service-join-2026-12-24.md`)
- [R.3289 subregulation source-unit ledger](source/r3289-subregulation-unit-ledger-2026-12-24.md)

Exact-head full CI [51575534104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51575534104) passed against `32266c356de896f2c197ac67a8e86bfa8c1fdba5`. The Act remains incomplete. Next: Regulations 15–22, then 23–31.


## Latest verified execution — Regulations 15–17 (24 December 2026)

Regulation 15 now separates the Form 16 direction served on the ECSP from a conditional Form 17 tariff order served on the person liable to pay, with each event joined to Regulation 32. Regulations 16 and 17 now have typed hand/electronic filing joins for Form 18 and Form 19, binding direction, provider, case, document, ICMS capture and court submission identities. Regulation 17 distinguishes extension and cancellation.

- [Regulations 15–17 source-to-model note](`source/regulations-15-17-ecsp-procedure-2026-12-24.md`)

Exact-head full CI [51576652986](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51576652986) passed against `5128ae5ff085f6664908faa8e1ea3a1750c38660`. The Act remains incomplete. Next: Regulations 18–20, then 21–31.


## Latest verified execution — Regulations 18–19 (24 December 2026)

Regulation 18 now binds Form 20 requests and Form 21 affidavits to the underlying Form 19 application, including case, application, direction, provider and relief identity. It models confidentiality, requested evidence, the specified filing deadline, court-identified clerk/service details, oath/affirmation, ICMS capture and court submission. Regulation 19 Form 22 is bound to that same application and requires an explicit successful/unsuccessful outcome, with reasons for an unsuccessful result. Both service workflows are joined to Regulation 32 service authority, return and electronic proof.

- [Regulations 18–19 source-to-model note](source/regulations-18-19-ecsp-evidence-outcome-2026-12-24.md)
- [R.3289 subregulation source-unit ledger](source/r3289-subregulation-unit-ledger-2026-12-24.md)

Exact-head full CI [51580676451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51580676451) passed against code head `b51ef47d2969a9a583e34c8e1327515e562eaba9`. The Act remains incomplete. Next: Regulation 20, then 21–22 and 23–31.


## Latest verified execution — Regulation 20 (24 December 2026)

Regulation 20 now has identity-linked joins for Form 23 electronic removal-order service, Form 24 provider challenge filing, Form 25 additional-evidence request/Form 26 affidavit and Form 27 variation/set-aside order service. Form 23's one-hour service maximum and Form 24's fourteen-day challenge period are numeric. Form 25 and Form 27 service use Regulation 32 authority, return and electronic proof; Form 26 is bound to the same request, provider, challenge and case.

- [Regulation 20 source-to-model note](source/regulation-20-removal-challenge-evidence-2026-12-24.md)
- [R.3289 subregulation source-unit ledger](source/r3289-subregulation-unit-ledger-2026-12-24.md)

Exact-head full CI [51583375303](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51583375303) passed against code head `87f192e323b83a4e1454a6058c0d998ea5967c27`. The Act remains incomplete. Next: Regulations 21–22, then 23–31.


## Latest formalisation increment — section 1 harassment threshold scope

The model now represents both plausible readings of the trailing belief-of-harm clause in DVA s 1(1), “harassment”, para (a): applying to both following and loitering, or only to loitering. The prior common-scope reading remains the explicit default pending independent legal interpretation. Candidate source-unit IDs and positive/negative regressions are recorded in [the formalisation note](source/section-1-harassment-belief-clause-scope-2026-12-24.md). Exact-head full CI [51615886231](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51615886231) passed against `255c40e0809781a41fe6b27958f6c0f04e711e27`. U-078 remains open for independent legal interpretation; this is not a whole-Act completion claim.


## Latest source formalisation tranche — sections 2 to 3A

The B1 source-unit register has been reconciled to the enacted 1998 Act and Act 14/2021 Gazette for 41 labelled units plus five component headings across ss 2, 2A, 2B, 3 and 3A. The amendment effects and nested hierarchy are recorded, including the distinction between the Arrangement title and operative heading for s 3A. See [the primary-source reconciliation note](source/b1-primary-source-reconciliation-sections-2-to-3a-2026-12-24.md). The broader A1/B1 audit remains open. Next: ss 4 and 4A.


## Latest source formalisation tranche — sections 4 and 4A

The B1 register now has primary-Gazette and parent-child reconciliation for 49 labelled units plus two component headings across ss 4 and 4A. The audit preserves representative-applicant consent exceptions, the independent child application route, and the distinct judicial, service, notification and repository stages of safety-monitoring notices. See [the reconciliation note](source/b1-primary-source-reconciliation-sections-4-and-4a-2026-12-24.md). Repository capture duties are recorded without presuming commencement or operational readiness of s 6A. Next: ss 5 and 5A.


## Latest source formalisation tranche — sections 5 and 5A

The B1 register now records primary-source version and hierarchy reconciliation for 36 labelled units in s 5 and 11 labelled units in s 5A. The note preserves the historical 2003 s 5(1A) versus the current 2021 whole-section replacement, the cumulative interim-order threshold, the issued-order/no-order branches, separate service-return stages, and s 5A's subpoena, attendance and offence conditions. See [the reconciliation note](source/b1-primary-source-reconciliation-sections-5-and-5a-2026-12-24.md). B2 semantic acceptance remains outstanding. Next: ss 5B and 5C.


## Latest source formalisation tranche — sections 5B and 5C

The B1 register now records primary-source version and hierarchy reconciliation for 63 labelled units in s 5B and 9 labelled units in s 5C. The audit preserves the nested provider-information categories and removal/disablement routes, provider response and court decision stages, notification/list/tariff/cost provisions, distinct offence branches, and s 5C's three separate existing-order and pending-application mechanisms. The s 5C pending-proceedings temporal question remains open. See [the reconciliation note](source/b1-primary-source-reconciliation-sections-5b-and-5c-2026-12-24.md). B2 semantic acceptance remains outstanding. Next: s 6.


## Latest source formalisation tranche — section 6

The B1 register now records primary-source version and hierarchy reconciliation for 42 labelled units in s 6. The audit preserves the two return-date tracks, distinct evidential standards, non-appearance pathways, enacted duplicate paragraph lettering in s 6(3)(b), service recipients, repository capture objects and the qualifications to final-order effect and execution. See [the reconciliation note](source/b1-primary-source-reconciliation-section-6-2026-12-24.md). B2 semantic acceptance remains outstanding. Next: s 7.


## Latest source formalisation tranche — section 7

The B1 register now records primary-source amendment-version and hierarchy reconciliation for 35 labelled units in s 7. The audit preserves Act 14/2021's four targeted operations and the retained subsections, along with the distinct prohibition, additional-condition, monetary-relief, PTSAA enquiry, privacy, child-contact and other-remedies provisions. It also corrects the prior handoff: s 7 contains no express s 6A cross-reference. See [the reconciliation note](source/b1-primary-source-reconciliation-section-7-2026-12-24.md). B2 semantic acceptance remains outstanding. Next: s 8.


## Latest source formalisation tranche — section 8

The B1 register now records primary-source amendment-version and hierarchy reconciliation for 21 labelled units in s 8. The audit preserves the warrant lifecycle, replacement-warrant conditions, SAPS arrest/notice alternatives, four harm-assessment factors, notice evidentiary effect and the separate duty to explain the complainant's right to lay a charge. See [the reconciliation note](source/b1-primary-source-reconciliation-section-8-2026-12-24.md). B2 semantic acceptance remains outstanding. Next: s 9.


## Latest source formalisation tranche — section 9

The B1 source-unit register now records primary-Gazette version and hierarchy reconciliation for all 19 labelled units in s 9. The audit distinguishes the DVA-defined weapon categories and their separate custody, record-referral, return and forfeiture paths from the firearm-specific station-commander fitness process triggered by a final protection order. It also preserves the three alternative forfeiture grounds and the court's discretion. See [the section 9 reconciliation note](source/b1-primary-source-reconciliation-section-9-2026-12-24.md). B2 AR-059–061 remains outstanding; the whole Act is incomplete. Next B1 tranche: s 10.


## Latest substantive formalisation — section 9 forfeiture

Section 9(3)(b) now has a typed decision model joining the item to the same weapon seized, restricting the power to the DVA definition paragraph (b) weapon class, and requiring one of the three statutory grounds if forfeiture is ordered. The low-value limb includes the court opinion and a strict comparison below the currently modelled R200 threshold; the twelve-month and safety limbs remain independent. The court is not compelled to order forfeiture. Boundary and identity regressions have been added. See [the section 9 source and semantic note](source/b1-primary-source-reconciliation-section-9-2026-12-24.md). Exact-head CI was queued for the code commits and remains to be verified. Section 9 and the whole Act remain incomplete.


CI note: the first exact-head run for the new section 9 forfeiture tests failed because the tests used an unavailable `norm_num` tactic; the Lean model modules themselves built. The tests were corrected to `by decide` and rerun in [CI run 51620587027](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51620587027), pending. No success claim is made until completion.


### Section 9 — retention and return semantics

The paragraph (b) weapon workflow now has a typed retention/return decision model. It preserves the identity of the seized item, selects the correct return recipient (respondent or, where the respondent is not the owner, the owner), requires the court-determined retention period to elapse before release, and requires a court order for actual return. Court-imposed conditions must be satisfied. Expiry alone is not treated as authority to return, and no fixed retention period is invented. Positive/negative regressions cover the recipient, timing, court-order, conditions and item-identity boundaries. Exact-head CI remains to be verified; section 9 and the whole Act remain incomplete. See [the section 9 semantic and source note](source/b1-primary-source-reconciliation-section-9-2026-12-24.md).


### Section 9 — weapon identity continuity

A cross-stage identity invariant now links the weapon specified in the seizure order to the item seized, marked, held in custody and later disposed of. The model rejects mismatched identities at the marking and disposition stages; it does not yet claim a complete event/actor/timestamp graph. Regression tests have been added and exact-head CI remains pending. Section 9 remains incomplete. See [the section 9 semantic note](source/b1-primary-source-reconciliation-section-9-2026-12-24.md).


CI correction: the section 9 regression proofs now use local simplification sets rather than classical decide or forward references to later declarations. At code head 76965bcb3271251de4c16f8cc2152ef1470c10f6, exact-head CI run [51622538370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51622538370) has passed the formalisation build stage; model inventory remains in progress. Full CI acceptance is not yet claimed.


Latest CI correction: the wrong-owner regression proof now unfolds its intermediate valid-owner record. Code head 5eeb7e09bf4fb0f87362da65d3505ebe55ee89ec; exact-head CI run [51622924166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51622924166) has passed the formalisation build stage, with model inventory still running. No full CI pass is claimed.


CI acceptance: [run 51622924166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51622924166) passed at exact code head 5eeb7e09bf4fb0f87362da65d3505ebe55ee89ec, including the formalisation build and model inventory. This validates the current section 9 forfeiture, retention/return and identity-chain regressions. Section 9 remains incomplete; the paragraph (a) referral path, s 9(4) FCA interface, B2 and A1 work remain open.


## Latest B1 source tranche — section 1 “child” definition (24 December 2026)

The “child” definition is now validated as one unnumbered s 1(1) definition parent against Act 14/2021 s 2, GG 45824, printed p. 4. Its strict under-18 threshold is preserved; exactly 18 does not qualify. Existing IsChild formalisation and separate s 4(1)(a), s 4(4) and s 7 consumer links are recorded without conflating those operative routes with the definition itself. The source-unit register and exact-collation record are updated. See [the B1 reconciliation note](source/b1-primary-source-reconciliation-section-1-child-2026-12-24.md). No Lean code changed and no CI was run for this documentation-only increment. A1/B1/B2/A5 and independent legal review remain open. Next section 1 definition: “close relationship”.

## Latest B1/B2 increment — section 1 “close relationship” (24 December 2026)

The definition parent and its five enacted paragraph children (a)–(e) are now validated against Act 14/2021 s 2, GG 45824, printed folio 4. The exact wording, terminal “or” and court-evaluative construction are preserved. A model over-constraint requiring all five criteria to be considered was removed; the provisional predicate records at least one considered criterion and the court's conclusion, without requiring positive evidence for every factor. The shared-residence condition remains confined to the s 1(1)(f) domestic-relationship limb and is not imported into the related-person alternative. U-083 reserves the precise legal scope of judicial consideration for independent South African legal review. See [the reconciliation note](source/b1-primary-source-reconciliation-section-1-close-relationship-2026-12-24.md). Exact-head CI is pending; this does not close A1, B1, B2, A5 or the Act.
## Section 1 “coercive behaviour” and “controlling behaviour” — B1/B2 increment (24 December 2026)

The existing Gazette collation is unchanged: both definitions match the enacted Act 14/2021 s 2 text. B1 hierarchy is now validated for the “coercive behaviour” unnumbered parent (two sentence-level alternatives, no fabricated paragraph children) and the “controlling behaviour” parent with four enacted paragraph children (a)–(d). The nested-source register retains the existing locator rows; no new rows were added and the ledger remains 663.

The B2 model now binds each coercive direction to its own lawful-right condition: forced abstention from conduct the complainant has a lawful right to do, or forced action the complainant has a lawful right to abstain from. For controlling behaviour, dependence and subservience are separate alternatives. The four examples following “includes” are represented as optional, potentially multiple mechanisms—not a closed list or a mandatory extra gateway. Regressions cover both coercive routes, missing compulsion/right conditions, both controlling effects, listed examples, and the non-exhaustive/no-effect boundaries.

Source and semantic note: [coercive and controlling behaviour reconciliation](source/b1-primary-source-reconciliation-section-1-coercive-and-controlling-behaviour-2026-12-24.md). Updated B1 register, exact collation, definition coverage matrix and zero-hit use disposition.

The previous close-relationship CI [51645250579](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51645250579) failed only in the executable inventory: two simplification proofs did not unfold CloseRelationshipJudicialAssessment.CriteriaConsidered; the Lean modules compiled. Both proof lists were corrected in commit c6812d93594fe64547bb4912fcc8d769d8dde865. The combined coercive/controlling code head is 9228608eea5013f0dcb057ec193fa199aee3f37c; exact-head CI [51646200231](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51646200231) was in progress at this update. Do not mark the combined increment accepted until the complete model inventory passes.

This closes only the two definition-level B1/B2 increments. It does not complete the 31-new-definition collation, full 52-term A5 consumer audit, A1/A3 gates, or independent legal review.

## Section 1 “communication” — B1 validation and U-084 A5 gap (24 December 2026)

The “communication” definition is validated as one unnumbered s 1(1) parent with no enacted paragraph children. The “includes” examples remain internal to the parent; the express exclusion of electronic communication is preserved. Existing `CommunicationQualification` / `IsDvaCommunication` represents use to impart information or ideas and excludes electronic communication. The exact-text collation remains a match; no Lean predicate change was required in this B1 tranche. Source note: `source/b1-primary-source-reconciliation-section-1-communication-2026-12-24.md`.

The audit exposed U-084: the definition is expressly referred to in harassment, but `HarassmentFacts` currently uses untyped propositions for the communication routes. Paragraphs (c), (d), (h) and (i) require typed communication/electronic-communication evidence, separate alternatives and same-item identity. The existing s 7(1)(gA) typed link does not close the harassment uses. U-084 is recorded in `docs/UNRESOLVED_ISSUES.md`; no false claim of A5 closure is made.

**CI corrections:** the close-relationship proof-only correction passed exact-head CI [51645893409](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51645893409). The combined code run [51646200231](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51646200231) failed because a Verification update truncated the file after an earlier namespace terminator; the complete file was restored from the prior c6812d93594fe64547bb4912fcc8d769d8dde865 version before appending the new tests. The subsequent run [51646521112](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51646521112) then identified one incorrectly positive no-effect controlling-behaviour regression; its polarity was corrected in commit ba2bc2a85de367ae97059047844cc082e3c26d9b. Exact-head CI [51646792517](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51646792517) targets that corrected code head and was queued at this update. Acceptance remains pending the complete model inventory.

This increment validates the communication B1 parent and opens a specific A5 consumer task; it does not complete the 31-new-definition collation, the full 52-term consumer audit, A1/A3 or independent legal review.

## U-084 — typed communication evidence in harassment (24 December 2026)

The section 1 “communication” B1 parent is validated. Its four identified harassment consumers now have typed evidence and same-item identity joins. Paragraph (c) preserves the separate repeated sending/delivery and leaving-for-discovery communication alternatives, with package/other-object routes separate. Paragraph (d) distinguishes non-electronic communication from electronic communication for unauthorised access. Paragraph (h) preserves electronic disclosure to the complainant OR causing receipt of a non-electronic communication. Paragraph (i) preserves electronic disclosure to another person OR making a non-electronic communication available. Regressions cover each alternative, wrong class, missing evidence and identity mismatch.

The earlier CI attempts failed because the regression simplification sets did not unfold the new typed qualification predicates. The proof lists were corrected at code head f0024a42b079b4cb1e3005c1ac5131c08371632c. Exact-head CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) was queued at this update. Do not close U-084 until the full model inventory passes.


**U-084 acceptance:** exact-head CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) passed at code head `f0024a42b079b4cb1e3005c1ac5131c08371632c`, including full executable model inventory. The typed communication/event evidence and identity joins for harassment paragraphs (c), (d), (h) and (i) are accepted. U-084 is resolved for this bounded tranche; the complete harassment audit and A5 remain open.

## Section 1 “complainant” — B1 validation (24 December 2026)

The “complainant” definition is validated as one unnumbered s 1(1) parent with no enacted paragraph children. Its child-in-care phrase remains internal to the parent. The historical definition ledger confirms exact wording retained between the original Act (GG 19537, p. 2) and Act 14/2021 s 2 (GG 45824, p. 6). Existing model work already age-qualifies the child-in-care extension and binds the s 4(1) applicant to the assessed complainant identity. No Lean code changed in this B1 tranche. Source note: `source/b1-primary-source-reconciliation-section-1-complainant-2026-12-24.md`.

The audit also opened U-085: `ComplainantDefinitionAssessment` receives an abstract `DomesticRelationship` route record but does not itself consume the route-specific facts in `DomesticRelationshipEvidence` / `DomesticRelationshipEstablished`. The close-relationship-and-shared-residence route may therefore be supplied without its court-assessment and residence conditions unless an upstream prequalification contract is intended. U-085 requires that contract to be made explicit or the evidence to be linked. The existing child-in-care model and s 4 link remain accepted within their bounded scope; this issue does not reopen the exact complainant wording.


## Evidence-backed complainant and respondent relationship routes — 24 December 2026

The section 4(1) complainant link now requires route-specific DomesticRelationshipEvidence, same complainant/respondent identities and an exact match between the abstract route label and one of the six statutory s 1(1)(a)–(f) routes. The close-relationship route retains the court assessment, shared/formerly-shared residence, qualifying residence and same-party residence relation. The adjacent respondent definition now has RespondentDefinitionRelationshipLink with the same evidence-backed route contract. Regressions cover all six route mappings and positive evidence limbs, missing close-route conditions, and complainant/respondent identity mismatch. Run [51650628753](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650628753) compiled but exposed four unfinished simp goals; the proof lists were corrected at code head `83f370734b3e3d0d7d2e1ed8812ed1bc47c79cf2`. Exact-head CI [51650965786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650965786) passed full Lean build; executable model inventory is still running. U-085 remains open pending full CI acceptance. U-086 tracks the distinct third-party actor outsider-status evidence gap.


**U-085 acceptance — 24 December 2026:** exact-head full CI [51650965786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650965786) passed against code head `83f370734b3e3d0d7d2e1ed8812ed1bc47c79cf2`, including full Lean build and executable model inventory. The s 4(1) complainant consumer now requires same-party, route-matched domestic-relationship evidence across all six statutory routes. The adjacent respondent definition has the corresponding evidence-backed relationship link. U-085 is resolved for this bounded scope; U-086 remains open for third-party actor outsider-status evidence.


**Verification correction (25 December 2026):** workflow 51675242674 failed in executable inventory after the Lean build succeeded; its log identified two malformed tactic-proof blocks in the new section 6 projection theorems. Corrected in code commit `c1b62083e1c1bb651caaece514ba234387de0f83`. Exact-head workflow [51675417813](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675417813) is pending. The earlier run is not acceptance evidence.

## Latest reporting formalisation increment — sections 2A–2B (25 December 2026)

Two further links are implemented on `main`: section 2A's functionary reporter identity is bound to a qualification satisfying the section 1 functionary definition; section 2B's residual adult reporter is bound to the same reporter identity and an age of at least 18. Regressions cover wrong identities and an under-age reporter. Implementation record: [section 2A–2B reporter qualification](source/section-2a-2b-reporter-qualification-2026-12-25.md). Exact-head CI for code head `30fded1e769aeda2891b754697da4a678d790a5c` is [run 51675816001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675816001), currently queued; acceptance is withheld pending every stage.

**CI correction:** run 51675816001 failed in executable inventory because `WholeAct.lean` still consumed the former s 2A link field names. The whole-Act consumers were reconciled to the canonical identity-linked structure in `272e3a629ec7d96fae31029032149c3d313d5aa1`. Corrected exact-head run [51676005079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676005079) is queued. The tranche is not accepted yet.

## Section 2A–2B reporter identity and consequence-path increment — 25 December 2026

The next reporting increment completes two additional bounded tasks:

- Section 2A consumer reconciliation: Verification.lean now uses the canonical facts, reporterIdentity and reporterQualification fields. The stale verification fixture and obsolete coherence predicate were removed; occupational-route consumers now refer to the qualification actually carried by the link.
- Section 2B identity continuity: Section2BReportingProtectionAdultReporterLink binds the good-faith protection/confidentiality record to the same identified adult reporter and the age ≥18 witness. Section2BFailureOffenceIdentityLink binds the s 2B(4) offence-condition model to that same identified adult reporter.

Regressions cover valid protection and offence paths, wrong reporter identity, and age 17 in both consequence paths. The offence predicate remains a model of statutory conditions, not a criminal finding. Exact-head workflow [51676394246](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676394246) for code head 0150674cf111d196c227ce48c0dd235c0a9bc3c2 is queued. Acceptance is withheld until the executable model inventory passes. The earlier run 51676005079 failed in verification fixtures and is not acceptance evidence.


**Verification correction — 25 December 2026:** workflow 51676394246 passed the full Lean build but failed while compiling Verification.lean. Four section 4 representative tests had been mechanically changed to use the section 2A reporterQualification field, although their nested Section4RepresentativeFunctionaryDefinitionLink retains its own qualification field. Corrected only those section 4 consumers in commit 114504e8da4090e66c227ce48c0dd235c0a9bc3c2. Corrected exact-head workflow [51676576954](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676576954) is running. Do not accept until executable inventory succeeds.


## Section 2A further-services and section 2B recipient-stage increment — 25 December 2026

Two additional bounded tasks are now implemented. Section 2A(2)(c) further-services/referral records carry report and functionary identity keys and are linked to the originating compliant, risk-assessed report; regressions reject a service record attached to a different report. Section 2B(1)–(2) now has an end-to-end regression demonstrating independently qualified initial social-worker and prescribed-submission SAPS-member recipients with distinct identities, plus a mismatched initial-recipient negative test. This deliberately does not impose a same-person condition across the two statutory stages.

Code commits: `e9c5a2feadd5428b3930a44441626c2d0e87362f` (Reporting) and `eb637f98db3bf00e6b8baeefcf1f1f68947945d1` (Verification). The preceding section 2A/2B reporter/protection/offence tranche passed exact-head CI [51676576954](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676576954), including executable inventory. New exact-head CI for the current code is pending; acceptance withheld until all checks pass.


**Exact-head CI checkpoint:** workflow [51677340679](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677340679) for code head `eb637f98db3bf00e6b8baeefcf1f1f68947945d1` has passed whitespace validation, proof-hole scan, Lake workspace resolution and full Lean build. The executable model inventory is still running; the tranche is not yet accepted.


## Section 1 definition-to-report continuity — 25 December 2026

Added incident and complainant identity fields to the section 2A and section 2B report facts. Added `Section2AReportDefinitionLink` and `Section2BReportDefinitionLink`, each requiring the relevant reporting route to be compliant, the section 1 domestic-violence definition to qualify, and the report's incident and complainant identities to match the classification's incident and target. Regression coverage includes valid s 2A and s 2B joins, wrong incident, wrong complainant, and a s 2A definition failing the separate harm/reasonable-belief threshold. This joins a report to the definition evidence it references; it does not turn a report into a judicial finding. Code commits: `520acd2d418302f121888b4e3dd89613007c9580` and `eca78df44f301f3a8576472fadd4e2729b358fa0`. The preceding increment passed exact-head workflow [51677340679](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677340679). No workflow run is yet returned for this newer code head; acceptance withheld pending exact-head CI.


**Exact-head CI:** workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) is queued for the updated `main` head. The current section 1–2 report-definition increment remains unaccepted pending all checks, including executable model inventory.


**CI correction:** initial workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) built the base module but failed while compiling `Reporting.lean`: the new s 2B link had been placed before `Section2BReportFacts` and `Section2BCompliant` were declared. Moved the s 2B link block after those declarations in commit `495179ae33f1151852664bff8f64c28653869e06`. A subsequent exact-head workflow [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) has passed the full Lean build; executable inventory is running. Acceptance remains withheld pending its success.


**CI status correction:** run [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) also checked out the pre-relocation source and failed in executable inventory with the same declaration-order error (`Section2BCompliant` referenced before declaration). The source relocation is in commit `495179ae33f1151852664bff8f64c28653869e06`. Corrected-head workflow [51678117508](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678117508), triggered after that correction, is queued. Acceptance remains withheld pending this run's full success.


## Protected complainant qualification — sections 1, 2A and 2B (25 December 2026)

Added `VulnerableComplainantQualification` and report links for both s 2A and s 2B. The child route uses the Act's under-18 threshold; disability requires evidence of a moderate-to-severe limitation; older-person status is supplied through an explicit qualification under the Older Persons Act, without inventing an age threshold. The report's protected-class label, complainant identity and section 1 definition target must all identify the same qualified person. Regressions cover all three qualifying categories, age 18 rejection, insufficient disability limitation, failed imported older-person qualification, s 2A positive and identity mismatch, and s 2B positive and class mismatch. Code head `1c9f61f235b2405c5514d305edefffa885b99163`; exact-head CI pending. Previous report-definition increment passed workflow [51678117508](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678117508), including model inventory.


**CI correction record:** workflow [51678589072](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678589072) passed the Lean build but failed executable inventory because the new s 2B protected-complainant predicate preceded the s 2B report-definition predicate it consumes. Relocated that block after the s 2B report-definition declaration in commit `cb4c79ef1918a09642326dcbf2b3a19309a16f52`. Exact-head CI for the corrected source is pending; do not treat the earlier build as acceptance.


**Second CI correction record:** corrected-head workflow [51678734363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678734363) built the project but executable inventory found an orphaned section 2B documentation comment left at the old insertion point after relocating the declaration. Removed that orphan in commit `36b7edf12e7955b3ba4d1ea71804c22e04ddb21e`. The actual s 2B protected-person predicate is now after its s 2B report-definition dependency. Exact-head CI for this cleanup is pending; acceptance remains withheld.


## Latest reporting formalisation checkpoint — 25 December 2026

The section 2A occupational reporter is linked to an evidence-backed section 1 functionary qualification; section 2B separately links the adult reporter, protected complainant and each recipient stage without imposing unsupported cross-person identity conditions. The protected-person qualification and declaration-order corrections passed exact-head CI, including executable model inventory, in [workflow 51678849950](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678849950).

Implementation detail and remaining limits: [section 2A–2B occupational and identity safeguards](source/section-2a-2b-occupational-and-identity-safeguards-2026-12-25.md). This is a bounded reporting increment, not a claim that the Act is fully formalised or that A1, A3 or independent legal review is complete.

**Section 3(3) actor continuity:** the non-SAPS assistance event is now linked to the same peace officer's qualifying section 3(1) or 3(2) arrest-route event, with an explicit same-identity condition and a mismatch regression. Exact-head CI is pending. See `source/section-3-assistance-arrest-actor-continuity-2026-12-25.md`.

**Section 3A evidence gate:** the entry suspicion and any force-necessity assessment now require a supported evidential basis; unsupported assertions are rejected by regression tests. Exact-head CI is pending. See `source/section-3a-supported-evidence-gate-2026-12-25.md`.


**Section 3A / National Instruction 7/1999 topic 10(2) audit:** the formalisation now has constructive examples showing why the Act's physical-violence offence condition and supported-evidence gateway must not be collapsed into the Instruction's broader "element of violence" and member-suspicion wording. The counterexamples preserve the source boundary rather than treating the Instruction as an amendment to the Act. See `source/section-3a-national-instruction-divergence-2026-12-25.md`. Exact-head CI is pending; the Section 3A increment is not yet accepted.


**Section 3A regression expansion:** positive force-use is now exercised alongside unsupported-basis rejection and the no-force boundary. The National Instruction comparison also has concrete counterexamples for the different offence class and evidential-support gates. Exact-head CI [51682001245](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51682001245) is queued; this tranche is not accepted until the full executable inventory passes.


## Latest A5 definition-use increment — section 1 “court” definition consumed by section 5C (25 December 2026)

`Section5CCourtDefinitionLink` connects all three s 5C court functions to the same application court and the section 1 DVA-court qualification, only when each corresponding event is activated. Positive and negative regressions cover qualified/non-Magistrates' courts, wrong-court attribution and the no-trigger boundary. Source note: [section 5C court-definition link](source/section-1-court-definition-section-5c-existing-orders-link-2026-12-25.md). Code head `ebb057e9126471f9ee3b3cf6640a58ae83a175c8`; exact-head CI pending. A5 remains partial.


## Latest section 6 increments — 25 December 2026

The s 1 “court” definition is now linked to the three mandatory final-order routes in s 6(1), (1A) and (4), preserving their distinct prima facie and balance-of-probabilities thresholds. Separately, s 6(2A)(b)'s discharge predicate was corrected so the court may discharge after the complainant's non-appearance but is not compelled to do so. Source notes: [section 6 court-definition link](source/section-1-court-definition-section-6-final-order-link-2026-12-25.md) and [discretionary discharge correction](source/section-6-2a-discretionary-discharge-correction-2026-12-25.md). Combined code head `e180623560b7bc69c45290f1b7667b7beb94ca0c`; exact-head CI pending. Neither increment closes section 6 or A5.


**Section 6 court-use extension:** the section 1 court qualification now covers the activated s 6(2), (2A), (2B) and (3)(b) court powers in addition to the mandatory final-order routes in (1), (1A) and (4). Qualification is event-conditional, and s 6(5)–(6) administrative duties remain distinct. Expanded code head `eb55176700a621422919bcd640ecc62f3cdfb0b0`; exact-head CI pending.


**Section 7 court-definition consumer:** the section 1 DVA-court qualification now applies to s 7(1) prohibition terms and the exercised s 7(2) additional-condition, weapon-seizure and peace-officer-accompaniment powers. Discretionary powers remain optional and retain their separate necessity and actor/item requirements. Source: [section 7 court-definition link](source/section-1-court-definition-section-7-order-powers-link-2026-12-25.md). Code head `0763c8b5c4ca4ec6a96f2896965df8c8259a5149`; exact-head CI pending.


**Section 8(1) court-definition consumer:** the s 1 DVA-court qualification is now joined to the court issuing the underlying protection order and the court making the warrant authorisation/suspension order. It activates only when a s 5(2) or s 6 order has issued; the prescribed-form and suspension conditions remain distinct. Source: [section 8 court-definition link](source/section-1-court-definition-section-8-warrant-link-2026-12-25.md). Code head `18a29631d45da9b3635c15695227812640f092cb`; exact-head CI pending.


**Section 9 court-definition consumer:** s 9(1) seizure, the other-weapon court-determined custody period and court-ordered return are now linked to the section 1 DVA-court qualification. Existing evidence, weapon-class, retention and return conditions are preserved. Source: [section 9 court-definition link](source/section-1-court-definition-section-9-seizure-return-link-2026-12-25.md). Code head `fdb3d62d27d9795148f1541ac836620563b8da0c`; exact-head CI pending.


## Combined formalisation verification — 25 December 2026

<badge color="success">Full CI passed</badge> Code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed [workflow 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876), including the executable model inventory. The verified batch includes the bounded section 3A evidence-support and National Instruction divergence tests, court-definition links across sections 5C–9, and the section 6 discretionary-discharge correction. These are bounded increments; the DVA formalisation and A5/source/legal-review gates remain open.


**Section 10(1)(a) court-definition consumer:** the court holding the final s 6 order and receiving written notice is now linked to the section 1 DVA-court qualification. The existing applicant, order and notice-recipient identity checks are preserved. Source: [section 10 court-definition link](source/section-1-court-definition-section-10-application-link-2026-12-25.md). Code head `d60f8d202eb93dc7b07eb5c04fd47b5ce7ceb818`; exact-head CI queued.


**Section 11(1)(a) court-definition consumer:** discretionary permission for an otherwise unlisted attendee and interests-of-justice exclusion now require a court satisfying the section 1 DVA-court definition. Enumerated attendee classes remain independent of that discretionary gate. Source: [section 11 attendance court-definition link](source/section-1-court-definition-section-11-attendance-link-2026-12-25.md). Code head `29790f84a120e7b3559e5b6e865f0d195e92a121`; exact-head CI pending.


**Section 10(1)(a) link verified:** exact-head CI [51684261580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684261580) passed, including the executable model inventory. The s 10(1)(a) court-definition link is accepted; s 10 remains partial.


**Section 11(1)(a) attendance link verified:** exact-head full CI [51684514577](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684514577) passed, including the executable model inventory. The discretionary permission/exclusion link is accepted; s 11 remains partial.


**Respondent definition consumer:** the section 1 respondent assessment is now bound to an actually issued interim or final protection order for the same complainant/respondent pair. An application or allegation alone does not activate the defined status. Source: [respondent issued-order link](source/section-1-respondent-definition-issued-order-link-2026-12-25.md). Code head `510e145c5233b70ca944efa858fe4474f8d3b2c4`; exact-head CI pending.


**Respondent definition link verified:** exact-head full CI [51685214684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51685214684) passed, including the executable model inventory. The link now binds the same respondent and complainant to an actually issued interim or final protection order. Wider A5 review remains open.


**Section 12 versioned court-definition consumer:** the original and amended territorial-jurisdiction rules are now linked to a qualified DVA Magistrates' Court for the same district. The pre-2023 exclusion of study and post-commencement study gateway remain distinct. Source: [section 12 versioned court-definition link](source/section-1-court-definition-section-12-versioned-jurisdiction-link-2026-12-25.md). Code head `8ab59e23a948434ebb5e68cfc4175fe6624cf9c4`; exact-head CI pending.


**Section 15 court-definition consumers:** exercised discretionary costs under s 15(1) and mandatory respondent costs under s 15(2) are now linked to the defined DVA court. The mandatory route binds the final-order and costs-order court identities; existing party-target and cost-head rules remain. Source: [section 15 costs court-definition link](source/section-1-court-definition-section-15-costs-link-2026-12-25.md). Code head `4f6b1c5c31a83abd60cb1d693bfda8caed1c2391`; exact-head CI pending.


**Section 17(1)(a) offence linkage:** the s 7 contravention offence now requires continuity to an issued protection order, the included term, and the same respondent and breach identities. This does not resolve criminal proof or the remaining s 7 semantic work. Source: [section 17(1)(a) order-term link](source/section-17-1-a-issued-order-term-breach-link-2026-12-25.md). Code head `046e69a6b1ffe06f2b80e4a6b2f92bbb541e97ac`; exact-head CI pending.


**Section 17(1)(b)–(c) offence links:** identity-revealing publication is now bound to the same section 11 publication and affected party; failure to comply with a publication direction is bound to the same issued direction and qualified court, with the pre/post-14 April 2023 scope preserved. Source: [section 17(1)(b)–(c) links](source/section-17-1-b-c-section-11-publication-direction-links-2026-12-25.md). Code head `dae4359c62dbbdf4de920ed420eaade3045c6ebb`; exact-head full CI [51687464001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687464001) passed, including executable model inventory.


**Section 17(1)(d) affidavit link:** the false-statement offence's s 8(4)(a) affidavit route is now bound to the same affidavit presented with the warrant and to the complainant who made it. Material falsity and wilfulness remain cumulative; the declaration alternative is separate. Source: [section 17(1)(d) affidavit link](source/section-17-1-d-section-8-affidavit-identity-link-2026-12-25.md). Code head `314e56d903f939761ea23a91aead63d1b1746935`; exact-head CI queued.


**Section 17(1)(d) declaration link:** the declaration alternative is now bound to the same DVA application and declarant and remains gated to conduct on or after 3 April 2024. The s 8(4)(a) affidavit route is separately linked to the affidavit presented with the warrant. Source: [declaration/application identity link](source/section-17-1-d-declaration-application-identity-link-2026-12-25.md). Combined code head `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`; exact-head CI pending.

## Latest A5 increment — section 1 capture definition consumed by section 5(3)(c) (25 December 2026)

The interim-order capture duty now uses the actual defined capture predicate, bound to the same order document and responsible clerk. The model requires the integrated repository, prescribed manner, prescribed format and storage, and activates only when an interim order is issued. Positive and negative regressions cover document/actor mismatch, missing format and the no-order boundary. Source note: [section 1 capture definition → section 5 order link](source/section-1-capture-definition-section-5-order-link-2026-12-25.md). Code head d3d058ed0960c9ea6f519c71dac9ca6cbfbea424 CI [51689552942](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689552942) passed; the documentation-head run [51689572127](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689572127) was queued. A5 and the whole Act remain incomplete.

## Latest A5 increment — section 1 capture definition consumed by section 5(5)(b) (25 December 2026)

The clerk's capture of the respondent's written notice on the anticipated-return-date route is now linked to the same notice document and the defined capture requirements. The 24-hour minimum and notice to both complainant and court remain distinct conditions; the ordinary ten-day route does not require this capture event. Positive and negative regressions cover document/actor mismatch, missing prescribed manner and the no-capture boundary. Source note: [section 1 capture definition → section 5(5)(b) notice link](source/section-1-capture-definition-section-5-5b-notice-link-2026-12-25.md). Exact-head full CI pending. U-082 and A5 remain open.

## Latest A5 increment — section 1 capture definition consumed by section 5(4)(c) (25 December 2026)

The clerk's capture of the return of service on the no-interim-order route is now bound to the same section 5 event and return document under the defined capture requirements. The interim-order route does not acquire this duty. Positive and negative regressions cover wrong-document identity, missing format and the no-capture boundary. Source note: [section 1 capture definition → section 5(4)(c) service-return link](source/section-1-capture-definition-section-5-4c-service-return-link-2026-12-25.md). Exact-head full CI pending. U-082 and A5 remain open.

## A5 increment — section 5 capture consumers verified (25 December 2026)

The three distinct section 5 capture events are now linked to the defined capture term: s 5(3)(c) interim-order capture, s 5(4)(c) no-interim service-return capture, and s 5(5)(b) anticipated-return notice capture. Exact-head full CI passed in runs [51689552942](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689552942), [51690043788](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51690043788) and [51689929455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689929455). The identified model consumer layer for ss 4, 4A, 5 and 6 is now implemented. U-082 remains open for real-world inventory completeness, evidence provenance and s 6A commencement/operability evidence.

## Section 18B(2)(e) functionary-duty proof correction — 25 December 2026

The first exact-head build of the new Section18BFunctionaryDuty-to-Section2AReport link succeeded, but the executable model inventory exposed a theorem proof that did not project the nine conjuncts of Section2ACompliant into the duty-specific goals. The proof now destructures the established statutory conjunction once and discharges each constructor case from its corresponding fact. No duty has been added or removed; the optional further-services limb remains outside the mandatory list. Exact-head full CI pending.

## Section 18B shelter/duty inventory regression repair — 25 December 2026

The first shelter-scope CI attempt exposed two verification-fixture issues, not a defect in the shelter predicates: the newly expanded positive shelter test retained the tail of the replaced aggregate test's old proof script, and the functionary-duty fixture theorem used `rfl` where list coverage required unfolding the inventory definition. The orphaned proof tail is removed and the duty-coverage theorem now unfolds the exact required list. The substantive model and regression cases are unchanged. Exact-head full CI pending.

## Section 18B shelter proof projection refinement — 25 December 2026

The next executable-inventory run isolated the remaining shelter proof issue: the service-scope predicates were not being reduced by the broad integrated `simp` calls. A named, independently proved shelter-governance theorem now discharges the concrete service-scope fixture by computation and is registered as a simplification theorem for the integrated directive tests. The direct shelter negative tests continue to unfold the predicates and test missing/orphaned requirements. Exact-head full CI pending.

## Section 18B shelter literal-fixture simp correction — 25 December 2026

The inventory expands the operational-content fixture to a literal shelter-governance record before simplification, so a simp theorem stated only for the fixture projection did not match the residual goal. The regression now proves and registers the exact literal record as a simp theorem, then derives the projection theorem from it. This preserves the model and makes the integrated proof's reduction path explicit. Exact-head full CI pending.

## Section 18B shelter simplifier declaration-order correction — 25 December 2026

The literal shelter-governance simp theorem was correct but declared after the integrated operational-content example that needed it. Lean processes declarations sequentially, so it was unavailable to that earlier proof. The theorem and its projection lemma are now placed immediately after the fixture and before the integrated inventory examples. No predicates or tests were weakened. Exact-head full CI pending.

## Section 18B integrated proof projection completion — 25 December 2026

The latest inventory identified two further proof-maintenance points: the literal shelter fixture theorem needed to be explicitly supplied to the integrated simplifier after record reduction, and the public-education projection theorem still exposed the pre-SAPS-coverage conjunction. The integrated simp calls now include the exact literal shelter theorem, and the projection theorem includes the new SAPS duty coverage conjunct. No statutory predicate was relaxed. Exact-head full CI pending.

## Section 18B shelter fixture comment cleanup — 25 December 2026

The declaration move left behind the old documentation comment at the former theorem location. It is removed so the risk-assessment regression comment attaches to its example normally. This is a syntax/documentation cleanup only. Exact-head full CI pending.

## Section 18B(3) discipline record-shape correction — 25 December 2026

The first disciplinary-route CI run exposed a record-shape omission: the operational-content field still referenced the former `Section18BDiscipline` record, while the new completeness predicate accepted a bare route list. The model now retains a typed `Section18BDiscipline` wrapper containing the route list, and the direct regression fixtures use that same record shape. This preserves the intended semantics and resolves downstream record-update typing. Exact-head full CI pending.

## Section 18B(3) disciplinary route proof migration — 25 December 2026

The route-record wrapper is now in place. The first follow-up inventory identified residual verification fixtures from the former two-field structure and a finite-list membership goal not reduced by the prior simp set. The full-directive negative fixture now supplies the typed functionary/person routes; integrated proof lists explicitly unfold the required actor-class inventory, and the positive route proof evaluates the finite record. No disciplinary requirement was removed. Exact-head full CI pending.

## Section 18A(3) — defined clerk disciplinary class (25 December 2026)

The s 18A(3) disciplinary class is now linked by exact equivalence to the DVA's defined clerk-of-the-court predicate, including the qualifying assistant-clerk alternative. The class link is distinct from any finding that a clerk failed to comply. No sanction or disciplinary procedure is invented; adequacy remains an open-textured statutory evaluation. Positive and negative regressions added. Exact-head full CI pending. Source: `source/section-18a-3-defined-clerk-discipline-class-2026-12-25.md`.

## Section 18A(4) — amendment/withdrawal procedure (25 December 2026)

The model now requires any actual amendment or withdrawal event to follow the original s 18A issuance route: Director-General issuance, Gazette publication, Ministerial submission to Parliament, and submission before taking effect. Officeholder identity may change; the procedural sequence is compared. A no-change path is explicit. Positive/negative regressions cover pre-effect submission and missing change evidence. Exact-head full CI pending. The construction of "in like manner" remains subject to independent legal review. Source: `source/section-18a-4-amendment-withdrawal-like-manner-2026-12-25.md`.

## Section 18B shelter coverage predicate refinement (25 December 2026)

The first identity-linked implementation used proposition-level list membership inside Boolean list folds; Lean could not synthesize the required decidability for the record expressions. The coverage predicates now use explicit Boolean pairwise identity comparisons using Nat equality with List.any/List.all. The substantive contract is unchanged: every standard and minimum-condition record must correspond to a declared shelter/scope pair, and every declared pair must have at least one record of each kind. Additional regressions reject cross-shelter substitution and orphan standards, alongside the existing missing-record, mismatched-scope, unspecified-content and non-designated-shelter cases. Exact-head full CI pending.

## Section 17(1)(a) — typed s 7 order-term and breach-event continuity (25 December 2026)

The s 17(1)(a) offence route now uses a typed `Section7OrderTermRecord` and separately identified `Section7OrderBreachEvent`. The term-source enum distinguishes s 7(1), (2), (3), (4), (4A), (5), (6) and (7)(b); s 7(7)(a) is correctly excluded as a no-refusal rule. The issued order, included term, respondent, alleged breach-event identity and actual conduct-to-term finding must correlate. Positive regressions include both a s 7(1) prohibition and a s 7(2) additional-condition/recommendation term. Negative cases reject missing issuance/inclusion and mismatched order, term, respondent, event identity or contravention finding. Underlying term validity remains governed by the separate s 7 rules; common-law fault, evidential admissibility, proof standards and defences remain open. **Accepted:** exact-head full CI [51756903424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756903424) passed for code head `a39f3ab9f60f690b592b49c4ef4674d3051ec87a`, including the full Lean build and executable model inventory. Source: `source/section-17-1-a-typed-order-term-breach-event-link-2026-12-25.md`.

## Latest formalisation increment — section 17(1)(d) declaration occurrence evidence (25 December 2026)

The amended declaration route now requires evidence that a declaration was actually made, in addition to its identity, the linked DVA application and declarant, the Act 15 commencement boundary, material falsity and wilfulness. A negative regression rejects metadata-only records with no declaration event. **Accepted:** exact-head full CI [51757616235](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51757616235) passed at code head `e7530775724862d1da27ff1392d2f85b02c4ea58`, including the full Lean build and executable model inventory. See `source/section-17-1-d-declaration-occurrence-evidence-2026-12-25.md`.

## Section 17(2) — witness offence commencement overlay (25 December 2026)

The s 17(2) wrapper now carries the 14 April 2023 commencement gate while retaining the complete s 5A(3) predicate (subpoena or warning plus an enumerated failure). Positive and pre-commencement negative regressions added. Exact-head CI pending; source note: `source/section-17-2-witness-offence-commencement-2026-12-25.md`.

## Section 17(2)–(4) — inserted offence commencement overlays (25 December 2026)

The section 17(2), (3) and (4) wrappers now each require conduct on or after 14 April 2023 while preserving the complete underlying s 5A(3), s 5B(11)(a)–(d), and s 2B(4) offence predicates. Positive commencement-day and negative pre-commencement regressions added. Exact-head CI pending; see `source/section-17-2-to-4-commencement-overlays-2026-12-25.md`.

## Section 17(1)(b)–(c) — identified publication and court-direction breach events (25 December 2026)

The s 17(1)(b) model now uses `Section17IdentityPublicationEvent`, binding the alleged event, publication identity and affected party to the versioned s 11 publication facts. It also requires the generic offence facts to agree with the event on identity-revealing capacity and actual occurrence. The s 17(1)(c) model now uses `Section17CourtDirectionBreachEvent`, binding the alleged breach event to the same issued direction and court, and correlating actual non-compliance with the offence facts. The pre-/post-14-April-2023 direction-scope boundary and DVA court qualification remain intact. Positive and negative regressions cover event, publication, party, direction and court mismatches, non-occurrence, unissued directions and absent non-compliance. **Accepted:** exact-head full CI [51757811280](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51757811280) passed for code head `b37b158c61ca6e03894da110fb2c7706f62826b2`, including the full Lean build and executable model inventory. Common-law fault, evidential admissibility, proof standards and defences remain open. Source: `source/section-17-1-b-c-identified-publication-and-direction-events-2026-12-25.md`.

The first build exposed a declaration-order issue in the shared commencement helper; the helper has been moved before the wrappers that consume it. No statutory condition was changed. Corrected exact-head CI pending.

The second compile exposed that the date definitions themselves remained below the wrappers after the first move. They have now been moved ahead of the shared gate and all consumers; exact-head verification pending.

The first exact-head build of the appended regression block compiled the offence model but failed in Verification because the tests had been appended outside the `DomesticViolenceAct` namespace. Reopened the correct namespace around the block; exact-head CI pending.

The versioned s 17(3) and s 17(4) wrappers now also have projection theorems exposing the complete incorporated s 5B(11) and s 2B(4) predicates. Exact-head CI pending.

A stronger s 17(3) interface now joins commencement, the complete s 5B offence facts and provider/employee actor identity; regressions reject an employer identity substituted for an employee. Exact-head CI pending.

A declaration-order issue in the identity-complete s 17(3) wrapper was corrected by placing it after its actor-route dependency. Exact-head CI pending.

The s 17(3) actor-complete route now proves that its actor-specific penalty profile is selected from the same actor class as the underlying offence. Exact-head CI pending.

Added a positive employee-identity regression confirming that a distinct employee identity linked to the employer selects the employee penalty profile. Exact-head CI pending.


## Verification milestone — identity-complete s 17(3) core accepted

Exact-head full CI [51759408652](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759408652) passed for code head `7821e75b064ca48914f3d93ada2e5b76f09f0988`, including the full Lean build and executable model inventory. This accepts the shared s 17(2)–(4) commencement wrappers, the s 17(3) actor-route composition, and the theorem that penalty selection follows the offence actor class. A further positive employee-profile regression was added afterwards; its exact-head run remains pending and will be recorded separately.


## Employee-branch verification — accepted

Exact-head full CI [51759596207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759596207) passed for code head `f2ef9dd14a2a6bd9cce93fd20c7c110369daa4ce`, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. The accepted s 17(3) actor-complete tranche now covers a positive provider route, a positive employee route with distinct employee/provider identities and the employee penalty profile, and a negative employee/provider identity substitution.
Added an offence-class/conviction-history selector for section 17(1), with regressions confirming the distinct paragraph (a) five-/ten-year bands and the shared paragraphs (b)–(d) two-/four-year bands. Exact-head CI pending.

A Lean block-comment delimiter in the new penalty-selector documentation was corrected; no model semantics changed. Corrected exact-head CI pending.

A second Lean comment-delimiter collision in the new regression descriptions was corrected; the penalty selector and expected values are unchanged. Corrected exact-head CI pending.


## Section 17(1) penalty selector verification — accepted

Exact-head full CI [51760269322](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760269322) passed for code head `c31b3652fbdf104b4840f074db2ee3d48b0398a2`, including the full Lean build and executable model inventory. This accepts the offence-class/conviction-history penalty selector and regressions for all four s 17(1) offence classes across first and repeat convictions.


## B2 reporting-protection identity composition — 25 December 2026

The s 2A(3) protection route is now composed with the same identified section 1 functionary and report record used by s 2A(2). The s 2B(3) protection and s 2B(4) offence routes are now composed over the same report facts and qualified adult reporter. This closes the two declaration-level partial mappings (AR-004 and AR-006) in the 93-row B2 crosswalk. Exact-head CI pending; see `source/section-2a-2b-reporting-protection-identity-composition-2026-12-25.md`.


## Reporting-protection composition verification — accepted

Exact-head full CI [51760592626](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760592626) passed for code head `2a9fec9c27912fafb7c5f54d5f00bbf0ff124c61`, including the full Lean build and executable model inventory. This accepts the s 2A functionary/report/protection composition and the s 2B same-report/adult-reporter/protection/offence composition, with regressions rejecting reporter-identity mismatches.

Section 17(4) now also has an identity-complete route: the s 2B(4) failure, the 14 April 2023 commencement gate and the qualified adult reporter identity are joined in one record. Regressions reject identity mismatch and an under-18 reporter. Exact-head CI pending.

Section 17(2) now has an identity-complete witness route: the charged person must match both the subpoena/warning subject and the failure-event subject. Mismatch regressions added; exact-head CI pending.


## Section 17(4) adult-reporter identity route — accepted

Exact-head full CI [51761330427](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761330427) passed for code head `7d89cb1a07a09a66721bf9ee3197328ee0c40d85`, including the full Lean build and executable model inventory. The s 17(4) identity-complete route therefore has accepted positive same-identity, identity-mismatch and under-18 reporter regressions.

Sections 17(1)(b) and (c) now bind the charged actor to the publisher in the publication event and the non-complying person in the direction-breach event respectively. Identity-substitution regressions added; exact-head CI pending.


## Section 17(2) witness identity route — accepted

Exact-head full CI [51761518876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761518876) passed for code head `cccfb8338ac0920bd2a8c186005cf6baecf1c1e8`, including the full Lean build and executable model inventory. The identity-complete s 17(2) wrapper now has accepted positive same-witness and negative compulsion-subject/failure-event identity regressions.


## Section 17(1)(b)-(c) charged actor identity — accepted

Exact-head full CI [51761851311](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761851311) passed for code head `7a169f81bf902f1ff8ecf8a5fb9935787b62fdc3`, including the full Lean build and executable model inventory. The publication offence now binds the charged publisher to the publication event; the direction-breach offence binds the charged actor to the person recorded in the actual non-compliance event. Both identity-substitution regressions passed.


## Section 17 consolidated formalisation status — 25 December 2026

The section 17(1)(a)–(d) event/identity links, offence-specific conviction penalty selector, and versioned s 17(2)–(4) offence/penalty routes now have exact-head full CI acceptance. The inserted routes also bind the relevant witness, provider/employee or adult reporter identities to the underlying s 5A, s 5B or s 2B offence record. Consolidated source and verification matrix: `source/section-17-exact-gazette-collation.md`. Criminal-law interpretation, proof, defences, A1/B1 closure and independent legal review remain open.

Section 17(1) now also has an integrated offence-date/penalty predicate. It binds the actual offence class to the historical or amended penalty band, with regressions for the pre-2023 original profile, the amended repeat band and rejection of a mismatched penalty class. Exact-head CI pending.

The first integrated-penalty regression build found two stale fixture field names; removed those fields without changing the offence predicate. Corrected exact-head CI pending.

The integrated section 17(1)(d) offence/penalty route now enforces the declaration's 3 April 2024 commencement separately from the 14 April 2023 affidavit-only replacement. A declaration-only offence is rejected on 2 April and accepted on 3 April 2024. Exact-head CI pending.

The integrated version-aware offence predicate was moved below its versioned false-statement dependency after a Lean declaration-order failure. No statutory conditions changed; corrected exact-head CI pending.

The executable inventory required the new version-aware offence dispatcher to be unfolded in the non-paragraph-(d) integrated penalty fixtures. Added it to the simplification sets; no predicate changed. Corrected exact-head CI pending.


## Integrated section 17(1) offence and penalty route — accepted

Exact-head full CI [51763297068](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51763297068) passed for code head `01bd409e43f30aa8099a8da0eb563850dc54098b`, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. The integrated predicate now joins offence class, offence date, conviction history and penalty profile. It also preserves the paragraph (d) temporal boundary: original affidavit-only before 14 April 2023, Act 14 affidavit-only from 14 April 2023, and the Act 15 declaration alternative from 3 April 2024. Regressions cover the original/amended paragraph (a) penalty distinction, reject cross-class penalty substitution, and reject/accept declaration-only cases on 2/3 April 2024.

Added a focused original-Gazette collation for the 1998 s 17, preserving its unnumbered structure, original penalty classes and affidavit-only paragraph (d), including the original wording distinction. See `source/section-17-original-act-gazette-collation-2026-12-25.md`.


## Latest repository-head verification — 25 December 2026

The current `main` head `04123e190eef5c64dd6118975e78ad769daa2f70` passed full CI [51763821950](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51763821950), including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. This run includes the consolidated section 17 source note, the original 1998 Gazette collation and the corrected B2 AR-004/AR-006 status summary.


## Section 1 domestic-violence definition correction — 25 December 2026

The sixteen top-level paragraph units and paragraph (i)'s two nested subparagraphs are now reconciled. The harm/reasonable-belief phrase belongs to residual paragraph (j), not to the whole definition. The former global harm conjunct has been removed from `DomesticViolenceDefinitionQualifies`; `ResidualConductQualifies` retains the paragraph (j) threshold. The section 5(2)(a) prima facie link now uses evidence of the complete selected constituent form; s 5(2)(b) complainant-harm and immediate-necessity remain separate. Source notes: `source/b1-primary-source-reconciliation-section-1-domestic-violence-2026-12-25.md` and `source/section-5-2-prima-facie-domestic-violence-definition-boundary-2026-12-25.md`. Exact-head CI pending.


## Section 1 economic-abuse definition — 25 December 2026

The B1 hierarchy now records four top-level paragraphs and two nested paragraph (d) subparagraphs. The five specified routes retain their own element structure. Because the Act says “includes”, the model now has an open additional-economic-abuse route rather than treating the five examples as exhaustive. Positive/negative regressions added. Source: `source/b1-primary-source-reconciliation-section-1-economic-abuse-2026-12-25.md`. Exact-head full CI passed in [run 51766279832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51766279832).


## Section 1 elder-abuse definition — 25 December 2026

The DVA's elder-abuse definition now decomposes the incorporated Older Persons Act s 30(2) test: conduct or omission, relationship of expected trust, and harm/distress or likely harm/distress. It separately requires a DVA domestic relationship, current Older Persons Act older-person status and identity continuity between the older person and the incident target. The 2025 Older Persons Amendment Act changes remain uncommenced and are not applied. Source: `source/b1-primary-source-reconciliation-section-1-elder-abuse-2026-12-25.md`. Exact-head CI pending.


## Section 1 educator and electronic communication — 25 December 2026

The educator definition is reconciled as one unnumbered parent: qualifying educational activity OR professional educational services, at the statutory institution classes, with extracurricular appointment preserved as an inclusion. The electronic-communication definition is also one unnumbered parent; its “in any form” and “includes without limitation” payload examples are now represented by an open additional-representation route. Event-to-service/provider identity linkage remains open. Source notes: `source/b1-primary-source-reconciliation-section-1-educator-2026-12-25.md` and `source/b1-primary-source-reconciliation-section-1-electronic-communication-2026-12-25.md`. Exact-head CI pending.


## B1 definition reconciliation — 25 December 2026

Source-to-semantics work has advanced across economic abuse, elder abuse, educator, electronic communications, emergency monetary relief, child exposure, harassment, sexual harassment, spiritual abuse, emotional/verbal/psychological abuse and functionary. New source notes distinguish validated hierarchy from remaining element-level or external-source work. The residual paragraph (j)/section 5 correction passed [CI run 51766164181](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51766164181); the economic-abuse non-exhaustive route passed [CI run 51766279832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51766279832). The combined code head `31970306031d3bcffc6f8839b4a9d4382f65623f` is pending full CI in [run 51770442140](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51770442140). The Act remains open for B1 source-unit reconciliation, B2 element/cross-reference coverage, external instrument and commencement checks, delegated regulations and independent legal review.


## Verification correction — section 1 economic-abuse identity (25 December 2026)

The executable inventory exposed a positive regression fixture whose economic-abuse complainant identity was `7001` while the incident target was `3`. The model correctly rejected the inconsistent identities. The fixture now uses target `7001`; the adjacent negative case continues to reject a different target. No predicate or statutory condition was weakened. Repair commit: `49e3a28d515a0e34c473d4416c15623b97edd744`. Exact-head CI [51771472149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771472149) is running; acceptance remains pending. Details: [regression correction record](source/section-1-economic-abuse-identity-regression-correction-2026-12-25.md).


## Section 1 respondent / third-party actor composition — 25 December 2026

The respondent definition's third-party-use limb is now joined to the separate third-party-actor definition and its evidence-backed outsider status. The composite binds the same respondent and complainant across both assessments, while preserving respondent involvement (conspiracy OR procurement OR use) and actor conduct (commission OR aiding). Mismatched respondent and complainant regressions are included. This is a bounded semantic join, not closure of s 1(2): the Protection from Harassment Act remedy and simultaneous-application rule remain open. Source: [identity composition record](source/section-1-respondent-third-party-attribution-identity-link-2026-12-25.md). Exact-head CI [51771627188](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771627188) is running; acceptance pending.


**Verification follow-up:** the first identity-only fixture correction still left the economic-abuse residual-route evidence false by default. The positive and negative identity fixtures now both explicitly supply qualifying residual-conduct evidence, isolating the target identity check. Follow-up commit `b4ede34d4ce6c381027f57fd10e7ee61c94e3a58`; exact-head CI [51771789884](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771789884) queued.


## Section 1 B1 source-unit reconciliation — 25 December 2026

The B1 nested-source and locator ledgers now mark 15 additional section 1 units reconciled: the public-health-official definition's cumulative employment/designation limbs; respondent direct-commission OR third-party-use routes; third-party actor outsider, respondent-link and commission OR aiding structure; weapon paragraph (a)/(b) alternatives; and s 1(2)'s parent/child hierarchy. Source-only reconciliation is distinguished from semantic closure: s 1(2)(a) and (b) remain open for formalisation; s 1(2)(c) now has a same-respondent/same-complainant attribution join. Full Lean build passed on code head `c71f72ac834256b451846183d72eaec548761004`; executable inventory is still running in [51772188889](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772188889). See [source record](source/section-1-respondent-third-party-attribution-identity-link-2026-12-25.md).


**Section 1(2)(a)–(b) status correction:** these two rules were already modelled in `DomesticViolence/Model.lean` and have positive/negative regressions. The B1 ledgers now point to their predicates. Paragraph (a) keeps the PHA merits test external; paragraph (b) requires the qualifying paragraph (a) application, DVA s 4 application and simultaneous filing. See `source/section-1-third-party-remedy-and-concurrent-application.md`. The earlier note describing these semantic models as open is superseded.


**Accepted verification:** exact-head full CI [51772188889](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772188889) passed for code head `c71f72ac834256b451846183d72eaec548761004`, including the executable model inventory. This accepts the economic-abuse fixture correction and respondent/third-party attribution identity composition. It does not close the remaining B1, B2, A1/A2 or legal-review gates.


## Verified formalisation milestone — 25 December 2026

The combined code head `67a95ffc0d7e9756c59c4a2662b14e9f371fbbaf` passed full Lean CI and executable model inventory in [run 51771861073](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771861073). The B1 nested source-unit register now contains 678 unique IDs after 57 provisional duplicates were removed; the locator ledger contains 663 rows. The Act remains open for source-to-semantics reconciliation, external instrument and commencement checks, B2 element/cross-reference completion and independent legal review.


## Section 6A B1 reconciliation and administrator appointment duty — 25 December 2026

All 19 labelled section 6A source units have been reconciled in both B1 registers against Act 14/2021 s 12. The audit corrected the hierarchy of s 6A(3)(i): document capture is a sibling of secure retention in (h), not nested beneath it. It also found and corrected a semantic omission: a commenced implementation now requires the Director-General actually to appoint/designate an administrator, not merely to satisfy the fit-and-proper criteria if an appointment happens. The four due-regard criteria remain cumulative. Full Lean build passed; executable model inventory is running in [51772689590](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772689590). Section 6A remains dormant pending an express commencement proclamation. Source: [section 6A B1 reconciliation](source/b1-primary-source-reconciliation-section-6a-2026-12-25.md).


**Section 6A accepted verification:** exact-head full CI [51772689590](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772689590) passed, including the executable model inventory. The administrator appointment is now a mandatory element of a commenced implementation. Section 6A itself remains dormant pending a verified express commencement proclamation.

**Sections 10–14 B1 audit:** no unassessed/provisional rows remain in the locator ledger for these sections. The unnumbered operative sentence in s 14 has now also been added to the nested-source register separately from the component heading. This closes a B1 registration omission, not the remaining B2 semantic-review items.


## Section 10 version-selector correction — 25 December 2026

The versioned opposition and merits models now select the s 10 procedural regime using the date of the s 10 variation/set-aside application, not the date of the underlying domestic-violence conduct. This removes an incorrect temporal dependency. The transitional treatment of applications pending across 14 April 2023 remains open for independent legal review. Full Lean build and executable model inventory are pending in [51773109284](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51773109284).


## U-003 external directive evidence update — 25 December 2026

DBE's 2024/25 Annual Report records approval of draft s 18B directives, not final issuance or publication. Parliament's Internal Question Paper No. 11 of 2026 records questions to Health and C&DT about directive tabling and s 19A failure reports, but does not contain answers. The Justice Minister's reference to NPA Part 28 is not treated as an s 18B departmental directive. U-003 remains open pending each issuer's final instrument, Gazette and parliamentary records, and consultation evidence. See [U-003 evidence update](source/u-003-section-18b-external-directive-evidence-update-2026-12-25.md).


**Section 10 temporal model accepted:** the opposition and merits version selectors now use the s 10 application date, not the underlying domestic-violence conduct date. Exact-head full CI [51773324420](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51773324420) passed, including the executable model inventory. Transitional treatment of applications pending across 14 April 2023 remains open for independent legal review.


**Section 3 arrest execution (25 December 2026):** the s 3 arrest-authority model is now separately linked to CPA s 39(1)–(2) execution and Constitution s 35(1)(a)–(c) safeguards, with officer/respondent/incident continuity. Exact-head full CI [51789538373](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51789538373) passed. The next increment now models CPA s 39(3), s 49, s 50(1)(a)–(d), s 50(6)(a)–(d) including non-offence first appearance, Schedule 6 forum and all extant postponement grounds, and Constitution s 35(1)(d)–(f), s 35(2), identity-linked to the s 3 arrest. Court-hour and 48-hour deadlines use minute-precision arithmetic. Exact-head full CI is pending; see the [updated source note](source/section-3-arrest-execution-cpa-s39-constitutional-s35-2026-12-25.md). Early release now records the statutory basis (no charge, bail under ss 59/59A, warning under s 72, or written notice under s 56). Schedule 6 bail forum and s 50(6)(d) postponement grounds are also modelled; the Schedule 6 merits threshold in s 60(11)(a) and remaining CPA edges are recorded in U-026. See [source note](source/section-3-arrest-execution-cpa-s39-constitutional-s35-2026-12-25.md).


## DVA-related bail safeguards

The CPA s 60 interface now includes DVA protection-order disclosure in bail proceedings, accused confirmation where information is submitted by a legal adviser, complainant-safety considerations in bail conditions, and the mandatory s 6 protection-order route following qualifying bail release where no order exists. These records are linked to the same accused as the section 3 arrest execution. See [the CPA s 60 DVA bail-safeguards note](source/cpa-section-60-dva-bail-safeguards-2026-12-25.md). Exact-head CI remains pending.


The DVA-related CPA s 60 bail safeguards passed exact-head full CI [51793100955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51793100955). A separate urgent CPA s 68(2) route for DVA protection-order contravention and non-disclosure has since been added; its exact-head CI is pending. See the [s 68(2) source note](source/cpa-section-68-2-urgent-dva-bail-cancellation-2026-12-25.md).


**Bail affordability:** CPA s 60(2B) is now modelled, including the separate ability-to-pay inquiry and non-monetary / guarantee alternatives. Exact-head full CI [6694](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51793396603) passed; see [the bail source note](source/dva-bail-cpa-sections-60-68-2026-12-25.md).


The CPA s 50 early-release path now enforces the DVA-specific exclusions and core procedures for police bail under s 59 and prosecutor-authorised bail under s 59A. See [the s 59/s 59A bail note](source/cpa-sections-59-59a-dva-bail-exclusions-2026-12-25.md). Exact-head full CI is pending.


The CPA s 60 interface now represents the complete permissive s 60(5)(a)–(h) bail-risk factor catalogue. Factors are not mandatory findings: the model only validates factors the court elects to consider. The same accused identity is carried through the s 3 arrest and bail records. See the [s 60 DVA bail-safeguards note](source/cpa-section-60-dva-bail-safeguards-2026-12-25.md); exact-head CI is pending.


## Current Regulations 1–37 work target — Regulation 32 Forms 40–42

Regulation 32 already has a shared Lean core for service authority, returns, electronic proof, non-service/alternative service and amended-document capture. The current refinement target is field-level reconciliation of prescribed Forms 40–42 and identity continuity across each service event, rather than duplicating the existing core. The source audit covers Regulation 32(1)–(18), Form 40's hand/electronic/non-service declarations and server particulars, Form 41 requester/target/method/reasons, Form 42 refusal/grant and authorised terms, and the filing-channel and artifact-retention distinctions. See [the Regulation 32 Forms 40–42 audit](source/regulation-32-forms40-42-field-audit-2026-12-26.md) and [completion progress](docs/COMPLETION_PROGRESS.md).

This is a documented audit milestone only. Form-level Lean refinement and exact-head verification remain outstanding. The complete Regulations 1–37 source-to-model reconciliation and the Act's source-authority, B1/B2 and independent legal-review gates remain open.


### Regulation 32 implementation status — Forms 40–42

The field-level Lean models for Forms 40, 41 and 42 are now present, including service-event/document/recipient joins, conditional Form 40 hand/electronic/non-service branches, Form 41 requester capacity and success reasons, and Form 42 grant/refusal outcomes with concrete authorised terms. Positive and negative regression examples cover missing and mismatched particulars. The pinned Lean build has passed for the combined implementation; the executable model inventory remains pending on the latest observed run. See [the source audit](source/regulation-32-forms40-42-field-audit-2026-12-26.md) and [the completion ledger](docs/COMPLETION_PROGRESS.md).


Regulation 32 has also been refined to distinguish the three filing channels already defined in the model (hand delivery, email/facsimile and online portal), retain channel-specific delivery/proof artifacts, enforce the event-relative 24-hour limit, and link a distinct filing event back to its originating service event. The latest identity refinement and its regression are recorded in the [completion ledger](docs/COMPLETION_PROGRESS.md); exact-head CI remains pending.


The Regulation 32(1) actor audit also corrected the special hand-service whitelist: only a sheriff, peace officer or SAPS member is admitted for the specified documents; the clerk remains a separate Regulation 32(2) service actor and is not admitted to that special list. Positive/negative regressions have been added; see the [completion ledger](docs/COMPLETION_PROGRESS.md) for the exact-head CI status.


**Verification update:** Forms 40–42, their identity joins, the three distinct return-filing channels and the 24-hour filing constraint passed the complete pinned CI workflow on commit `81af4ee4765375c4eacfd984ab73487ec05de33c` (run [51940804849](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51940804849)). Subsequent actor-whitelist, police-assistance and cost-allocation refinements are separate and remain under verification; see the [completion ledger](docs/COMPLETION_PROGRESS.md).


The Regulation 32(1) special actor correction (sheriff/peace officer/SAPS member; clerk excluded from this special route) passed the full CI workflow, including model inventory, on run [51940939650](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51940939650). A further Form 40 refinement now adds recipient age, conditional relationship particulars and non-service attempt records; this and the cost/police-assistance records are undergoing separate exact-head verification. Details are in the [completion ledger](docs/COMPLETION_PROGRESS.md).


Regulation 32(3)–(4) police-assistance and service-cost allocation refinements have also passed full CI, including model inventory, on run [51941041002](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51941041002). Work has moved to identity-bound non-service re-routing and immediate notice under 32(13)–(14); that latest increment is awaiting exact-head CI. See the [completion ledger](docs/COMPLETION_PROGRESS.md).


The expanded Form 40 fields (including recipient age, conditional relationship and non-service attempts) passed full CI on run [51941159728](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51941159728). The next live target is Regulation 32(13)–(14) event-bound re-routing and notice.


**Source correction:** the statutory Regulation 32(1) actor list is clerk of the court, sheriff or peace officer. An intermediate refinement that excluded the clerk was reversed after direct Gazette verification; the separate Regulation 32(3) police-assistance rule remains distinct. The correction and superseded CI claim are recorded explicitly in the [completion ledger](docs/COMPLETION_PROGRESS.md).


Regulation 32(13)–(14) non-service routing and immediate-notice modelling passed full CI, including model inventory, on run [51941323999](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51941323999). The Gazette-based correction to the Regulation 32(1) actor list is undergoing its own verification; see the [completion ledger](docs/COMPLETION_PROGRESS.md).


Regulation 32(17) now has an event-linked amended-document model: all amendments require capture and ICMS/repository information updates, while Regulation 9(1)-listed amendments additionally require repository capture. Positive and negative regressions are in place; exact-head CI is pending. See the [completion ledger](docs/COMPLETION_PROGRESS.md).


The corrected Regulation 32(1) actor rule (clerk of the court, sheriff or peace officer) has now passed exact-head CI, including model inventory, on run [51941513513](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51941513513). This supersedes the earlier run for the reverted actor interpretation.


Regulation 32(5)–(6), (11) and (18) now have an identity-bound electronic-service event model linking the sender, document, intended recipient, destination, section 13(1)(b) condition, delivery evidence, return and original-document effect. Positive/negative regressions are present; exact-head CI is pending.


Regulation 32(3) police assistance is now explicitly limited to a server authorised under Regulation 32(1), who is not a SAPS member, where resistance is encountered or reasonably anticipated. A negative regression covers an unauthorised requester; exact-head CI is pending.


The Regulation 32(17) amended-document event model passed full CI on run [51941681995](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51941681995), and the electronic-service event model under 32(5)–(6), (11) and (18) passed on run [51941891671](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51941891671). The 32(3) authorised-server refinement is in its own verification cycle.


Regulation 32(3) now derives assistance eligibility from the typed Regulation 32(1) service-actor enumeration rather than a caller-supplied Boolean authority flag. Exact-head CI for this strengthening is pending.


## Regulations 1–37 source reconciliation

The complete delegated-instrument reconciliation has commenced at Regulation 1. The first increment adds the previously missing Regulation 1 definitions and interpretation model (electronic media, ICMS, material interest, official languages, older-person thresholds, portal/social-media definitions, original-document effect and conditional audio-visual oath procedure). See [the Regulation 1 source audit](source/regulation-1-definitions-interpretation-2026-12-26.md) and [the full Regulations 1–37 formalisation audit](source/r3289-regulations-full-formalisation.md). Exact-head CI is pending; the remaining regulations and cross-regulation joins remain under reconciliation.


**Regulation 3 source refinement:** the model now distinguishes the SAPS-member duty-holder from the person receiving the substantive explanation (complainant or a person acting on their behalf), binds those roles to identities, and keeps the subsequent notice handover/read/inquiry steps complainant-directed. The reasonable-possibility qualifier is preserved. New regressions and source mapping are documented in the [Regulation 3 reconciliation](source/regulation-3-actor-recipient-reconciliation-2026-12-26.md); exact-head CI is pending.


**Regulation 4 refinement:** Form 2 compliance now requires an actual submission event, not merely preparation, signature and a permitted channel. The recipient and hand/electronic channel remain explicit; no extra deadline is inferred. See the [source reconciliation](source/regulation-4-form2-submission-reconciliation-2026-12-26.md). Exact-head CI is pending.


**Regulation 6 refinement:** Form 5 compliance now separately requires the notice to be handed to the complainant; Form 4 list delivery to the complainant or representative remains a distinct route. The Gazette's Regulation 6(3) cross-reference anomaly is recorded without silently rewriting it. See the [source reconciliation](source/regulation-6-form5-handover-reconciliation-2026-12-26.md).


**Regulation 7 refinement:** the Form 6 model now requires actual submission to the clerk in addition to a valid form and channel; the versioned Form 6A route inherits this requirement. A regression rejects a completed but unsubmitted application. See the [source reconciliation](source/regulation-7-form6-submission-reconciliation-2026-12-26.md).


**Verification:** Regulation 3's actor/recipient and exact-content refinement passed full CI on run [51946925359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51946925359). Regulation 4 Form 2 submission, Regulation 6 Form 5 handover and Regulation 7 Form 6 submission refinements are in the next verification batch; a dependent-theorem projection correction has been committed, and exact-head CI is pending.


**Regulations 4–5 refinement:** both reporting triggers now explicitly restrict the subject to the statutory protected-person classes (child, person with a disability or older person). Regulation 5 retains knowledge as an independent trigger and keeps belief/suspicion attributed to the adult reporter. Negative regressions reject an unclassified subject. See the [source reconciliation](source/regulations-4-5-protected-person-trigger-reconciliation-2026-12-26.md).


**Verification update:** the combined Regulation 4–7 refinements (Form 2 submission, protected-person trigger scope, Form 5 handover and Form 6 submission/Form 6A inheritance) passed the full pinned CI workflow, including executable model inventory, on commit `49fb9cafb67bc5d295ef1ed3e174710afaa3167a` (run [51949876303](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51949876303)). Regulation 3's separate actor/recipient refinement passed on run [51946925359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51946925359).


**Regulation 8 refinement:** the pre-application Form 8 information workflow now explicitly binds the statutory duties to an identified clerk of the court. The s 4(3) extension and conditional portal confirmation remain intact; a negative regression rejects a non-clerk actor. See the [source reconciliation](source/regulation-8-clerk-identity-reconciliation-2026-12-26.md). Full CI, including model inventory, passed on run [51950352160](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51950352160).


**Regulation 9 refinement:** each repository-capture record now identifies the clerk and requires the actor to be the clerk of the court, in addition to the existing 19-document inventory, metadata, reference and timing rules. Exact-head CI is pending.


**Regulation 10 refinement:** Form 10's expiry-report submitter is now identity-bound to the station commander or to an expressly identified, authorised delegate. Regressions reject mismatched and contradictory actor identities. Exact-head verification is pending; see the [completion ledger](docs/COMPLETION_PROGRESS.md) and [Regulation 10 source note](source/regulation-10-safety-monitoring-identity-and-report-2026-12-24.md).


**Regulation 17 refinement:** Form 19's named deponent is now identity-linked to the person named in the attached provider authorisation, with a negative substitution regression. The Regulation 10 Form 10 expiry-report actor identity refinement is also in CI. Both exact-head statuses are tracked in the [completion ledger](docs/COMPLETION_PROGRESS.md).


**Verification update:** the Regulation 10 Form 10 expiry-report actor identity binding and Regulation 17 Form 19 deponent/authorisation identity join passed the complete pinned CI workflow, including executable model inventory, on code head `f8cea664772117df623fa41ec54c8ca9626a371c` (run [51972526029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51972526029)). The [completion ledger](docs/COMPLETION_PROGRESS.md) records the correction history and next audit target.


**Regulation 16 refinement:** Form 18's named deponent is now identity-linked to the person named in the attached provider authorisation, with a negative substitution regression. This extends the same evidence-continuity rule already added to Form 19. Exact-head CI is pending; see the [completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 18 refinement:** Forms 20 and 21 now have typed field-level content models, including the Form 20 deadline and directed-clerk particulars, Form 21 deponent and oath/commissioner particulars, and identity joins through the Regulation 32 service and evidence-submission records. Negative regressions cover deadline, oath-answer and deponent mismatches. Exact-head CI pending; see the [completion ledger](docs/COMPLETION_PROGRESS.md).


The Form 20 request's selected cancellation ground is also constrained to match the underlying Form 19 application; the joined model rejects mismatched grounds. Exact-head CI for the combined Form 18–19 field-level refinements is pending in the [completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 19 refinement:** Form 22 now has typed outcome, relief, reasons, clerk, magistrate and service particulars, identity-linked to the underlying Form 19 application and Regulation 32 service record. Exact-head CI for the combined Regulations 18–19 field-level tranche is pending; see the [completion ledger](docs/COMPLETION_PROGRESS.md).


Form 22's cancellation ground must now match the underlying Form 19 application, with positive and negative cancellation-branch regressions. Exact-head CI for the combined Form 20–22 tranche remains pending; see the [completion ledger](docs/COMPLETION_PROGRESS.md).


The Form 21 filing deadline is now checked against an actual submission timestamp and the date/time specified in Form 20, not merely a deadline-compliance assertion. A one-minute-late regression is included; exact-head CI is pending.


**Regulation 32 actor-set precision:** the special hand-service actors under 32(1) (clerk, sheriff, peace officer), the return-of-service filers under 32(7) (clerk, SAPS member, sheriff), and the failed-hand-service actors under 32(13)(a) (SAPS member, sheriff) are now modelled as distinct sets. The exact Gazette reconciliation and verification status are in the [completion ledger](docs/COMPLETION_PROGRESS.md) and [consolidated regulation audit](source/r3289-regulations-full-formalisation.md).


**Verification milestone:** Regulation 32's distinct actor sets and event-provenance regressions passed the complete CI workflow on exact commit `4d5e5f557e19d28118452de58f5d25391c330d81` ([run 51977808062](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51977808062)). A subsequent receipt/notification chronology refinement for subregulations 32(13)–(14) is being verified separately.


The Regulation 32(13)–(14) return-receipt and notification chronology refinements also passed complete CI on commit `b5eba47911b59ff8b06ebfc8e1626fd2744d92f3` ([run 51978014406](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51978014406)). A further typed destination refinement is now being verified.


The Regulation 32 non-service re-routing model now uses a closed destination type (police station or sheriff serving the respondent's new area), and this increment passed full CI on exact commit `13ccfebd1bf1` ([run 51978298822](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51978298822)). The subsequent Form 42 failed-service-event provenance join is under verification.


The Form 41/Form 42 chain now preserves the originating failed-service event as well as the case and intended recipient. This refinement passed full CI on exact commit `e81c9d1c62e08d1289b1aca32787c55cebaf9b79` ([run 51978529075](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51978529075)).


The Form 40 event now enforces the Regulation 32(7) return-filer actor set (clerk, SAPS member or sheriff), independently of the 32(1) hand-service actor set. This increment passed full CI on exact commit `d73bf59e7c32c779edd9c0c35d818d5d9c9008ca` ([run 51979708883](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51979708883)).


The Form 40 server identity is now joined to the typed return-filer identity and passed full CI on exact commit `4817b2c075ee1c72395b214cda3ad7b49848b62a` ([run 51979924242](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51979924242)). A further return-filing-to-Form40/clerk-destination join is undergoing verification.


Regulation 32 return filing is now bound to the exact Form 40 return and the clerk receiving the filing; that provenance increment passed full CI on exact commit `c6bf9d4b0d8636af4e0654758bf10e4c3c9ec15b` ([run 51980248694](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51980248694)). The next increment joins the Form 40 non-service return to the Form 41 alternative-service request.


The Form 40 non-service return is now explicitly joined to the subsequent Form 41 alternative-service request, preserving the originating failed-service event and intended recipient. This increment passed full CI on exact commit `95d7e371b19c477ef61e8ee735a819747c871cbc` ([run 51980610897](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51980610897)).


### Regulation 32(9) — filing deadline provenance

The 24-hour return-filing clock now uses the timestamp from the originating Form 40 service/attempt event. The filing record cannot substitute a separate start time while retaining the same event identifier. Minute-resolution boundary tests remain in place; “as soon as possible” is preserved as a separate evaluative requirement rather than assigned an invented numerical threshold. Exact-head verification status is tracked in [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 32(8) refinement:** non-service Form 40 returns now require concrete attempt evidence joined to the same service event, document and intended recipient. Negative regressions reject missing attempt records and substituted event/document/recipient identities. The model records attempt descriptions and outcomes without inventing a statutory minimum number or sequence of attempts. Exact-head verification is tracked in [the completion ledger](docs/COMPLETION_PROGRESS.md).

The negative suite additionally rejects empty attempt evidence and attempt entries missing either their description or outcome/reason. Latest test head: `b04dced77c3b9b80b2f2af957cfc8f62d8db345d`; exact-head CI pending.

**Regulation 32(3) refinement:** police-assistance requests and actual assistance are now separate identity-bearing events. The member who rendered assistance must match the member identified in the request; a request cannot be treated as proof that assistance occurred. Negative regressions cover substituted responding-member identity and an invalid request identity. Exact-head verification is tracked in [the completion ledger](docs/COMPLETION_PROGRESS.md).

**Regulation 32(2)(a) refinement:** certified-copy handover evidence is now joined to the exact Form 40 service event, document and actual recipient. Regressions reject document substitution, recipient substitution and service-event detachment. Exact-head verification is tracked in [the completion ledger](docs/COMPLETION_PROGRESS.md).

**Regulation 32(2)(b) refinement:** forwarding is now modelled separately from service, with distinct electronic-transmission and certified-copy hand-delivery routes. Both are bound to the exact document and recipient, with route-specific evidence identities and negative regressions. Exact-head verification is tracked in [the completion ledger](docs/COMPLETION_PROGRESS.md).

Police-assistance evidence is additionally joined to the originating Form 40 event and server identity, with negative regressions for event/server substitution. Exact-head verification remains pending.


**Regulations 32(1) and 32(4) provenance refinement:** service-authority decisions and service-cost allocations are now joined to the originating Form 40 service packet. The authority actor, server, event, document and intended recipient must agree; the cost allocation must identify the same service event/document/recipient and the party requiring service as cost bearer. Negative regressions reject actor, document, cost-bearer and event substitution. Exact-head verification is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md) and [the Forms 40–42 source audit](source/regulation-32-forms40-42-field-audit-2026-12-26.md).


**Regulations 32(13)–(14) refinement:** the re-routing and immediate-notification workflow is now joined to its actual Form 40 non-service return. It requires matching service/return identities and the same failed-service actor, and validates positive service-area and amended-document identifiers. Additional negative regressions reject a detached return and substituted actor. Exact-head CI is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 32 electronic-service provenance refinement:** the electronic transmission and delivery-proof record is now joined to the corresponding Form 40 electronic return by service event, sender/server, document, intended recipient and return identity. Regressions reject event, document, sender and return substitution. Exact-head CI is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md) and [the Forms 40–42 source audit](source/regulation-32-forms40-42-field-audit-2026-12-26.md).


**Regulation 32(14)–(15) refinement:** Form 41 is now linked to the exact Form 40 non-service return and is accepted only where the Regulation 32(14) inability-to-serve condition is recorded. A failed hand-service attempt alone does not trigger alternative service. Regression coverage rejects a missing trigger and a parallel return. Exact-head CI is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 32(15)–(16) refinement:** the Form 41 alternative-service request now continues through to its corresponding Form 42 court decision, preserving request, failed-service event and intended-recipient identity. Both grant and refusal remain valid outcomes; the model does not prejudge the court's discretion. Exact-head CI is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Verification note:** the initial Form 41 trigger regressions exposed a mismatched service/return identity in the test fixture. The fixture has been corrected without weakening the invariant; corrected exact-head CI is pending (run [51990067829](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51990067829)).


**Regulation 33 refinement:** register records now reject zero-valued matter, notice, outcome, clerk and optional related-order identities. Conditional court-order records remain optional where no related order exists. Regression coverage rejects zero identity sentinels. Exact-head CI is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Verification note:** event-link predicates were reordered after CI exposed proof-order friction in negative identity-substitution regressions. The compliance conditions remain intact; only the order of conjunctions changed. Exact-head CI is pending.


**Regulation 36 refinement:** transitional preservation is now modelled at the level of an identified prior act and corresponding new provision. The deemed-continuation duty applies only where the prior act could have been done under that corresponding provision. Regressions reject missing preservation, missing provision identity and zero act identity. Exact-head CI is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 37 refinement:** commencement is now modelled as occurring upon Gazette publication, with the instrument identified as the Domestic Violence Regulations, 2022 and the publication/commencement date fixed to 14 April 2023. Regressions reject a later date and a substituted instrument. Exact-head CI is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 34 refinement:** optional service, order, cost-evidence, means-proof, document and artifact identities must be positive when present. Absence remains valid when no assistance order was made. Regressions reject zero-valued order and means-proof artifact identifiers. Exact-head CI is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Verification note:** CI found fixture-order and simplification issues in the new Regulation 32/34 regressions. These have been corrected without relaxing the legal predicates; corrected exact-head verification is queued ([run 51991843193](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51991843193)).


**Source-boundary correction:** the electronic-service join does not prohibit a Form 40 from also recording hand service. The Gazette does not impose mutual exclusivity; the model now requires the electronic branch and its matching evidence without adding that unsupported restriction.


**Verification refinement:** the positive SAPS re-routing case now keeps the Form 40 filer and failed-service actor identical, and the amended-document capture join regressions unfold the underlying Form 40 event. Exact-head executable inventory is pending.


**Exact-head verification:** the integrated Regulation 32/33/34/36/37 code tranche passed full CI, including executable model inventory, on [run 51992532375](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51992532375) at commit `75f7a09b9afb7975fdabc2cb42d36f502dc356f3`. Later commits in this sequence update documentation only.


**Regulations 25–26 refinement:** warrant event joins now require positive identities for the case, protection order, warrant(s), complainant, chosen police station and issue day, in addition to matching those identities across court, repository, ICMS, police-bundle and notification records. Negative regressions reject zero warrant and case identities. Exact-head CI is pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 26 Form 34 refinement:** the affidavit is now represented field-by-field, including complainant, protection-order and respondent particulars, existing-warrant disposition, conditional loss/destruction circumstances, and commissioner/deponent certification. The Form 34 identities are joined to the further-warrant packet. Exact-head CI pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 26 source-provenance refinement:** Form 34's court and respondent identities are now cross-checked against the affidavit and protection-order records, with negative substitution regressions. Exact-head CI pending; see [the Form 34 source reconciliation](source/regulation-26-form34-field-reconciliation-2026-12-26.md).


**Regulation 27 Form 35 refinement:** Form 35 is now modelled field-by-field, including party particulars, breach particulars, the exact breached term, full circumstances, and commissioner/deponent certification. The identities are joined to the police-report packet; conditional harm-risk reasons and paper/electronic bundle rules remain intact. Exact-head CI pending; see [the completion ledger](docs/COMPLETION_PROGRESS.md).


**Regulation 29 refinement:** the Form 37/final-order notification packet now rejects zero-valued canonical identities even when duplicated records agree. Positive identity checks cover the parties, order, station commander, police station, respondent-area basis, National Commissioner, clerk and Form 37. Exact-head CI pending.


**Regulations 30–31 refinement:** Form 38 and Form 39 identity joins now reject zero-valued canonical case, application, party, order, notice and clerk identities even when the corresponding copies agree. Existing complainant/respondent role mapping and two-party forwarding remain unchanged. Exact-head CI pending.


**Regulations 27–28 refinement:** Form 35 and Form 36 identity chains now reject zero-valued canonical identities even when all duplicated records agree. The checks cover the relevant case, party, warrant, breach, police-member, hearing and notice identities. Exact-head CI pending; see the completion ledger.


**A1 source-currency refresh (26 December 2026):** the official Government and Justice indexes still list the same five principal-Act amending Acts. The 2025 Form 6 and 2026 Regulation 1(1) amendments are delegated-instrument changes, not principal-Act amendments. The DOJ consolidation remains updated to GG 48419; the 2024 s 17(1)(d) overlay remains separately sourced. No s 6A commencement proclamation was found in this bounded refresh. See [the source manifest](source/primary-source-instrument-manifest.md) and [currency review](source/primary-act-currency-review-2026-12-23.md).


**Section 21(2) model-boundary correction:** the unexpressed pending-at-commencement prerequisite has been removed from the text-level deeming predicate. The pending fact remains available as contextual evidence; the three saved matter classes and predecessor-Act origin requirement remain. U-081 closed as a model-fidelity defect; exact-head CI pending.


**Exact-head verification (26 December 2026):** run [51998406451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51998406451) passed both the pinned Lean build and executable model inventory for code head `f8c45f10ae81a3c8a7843fc4ec0b34dea13df5f0`. This includes the current Regulation 26–31 refinements and Section 21(2) text-first model. Independent legal review remains open.


**Regulation 24 source-provenance integrity:** party-service and alternative-service source packets now require positive canonical case/event/party/request/order identities and nonempty case references; optional Form 31/Form 32 identifiers must be positive when present. Negative regressions reject matching zero identities and empty references. Full exact-head CI pending.


### Regression syntax correction — 26 December 2026

The first zero-identity regression commit failed Lean parsing because Lean record-update fields require comma separators. The predicates themselves compiled successfully in the preceding semantic commit; the verification fixtures have now been corrected with explicit separators. The failed run is retained in Actions history (52000302983); corrected exact-head CI pending.


### Regulation 24 partial-service recipient-role continuity — 26 December 2026

The integrated partial-service predicate now requires the successful-service branch and the alternative-service branch to name different `Regulation24ServiceRecipient` roles, in addition to their already distinct party identities. The positive fixture serves the complainant and routes the respondent through the alternative-service branch. A new negative regression preserves distinct numeric party IDs but changes the successful-service role to respondent; the combined predicate rejects that inconsistent packet. This closes a role/identity split in the composition rather than inferring roles from arbitrary numeric IDs. Exact-head CI pending.


### Exact-head verification — 26 December 2026

The Regulation 24 source-provenance guards, zero-identity/empty-reference regressions, and partial-service recipient-role continuity passed the pinned Lean build and executable model inventory in [run 52001046100](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52001046100), code head `6b205c56578db01da7a47686f8dde6e725a88e30`. Later commits in this documentation tranche only update the source-unit ledger and progress records; no Lean source changed after the verified code head.


### Conditional warrant source-artifact provenance — 26 December 2026

The complainant alternative-service source packet now requires more than a matching warrant number: it carries the warrant's separate source-document identity and source-artifact identity, each matched to the court record, together with source-origin, authenticity-assessment and artifact-match assertions. These warrant source fields must all be present and positive for the complainant certified-order-plus-original-warrant bundle; all must be absent for the respondent original-order-only bundle. Regressions reject a missing warrant artifact and a substituted court-record artifact identity. Exact-head CI pending.


### Regulation 23 order-form compliance separated from service outcome — 26 December 2026

A substantive modelling conflation has been corrected. The earlier `Regulation23Compliant` predicate combined Form 29/Form 30 and CPA s 60(12) route requirements with completed service to the respondent, complainant and warrant delivery. That complete-case predicate was being reused inside the alternative-service authorisation path, thereby requiring the very successful service outcome that the Form 40 non-service branch says has not yet occurred.

The model now separates `Regulation23OrderAndRouteCompliant` (form selection and conditional criminal-court transfer) from `Regulation23Compliant` (the complete order/route plus all three successful-service outcomes). Successful respondent and complainant service joins require only their own respective service outcomes; the two-party bundle composes both. The alternative-service join and final-order source provenance require order/route compliance but do not assert that service has succeeded. The positive respondent alternative-service fixture now has respondent service false; the complainant alternative-service fixture has complainant order-copy and warrant service false. Both remain valid request/authorisation paths. Exact-head CI pending.


### Regulation 23 initial non-service event joined to Form 40 — 26 December 2026

The alternative-service path previously linked a service-event number to a return-event number but did not require the event to carry a coherent Form 40 record for the actual initial hand-service attempt. This gap is now closed with `Regulation23InitialForm40EventEvidence`. It requires positive and matching service/return event identities, final-order document identity, intended-recipient identity, server identity, server/return-filer/authorised-actor continuity, in-person service mode, the applicable hand-service-authority flag, explicit hand-service and non-service declarations, a recorded reason and attempts, and a positive concrete-attempt count. Separate positive fixtures cover the respondent (sheriff/special hand-service route) and complainant (clerk route) bundles. Negative regressions reject a substituted document and a zero concrete-attempt count. The alternative-service source packet also now has distinct Form 40 return-document and artifact identities, joined to the court record and the branch identity link.

The first implementation attempt referenced the later Regulation 32 authority-event predicate before its declaration; CI caught the forward reference. That dependency was removed by introducing a Regulation 23-local evidence structure with the required explicit joins. Failed/intermediate CI runs remain in Actions history. Exact-head verification for the corrected implementation is pending.


### Exact-head verification — 26 December 2026

The Regulation 23 initial Form 40 event model, including concrete per-attempt records and the new negative regressions, passed the pinned Lean build, proof-hole checks and executable model inventory at code head `49fa97f860ee23fe66b4c4181505312e69dff3fe` in [CI run 52007050385](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52007050385). Earlier failed runs during the refinement are retained in Actions history; the forward-reference and incomplete-attempt-record issues were corrected before this accepted head. Subsequent documentation-only updates do not alter the verified Lean code.


### Regulation 29 deadline precision — 26 December 2026

Regulation 29(1) requires the clerk to notify the area-relevant station commander and National Commissioner as soon as reasonably possible, but no later than 24 hours after issue of the final protection order. The deadline model has been upgraded from whole-hour timestamps to minute-resolution timestamps. The 24-hour bound is now 1,440 minutes; the independent "as soon as reasonably possible" requirement remains a separate compliance predicate. The positive fixture tests the exact 1,440-minute boundary, while negative regressions reject a notification one minute late and a timestamp before order issue. Documentary provenance now carries minute-resolution issue, notification, service and ICMS-capture times, retaining the requirement that service precedes capture. Statutory source: Government Gazette 48428, 14 April 2023, Regulation 29(1)–(3), pp. 15–16. Exact-head CI pending.


### Regulation 29 temporal provenance chain — 26 December 2026

Extended the source-evidence predicate to require a coherent event sequence: final-order issue ≤ Form 37 notification ≤ station-commander service and National Commissioner service ≤ ICMS capture. The source timestamps are joined to the notification event's issue/notification timestamps, and both service events must precede the shared capture. Negative regressions reject service before notification and capture before completed service. This temporal ordering complements (and does not replace) the 1,440-minute outer deadline and the independent "as soon as reasonably possible" requirement. Exact-head CI pending.


Regulation 29's Form 37 notification deadline is modelled at minute resolution, with the 24-hour boundary, late and pre-issue cases, and the complete issue → notification → dual-recipient service → ICMS capture sequence covered by regressions. The timing refinement passed exact-head CI in [run 52014752963](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52014752963); the subsequent distinct-notification-artifact regression is undergoing its own verification.


## 27 December 2026 — Regulation 31 recipient-copy artifact separation

Strengthened `Regulation31NoticeSourceEvidenceLinked`: the court-record Form 39 artifact, complainant forwarding artifact and respondent forwarding artifact must be three distinct positive artifact identities. The underlying notice/document identity may remain common where the same Form 39 content is copied; the model distinguishes the separate rendered/delivered artifacts rather than inventing different legal notices. Added negative regressions that make the two party copies the same artifact and that reuse the court-record artifact as a forwarded copy. Existing recipient-specific forwarding-record identities and party/document joins remain in force. This models documentary artifact distinction; actual delivery still depends on the separately represented forwarding/service evidence. Exact-head CI pending.


## 27 December 2026 — Regulation 33 register artifact integrity

Strengthened the Regulation 33 documentary source predicate. The notice and appeal/review outcome must have distinct source artifacts and distinct repository-upload record identities. Where a related court order exists, its source artifact and register entry must be distinct from both notice and outcome artifacts/entries. Where no related order exists, all related-order source-document, source-artifact, register-entry and authenticity fields must be absent/false rather than allowing orphan evidence to remain attached to a no-order record. Added positive coverage for both order-present and no-order cases, plus negative regressions for notice/outcome artifact reuse, repository upload-record reuse, related-order artifact/register-entry reuse, and phantom related-order evidence in a no-order case. The model still represents one appeal/review record at a time; universal completeness over an actual finite register remains open. Exact-head CI pending.


## 27 December 2026 — Regulation 33 finite register completeness

Extended the model beyond a single illustrative appeal/review row. Added `Regulation33RegisterCollection` and a collection-level compliance predicate requiring a non-empty finite register, compliance of every entry, one consistent clerk-maintainer identity across all entries, and uniqueness of notice identities. Regressions accept a valid singleton collection and reject duplicate notice entries, an empty register, and an entry belonging to a different clerk. This closes the previously identified gap between a compliant sample record and collection-wide completeness for an explicitly represented finite register. The source-evidence predicate remains record-level and is applied per entry; the model does not claim to ingest or validate an external production register automatically. Exact-head CI pending.


### Regulation 33 finite register collection accepted — 27 December 2026

The collection-level Regulation 33 model, including non-empty finite register, per-entry compliance, common clerk ownership and unique notice identity, passed pinned Lean build, proof-hole scan and executable model inventory at code head `8dab147ef8feee3386d16bf2ad906e77a07f547f` in [CI run 52016394832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52016394832).


## 27 December 2026 — Regulation 34 conditional State-payment order provenance

Tightened the discretionary State-payment branch. A canonical court-order identity is now required if, and only if, a Regulation 34(1) financial-assistance order is made; a no-order decision cannot carry a phantom order identity. Source evidence for an actual order requires three distinct artifacts for the court order, service-cost evidence and means proof. Where no order is made, all order-specific document/artifact/court-record identities and order authenticity/match assertions must be absent/false. Added negative regressions for reusing the cost-evidence artifact as the court-order artifact, orphan court-order artifact on the no-order branch, and a court-order identity on a no-order decision. Existing positive order and no-order fixtures remain the control cases. This does not turn the discretionary power into a duty, nor does it require cost/means evidence to be absent merely because the court declines an order. Exact-head CI pending.


## 27 December 2026 — Regulation 35 case-level legal-aid applicability

Added a person-level Regulation 35 scope model in addition to the instrument-level class coverage predicate. Each case now has a finite, non-empty set of person records; each person must have a positive identity, belong to at least one of the statutory classes (complainant, respondent, person with a disability, older person or child), and have the 2017 legal-aid regulations marked as applicable. Person identity is unique across the case scope, while one person may occupy multiple statutory classes. Positive and negative regressions cover a complainant, a child who is also a person with a disability, omitted applicability, an unclassified subject and duplicate person identity. The model expresses applicability only: it does not decide legal-aid eligibility, entitlement or grant. A dedicated source note records the enacted scope and model boundary: `source/regulation-35-legal-aid-scope-2026-12-27.md`. Exact-head CI pending.


### Regulation 35 exact-head CI acceptance — 27 December 2026

The person-level case-scope model and its positive/negative regressions passed the pinned Lean build, proof-hole scan and executable model inventory at code head `f13b88972f8bf2c4bf6e8b1010f2c82e3a07a751` in [CI run 52017607189](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52017607189). This verifies the model implementation, not legal-aid eligibility or the grant of assistance.


## 27 December 2026 — Regulation 36 transitional correspondence guard

Tightened the event-level Regulation 36 transition model. A prior act may be deemed done under the new Regulations only when it could have been done under an identified corresponding new provision. The negative branch now rejects a claimed corresponding provision, a new-provision identity, or deemed continuation when the correspondence condition is false. Added two negative regressions alongside the existing positive continuation and missing-provision regressions. The model enforces the consequence of a supplied legal correspondence classification; it does not itself decide whether a real prior act legally qualifies. Dedicated source note: `source/regulation-36-transitional-correspondence-2026-12-27.md`. Exact-head CI pending.


Regulation 36 now has a documentary correspondence-assessment model linking the prior act, the repealed and replacement instruments/provisions, and a distinct assessment artifact. The model checks source provenance and internal consistency; legal correspondence remains subject to source review. Exact-head CI is pending.


## 27 December 2026 — Regulation 37 commencement source provenance

Added `Regulation37CommencementSourceEvidence` and its linked predicate. The commencement event is now tied to distinct Gazette instrument document/artifact identities, Gazette 48428, notice R.3289, publication date 14 April 2023, an official source locator, source-origin/authenticity assertions and a recorded commencement entry. Positive and negative regressions cover a complete source packet, substituted Gazette number, missing source locator and absent authenticity assessment. This makes source provenance explicit; it does not independently authenticate the Gazette or determine commencement beyond the enacted publication rule. Exact-head CI pending.


## Section 4A(8)-(9) notice-service identity and artifact continuity — 27 December 2026

The earlier Section 4A lifecycle model checked that an issued notice was served on the respondent and station commander in the prescribed manner, that the confidential annexure was not disclosed to the respondent, and that the clerk notified the complainant and forwarded a certified copy. It did not yet join those outcomes to the same identified notice and the three separate delivery artifacts.

Added `Section4ANoticeServiceIdentityEvidence` and `Section4ANoticeServiceIdentityEvidenceLinked` in `Application.lean`. The link requires the notice identity and its document/artifact identity; separate respondent and station-commander service-event/artifact identities; recipient identity continuity for each service record; a separately identified complainant forwarding event and certified-copy artifact; clerk identity continuity; and a positive annexure identity/artifact with an explicit non-disclosure condition. The notice's complainant/respondent identities must match the service packet, and the respondent/station-commander served-document identities and complainant-forwarded certified-copy document must all identify the same notice document. The existing issuance, service and clerk-administration compliance predicates remain independently required.

Positive and negative regressions cover a coherent packet, substituted notice identity, substituted station-commander recipient, substituted complainant copy recipient and disclosure of the confidential annexure. This increment adds identity/artifact continuity; it does not prove that service or forwarding occurred in the external world. Exact-head CI pending.


### Section 4A service-packet acceptance and court composition — 27 December 2026

The Section 4A(8)-(9) service identity/artifact packet and its lifecycle wrapper passed pinned Lean build, proof-hole scan and executable model inventory at code head `cfec3bdf9e510862351977bdd1668240f9aa48d1` in [CI run 52024669768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52024669768). The model now requires an issued notice's identity packet to be present and rejects a phantom packet when no notice issues. A further composition, `Section4ACourtDefinitionServiceIdentityLinkedCompliant`, now combines that lifecycle packet with the qualified-court/application link; exact-head CI for this final composition is pending at code head `546d6de158fca073c048a9b349815c073ef21e7b` (run 52024972353).


### Section 4A(11) expiry-report identity and delegation evidence — 27 December 2026

The expiry-report limb previously required the report to be filed after expiry, contain prescribed information and be filed with the clerk in the prescribed manner, but did not identify the report, the notice it concerned, the expiry event, the submitting actor or the receiving clerk. Added `Section4AExpiryReportIdentityEvidence` and `Section4AExpiryReportIdentityEvidenceLinked`. The record now binds the report to the same issued notice, a positive expiry-event identity, distinct report/document/artifact identities, the submitting actor, station commander and clerk identities, and the clerk's filing record. The closed submitter role is enforced: a station commander must match the station-commander identity and cannot carry phantom delegation evidence; a delegate must be distinct and carry positive delegation and delegation-artifact identities attributed to that station commander.

The lifecycle identity wrapper now requires an expiry-report identity packet if and only if the notice period has expired; no packet is accepted before expiry. Positive fixtures cover station-commander and delegate filing. Negative regressions reject a substituted notice, substituted clerk, and missing delegation artifact. The first proof attempt used an outdated conjunction projection after extending the lifecycle predicate; CI exposed it, and the projection theorem was corrected. Failed intermediate run 52025300944 remains in Actions history. Corrected source code head `a5e47112407c368ea684d332616b1c599b446360` passed pinned Lean build; executable inventory is running in run 52025357184. Verification head `af52abccfcef8d8170916a3a065e70263aaa5ca2` has passed the pinned Lean build and is awaiting executable model inventory in run 52025412583.


### Section 4A(11) — expiry event joined to the underlying expiry record — 27 December 2026

The expiry-report evidence previously linked the notice identity to the expiry record and repeated an expiry-event identity inside the report, but did not independently require that event identity to occur in the underlying expiry record. Added `expiryEventIdentityInExpiryRecord` and require it to equal the positive expiry-event identity, alongside the existing report-side match. The positive fixture now carries one event identity through the expiry record and report; a negative regression rejects a report that substitutes a different event in the expiry record. This closes a documentary cross-record join, not the factual question whether the notice period actually expired; that remains represented by the separate lifecycle predicate and external evidence. Exact-head CI pending.


### Section 4A(11) — expiry-report filing event provenance — 27 December 2026

Extended the report identity packet with a distinct filing-event identity, independently matched to the clerk's filing record. This is separate from the expiry event (the event which causes the reporting duty) and from the report's document and artifact identities. The positive fixture carries the same filing-event identity through both records; a negative regression rejects a filing record that substitutes another event. The model therefore distinguishes the underlying expiry, the act of filing, and the report artifact, rather than collapsing them into a single boolean or identifier. Exact-head CI pending.


### Section 4A(11) — statutory qualification for the delegate submitter — 27 December 2026

A further actor-qualification gap was found in the newly typed expiry-report identity packet. It identified a distinct delegate, a delegation record and a delegation artifact, but those identifiers alone did not encode the statutory qualifications that the delegate must be a member of SAPS under the station commander's command and be authorised in writing by that station commander. The evidence model now separately requires (i) SAPS-member status, (ii) the under-command relationship, and (iii) recorded written delegation. The station-commander branch expressly rejects phantom delegate/delegation assertions. Positive fixtures cover the station commander and a properly qualified delegate; negative regressions reject a non-SAPS submitter, a delegate outside the station command, and absent written authority. These are modelled evidence propositions; the model does not authenticate a real-world appointment or delegation document. Exact-head CI pending.


**Typed-definition refinement:** delegate membership is not left as an untyped Boolean. The delegate branch now carries an optional `SAPSMemberQualification` and requires `IsDvaSAPSMember`; the station-commander branch must carry no delegate qualification. Regressions reject both an absent qualification and a supplied qualification that fails the Act's section 1 SAPS-member definition. This consumes the repository's canonical statutory definition rather than duplicating it locally.


**Delegation-record continuity refinement:** the delegate's positive delegation and delegation-artifact identities must now each match their corresponding identity inside the delegation record. The station-commander branch carries neither identity. Regressions reject a substituted delegation record identity and a substituted written-authority artifact identity. This closes the model-level detached-token gap; authenticity and legal sufficiency of the actual written authorisation remain matters for source evidence and external validation.


**Proof correction / CI audit:** the first typed-qualification regressions left `IsDvaSAPSMember` opaque to `simp`, so two concrete proofs remained unsolved. The formalisation build caught this before acceptance. The regressions now explicitly unfold the canonical definition; the failed intermediate run 52029955584 remains in Actions history. Corrected exact-head verification is pending in run 52030550387, which has passed the pinned Lean build and is currently executing the model inventory; no green status is claimed for this correction until the executable inventory completes.


**Regulation 26 refinement:** Form 34 now binds the affidavit deponent to the complainant, as Part A is expressly completed by the complainant. A negative regression rejects a substituted deponent; see the [Form 34 field reconciliation](source/regulation-26-form34-field-reconciliation-2026-12-26.md) and [completion ledger](docs/COMPLETION_PROGRESS.md). Exact-head CI pending.


**Regulation 27 refinement:** Form 35's typed content now identifies the deponent and requires that identity to match the complainant; the existing affidavit/police-receipt identity join consumes the same value. A negative substitution regression is included. See the [Form 35 field reconciliation](source/regulation-27-form35-field-reconciliation-2026-12-26.md) and [completion ledger](docs/COMPLETION_PROGRESS.md). Exact-head CI pending.


**Regulation 28 refinement:** the Form 36 copy sent to the protection-order clerk now has its own document and artifact identities, bound to the dispatch record. The document must remain the same notice; the copy artifact may be distinct from the original notice artifact. Negative regressions reject substituted dispatch document/artifact identities. See the [Form 36 field reconciliation](source/regulation-28-form36-field-reconciliation-2026-12-26.md) and [completion ledger](docs/COMPLETION_PROGRESS.md). Exact-head CI pending.


### Exact-head CI acceptance — Form 36 clerk-copy dispatch artifact

The Form 36 clerk-copy document/artifact continuity change passed the pinned Lean build, proof-hole scan and executable model inventory at code head `37a74823cba12db621287593a6fd6a4a29ab1cbd` in [run 52034193892](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52034193892). The earlier semantics-only run `52034155197` failed because it preceded the corresponding verification-fixture update; the subsequent exact code head passed.


### Regulation 29 notification/return authenticity assessments — 27 December 2026

The provenance predicate previously required source-origin assertions for the two recipient-specific notification artifacts and their two distinct service returns, but did not require separate authenticity assessments for those four records. Added four explicit authenticity-assessment propositions: station-commander notification, National Commissioner notification, station return and National Commissioner return. Each is independently required by `Regulation29NotificationSourceEvidenceLinked`. Four negative regressions reject omission of each assessment. This is a documentary-review requirement; it does not itself authenticate external records or prove that either recipient was actually served.


### Form 38 typed identity continuity — 27 December 2026

The Form 38 content record now carries positive identities for the case, applicant, respondent and existing protection order. The application predicate binds those four values to the application identity link; the latter continues to enforce whether the applicant is the complainant or respondent and who the other party is. This removes the previous gap where Form 38 had only generic “identifies applicant/respondent/order” propositions while the actual identifiers lived solely in a parallel identity record. Negative regressions reject a substituted applicant and a substituted underlying protection order. The model verifies identity consistency, not the merits or legal sufficiency of the variation/set-aside application.


### Form 39 typed identity continuity — 27 December 2026

The Form 39 content model now carries positive identities for the case, complainant, respondent, applicant and existing protection order. A new identity predicate binds those values, plus the typed applicant role, to the Regulation 31 identity link. This ensures that the actual notice content cannot silently diverge from the Form 38 application and forwarding records while a parallel identity structure remains internally consistent. Negative regressions reject a substituted applicant and respondent. The court outcome remains distinct from the requested relief; this increment does not decide the merits of the court's decision. Exact-head CI pending.


### Exact-head CI acceptance — Form 38 identity continuity

The Form 38 typed identity fields and application-level identity join passed the pinned Lean build, proof-hole scan and executable model inventory at code head `d2fba3c634943d069a09677ea99b0e51e7512780` in [run 52035725756](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52035725756). Intermediate runs `52035232985`, `52035314460`, `52035447409`, `52035466972` and `52035488450` exposed missing fixture fields and an opaque identity predicate in simp-based regressions. The fixture was completed and the identity predicate made simp-visible; the corrected exact code head passed.


### Regulation 25 destination-artifact provenance — 27 December 2026

Extended `Regulation25WarrantSourceEvidence` so the three downstream operations identify their own concrete artifacts, not merely their record IDs and the warrant identity: the ICMS capture artifact, repository-upload artifact and police-submission artifact each have a positive artifact identity and a separately recorded identity in the corresponding operation record. The linked predicate requires each pair to agree. This is distinct from the already-modelled warrant and protection-order source artifacts and from the three distinct operation-record identities.

Added negative regressions for a mismatched ICMS artifact/record, a zero repository artifact identity and a mismatched police-submission artifact/record. The positive source fixture supplies all three artifact identities. These checks establish model-level provenance joins; they do not prove that a real external system actually captured, uploaded or transmitted the stated artifact. Exact-head CI pending.


### Regulation 28 operation-artifact provenance — 27 December 2026

The Form 36 notice source packet now carries artifact identities for the ICMS capture and prosecutor-docket filing, each paired with the artifact identity recorded by its own operation record. The linked predicate requires positive identities and exact pairwise agreement. This supplements (rather than replaces) the already distinct operation-record identities, Form 36/duplicate-notice source artifacts, clerk-copy dispatch artifact, respondent handing/explanation certificates, and duplicate-notice warrant gateway.

Positive fixture updated; negative regressions reject a mismatched ICMS artifact/record and a zero prosecutor-docket artifact identity. The model still does not establish that the real-world filing or capture actually occurred. Exact-head CI pending.


### Regulation 29 ICMS capture artifact provenance — 27 December 2026

Added a positive ICMS capture artifact identity and a separately recorded artifact identity in the capture record to `Regulation29NotificationSourceEvidence`. The source-evidence predicate now requires both identities to be positive and equal, alongside the existing capture record identity, Form 37/final-order provenance, separate station-commander and National Commissioner notifications and returns, service-before-capture chronology, and the 24-hour notification bound. Added a negative regression for a capture-record/artifact mismatch. Exact-head CI pending.


### Regulation 30 forwarded-copy origin — 27 December 2026

The Form 38 source packet now explicitly records the document identity from which the copy forwarded to the other party was produced. The linked predicate requires that origin identity to equal the Form 38 document identity filed with the clerk, while retaining a separate forwarded-copy artifact identity and its forwarding-record match. This closes a provenance ambiguity: the copy must be the same application, not merely a packet carrying the same case, application and other-party identifiers.

Added a positive fixture and a negative regression rejecting a forwarded copy attributed to a different Form 38 document. Exact-head CI pending.


### Regulation 31 party-copy origin — 27 December 2026

The Form 39 source packet now records the originating Form 39 document identity for each forwarded party copy. Both complainant and respondent copy-origin identities must equal the Form 39 document identity in the court record. Each forwarded copy retains its own separate artifact identity and forwarding-record match; the two copies remain distinct from one another and from the court-record artifact. Positive fixture updated; negative regressions reject either party copy being attributed to a different Form 39 document. Exact-head CI pending.

### Regulation 33 system-capture artifact provenance — 27 December 2026

Extended the appeal/review register source packet with artifact identities for the notice's ICMS capture, the notice's repository upload and the outcome's repository upload, each matched to the artifact identity in its operation record. Where an outcome includes a related court order, its ICMS capture artifact identity is conditionally required and must match its capture record; when no order exists, all related-order capture identities must be absent. Positive fixtures cover order-present and no-order branches; negative regressions reject mismatched capture artifacts and a missing/mismatched conditional order-capture artifact. This supplements existing distinct notice/outcome/order artifacts and register/repository record identities. Exact-head CI pending.


### Consolidated CI verification — 27 December 2026

The following final code increments passed both the pinned Lean build and executable model inventory:
- Regulation 25 destination-artifact provenance: `33e11cbc40011ab3b3b0be31496cb3eccd305353`, run `52037961324`.
- Regulation 28 ICMS/docket artifact provenance: `94736f1457534c656b6f8b42385a376996887eab`, run `52038530277`.
- Regulation 29 ICMS capture artifact provenance: `69197084cc5e1c0e81569a353efdd24ed1d77562`, run `52038900250`.
- Regulation 30 Form 38 forwarded-copy origin: `30016ee931a73f970045469aea1371f72499978d`, run `52039163969`.
- Regulation 31 Form 39 party-copy origin: `52151788c1b7d337cc8937756a367291e385d006`, run `52039581080`.
- Regulation 33 register/system-capture artifact provenance: `d253d4dff8c65ae82218dc5f2f6c7df66c15f028`, run `52039717717`.

The corresponding source-note, ledger and completion-document commits also passed their recorded CI runs: Regulation 25 runs `52038015761`, `52038032294`, `52038055210`; Regulation 28 runs `52038584896`, `52038605347`, `52038628823`, `52038649714`; Regulation 29 runs `52038950617`, `52038971813`, `52038998800`; Regulations 30–33 runs `52039220662`, `52039238715`, `52039263951`, `52039769315`, `52039787860`, `52039814954`.

Intermediate semantics-only commits `d45ae86`, `da3b731`, `f1d181b`, `d06ecf3`, `b0c6c12` and `ac31b8f` were tested before their corresponding verification fixtures were added; their executable model-inventory failures were caused by the intentionally incomplete intermediate structures. The following fixture commits passed. In every case the Lean build passed, and the CI proof-shortcut scan passed; the intermediate inventory failures remain in Actions history. No `sorry`, admitted proof or proof-hole shortcut was added.


### Regulation 34 party-specific means-finding provenance — 27 December 2026

The Regulation 34 financial-assistance join now identifies the party or parties whose lack of means at the time service is required grounds the court's decision. The means-finding subject list is constrained to the complainant and/or respondent, contains no duplicate identities, and must agree with the two corresponding statutory lack-of-means facts. Documentary source evidence repeats the same subject list and its record copy, preventing the means proof from being silently attributed to the wrong party.

Positive coverage includes complainant-only and both-parties means findings. Negative regressions reject a complainant-only finding attributed to the respondent, omission of the respondent where both parties lack means, and divergence between the court's subject list and the source record. The no-order path remains possible despite asserted eligibility; no discretionary State-payment order is fabricated. Exact-head CI pending.


### Regulation 35 — imported Legal Aid Regulation 13 decision gates — 27 December 2026

Extended the existing person-scope model to represent the actual domestic-violence-specific rules in Legal Aid South Africa Regulation 13, as amended. Initial consultation and court-hearing representation are distinct purposes. An initial consultation must cover advice on rights, procedure and prospects. Court-hearing representation requires good prospects of success and, separately, at least one of: the opposing party is represented by a legal practitioner or is a legal practitioner; the applicant is over 60; or the applicant is disabled. The applicant and case identities must join to a person already in the Regulation 35 case scope.

The model deliberately separates the Legal Aid Regulation 13 "over 60" test from the Domestic Violence Regulations' defined "older person" category. It also does not infer an automatic grant: the source says legal aid "may" be granted, so these predicates encode the relevant gateway, not a mandatory award or an exhaustive means-test/administrative determination.

The imported-source evidence now identifies the full amendment chain recited by R.680: GN R.745 (GG 41005, 26 July 2017), GN R.498 (GG 42338, 29 March 2019), and GN R.680 (GG 44936, 6 August 2021). It records distinct source documents/artifacts, locators, provenance/authenticity assessments, and the replacement of both Regulation 13(1) and 13(2). Positive fixtures cover initial consultation, represented-opponent hearing, over-60 applicant and disabled applicant routes. Negative regressions reject missing good prospects, omitted consultation advice, and applicant identity mismatch. Source-version regressions reject omission of the 2021 substitution and incomplete R.498 source evidence. Exact-head CI pending.

Outstanding: complete the applicability review of other provisions of the Legal Aid Regulations imported by Regulation 35 "insofar as they may be applicable" to DVA cases. The present implementation formalises the directly tailored Regulation 13 gateway; it does not claim that every general Legal Aid Regulations qualification, limitation, means-test, contribution, or termination rule has been exhausted.


### Regulation 35 — Legal Aid Regulation 2 general-policy boundary — 27 December 2026

Added `Regulation35LegalAidGeneralPolicy` and `Regulation35LegalAidGeneralPolicyLinked` to represent the relevant general policy where the DVA proceeding is a civil matter. It distinguishes: (i) a child physically resident in the Republic; (ii) a non-child civil applicant who qualifies under the applicable legal-aid rules, is physically resident, and is a citizen or permanent resident; and (iii) the exceptional non-resident route, requiring exceptional circumstances and issues justiciable in a Republic court. The applicant must be a natural person. The model also requires the physical-presence enquiry to be factual and undertaken at application, and explicitly excludes legal entitlement to reside as a criterion in that factual enquiry.

The child route does not incorrectly import the adult civil applicant's citizenship/means conditions. The general policy is conditional on the matter being civil; this avoids applying Regulation 2(3)'s civil-matter requirements indiscriminately to other proceedings. Positive regressions cover an ordinary resident complainant, a resident child, and an exceptional non-resident. Negative regressions reject resident non-child applicants without citizenship/permanent-residence status, a non-resident without justiciable issues, non-natural persons, and missing factual presence assessment. This remains an eligibility framework, not an automatic grant. Exact-head CI pending.


### Regulation 35 — CPI-adjusted civil means test and child-family assessment — 27 December 2026

Added a date-effective Regulation 27 means-test schedule rather than embedding the 2017/2019 monetary limits as timeless constants. The 1 April 2026 schedule records individual net monthly income below R9,400; household net monthly income below R10,200; movable assets up to R173,300 where the applicant has no immovable property; and combined net immovable/movable assets up to R812,800 where immovable property is owned. A property-owning applicant must reside in at least one owned property unless Legal Aid South Africa has decided otherwise. Schedule source evidence is separately identified and must match the values used by the assessment.

The assessment joins case and applicant identities to the Regulation 13 application and Regulation 2 general-policy chain. It requires household-status, income and asset assessments; uses the applicable individual or household income threshold; applies the correct asset route; and requires the child's family means-test record for a child applicant in a civil proceeding. This deliberately does not import the criminal-case automatic-child-qualification rule into civil protection-order proceedings. Positive fixtures cover an individual complainant and a child/family household. Negative regressions reject income equal to the strict published threshold, household income equal to its threshold, an owner-occupier exception omitted, and a threshold schedule that differs from the sourced values.

The monetary schedule is effective from 1 April 2026 and must be replaced or extended when Legal Aid South Africa publishes a later CPI revision. The statutory annual CPI adjustment under Legal Aid Regulation 27(7) remains the underlying mechanism; the 2026 figures are not hard-coded as permanent statutory amounts. Exact-head CI pending.


### Regulation 35 — Regulation 28 income/asset treatment and evidence — 27 December 2026

Added `Regulation35MeansTestTreatment` and `Regulation35MeansTestTreatmentCompliant`, joined to the exact Regulation 27 assessment and its income/asset calculation artefacts. The model enforces the Regulation 28 adjustments: SASSA grants received are excluded from income; spousal maintenance or child support received is included; assets controlled through a trust/company/other legal personality for the applicant's or specified related person's benefit are included in net assets; and litigation or possible litigation against a spouse is assessed as if the applicant did not have a spouse. If documentary proof or written asset disclosure is requested, it must be supplied. Proof of natural-person status and indigence is required. Forensic investigation is represented as an optional event, not an obligatory step.

Positive coverage exercises all relevant adjustments and disclosure duties together. Negative regressions reject failure to exclude a SASSA grant, failure to include maintenance/child support, omission of controlled assets, failure to neutralise spouse status in spouse litigation, missing requested documentary proof/disclosure, missing indigence proof, and calculation-artifact substitution. The exact applicant and assessment identities are preserved across the calculation evidence.

The first verification attempts exposed a fixture-construction issue: the added assessment identity fields were not present in the earlier means-test fixture, and alias definitions obscured the concrete application record during simplification. The fixture now has explicit positive assessment and calculation-artifact identities, and the proofs refer directly to the concrete complainant/child application fixtures. Failed runs 52045560064, 52045602033, 52045687916 and 52045860153 remain in Actions history. Pinned Lean build and proof-hole checks pass at code head `a034c5ad1d715c10cffa60ddc746a38ad7d7b2df`, run 52046129523; executable model inventory is still running. No exact-head acceptance is claimed until that step completes.


### Regulation 34(2) — civil-witness allowance branch under Magistrates' Courts Act s 51bis — 27 December 2026

Added a bounded cross-statute model for the civil-witness allowance branch incorporated by Regulation 34(2). A witness who attends the identified DVA proceeding is distinguished from a person necessarily required to accompany that witness because of youth or infirmity (including infirmity due to old age). The prescribed allowance is linked to a separately identified and source-verified section 51bis tariff instrument and provision, including an effective-at-attendance-date condition; tariff amounts are parameters, not hard-coded statutory constants. The court's section 51bis power to order no allowance or only a portion is represented explicitly: a zero order yields zero, a partial order must be below the prescribed tariff, and absent such a reduction the prescribed amount is used.

Positive fixtures cover the witness and necessary-companion paths. Negative regressions reject a companion without the statutory necessity/ground, a non-civil proceeding incorrectly routed through the section 51bis civil-witness tariff, a positive amount despite a no-allowance order, a purported partial award equal to the full tariff, stale tariff effectiveness, mismatched tariff-record identity and a non-section-51bis source instrument.

Scope limitation: this formalises the section 51bis civil-witness tariff branch, not every possible provision of the Magistrates' Courts Act that may apply to witnesses in other categories of DVA proceedings. The Gazette tariff remains external and versioned; no historic amount is treated as permanently current. Exact-head CI pending.


### Regulation 34(2) witness financial assistance — exact-head acceptance — 27 December 2026

The section 51bis civil-witness allowance branch passed the pinned Lean build, proof-hole scan and executable model inventory at code head `5f18b4756d611c7a5fd654b6d87d2dd6c0d21fe7`, CI run 52048474339. The model distinguishes the attending witness from a necessary companion on the statutory youth/infirmity ground, joins the current applicable tariff source to the attendance date, and preserves the court's power to disallow or reduce the prescribed allowance. The formalisation is explicitly bounded to civil-witness tariffs under section 51bis; broader possible Magistrates' Courts Act witness provisions remain a separate applicability review. The detailed source audit is `source/regulation-34-witness-allowance-cross-statute-audit-2026-12-27.md`.


### Regulation 35 — Legal Aid Regulation 9 civil merits and child-protection exception — 27 December 2026

Added the general civil-matter gate incorporated through Regulation 35: good prospects of success, good prospects of enforcement, and necessary resources, with a written merit report where applicable. The Legal Aid Regulation 9(3)(c) exception is represented narrowly: a domestic-violence matter to protect a child's best interests does not require a merit report, but the substantive merits, enforcement and resource conditions remain. The exception is bound to a positive protected-child identity and to a child classified in the same Regulation 35 case scope; it is not a free-standing boolean. Positive fixtures cover ordinary civil DVA and child-protection cases. Negative regressions reject missing enforcement prospects/resources, omitted required report, missing report preparation, imposing the report requirement on the child exception, and substituting a non-child identity. Source reconciliation is documented in `source/regulation-35-legal-aid-crosswalk-2026-12-27.md`. Pinned Lean build and proof-hole scan passed at the current code increment; executable model inventory is pending.


### Regulation 35 — child identity and civil-waiting-period priority — 27 December 2026

The child-best-interests merit-report exception is now linked to a positive protected-child identity that must resolve to a person classified as a child in the same case scope. A second cross-reference from Legal Aid Regulation 9(6), inserted by the 2021 amendment, is modelled: where a waiting period is applied to a civil matter involving a child, the matter must receive priority treatment. The child-involved classification is itself joined to a child identity in the same case scope. Negative regressions reject missing priority where the waiting-period trigger applies and a child-involved claim unsupported by a child in the case scope.

The core Regulation 9 civil-merits model, including the child-identity link, passed the pinned Lean build, proof-hole scan and executable model inventory at code head `ef495a85cfa4b901c8cc5e0dd289d0afcea0b5e9`, run 52048966707. The subsequent Regulation 9(6) priority extension is now in CI at latest code head `5410d105d31328bfc1fdc64fcc384477bc026954`, run 52049212874; exact-head acceptance for that extension is pending.


### Legal Aid Regulation 11(12) — concurrent civil legal-aid matters — 27 December 2026

Added `Regulation35ConcurrentCivilMatterDecision` and its linked predicate. The applicant's active civil-matter identities must be positive, unique and include the primary DVA matter. Where more than one civil matter is active, the model requires a positive approval identity matched to its record, an approval assertion, good prospects across the matters, and aggregate costs justified by the benefit to the applicant. A single active matter does not require an approval. The model deliberately does not invent a prohibition on recording an approval where only one matter is active.

Positive regressions cover a single matter without approval and multiple matters with approval. Negative regressions reject missing approval, substituted approval-record identity, absent good prospects, unjustified aggregate costs and omission of the primary DVA matter from the active list. The crosswalk now identifies Regulation 11(12) as part of the Regulation 35 incorporation review. Exact-head CI pending.


### Legal Aid Regulations 11(1), 11(9) and 11(12) — civil exclusions and concurrent matters — 27 December 2026

Added an applicant- and case-bound Regulation 11 grant gate. A grant requires substantial and identifiable material benefit, unless the matter is impact legal services or equality-court litigation; a grant is barred where the applicant is entitled to representation at State Attorney or government-department expense. A denied grant is not forced to satisfy grant criteria. The separate Regulation 11(12) concurrency model limits the applicant to one active civil legal-aid matter unless a positive approval is recorded and matched to its record, all matters have good prospects, and aggregate costs are justified by the benefit. Single-matter applicants need no approval. Positive and negative regressions cover both express material-benefit exceptions, duplicate State-funded representation, applicant identity mismatch, multiple-matter approval, approval provenance, prospects, cost-benefit and primary DVA matter membership.

The 2021 amendment to Legal Aid Regulation 11(3) changes the small-claims exception; its exact amended wording remains in the crosswalk's outstanding source reconciliation rather than being inferred from the original 2017 text. Exact-head CI pending.


### Legal Aid Regulation 31 — partial-subsidy decision — 27 December 2026

Added `Regulation35PartialLegalAidAssessment` and its linked predicate. Under the 2021 amendment, partial subsidy is available for an applicant who fails the means test. The model records the three mandatory decision factors—substantial injustice if aid is not provided, ability to afford own representation, and ability to adjust standard of living—and requires all to be considered when a partial-aid decision is made. For civil matters, it also requires consideration of whether Legal Aid Regulation 9(1) is met. The factors are deliberately treated as matters to consider, not as automatic conjunctive eligibility conditions. A granted partial subsidy must carry a contribution-schedule identity for the Regulation 32 mechanism.

Positive coverage includes a civil DVA applicant who fails the means test, with each factor considered and a contribution schedule identified. Negative regressions reject a grant without means-test failure, omission of each mandatory factor, omission of Regulation 9 consideration for a civil matter, and absence of contribution-schedule identity. Exact-head CI pending.


### Legal Aid Regulations 31–32 — partial subsidy and contribution lifecycle — 27 December 2026

Added `Regulation35LegalAidContributionEvent`, its join to the exact Regulation 31 partial-aid assessment, and `Regulation35LegalAidContributionSourceEvidence`. A partial-aid grant requires a positive contribution-schedule identity, a positive Manual contribution amount and monthly-in-advance payment status. The lifecycle models the four statutory stopping events: full cost recovery, cessation of a criminal trial, conviction plus direct imprisonment, and finalisation of a civil matter. A contribution stream must stop when a stopping event occurs and cannot be marked stopped without one. The model also records discretionary amendment of the contribution amount following changed circumstances and requires a court order granting aid to an applicant who exceeds the means test to provide for a contribution.

The source evidence joins the schedule identity and amount to the Manual and its record, with locator, origin, authenticity and effective-period assertions. Positive regressions cover ongoing civil contributions, civil finalisation and full cost recovery. Negative regressions reject failure to pay monthly in advance, continued contributions after civil finalisation, premature stopping, missing contribution terms in an above-means court order, substituted Manual schedule identity and substituted Manual amount. Exact-head CI pending.


### Regulation 26 operational-artifact provenance — 27 December 2026

Extended `Regulation26FurtherWarrantSourceEvidence` beyond distinct operation-record identities. The repository warrant capture, relevant-information capture, police-station submission and electronic complainant notification now each carry a separate positive artifact identity and the corresponding identity recorded by that operation. The linked predicate requires each artifact/record pair to match and requires all four operational artifacts to be mutually distinct. Existing distinct record identities, same-day equality, warrant/order/case/party/station continuity and source-origin assertions remain in force.

Positive fixture updated. Negative regressions reject a mismatched repository-capture artifact, reuse of the warrant-capture artifact for relevant information, and a zero-valued complainant-notification artifact. This closes a model-level evidence gap: a distinct operation record could previously exist without identifying the concrete artifact it captured or transmitted. It does not prove that external repository, police or notification systems actually performed the operation. Code commit `898e833d4b4094b8233354b2afc6d10d8974a41f`; verification commit `ad0f17556ce6deb499a81c756486130c41f9bbb3`. Exact-head CI pending.


### Regulation 27 police-bundle artifact separation — 27 December 2026

The Form 35 source packet already identified four separate artifact roles: the complainant's affidavit, the protection-order copy, the original warrant and the police receipt. The linked predicate now explicitly requires these four positive artifact identities to be pairwise distinct. This prevents a source packet from satisfying each role by relabelling one physical/electronic artifact as several different documents, even if the duplicated record fields are changed to agree.

Added a negative regression that substitutes the protection-order artifact identity for the affidavit artifact in both the affidavit and police-receipt references; the source predicate rejects the collapsed packet. Existing paper/electronic bundle requirements, document identity joins, police-receipt provenance and party/breach identity continuity remain unchanged. The model checks documentary identity separation, not the truth of the underlying alleged breach. Code commit `33d9ab3467653242009620b9efa193bae3155c36`; verification commit `d18a917a297b97276d7cceb41fb9a32e35f843a2`. Exact-head CI pending.
undefined

### Regulation 26 relevant-information capture source origin — 27 December 2026

The Regulation 26 source packet now records source-origin evidence separately for the repository capture of the further warrant and for the capture of the relevant information associated with that warrant. These are distinct operations with distinct operation records and artifact identities; a single repository-capture origin assertion cannot stand in for both. Added a negative regression that removes only the relevant-information capture's source-origin assertion. The identity, artifact/record matching, same-day sequence, and warrant/case/party/station joins remain unchanged. This records provenance of the evidence source; it does not prove that the repository operation occurred. Exact-head CI pending.


**Provenance precision:** later refinements distinguish legal-document identity from digital packaging. Regulation 26 permits the same warrant artifact to be reused across destination operations while retaining distinct operation records; Regulation 27 requires separate legal-document identities but permits shared digital containers. This avoids imposing unsupported file-separation requirements.


**Verification:** Regulation 26's corrected operation/artifact provenance passed full CI at `ce9c511a677c613d73bd666f99cfe72d460ea34d` (run 52053878021); Regulation 27's document-identity/shared-packaging boundary passed full CI at `cbb6b3b7a40de4d8041c01e95a013a55b3fc8a85` (run 52054009777).


### Regulation 26 affidavit submission-mode enforcement — 27 December 2026

A review against Regulation 26(3) found that `affidavitSubmissionMode` was declared but never consumed by `Regulation26Compliant`; the model could therefore label an affidavit as hand-delivered while providing no hand-submission evidence, or claim both routes simultaneously. Added explicit `affidavitSubmittedByHand` and `affidavitSubmittedElectronically` evidence. The selected mode now requires its corresponding submission fact and rejects the opposite route. The positive electronic fixture now proves the electronic path; the base positive fixture proves hand delivery. Negative regressions reject electronic-only evidence under the hand mode and dual-route evidence under the single selected mode. This models the two permitted methods without preferring one. Statutory basis: Regulation 26(3), Gazette 48428, 14 April 2023, printed p. 281. Exact-head CI pending.


### Regulation 26 affidavit submission route and clerk-record agreement — 27 December 2026

Regulation 26(3)'s affidavit submission mode is now operational rather than descriptive. The model requires evidence that the affidavit was submitted by the selected route (hand delivery or electronic submission), rejects evidence for the mutually exclusive route, and binds the route recorded in the clerk-side source evidence to the mode selected in the further-warrant event. Positive fixtures cover both hand and electronic submission; negative fixtures reject hand-mode/electronic-only evidence, a contradictory clerk record, and dual-route evidence under one selected mode. This is a consistency model for the permitted alternatives; it does not independently attest to a clerk's external actions. The electronic-source positive fixture was moved after its mode declaration after CI exposed a Lean declaration-order error. That error is retained in Actions history; corrected exact-head CI is running at commit `57d448d04d6a839c1b5d1fbec174da62b0eca533`, run 52060702615.


### Regulation 29 shared-document / separate-service precision — 27 December 2026

The earlier predicate required the station-commander and National Commissioner notification artifacts to have different artifact identities. That was too strong: Regulation 29 requires notification to two distinct recipients and service under Regulation 32, but does not require two different underlying digital files. The model now permits the same Form 37 artifact to be included in both recipient-specific service packets. Recipient identity continuity, separate service objects, separate service-return artifact identities and record identities, chronology, the 24-hour outer limit, and ICMS capture remain independently enforced. The former negative regression has been replaced by a positive shared-artifact regression. This preserves distinct legal service events without inventing a separate-file requirement. Exact-head CI pending.


### Regulation 28 Form 36 certificate-to-notice provenance — 27 December 2026

The official Form 36 contains a single member certificate recording both that the original notice was handed to the respondent and that its contents were explained. The source model already represented the handing and explanation assertions separately, but their document identities were not joined to the Form 36 notice document itself. Added explicit document-identity references from each certificate assertion to the notice document and require both to resolve to the same Form 36 document filed in the docket. The positive fixture now models both certifications as parts of Form 36; negative regressions reject either certificate being attributed to a detached document. This does not require separate binary artifacts for the two certification assertions. Statutory/form source: Government Gazette 48428, 14 April 2023, Regulation 28(1)–(2), Form 36 certificate, printed pp. 18 and 354. Exact-head CI pending.


### Regulation 29 return-record identity in ICMS capture — 27 December 2026

The Regulation 29 source predicate already required separate positive station-commander and National Commissioner return-record identities, separate return artifacts matched to their ICMS references, and a recorded assertion that each return matched its service and ICMS capture. It did not explicitly bind each return-record identity itself to the ICMS capture record. Added `stationReturnRecordIdentityInICMSCapture` and `commissionerReturnRecordIdentityInICMSCapture`; each must equal its recipient-specific return-record identity, and the two return records remain distinct. Positive fixture updated. Negative regressions independently reject a mismatched station-return ICMS reference and substitution of the station return's record identity for the Commissioner's. This tightens record-level traceability without requiring separate ICMS capture events or distinct binary copies. Statutory basis: Regulation 29(3), which requires capture of Form 37 and both returns on ICMS. Exact-head CI pending.


### Regulation 29 recipient-specific service-event binding — 27 December 2026

Strengthened `Regulation29RecipientService` so each of the two services has explicit positive identities for its service event, intended recipient, Form 37 document, notification artifact and service-return record. `Regulation29NotificationSourceEvidenceLinked` now joins those fields to the actual station-commander and National Commissioner identities, the common Form 37 document, the corresponding recipient-specific notification artifact and the corresponding return-record identity. The two service-event identities must be distinct; the underlying Form 37 document may remain shared, preserving the earlier correction that the Regulation does not prescribe separate digital files. Positive hand and electronic service fixtures now carry the full identity tuple. Negative regressions reject assigning the Commissioner's recipient identity to the station service and reusing the station return record for the Commissioner's service. This closes a structural gap where two service objects existed but their own recipient and return identities were not part of those objects. The model does not prove real-world delivery or recipient receipt. Exact-head CI pending.


### Regulation 29 service-event regression coverage expanded — 27 December 2026

Expanded the negative regression set around the new service-event identity tuple. In addition to recipient substitution and return-record substitution, the suite now rejects reuse of one service-event identity for both recipients, a service event citing a Form 37 document other than the court-record document, and a service event citing a notification artifact other than the one in its recipient-specific packet. The shared-Form-37 positive case remains: a common document/artifact can be served to both recipients through two distinct events with two separate return records. Exact-head CI pending.


### Regulation 29 return timestamp consistency — 27 December 2026

Each recipient-specific `Regulation29RecipientService` now carries the service timestamp recorded in its return. Compliance requires this return timestamp to equal the service-event timestamp; the source-evidence chronology already binds that event timestamp to the notification and subsequent ICMS capture. Added a negative regression for a station-commander return whose recorded time differs from the service event. The positive fixtures cover the distinct hand and electronic service timestamps. This prevents a return from passing merely because it states that date/time was recorded while its actual recorded time is inconsistent with the event chronology. Exact-head CI pending.


### Exact-head CI acceptance — Regulation 29 service and return identity chain

The final Regulation 29 service/return refinements passed the pinned Lean build, proof-hole scan and executable model inventory. The recipient-specific service-event tuple (distinct event IDs; correct station-commander/National Commissioner recipient; common Form 37 document; recipient-specific notification artifact; and corresponding return record) plus the shared-Form-37 positive case and expanded negative regressions passed at code head `be18a6de40799fc18b43e1ee59528ad8c683bcba`, Actions run [52065433468](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52065433468). The subsequent return-time equality refinement passed at code head `ae65456f6900d3b403c48a3fe191628505a7f4ce`, run [52065695134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52065695134). The return-record-to-ICMS capture join and its two regressions passed at `84c57f8b23d87060c8ac961bed3dc8db4adb6cde`, run 52064376262. Intermediate failures caused by incomplete fixture updates and an initially inconsistent shared-artifact positive case remain visible in Actions history; the corrected final code heads passed. The source audit now marks earlier distinct-binary-artifact assumptions as superseded rather than silently erasing that history.


### Regulation 25 Form 33 field-level content formalisation — 27 December 2026

Added a typed `Regulation25Form33Content` model and made it a mandatory part of `Regulation25Compliant`; the prior `warrantCorrespondsSubstantiallyWithForm33` assertion remains as the separate substantial-correspondence judgement. The typed fields cover the court district and sitting place, application number, applicant/respondent identification (identity number or date of birth), the protection-order grant court/date, section 8(1)(a) authorisation, the suspension-until-breach-and-service wording, the complainant's breach affidavit and its nature/circumstances, police arrest authority upon receipt, immediate arrest under section 8(4)(b), the alleged section 17(1)(a) offence, issue place/date and magistrate signature. Positive fixtures updated. Regressions reject omission of the suspension condition, omission of both applicant identifiers, and omission of the prior-service condition; a positive regression confirms date of birth alone is accepted where the form permits ID number/date of birth. This formalises prescribed-form content, not the substantive evidential grounds for issuing or executing a warrant. Source: official Gazette 48428, Form 33, printed p. 348 (PDF page 83), and Regulation 25(1), printed p. 280. Exact-head CI pending.


### Form 33 party-identity binding — 27 December 2026

Refined the new typed Form 33 model to carry positive applicant and respondent identities, not merely booleans asserting that identifying particulars are present. The Regulation 25 source-evidence predicate now binds the Form 33 applicant identity to the complainant identity carried through the order and station-choice record, and binds the Form 33 respondent identity to the respondent identity carried through the protection order and warrant. Added negative regressions rejecting zero/unbound applicant and respondent identities. This is an identity-continuity invariant, separate from the form's alternative identifier particulars (identity number or date of birth). Exact-head CI pending.


### Form 33 source-packet party identity regressions — 27 December 2026

Added source-link negative cases that preserve the surrounding warrant and court-record packet but substitute the applicant identity recorded in Form 33, or the respondent identity recorded in Form 33. Both are rejected by `Regulation25WarrantSourceEvidenceLinked`. These regressions specifically exercise the new direct equality between Form 33's typed applicant/respondent identity fields and the complainant/respondent identities in the source packet; they are not merely tests of the independent positive-ID guards. Exact-head CI pending.


### Form 33 operative arrest-instruction regression coverage — 27 December 2026

Expanded the Form 33 field-level negative suite beyond the suspension and service preconditions. It now independently rejects omission of the complainant's obligation to submit a breach affidavit, omission of the affidavit's required nature/circumstances description, omission of the police authority to arrest immediately upon receipt, omission of the section 8(4)(b) arrest reference, omission of the alleged section 17(1)(a) offence reference, and omission of the magistrate's issue signature. This makes the typed predicate exercise the operative instructions in the prescribed warrant, rather than treating the statutory text as one indivisible checkbox. Exact-head CI pending.


### Exact-head verification — Form 33 typed content and party identity — 27 December 2026

The Form 33 typed-content model, its applicant/respondent identity continuity, and the expanded negative regressions passed exact-head CI at code commit `72ffda7859d145dbce0ee3dee9de0b4617fb49f1`, Actions run [52074246222](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52074246222). All required stages passed: patch checks, admitted-proof/proof-hole scan, pinned Lean build and executable model inventory. The suite now rejects omissions of the suspension condition, prior service, affidavit requirement and contents, immediate-arrest instruction, sections 8(4)(b) and 17(1)(a) references, magistrate signature, applicant/respondent identifiers, and mismatches between Form 33 party identities and the source packet. Positive cases include date-of-birth substitution for applicant ID number. Earlier fixture and simp-normalisation failures remain in Actions history; the final exact code head passes. The next source-unit target is a proportionate review of Regulation 26/Form 34 for any remaining field-to-identity or conditional-content gaps, not a repetition of the completed broad affidavit model.


### Regulation 27(2)(a) — express contravention statement in Form 35 — 27 December 2026

The typed `Regulation27Form35Content` model now requires `statesRespondentContravenedProtectionOrder`, separately from the fields that identify breach dates, places, the breached term and the full manner or extent of the contravention. This is deliberate: the prescribed Form 35 asks the complainant to state that the respondent contravened the protection order, then supplies particulars of that contravention. The positive fixture records the express statement; a negative regression rejects its omission even where all particulars remain present. The first exact-head run after the predicate change failed because the existing fixture had not yet been extended; the fixture and regression are now updated in commit `8f9fc2dee1d7bc4ed2b611d5963b436b47c35314`, and its CI run is being checked. The earlier successful run `52074638617` predates this new predicate and is not treated as verification of it.


### Regulation 25 Form 33 party-identity join — 27 December 2026

Strengthened `Regulation25WarrantIdentityLinked` so the complainant identity already joined across the protection order and chosen-station instruction must equal the applicant identity carried inside `Form33Content`; likewise, the respondent identity joined across the protection order and warrant must equal the respondent identity inside Form 33. Previously, the source-evidence predicate linked these identities, but the ordinary warrant-join predicate could be evaluated without source evidence and did not itself enforce the Form 33 party match. Added two negative regressions that independently substitute the applicant or respondent identity in the identity link. This makes the invariant hold at the warrant-join level, not only when source provenance is supplied. Exact-head CI pending.


### Regulation 25 Form 33 — enumerated suspended-warrant breach trigger — 27 December 2026

The official Form 33 wording does not merely say that execution is suspended until an unspecified breach. It says execution is suspended until the respondent has breached a **prohibition, condition, obligation or any other order** in the protection order, and that the respondent was served with the protection order. Added `statesSuspensionNamesProhibitionConditionObligationOrOtherOrder` to `Regulation25Form33Content` and made it mandatory alongside the existing suspension and prior-service fields. Updated the positive Form 33 fixtures and added a negative regression rejecting a generic breach statement that omits the enumerated categories. Source: Government Gazette 48428, Form 33, printed p. 348 / PDF page 83, lines 3823–3825 in the extracted official PDF. This is a prescribed-wording check, not a finding that the underlying breach has occurred or that the substantive section 8 execution conditions are factually satisfied. Exact-head CI pending.


### Regulation 26 Form 34 court-heading fields — 27 December 2026

The official Form 34 heading separately provides fields for the magistrate's court district, the place at which the court is held, and the application number. The existing Form 34 model had positive court and case identities, but those identities alone did not establish that all three prescribed heading fields were recorded. Added `identifiesCourtDistrict`, `identifiesCourtSittingPlace` and `recordsApplicationNumber` to `Regulation26Form34Content` and made all three mandatory. The positive fixture now records each field; three independent negative regressions reject omission of each field, including omission of the application number despite the model's internal case identity being present. Source: Government Gazette 48428, Form 34, printed pp. 349–350 / PDF pages 84–85, lines 3841–3849. Exact-head CI pending.


**Latest Form 34 refinement:** the formalisation now separately checks the applicant/respondent case-heading particulars against their Part A identities, rather than assuming the later affidavit particulars cover the heading. See `source/regulation-26-form34-field-reconciliation-2026-12-26.md`.


### Form 34 heading regression completion — 27 December 2026

Completed the heading-field regression matrix with an additional independent negative case for omission of the respondent's name from the case-heading block. The complete set now rejects applicant identity mismatch, omitted applicant name, omitted applicant ID/date-of-birth, respondent-heading identity mismatch, omitted respondent heading name, and omitted respondent heading ID/date-of-birth. These are separate from the Part A complainant/respondent particulars. The source comparison uses the Department of Justice's official Form 34 (J591) PDF, page 1, lines 16–26, and page 2, lines 55–60. Exact-head CI pending.


### Form 34 commissioner signature — 27 December 2026

A second pass over the official Form 34 (J591), page 2, identified the signature line immediately above the Justice of the Peace/Commissioner of Oaths designation. The model already required the commissioner's acknowledgement, full names, designation, appointment area and work address, but did not separately require the commissioner's signature. Added `commissionerSignatureRecorded` to `Regulation26Form34Content` and made it mandatory; both positive Form 34 fixtures now include it, and a negative regression rejects an otherwise complete certification with the commissioner's signature omitted. Official source: Department of Justice, Form 34 (J591), page 2, lines 83–93. This checks presence of the prescribed signature field, not the authenticity or legal qualification of the signatory. Exact-head CI pending.


### Regulation 26(4)(d) electronic-notification content — 27 December 2026

Regulation 26(4)(d) requires the clerk to notify the complainant electronically that **both** the certified copy of the second/further warrant and the protection-order copy have been submitted to the police station chosen by the complainant. The prior model required an electronic notification, a same-day timestamp, a notification artifact and identity joins to the chosen station, but did not require the notification's content to identify both submitted documents and that station. Added three mandatory content propositions to `Regulation26FurtherWarrant`: `notificationStatesCertifiedFurtherWarrantSubmitted`, `notificationStatesProtectionOrderCopySubmitted` and `notificationIdentifiesChosenPoliceStation`. Positive fixtures updated; three independent negative regressions reject omission of each element. This is a content-completeness requirement joined to the existing notification artifact/record and recipient/station identity chain; it does not establish that an external notification service actually delivered the message. Source: Regulation 26(4)(d), Government Gazette 48428, printed p. 281; official Department of Justice Form 34 does not itself define the notification message, so this requirement is grounded in the operative subregulation rather than inferred from the form. Exact-head CI pending.


**Form certification refinement:** Forms 34 and 35 now require an explicit commissioner signature field in addition to the commissioner acknowledgement and identifying particulars.


### Regulation 28(2)(b) clerk-copy dispatch evidence — 27 December 2026

The source-evidence model now records the delivery mode used in the dispatch record for the copy sent to the protection-order clerk, and requires it to match the mode selected in the Regulation 28 notice (`hand` or `electronic`). It also requires an explicit dispatch-completed proposition, in addition to the pre-existing dispatch record, notice-document/artifact joins and dispatch source-origin/artifact-match checks. Added independent negative regressions for a dispatch record that contradicts the selected mode and a record that exists but does not attest completed dispatch. The positive fixture uses electronic dispatch. This sharpens the evidentiary distinction between a prepared dispatch record and completed submission; it does not independently prove external receipt by the clerk. Statutory basis: Regulation 28(2)(b), which requires the SAPS member to submit a copy of the written notice to the protection-order clerk by hand or electronically. Exact-head CI pending.


### Regulation 28(2)(a) prosecutor-docket filing completion — 27 December 2026

Extended the same source-evidence distinction to the prosecutor's docket copy. A positive docket-filing record and a matching artifact were already required, alongside the filing day being no later than the hearing day; the model now also requires the record to attest that filing was completed. Added a negative regression showing that an extant record/artifact pair with `prosecutorDocketFilingCompleted = False` is insufficient. This is distinct from the clerk-copy dispatch in Regulation 28(2)(b): each obligation has its own record, completion proposition and artifact chain. The model still permits the filing day to be earlier than the hearing day, as the regulation requires filing on or before the hearing date. Exact-head CI pending.


### Regulation 28(2)(b) protection-order clerk recipient identity — 27 December 2026

The clerk-copy dispatch source record now carries both a positive identity for the protection-order clerk and the recipient identity recorded in the dispatch. Compliance requires those identities to agree. Added a negative regression rejecting a completed, correctly routed dispatch whose recorded recipient is a different person/office. Together with the preceding mode-consistency and dispatch-completion requirements, this makes the evidence identify what was sent, how it was sent, to whom it was sent, and whether dispatch was completed. It does not purport to prove external receipt or reading. Exact-head CI pending.


### Regulation 28 protection-order clerk identity in the integrated notice join — 27 December 2026

The integrated `Regulation28IdentityLink` now carries a positive protection-order clerk identity and a separate copy of that identity in the clerk-copy dispatch. `Regulation28IdentityLinked` requires equality between those two values. The source-evidence predicate now also requires the clerk identity recorded in the dispatch evidence to equal the identity already present in the integrated notice join, in addition to matching the dispatch recipient. This closes the previous gap in which a positive clerk identity could be asserted only inside the detached source record without being part of the notice's core identity chain. Added negative regressions for a zero clerk identity, a substituted identity in the dispatch-side join, and a dispatch recipient substituted together with the detached source identity. Existing positive fixture updated. This is an identity-continuity check; it does not establish that an external clerk actually received or read the copy. Exact-head CI pending.


### Regulation 28 hearing-day provenance and deadline binding — 27 December 2026

The typed `Regulation28Form36Content` now carries the calendar day of the hearing stated in Form 36, and completeness requires a positive hearing day. The source-evidence predicate requires its `hearingDay` to equal the day carried by the actual integrated Form 36 notice before applying the Regulation 28(2)(a) condition that the prosecutor-docket filing day is on or before that hearing day. Added a negative regression in which docket filing is still before the source record's claimed hearing day, but that claimed day differs from the Form 36 hearing date; the evidence is rejected. This closes a chronology loophole in which the deadline comparison could be internally true while being measured against a date detached from the notice served on the respondent. The model retains day-level granularity for the filing deadline; Form 36's time and place remain checked by its prescribed-content proposition. Exact-head CI pending.

### Regulation 28 clerk identity refinement — exact-head verification

The integrated clerk-identity join and its regressions passed the full verification pipeline at code head `d502536f0942de780b7f59fa06f694e983ce6cf6`, Actions run [52124058843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52124058843). The Lean build, proof-hole scan and executable model inventory all passed. Earlier failed runs `52123284511` and `52123366609` exposed, respectively, incomplete fixture population and a regression aimed at the identity-link record rather than the integrated notice object; the corrected tests now exercise the intended predicate. Those failures remain in Actions history.


### Regulation 28 prosecutor-docket destination identity — 27 December 2026

The Regulation 28 integrated identity link now carries a positive identity for the prosecutor's docket and a separate docket identity in the filing record. The core identity predicate requires these values to agree. The source-evidence predicate independently joins the docket identity in the filing evidence to both the integrated identity and the filing-record reference. Added negative regressions for a missing docket identity, a mismatched docket identity in the integrated filing-record join, and a source/record pair that consistently names a different docket from the one already established by the integrated notice. The existing positive source fixture identifies one prosecutor docket throughout. This formalises the destination of the Regulation 28(2)(a) filing obligation; it does not establish that the prosecutor personally read or acted on the filed copy. Exact-head CI pending.


### Exact-head verification — Regulation 28 clerk and prosecutor-docket identity chain — 27 December 2026

The Regulation 28 clerk identity join and prosecutor-docket destination identity refinement passed the complete verification pipeline. The integrated clerk identity, dispatch recipient and source record passed at `d502536f0942de780b7f59fa06f694e983ce6cf6`, Actions run [52124058843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52124058843). The prosecutor docket identity, its filing-record reference and the three negative regressions passed at code head `8f856491ae1fb955ef750cf98c8cb813df2a2043`, run [52124950898](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52124950898). The associated audit, ledger, completion-progress and README commits also passed CI (runs 52125033067, 52125069061 and 52125142843). All required stages passed: patch checks, proof-hole scan, pinned Lean build and executable model inventory. The semantics-only intermediate run `52124855178` failed inventory because the new fields had not yet been populated in the positive verification fixtures; the subsequent fixture commit passed. Earlier failed identity-test and fixture iterations remain visible in Actions history.


### Regulation 28 Form 36 case/respondent identity continuity — 27 December 2026

The typed `Regulation28Form36Content` now carries positive `caseIdentity` and `respondentIdentity` values. Form 36 completeness requires both, and the integrated identity predicate requires the Form 36 case identity to equal the case joined across the notice, prosecutor docket and clerk copy, and the Form 36 respondent identity to equal the respondent joined across the notice, handing certificate and duplicate notice. Added independent negative regressions that substitute the Form 36 respondent or case while leaving the rest of the integrated packet unchanged. This closes a gap where Form 36 could be individually complete and the surrounding records internally consistent, yet the form itself could name a different case or respondent. The positive fixture now carries the same case/respondent identities across the form and packet. Exact-head CI pending.


### Regulation 28 sentencing model correction — 27 December 2026

The initial conviction/penalty biconditional has been superseded. On review, it imposed an unsupported requirement that every conviction must result in a fine or imprisonment. The corrected `Regulation28SentenceLawful` instead requires any fine or imprisonment to follow a conviction, while retaining the maximum one-year imprisonment ceiling. It does not invent a mandatory minimum sentence or require a particular sanction merely because a conviction occurred. Added a positive regression for conviction without an imposed fine or imprisonment, alongside the existing negative penalty-without-conviction case and the no-conviction/no-penalty case. The earlier biconditional implementation and its over-strong interpretation remain visible in commit history; the current model is the corrected, narrower invariant. Exact-head CI pending.


### Regulation 30 Form 38 requested-relief identity — 27 December 2026

`Regulation30Form38Content` now contains a typed `requestedRelief` value (`setAside` or `vary`) rather than relying solely on the application wrapper and an untyped statement that relief is identified. Form 38 completeness conditionally requires variation terms when the form itself says `.vary`. `Regulation30Compliant` now requires the typed relief on Form 38 to equal the application-level relief. Added regressions rejecting a variation without terms, a wrapper/form disagreement (Form 38 says vary while the wrapper says set aside), and confirming that a set-aside request need not fabricate variation terms. This closes a semantic split where the form and application could each appear complete while seeking different legal relief. Exact-head CI pending.

### Regulation 28 sentencing interpretation — correction retained in audit trail

The first conviction/penalty biconditional was too strong because it made a sanction mandatory whenever a conviction occurred. It is superseded by the narrower rule: any fine or imprisonment must follow conviction, but conviction alone does not force a particular sentence. The one-year imprisonment ceiling remains. Regressions cover conviction without a sanction and penalty without conviction. This correction is recorded explicitly rather than rewriting the earlier milestone entry.


### Exact-head verification — typed Form 38 relief — 27 December 2026

The Form 38 requested-relief model, its conditional variation-terms requirement, and the wrapper/form equality regressions passed the full Lean pipeline at code head `2d36da77be04eddac5fccf75ed3d39a157a118b8`, Actions run [52129637089](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52129637089). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The preceding failed runs remain in Actions history: `52128896432` first exposed the unpopulated new field in the positive Form 38 fixture and downstream proof fallout; `52128970944` exposed the legacy set-aside fixture still carrying `.vary` in Form 38 after the wrapper was changed to `.setAside`. The corrected fixture now changes both typed values and the exact-head run passes.

### Regulation 28 sentencing correction — exact-head verification

The corrected one-way conviction gateway and no-mandatory-sentence regression passed at `40155e6def5e8cdb86a755f90d718b7e2e932633`, run [52128353494](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52128353494); the added conviction-without-sanction positive case passed at `9d6100f5d5065ee40ab60d9c47ada4c075e52102`, run [52128433075](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52128433075). The over-strong biconditional is superseded; current semantics do not require a sentence merely because a conviction occurred.


### Regulation 31 party-specific delivery-mode provenance — 27 December 2026

`Regulation31NoticeSourceEvidence` now records separate typed delivery modes for the complainant's and respondent's Form 39 forwarding events. The source-evidence predicate requires each recorded mode to equal the corresponding party-specific `Regulation31PartyForwarding.deliveryMode` in the integrated Regulation 30–31 workflow. Added negative regressions rejecting a source record that substitutes electronic delivery for the complainant's in-person event, or in-person delivery for the respondent's electronic event. The positive fixture uses mixed modes and continues to require distinct forwarding record identities, while correctly permitting reuse of the same underlying Form 39 digital artifact for both deliveries. This strengthens traceability without imposing an unsupported requirement that each recipient receive a separately generated document artifact. Exact-head CI pending.


### Exact-head verification — Regulation 31 party-specific delivery modes — 27 December 2026

The Regulation 31 delivery-mode provenance fields and both negative regressions passed the complete CI pipeline at code head `e4886969bd06b4a79cc1226a9c84e455c30081f2`, Actions run [52130810800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52130810800). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The preceding semantics-only commit `ad9c17d0c94f03a426d3553d623de1c0980e7882` failed model inventory because the new source fields had not yet been populated in the positive fixture; the fixture and regression commit then passed. This failure remains in Actions history.


### Regulation 33 source-artifact provenance links — 27 December 2026

Regulation33RegisterSourceEvidence now explicitly identifies the source artefact for each relevant capture/upload operation: notice ICMS capture -> notice artefact; notice repository upload -> notice artefact; outcome repository upload -> outcome artefact; and (conditionally) outcome-order ICMS capture -> related-order artefact. The generated capture/upload artefact remains distinct; the new source reference identifies what the operation is about without assuming byte identity between original and derived copies. When no related order exists, its source-artifact reference must also be absent. Four negative regressions reject substituted source references. A focused source audit has been added at source/regulation-33-register-provenance-audit-2026-12-27.md. Exact-head CI pending.


### Regulation 33 per-row register identity binding — 27 December 2026

The source-evidence model now carries a separate parent-register identity for the notice register row and outcome register row, and conditionally for the related-order register row. Each must equal the stable register identity already established by the integrated entry. The related-order row's parent-register identity must be absent when no related order exists. Added negative regressions for a notice row, outcome row or related-order row imported from a different register despite otherwise matching notice/matter/clerk identities. This closes a provenance gap where the top-level register identity was correct but an individual source row could have originated from another register. Exact-head CI pending.


### Regulation 33 register outcome uniqueness — 27 December 2026

`Regulation33RegisterCollectionCompliant` now requires both notice identities and outcome identities to be unique across the finite register collection. Added a negative regression with two distinct notice identities but the same outcome identity; the collection is rejected. This prevents one disposition from being silently represented as the outcome of multiple separately registered appeal/review notices. The rule is applied at collection level and does not prohibit multiple notices relating to the same matter. Exact-head CI pending.


### Regulation 34 witness allowance claimant distinction — 27 December 2026

Corrected `Regulation34WitnessAllowanceCompliant`: a claimant recorded as the witness must be the witness and cannot be treated as a necessary-companion claim, but the witness's own youth or infirmity is not a disqualifier. The prior model incorrectly required `witnessYouthOrInfirmityGround` to be false for a witness claimant, conflating the witness's personal status with the separate statutory ground for a necessary companion's allowance. Removed that restriction and added a positive regression where the witness claimant is young or infirm while no companion claim is made. The companion branch continues to require a distinct claimant, necessity and the youth/infirmity ground. Exact-head CI pending.


### Regulation 34 partial witness allowance amount — 27 December 2026

The Regulation 34(2) witness allowance model now requires a court-ordered partial allowance to be strictly positive and strictly less than the prescribed tariff. A zero amount belongs to the separately represented court decision to disallow the allowance; it is no longer accepted as a 'portion' merely because it is less than the tariff. Added a negative regression for a partial-allowance decision with a zero payment. Full-tariff and explicit no-allowance cases remain distinct. Exact-head CI pending.


Regulation 34 witness-allowance evidence now binds the applicable section 51bis tariff source to the actual attendance-date key, rather than relying solely on an unjoined effective-date assertion. Exact-head full CI passed for the verification commit in [run 52141282703](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52141282703). See source/regulation-34-witness-allowance-audit-2026-12-27.md and the completion ledger.


Regulation 36 transitional source evidence now joins prior-act and provision identities into the underlying prior-act, repealed-instrument, replacement-instrument and assessment records. Exact-head full CI passed in [run 52141740383](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52141740383); the subsequent audit/documentation commit passed in [run 52141752882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52141752882). See the completion ledger for regressions and the remaining legal-judgement boundary.


Regulation 35 contribution evidence joins the Legal Aid Manual's contribution-period identity to the actual contribution event, with a regression against a mismatched period. Exact-head full CI passed in [run 52141841122](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52141841122). The subsequent 2021-amendment scope correction is undergoing separate verification; see the completion ledger.


### Regulation 35 contribution-period source audit — 27 December 2026

Added [the Regulation 35 contribution-period audit](source/regulation-35-contribution-period-audit-2026-12-27.md). It documents the event/Legal Aid Manual period-key join and negative mismatch regression, while keeping calendar calculations, actual payments and source authentication outside the internal identity key. The broader incorporated Legal Aid gateway and termination reconciliation remains open; exact-head full CI is required for acceptance.


### Regulation 35 — incorporated Legal Aid termination pathways — 27 December 2026

Expanded the incorporated Legal Aid Regulations 32(3) and 33 model to cover the complete non-exhaustive recipient-conduct list, typed practitioner-exit reasons, recipient just-cause, and the distinct further-practitioner appointment route after recipient-level termination. Discretionary termination remains discretionary; the four mandatory civil withdrawal grounds remain separate. See [the source audit](source/regulation-35-legal-aid-termination-audit-2026-12-27.md). Exact-head full CI pending.


### Regulation 37 commencement source identity — 27 December 2026

The commencement event is now joined to the source instrument by a positive identity, source title and instrument commencement date, with negative regressions for substituted values. See [the source audit](source/regulation-37-commencement-source-identity-audit-2026-12-27.md). Exact-head full CI pending.


### Regulation 35 Legal Aid contribution scope correction — 27 December 2026

Corrected the incorporated partial-aid contribution model to match Legal Aid Regulations 31(1) and 32(1): this contribution mechanism is confined to criminal matters, and its three statutory stopping events are full cost recovery, trial cessation and conviction followed by direct imprisonment. The unsupported civil-finalisation route has been removed. See [the updated source audit](source/regulation-35-contribution-period-audit-2026-12-27.md). Exact-head full CI pending.


### Regulation 35 contribution scope — 2021 amendment correction — 27 December 2026

A source-chronology review reversed an intermediate narrowing that had relied on superseded 2017 wording. GN R.680, GG 44936 (6 August 2021) removed the criminal-only limitation from Legal Aid Regulation 31(1), added the civil Regulation 9(1) consideration, and inserted civil-matter finalisation into Regulation 32(1)'s contribution stopping events. The civil contribution route is restored and protected by regressions. The source audit explicitly supersedes the erroneous intermediate note. Exact-head full CI passed for the corrected verification head in [run 52142888903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52142888903), and the subsequent audit commit passed in [run 52142905212](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52142905212).


Regulation 35's expanded Legal Aid Regulation 33 termination model and its source audit passed exact-head full CI, including the executable model inventory, in [run 52142336264](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52142336264) and [run 52142361819](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52142361819).


Regulation 37's commencement-event/source-instrument identity join passed exact-head full CI, including the executable model inventory, in [run 52142931181](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52142931181) and [run 52143016304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52143016304).


### Regulation 35 contribution classification integrity — 27 December 2026

The contribution event must now identify exactly one matter type, civil or criminal. Regressions reject dual and missing classifications, preventing cross-application of the civil and criminal stopping events. Exact-head CI pending; see [the contribution source audit](source/regulation-35-contribution-period-audit-2026-12-27.md).


### Latest accepted section 1 constituent definition — sexual abuse

The four statutory effects—abuses, humiliates, degrades or otherwise violates the complainant's sexual integrity—are formalised. The model proves that the DVA definition does not depend on whether the conduct is a sexual offence under the external Act. No external offence elements are imported. Full CI [52165245832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52165245832) passed at `9c53b7edbec06c5fbd31f8d7be0c8535325769ca`.


### Latest DVA-only section 1 constituent verification — coercive behaviour

The two enacted coercive-behaviour alternatives are separately represented: compelled abstention from conduct the complainant has a lawful right to do, or compelled action the complainant has a lawful right to abstain from doing. Both require compulsion or force; the corresponding lawful-right qualification is kept distinct. Exact-head full CI [52174227555](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52174227555) passed at `766894e8e3cc51a5f287f56c7fefd9eb521f7f24`. The current active handoff identifies respondent/third-party actor attribution as the next integration tranche; see [the execution handoff](docs/ACTIVE_EXECUTION_HANDOFF.md).


### DVA section 1 — respondent attribution and weapon definition

The respondent definition now preserves its own domestic-relationship gateway and direct-commission OR third-party-use alternatives. The third-party actor definition requires outsider status, a respondent nexus (conspiracy, procurement or use), and commission OR aiding. Exact-head full CI [52175049149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175049149) passed.

The weapon definition is integrated into the Act-only core: six paragraph (a) classes retain an opaque Firearms Control Act s 1 qualification; paragraph (b) separately requires an “other” object likely to inflict grievous bodily harm OR a dangerous wound if used to commit an assault. Exact-head full CI [52175429146](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175429146) passed. No external statute content is imported.


### DVA section 1(2)(c) — personal attribution

The Act-only model now treats the deeming consequence separately from the section 1(1) respondent/third-party actor definitions. It binds the same respondent, complainant and actor, requires the respondent's own domestic-relationship gateway and the specific use of the actor, and constructs a distinct personal-attribution proposition. Exact-head full CI is pending; see [traceability](docs/TRACEABILITY.md) and [completion progress](docs/COMPLETION_PROGRESS.md).


### DVA section 1(2)(c) accepted; paragraphs (a)–(b) in progress

The personal-attribution consequence in s 1(2)(c) passed exact-head full CI [52176561511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52176561511). The s 1(2)(a)–(b) model is now integrated into the core: it preserves non-preclusion of the external remedy without modelling that remedy, and preserves the DVA's simultaneous-application rule. Exact-head CI is pending.


### DVA section 1 electronic definitions — 28 December 2026

The DVA-only electronic communication model is integrated and accepted in exact-head full CI [52177875549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52177875549). It preserves the open-ended representations and DVA service-disclosure condition without importing ECA content. The electronic communications identity number module is integrated; it preserves origin OR destination without inventing external numbering semantics. Its exact-head CI is pending. See [traceability](docs/TRACEABILITY.md) and [completion progress](docs/COMPLETION_PROGRESS.md).


### DVA electronic communications network — 28 December 2026

The Act-only network model is integrated into the core and executable inventory. It preserves the DVA's external definition as an opaque cross-reference and separately includes a computer system, exactly as the DVA states. No ECA content is imported. Exact-head CI is pending. See [traceability](docs/TRACEABILITY.md) and [completion progress](docs/COMPLETION_PROGRESS.md).


### DVA electronic communications service — 28 December 2026

The DVA-only service model is integrated into the core and executable inventory. It preserves wholly-or-mainly conveyance, conveyance by any means, electronic communication over a network, and the broadcasting-services exclusion. The singular network wording remains distinct pending a source-grounded join; external broadcasting classification remains opaque. Exact-head CI is pending. See [traceability](docs/TRACEABILITY.md) and [completion progress](docs/COMPLETION_PROGRESS.md).


### DVA electronic communications service provider — 28 December 2026

The Act-only provider model is integrated. It preserves entity/person and licensed/exempted alternatives, keeps Chapter 3 status opaque, and requires nested service evidence satisfying the DVA's own service definition. Exact-head CI is pending. See [traceability](docs/TRACEABILITY.md) and [completion progress](docs/COMPLETION_PROGRESS.md).


### DVA emergency monetary relief — 28 December 2026

The DVA-only definition is now integrated: paragraph (a) compensation and paragraph (b) maintenance are separate, with the seven named expense categories, timing/causation, specified maintenance beneficiaries and duty-of-care conditions. The external maintenance-proceedings reference remains opaque. This does not formalise the separate s 7(4) power. Exact-head CI is pending. See [traceability](docs/TRACEABILITY.md) and [completion progress](docs/COMPLETION_PROGRESS.md).


### DVA emergency monetary relief and emotional abuse — 28 December 2026

Emergency monetary relief is accepted in exact-head full CI [52182187910](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182187910). The emotional, verbal or psychological abuse definition was audited and accepted in [52182373445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182373445). See [traceability](docs/TRACEABILITY.md) and [completion progress](docs/COMPLETION_PROGRESS.md).


### Latest Act-only formalisation — 28 December 2026

The DVA section 1 functionary route now consumes a nested public-health-establishment-official record. It requires both the DVA's qualifying-employment condition and DG: Health designation under a DVA s 18B directive, with person-identity continuity. External establishment law and directive content remain opaque. Exact-head full CI [52191541882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52191541882) passed.


### Latest Act-only formalisation — peace officer (28 December 2026)

The DVA section 1 peace-officer definition is represented by a person-identity-bearing fact and the DVA's opaque cross-reference to CPA section 1. No CPA content is imported. Exact-head full CI [52192143066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52192143066) passed. Downstream DVA consumer identity linkage remains a separate audit.


### Latest Act-only formalisation — capture (28 December 2026)

The DVA definition of capture now requires storage of a document in the qualifying DVA integrated electronic repository, in both the manner and format provided for in DVA s 6A(3)(i) directives. Directive content remains opaque; no delegated instrument is imported. Exact-head full CI [52192542592](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52192542592) passed.


### Latest Act-only formalisation — care giver (28 December 2026)

The DVA care-giver definition is now formalised with the strict age-over-18 rule, the three DVA recipient classes, same-recipient identity binding, and daily-needs responsibility OR substantial contact. The typed definition is integrated into the functionary and s 2A reporting path. Exact-head full CI [52193812557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52193812557) passed.


### Latest Act-only formalisation — clerk of the court (28 December 2026)

The DVA definition now distinguishes the clerk and the expressly included assistant clerk, with both subject to the DVA's referenced section 13 appointment qualification. That external qualification remains opaque. Exact-head full CI [52194164712](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52194164712) passed.


### Current Act-only increment — court definition lineage (28 December 2026)

The DVA-only court definition now preserves all three enacted text states: original Act 116/1998, Act 31/2008 Schedule 1 item 1 and Act 14/2021 s 2. The original family-court alternative is not carried into the later versions; the 2021 change is citation-only. External court classifications remain opaque. Exact-head CI for the expanded three-state model is pending.


### Accepted Act-only formalisation — court definition lineage (28 December 2026)

The DVA-only court definition preserves all three enacted text states: original Act 116/1998, Act 31/2008 Schedule 1 item 1 and Act 14/2021 s 2. The original family-court alternative is confined to the original text; the later versions require the district magistrates' court class. The 2021 citation deletion is represented as a separate text state without a substantive change. External classification remains opaque. Exact-head full CI [52198069379](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52198069379) passed at `4c2a445695fc59b69b3dcda35fc280c162ade22a`.


### Accepted Act-only formalisation — Director-General definition (28 December 2026)

The DVA-defined office is formalised as Director-General: Justice and Constitutional Development. The s 18B(1)(b) consultation reference is bound to that office; the five expressly named departmental Directors-General remain separate. No external appointment law or office-holder evidence is imported. Exact-head full CI [52198886411](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52198886411) passed. Commencement date remains unresolved under the Act-only source restriction.


### Accepted Act-only formalisation — electronic disclosure / communication / service (28 December 2026)

The three DVA s 1 disclosure routes are now typed and integrated with electronic communication and the harassment electronic-communication evidence path. Direct sending is not burdened with storage-access conditions; storage and link routes require view, copy or download capability. Communication identity is carried through the disclosure and harassment records. Exact-head full CI [52207852636](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52207852636) passed at ca60921eb374567290c5c7744e974b1c20bc501c.

The DVA's singular “electronic communication network” condition in the service definition remains separate from the plural “electronic communications network” definition used by the disclosure storage/link routes. The latter routes now consume the DVA-defined network model. No same-network identity condition is imposed without textual support. This DVA-text audit remains open.

### Current Act-only increment — DVA section 18(2) complete DPP consultation

Section 18(2) now requires consultation of every identity in a source-evidenced complete DPP set, before policy determination, with the Minister consulted as part of that determination; no relative order between the consultation stages is imposed. No fixed DPP count, names or external NPA Act content are imported. Source: `source/dva-section18-2-dpp-consultation-coverage-2026-12-28.md`. Exact-head CI pending.

### Current Act-only increment — DVA section 18(1)

Added formalisation of the protected prosecutorial offence classes, DVA related-person/weapon definition links, refusal/withdrawal restriction and DPP/senior-member authorisation routes. The unresolved reach of the trailing proviso (U-096) is represented through both broad and weapon-threat-only readings rather than silently decided. External NPA/FCA content remains opaque. Source: `source/dva-section18-prosecution-act-only-2026-12-28.md`. Exact-head full CI pending.

### Current Act-only increment — DVA section 18(3)–(5)

Added Act-only formalisation of SAPS national-instruction issuance and compliance, misconduct/Secretariat notification, default disciplinary proceedings with the Secretariat exception, parliamentary submission duties and six-monthly reports. The enacted s 18(5)(d) replacement is preserved with subparagraph (iii) only. External statutes and actual instruments remain excluded. Source: `source/dva-section18-saps-reporting-act-only-2026-12-28.md`. Exact-head full CI pending.

### Current Act-only increment — A5 clerk section 18A consumer

The section 1 clerk definition is now explicitly linked in the A5 audit to s 18A(1), (3): DVA-defined clerks are covered by the statutory compliance and disciplinary safeguards. Actual directives and disciplinary rules remain excluded. Source: `source/dva-section1-clerk-in-scope-consumer-audit-2026-12-28.md`.

### Current Act-only increment — section 19(1)(c) child beneficiary

The statutory child beneficiary class is now linked to the DVA's own under-18 definition. External Legal Aid rules and regulations remain excluded. Source: `source/dva-section19-regulations-2026-12-28.md`. Exact-head full CI pending.

### Current Act-only increment — section 18B(3) disciplinary safeguard

The failure-triggered duty to ensure adequate disciplinary steps against the same person who failed to comply with a directive is now represented. External disciplinary codes and sanction content remain excluded. Source: `source/dva-section18b-minimum-topics-2026-12-28.md`. Exact-head full CI pending.

### Current Act-only increment — section 18B(2) minimum topics and child definition

The DVA's eight mandatory minimum subject-matter categories for departmental directives are now represented as statutory requirements. The three categories expressly involving children consume the DVA's own under-18 definition. This models the Act's command only; actual directives and their content remain excluded. Source: `source/dva-section18b-minimum-topics-2026-12-28.md`. Exact-head full CI pending.


### Latest source-boundary correction — sections 4 and 4A

The original/substituted section 4 and inserted section 4A remain textually collated, but their effective intervals are unresolved under the permitted-source mandate because Act 14/2021 s 28(1) requires an excluded proclamation. The focused s 4/s 4A source and consumer notes have been corrected; no external commencement instrument is used. Exact-head full CI [52569757735](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52569757735) passed at `5f7e8d07a36a497f4221eaf6f931b6ee5d038708`.


### Section 4(6) traceability correction — 29 December 2026

The s 4(6) node `DVA:s-4:L794:6` was present in the active Lean module but absent from the B1–B2 attachment relation and lacked executable local regression examples. It is now attached to AR-017 (s 4(5)–(6)); positive, negative and optionality examples cover no affidavit, a knowledgeable accompanying affidavit, no-knowledge rejection and wrong-application rejection. Exact-head full CI [52571015881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52571015881) passed at `ae9ec0b1142c8998bfa9de7ad83f075e199a28cb`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


### Latest Stage 1 and Section 5B execution — 29 December 2026

The current 693-node output attachment relation has 483 attached IDs, 210 unattached IDs, 22 multiply attached IDs and zero unknown IDs. The historical 676-row input membership is unchanged; 481 of those 676 input IDs are now attached, with 195 not attached to the 93 AR anchors. The 18-node operative-unit closure is documented in `source/b1-b2-unattached-operative-node-closure-2026-12-29.md`.

Section 5B(5)(a) now binds the received-affidavit identity to the same affidavit whose provider and information are tested. A negative regression rejects a substituted receipt identity. Eight executable examples passed exact-head full CI [52576567647](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576567647). The s 5B(12) host definition is attached to AR-033 for the s 5B(6)(a) consumer; the host/provider/service identity joins passed [52575243148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52575243148). The typed s 5B(1)(b)(v) and s 5B(3)(b)(ii)(cc) consumer joins are now implemented and CI-verified; the wider s 5B nested semantic/source-version review remains outstanding. Stage 1 remains open.


### Section 5B host/disclosure consumer links — 29 December 2026

Section 5B(1)(b)(v) and s 5B(3)(b)(ii)(cc) now have typed DVA-only host/disclosure consumer links in `DVAActOnly.Section5BHostDisclosureConsumers`. The former binds candidate host/disclosure provider clues to the same communication, preserving the possibility that the candidate provider differs from the provider served with the direction. The host route uses s 5B(12); the disclosure route binds the candidate service to the same communication. The latter binds the served provider's own service and affidavit assertions to the same communication and preserves the no-host OR no-disclosure cancellation ground. Exact-head full CI [52580603178](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52580603178) passed at `e58bbae130a2c878d98d61b06efde30a9238b8fb`. Full s 5B semantic/source-version closure remains open.


### Component-root disposition — 29 December 2026

The 26 remaining unattached component roots are now explicitly classified as structural headings/container roots with no independent operative proposition; their child units remain separately represented. The remaining 184 unattached nodes are all section 1 definition units requiring the A5 consumer audit. The raw output relation remains 483 attached / 210 unattached / 22 multiply attached / zero unknown across 693 nodes. See `source/b1-b2-unattached-component-root-disposition-2026-12-29.md`.


### Section 5B(8) named-office actor correction — 29 December 2026

The s 5B(8) model now distinguishes Director-General: Communications and Digital Technologies from the s 1 unqualified Director-General: Justice and Constitutional Development. The named office is required for register compilation/maintenance, provider updates and all-courts availability. Exact-head full CI pending; the wider s 5B audit remains open.


### Section 5B audit progress — 29 December 2026

Recent exact-head verified corrections cover the s 5B(8) named Director-General office; the s 5B(10)(b) inquiry purpose and s 5B(10)(d) State-cost refund direction; the four affidavit sources in s 5B(11)(b); the initial and variation order sources in s 5B(11)(c); and the six-category completeness of s 5B(1)(b), including explicit treatment of unavailable information and the four-part capability assessment. These are bounded semantic increments. Full s 5B source/version and reverse-traceability closure remains open.


## 29 December 2026 — section 5B identification-information content refinement

The s 5B(1)(b)(iii) and (iv) availability conditions now require at least one non-empty information entry, rather than accepting a non-empty list made entirely of empty strings. The existential rule permits empty placeholders alongside a substantive entry. Two negative Lean regressions cover the empty-only discloser and discloser-service-provider lists. Source: `source/dva-section5b-identification-particulars-nonempty-content-2026-12-29.md`. Code head `ab47e1f5a98f8885e2c8cce0e350878b7e74a4f3`; exact-head full CI [52592760382](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52592760382) was in progress when this record was written. Do not treat this increment as accepted until all CI gates, including executable model inventory, pass. Full s 5B semantic/source-version closure and Stage 1 remain open.


## 29 December 2026 — section 5B identification-particulars proof repair

The first implementation commit `ab47e1f5a98f8885e2c8cce0e350878b7e74a4f3` passed the source-boundary, whitespace, proof-hole and Lake gates and compiled the full Lean library, but executable inventory compilation exposed that the helper predicate was not unfolded by the simplifier in two existing empty-list regressions. The helper is now marked `[simp]` in corrective code commit `369fedca4a7e0fb1f4578e520915174e310eb0e3`. Exact-head full CI [52593096471](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52593096471) is running. Do not accept until the exact corrective head passes executable model inventory. The semantic refinement and source note are recorded in `source/dva-section5b-identification-particulars-nonempty-content-2026-12-29.md`.


## 29 December 2026 — section 5B identification-particulars refinement ACCEPTED

Corrective code head `369fedca4a7e0fb1f4578e520915174e310eb0e3` passed exact-head full CI [52593096471](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52593096471). All gates passed: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The increment rejects empty-only discloser and discloser-service-provider identification lists while allowing a useful entry alongside empty placeholders. The initial implementation's simplifier defect was corrected and the exact corrective head passed. Source: `source/dva-section5b-identification-particulars-nonempty-content-2026-12-29.md`. This accepts only the bounded predicate refinement; the complete s 5B semantic/source-version audit, A5 and Stage 1 remain open.


## 29 December 2026 — section 5B(8) provider-register completeness

The provider-register predicate now requires completeness, not merely validity of listed entries. It carries the DVA's own provider-ability predicate, requires listed-entry eligibility to agree with that predicate, and requires every DVA-defined provider satisfying the ability predicate to appear in the register by provider identity. Positive complete-register and negative omitted-provider regressions were added; a core theorem exposes the completeness obligation. The Act's ability criterion remains explicit and opaque; no external test is imported. Source: `source/dva-section5b8-provider-register-completeness-2026-12-29.md`. Code head `f4ecb40868f5f46d98a4cceff520737341a6d846`; exact-head full CI [52594010767](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52594010767) is queued. Do not accept before all gates, including executable model inventory, pass. Full s 5B and Stage 1 remain open.


## 29 December 2026 — section 5B(8) register completeness proof repair

The initial register-completeness implementation exposed three executable-inventory defects: the positive fixture needed an explicit proof of the universal inclusion obligation; an existing empty-register fixture needed the newly required eligibility predicate; and the core projection used a mistaken conjunction index. These are corrected in `04eb65b40ecaafb72c076ecd8a60af3b9ad5eed4`. Exact-head full CI [52594322103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52594322103) failed in executable model inventory. The remaining proof/fixture issues were corrected in `881ca553ca16a0a7fe4ee9541a456629d22ef5ea`, which passed exact-head full CI [52594565024](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52594565024). The earlier pending status is superseded. The source note is `source/dva-section5b8-provider-register-completeness-2026-12-29.md`.


## 29 December 2026 — section 5B(8) provider-register completeness ACCEPTED

Corrective code head `881ca553ca16a0a7fe4ee9541a456629d22ef5ea` passed exact-head full CI [52594565024](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52594565024), including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The model now requires every provider satisfying the DVA-defined ability predicate to be represented in the s 5B(8) register, while every listed entry must qualify and match the eligibility predicate. The Act's ability criterion remains explicit and does not import an external test. The earlier failed proof attempts and repairs are retained in the execution history. Source: `source/dva-section5b8-provider-register-completeness-2026-12-29.md`. Full s 5B semantic/source-version closure and Stage 1 remain open.
