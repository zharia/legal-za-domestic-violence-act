# Section 1 “court” — identified operative consumer closure

**Date:** 25 December 2026  
**Gate:** A5 — section 1 defined-term-to-operative-use reconciliation  
**DVA anchor:** s 1(1), definition of “court”.  
**Comparison snapshot:** `source/domestic-violence-act-116-of-1998.md`, consolidated text dated 3 April 2024.  
**Discovery map:** `source/section-1-defined-term-textual-use-inventory.md`.

## 1. Scope and method

The comparison snapshot records literal “court” hits in ss 4, 4A, 5, 5A, 5B, 5C, 6–13, 15, 16, 18A and the Schedule. Each candidate was classified as an operative DVA-defined court use, a different defined actor term, a statutory title, or text belonging to an external enactment amended by the Schedule. A literal hit alone does not establish that the DVA definition governs the occurrence.

## 2. Operative DVA uses and links

The identified operative DVA court uses in the snapshot are now linked to `CourtQualification` / `IsDvaCourt` and, where relevant, to same-court identity continuity:

| DVA provision | Link | Bounded effect |
|---|---|---|
| s 4(1) | `Section4CourtDefinitionLink` | Application-receiving court and district qualification. |
| s 4A(1)(b), (4)–(6) | `Section4ACourtDefinitionLink` | Application court qualification; any issued-notice decision must use the same court. |
| s 5(1)–(2) | `Section5CourtDefinitionLink` | Application consideration and interim-order decision court. |
| s 5A(1)–(2)(b) | `Section5ACourtDefinitionLink` | Subpoena and warning powers. |
| s 5B(1)(a)–(b) | `Section5BCourtDefinitionLink` | Adjournment and provider-direction powers. |
| s 5C(1)–(3) | `Section5CCourtDefinitionLink` | Existing-order inquiry, consolidation and related judicial decisions. |
| s 6(1)–(4) | `Section6FinalOrderCourtDefinitionLink` | Final-order, hearing, extension/discharge and protected-questioning decisions. |
| s 7(1)–(2) | `Section7CourtDefinitionLink` | Prohibition and additional-condition powers. |
| s 8(1) | `Section8WarrantCourtDefinitionLink` | Warrant authorisation/suspension. |
| s 9(1), (3) | `Section9CourtDefinitionLink` | Seizure, custody-period and return decisions. |
| s 10(1)(a) | `Section10CourtDefinitionLink` | Variation/set-aside application court. |
| s 11(1)(a), (2)(b) | `Section11AttendanceCourtDefinitionLink`; `Section11CourtRestrictionDefinitionLink` | Discretionary attendance/exclusion and publication-restriction powers. |
| s 12(1)–(3) | `Section12VersionedCourtDefinitionLink` | Date-sensitive territorial-jurisdiction court, with district continuity. |
| s 13(1)(c) | `Section13AlternativeServiceJudicialLink` | Court-authorised alternative service. |
| s 15(1)–(2) | `Section15DiscretionaryCostsCourtLink`; `Section15MandatoryCostsCourtLink` | Discretionary and final-order mandatory costs powers. |

The links preserve the distinct statutory triggers and independent conditions: qualification as a DVA court does not itself prove territorial jurisdiction, the merits of an application, evidential sufficiency or the appropriateness of a discretionary order. Court IDs are model correlation tokens, not real-world authentication.

## 2C. Plural “courts” consumers in s 5B(8)(a) and (d) — 2 January 2027

The expanded singular/plural U-336 locator identified two DVA-defined court consumer paths in s 5B(8) that were not explicit in the earlier bounded table:

- s 5B(8)(a): the listed providers must be able to furnish the s 5B(1)(b) information to the courts. Each provider-register entry now carries a court-indexed capability predicate, and qualification requires that capability for every court satisfying the current DVA s 1 definition.
- s 5B(8)(d): the Director-General must make the provider list and subsequent amendments available to all courts. The availability facts now carry per-court evidence and universally require availability for every DVA-qualified court.

Implementation in `DVAActOnly/Section5BProviderRegisterAndCosts.lean`:
- `DVASection5BProviderRegisterEntryQualifies` requires the listed provider's information capability for every DVA-qualified court.
- `DVASection5BProviderRegisterAvailabilityDutySatisfied` requires the list to be available to every DVA-qualified court.
- `dva_s5b8_register_entry_requires_information_for_every_DVA_court` and `dva_s5b8d_availability_requires_every_DVA_qualified_court` project the two conditions.
- Active-core projections are in `DomesticViolenceActCore.lean`; `Main.lean` now prints both obligations in the executable inventory.

This is a bounded formalisation repair for the plural court recipients, not a claim that every raw lexical “court(s)” hit has been individually reclassified. The U-336 locator still requires the primary-source occurrence audit and reverse-traceability schedule. The amendment/source register records s 5B's insertion by Act 14/2021 s 10; its proclamation-dependent effective interval remains unresolved.

## 3. Non-operative or different-scope hits

- **Section 16:** the literal hit is in the title “Magistrates' Courts Act” within the provision applying external appeal/review enactments. It is not a separate operative use of the DVA-defined term “court”.
- **Section 18A:** “clerks of court” is the actor description governed by the separate DVA definition “clerk of the court”. It is not an additional judicial decision-maker use. The clerk qualification is modelled separately through `IsDvaClerkOfCourt` and the s 18A/R.3282 links.
- **Schedule:** the “court” occurrences are within amendments to the Protection from Harassment Act and Superior Courts Act. They operate as text of those amended enactments, not as a DVA judicial-power consumer. No DVA court qualification is imported into the external Acts by this inventory.

## 4. Combined verification

Exact-head full CI [51825814800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51825814800) passed for code head `b06285fda89566095714b88adfee802f5e5e7518`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. This combined head includes the section 4A link and the other listed court-definition consumer links.

## 5. Disposition and limits

**A5 disposition — RESOLVED for the identified operative DVA “court” consumers in the 3 April 2024 comparison snapshot.** The s 16, s 18A and Schedule hits are classified as described above, not left as unexplained gaps. This does not certify that the 3 April 2024 comparison text is a complete authoritative current consolidation, close A1/B1 source verification, resolve incorporated-law versioning, or complete A5 for the other 51 defined terms. Later amendments, additional primary-source discoveries and independent South African legal review remain outside this bounded closure.


## 2A. Expanded Act-only symbol-search reconciliation — 29 December 2026

A fresh search for `DVASection1CourtQualifies` confirms the current direct code-use map includes the following module families, all within the already classified DVA provisions:

- **s 4 / s 4A:** `Section4Applications`, `Section4CaptureLifecycle`, `Section4AResidenceDefinitionLink`, `Section4AIssuanceLifecycle`.
- **s 7(1)–(2):** `Section7ProhibitionRoutes`, `Section7OtherRemedies`, `Section7AddressProtection`, `Section7AdditionalConditions`, `Section7ResidenceDefinitionLink`, `Section7SharedResidenceHousingPayments`, `Section7SubstanceAbuseEnquiry`.
- **s 8:** `Section8WarrantLifecycle`, `Section8BreachResponse`.
- **s 9:** `Section9WeaponSeizure`.
- **s 10:** `Section10Variation`.
- **s 11:** `Section11AttendancePublication`.
- **s 12:** `Section12Jurisdiction`.
- **s 13:** `Section13AlternativeService`.

The s 17 offence model in `DVAActOnly/Offences.lean` composes the s 11 court-publication-direction facts; this is an inherited s 11 court use, not a new literal s 17 court hit. `Section4CaptureLifecycle` and `Section4AIssuanceLifecycle` likewise compose the already listed s 4/s 4A links rather than introducing a new statutory court category. The search confirms the prior table's provision-level grouping; it does not expand the 3 April 2024 textual snapshot or turn helper-module references into extra statutory uses.

## 2B. Bounded disposition reaffirmed

The current Act-only symbol search confirms the provision grouping in section 2. The bounded closure remains: all identified operative court uses in the 3 April 2024 comparison snapshot are linked and passed the combined full CI [51825814800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51825814800). It does not certify a later authoritative consolidation or close A1/B1 current-source verification.

## U-336 singular/plural occurrence reconciliation

The expanded U-336 locator now searches both `court` and `courts` and records **206** raw singular/plural hits in the repository consolidated transcription: **4** front-matter/TOC hits, **192** operative DVA section hits, **2** section 16 amendment-text hits and **8** appended Schedule/Laws Amended hits. The s 16 and Schedule/Laws Amended references amend or reproduce other enactments and are not DVA court consumers; the TOC entries are non-operative. The 192 operative DVA section hits are within the section-specific consumer families mapped in the existing audit and U-336 section table, including the s 18A “clerk of the court” office references, which are not misclassified as the DVA-defined judicial court. The exact line-level locators and nearest marker paths are in `source/a5-u336-high-volume-occurrence-locator-index-2027-01-02.md`.

**A5 disposition:** the court/courts term-level occurrence disposition is closed for the 3 April 2024 comparison snapshot. This does not waive current-source/effective-interval or independent legal-review holds elsewhere in the project.
