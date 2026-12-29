> **CONTROLLING WHOLE-ACT COMPLETION PLAN — 29 DECEMBER 2026**  
> The aggregate report, per-section status, ordered completion sequence and acceptance criteria are consolidated in [WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md](WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md). Traceability is incomplete until every nested statutory unit maps to a Lean representation/test or explicit unresolved disposition, and every operative Lean proposition maps back to a permitted DVA source unit.  
>  
> **Last exact-head CI-verified baseline:** `main` `db14565bc5aa288de8f5c9167eecb8b833761667`; exact-head full CI [52437158816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52437158816) passed. Subsequent stage-1 source-register/documentation commits are pending exact-head verification. Build success is not legal completeness. Preserve the Act-only source lock and execute the controlling plan in order.  
>  
> ---
> 
# DVA-only formalisation — controlling scope and current execution

**Scope: Act 116 of 1998 + amendments only.**

**Binding authority:** [DVA Scope Mandate](docs/DVA_SCOPE_MANDATE.md) and repository [AGENTS.md](AGENTS.md).

The sole legal subject is the South African Domestic Violence Act 116 of 1998, including its Schedule and every provision of an amending Act that changes Act 116. Nothing else is included. Regulations, forms, directives, Legal Aid rules, other statutes, National Instructions, case law, manuals, policies and inferred obligations are excluded. A statutory cross-reference to an external source remains an uninterpreted reference; it does not import that source.

## Stage 1 — B1 canonical inventory reconciliation (29 December 2026)

The B1 locator ledger now contains 720 rows, the corrected nested register 693 nodes, and the separate Preamble/Schedule register 27 rows. The three-register crosswalk maps all 720 locator rows one-to-one, with zero unmatched rows and zero destination collisions. Seven separately identified unnumbered operative units have been added to the nested register, and the 38 nested rows previously absent from the locator ledger (37 s 1 definition parents and s 2(c)) have been integrated.

The 355 locator rows previously marked `Unassessed` now carry their mapped nested-register B1 source/hierarchy disposition; zero locator rows remain labelled `Unassessed`. This is not B2 semantic acceptance or Lean proof/test closure. The 720 candidate mappings still require direct permitted-source verification, stable canonical statutory identifiers, amendment/version operation, Lean anchor/test/proof or explicit non-mechanisable disposition, and reverse traceability from every operative predicate. The B1–B2 join remains a separate provisional catalogue crosswalk (676 rows processed; 458 distinct IDs attached to 93 ActRule entries); its processing count is not the source-unit denominator. Detailed audit: `source/whole-act-nested-unit-audit-2026-12-29.md`; crosswalk: `source/b1-locator-to-nested-register-candidate-crosswalk-2026-12-29.md`.

## Section 18B(2) minimum topics and section 1 child link

DVA s 18B(2), inserted by Act 14 of 2021 s 24, requires eight minimum directive subject-matter categories without limiting the directives' wider scope. `DVAActOnly/Section18BDirectives.lean` now enumerates all eight, requires all eight in the statutory predicate, and identifies the three categories expressly including children. Those child routes consume `DVASection1Child` (under 18). This models the DVA's command only; actual directive content, text and procedures remain excluded. Source: `source/dva-section18b-minimum-topics-2026-12-28.md`. Exact-head full CI [52330056198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52330056198) passed; accepted.

## Section 18B(3) disciplinary safeguard

DVA s 18B(3) requires the directives to ensure adequate disciplinary steps against a functionary or person who fails to comply with any directive. `DVASection18BSubsection3Compliant` makes the consequence conditional on a failure and binds the disciplinary steps to the same person identity. It does not import disciplinary codes, sanctions or external employment law. Source: `source/dva-section18b-minimum-topics-2026-12-28.md`. Exact-head full CI [52331266365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52331266365) passed; accepted.

## Section 19(1)(c) child beneficiary and section 1 definition

The DVA s 19(1)(c) legal-aid regulation-making subject includes a child beneficiary. `DVASection19LegalAidChildRecipientQualifies` links that statutory class to the DVA s 1 under-18 definition. The external Legal Aid South Africa rules and all regulations remain excluded. Source: `source/dva-section19-regulations-2026-12-28.md`. Exact-head full CI [52331915608](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52331915608) passed; accepted.

## Section 1 “clerk of the court” → section 18A(1), (3)

The DVA s 18A(1), (3) statutory requirements consume the section 1 clerk definition: clerks must comply with directives when performing DVA functions, and directives must ensure adequate disciplinary steps against a clerk who fails to comply. `DVASection18ADirectives.lean` binds this to every DVA-defined clerk. Actual directives, disciplinary procedures and external employment rules remain excluded. Source: `source/dva-section1-clerk-in-scope-consumer-audit-2026-12-28.md`. Existing accepted code CI: [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310).

## DVA section 18(3)–(5) — SAPS instructions, non-compliance and parliamentary reporting

`DVAActOnly/Section18SAPSAndReporting.lean` now represents s 18(3) issuance/publication and member compliance; s 18(4)(a) misconduct classification and immediate Secretariat notice for reported failures; s 18(4)(b) default disciplinary proceedings subject to a specific Secretariat direction; and s 18(5)(a)–(d) parliamentary submissions and six-monthly reports. Section 18(5)(d) follows the enacted 2011 whole-paragraph replacement and contains only subparagraph (iii). External Acts remain opaque; no national-instruction, prosecution-policy, disciplinary-code or other instrument content is imported. Source: `source/dva-section18-saps-reporting-act-only-2026-12-28.md`. Exact-head full CI [52334439444](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52334439444) passed; accepted.

## DVA section 18(1) — protected prosecution and U-096 alternatives

`DVAActOnly/Section18Prosecution.lean` represents the s 17(1)(a) route and the other-offence route with grievous bodily harm, dangerous wound or weapon-threat aggravators. Related-person targets consume the DVA s 1 related-person definition; weapon threats consume the DVA s 1 weapon definition. The DPP and written-designated senior-member authorisation alternatives are identity-bound. U-096 remains open: broad and weapon-threat-only readings of the trailing authorisation proviso are separately represented without selecting one. External NPA/FCA contents remain opaque. Source: `source/dva-section18-prosecution-act-only-2026-12-28.md`. Exact-head full CI [52338297511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338297511) passed; accepted.

## DVA section 18(2) — complete DPP consultation coverage

`DVASection18DPPConsultationCoverageComplete` now requires an evidenced complete, nonempty DPP identity set and consultation of every identity in that set. `DVASection18CompleteConsultationQualifies` composes this with the DVA-defined Minister consultation and requires DPP consultation before policy determination and Minister consultation as part of that determination, without imposing a relative order between the consultation stages. The external DPP set remains opaque; no names, fixed count or NPA Act content is imported. Source: `source/dva-section18-2-dpp-consultation-coverage-2026-12-28.md`. Exact-head full CI [52338297511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338297511) passed; accepted.

## Section 4(3) on-behalf application — DVA complainant identity

`DVASection4OnBehalfComplainantDefinitionLinked` composes the section 4(3) application/consent route with the section 1 complainant predicate and binds the actual complainant identity. For the child-in-care extension, the complainant identity is the child; the qualifying primary complainant remains separately identifiable. Positive and mismatch regressions passed exact-head CI [52338145063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338145063). Source: `source/dva-section1-complainant-section4-3-identity-link-2026-12-28.md`.

## Current execution

1. Continue the Act-only formalisation on main; no branches or pull requests.
2. Complete provision-level text/version reconciliation using only Act 116 and amendment clauses that alter it.
3. Remove or quarantine legacy external-law material from the Act-only dependency path and completion denominator.
4. Complete traceability, positive/negative/boundary regressions and exact-head full CI.

The section 17 increment now has a date-free text model for the three paragraph (1)(d) text versions; paragraph and penalty structures for s 17(1); and explicit s 17(2) and s 17(4) cross-reference/penalty interfaces. Section 17(3) retains its four s 5B(11) routes, two actor classes and actor-specific penalty limits. Commencement dates not established by the permitted texts are not encoded.

**Verification state:** code and core-inventory commits 0ede900cf97f1a301952449cff288e17325f6244, a157484f0bf8b96c5e3459b7b9967ae342fd046f, 1c7ab105888c2c93b8f7f9586c9a79943291194a and 3dc5b124bef7389838246853d40fe0b0d40dd241 have CI queued/running as of this update. No exact-head success is claimed for these commits yet.

> **LEGACY MATERIAL BELOW — NOT CURRENT DVA SCOPE OR ACTIVE WORK.** This file retains historical repository records. Only the South African Domestic Violence Act 116 of 1998 and the provisions of amending Acts that amend Act 116 are in scope. Regulations, forms, directives, Legal Aid rules, other statutes, National Instructions, case law, manuals, policies and inferred obligations are excluded. Any older checklist item or traceability entry that concerns such material is superseded by docs/DVA_SCOPE_MANDATE.md and must not be resumed or counted as DVA progress.

---

---

## Current Act-only traceability additions — 27 December 2026

| DVA anchor | Permitted text | Lean representation | Regressions / status |
|---|---|---|---|
| s 1, "integrated electronic repository"; s 6A(1)–(3) | Act 14 of 2021 s 12 inserts the repository duty, administrator appointment/duties and Director-General directive-issuance/consultation duties | `DVAActOnly/Section6ARepositoryGovernance.lean`: same repository identity and purpose as the section 1 definition; same appointed administrator across appointment, duties and consultation; opaque commencement and Information Regulator identities | Positive/negative/boundary fixtures cover inactive status, missing maintenance/appointment, administrator and consultation identity mismatch, and missing Information Regulator consultation. Actual directives and external instruments are not modelled. Exact-head full CI [52289466526](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52289466526) passed at `fff1754da2c4aaf2377bbb310d1a2596bcf37e56`. See `source/dva-section6a-repository-governance-2026-12-28.md`. |
| s 7(1)(c), s 7(3) | Act 14 of 2021 s 13(a) substitutes s 7(1); s 7(3) is retained from Act 116 of 1998, GG 19537, printed folio 12 | `DVAActOnly/Section7SharedResidenceHousingPayments.lean`: DVA court and s 5/s 6 order; same complainant/respondent/residence; best-interests condition; typed rent/mortgage obligation; regard to both parties' financial needs/resources | Positive/negative/boundary fixtures cover absent best-interests finding, respondent mismatch, empty payment kinds, missing respondent-finance consideration and no-obligation discretion. Exact-head full CI [52290204158](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52290204158) passed at `1f42348d5e5bca91e258d388513683cce2a3fc79`. Source: `source/dva-section7-shared-residence-housing-payments-2026-12-28.md`. |
| s 7(2)(a)(i)–(ii), s 7(2)(b) | Act 14 of 2021 s 13(a), substituting DVA s 7(2) | `DVAActOnly/Section7AdditionalConditions.lean`: general reasonable-necessity gate; typed weapon seizure, peace-officer accompaniment, police-station recommendation and other-condition routes; same actor/order identities; explicit B2 conjunction-reading parameter | Positive/negative regressions cover the weapon and accompaniment terms, recommendation purpose, reasonable-necessity gate, identity continuity and both readings of the printed "and". External weapon/peace-officer qualifications remain opaque; DVA s 9 is an internal interface. Exact-head full CI [52290842172](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52290842172) passed at `851640722677d7bd2fccb1c83f5619f9375e9416`. Source: `source/dva-section7-additional-conditions-2026-12-28.md`. |
| s 7(5)(a)–(b) | Act 14 of 2021 s 13(c), substituting DVA s 7(5) | `DVAActOnly/Section7AddressProtection.lean`: five protected detail classes; default omission with nature-of-order-terms necessity exception; discretionary directions linked to same order/person and DVA-defined court; DVA related-person identity route | Positive/negative/boundary fixtures cover complainant and related-person subjects, justified inclusion, omission, same-person identity, court qualification and safety/health/wellbeing direction purpose. Child-specific s 7(5)(c) remains separate. Exact-head full CI [52291286726](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291286726) passed at `686c9964c2761905bf65eae3067cbf537346f1c8`. Source: `source/dva-section7-address-protection-2026-12-28.md`. |
| s 7(7)(a)–(b) | Act 14 of 2021 s 13(d), substituting DVA s 7(7) | `DVAActOnly/Section7OtherRemedies.lean`: refusal-ground bar; conditional mandatory limited-period continuation; same protection-order/provision, court-determined period and party identity joins | Positive/negative/boundary fixtures cover no refusal, refusal on other grounds, prohibited sole-ground refusal, opinion gateway, mandatory continuation, period and party identity. Other-law content remains opaque. Exact-head full CI [52291724798](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291724798) passed at `b47ccebf4ac342f482ca4c7d29acb282f317957f`. Source: `source/dva-section7-other-remedies-2026-12-28.md`. |
| s 7(4A)(a)–(e) | Act 14 of 2021 s 13(b), inserting DVA s 7(4A) | `DVAActOnly/Section7SubstanceAbuseEnquiry.lean` + `ClerkConsumersSections7To13.lean`: s 6 hearing/evidence gateway; specified magistrates' court; appearance place/date/time; warrant on same missed particulars and prosecutor request; relevant-court report; contextual s 35/deeming; certified-or-purporting record production bound to same hearing/record and s 7(5)/paragraph (a) protections | Positive/negative fixtures cover the appearance gateway, jurisdiction/details, warrant trigger, report, contextual application, record identity, certification alternatives, s 7(5) child protection and paragraph (a) directions. PTSAA content remains opaque. Exact-head full CI [52293810752](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52293810752) passed at `5cfeaebf5bf08cd76bee87c49b51f93dc0dfd557`. Source: `source/dva-section7-substance-abuse-enquiry-2026-12-28.md`. |
| s 7(1)(a), (b), (d), (e), (f), (g), (h) | Act 14 of 2021 s 13(a), substituting DVA s 7(1) | `DVAActOnly/Section7ProhibitionRoutes.lean`: DVA-defined act/attempt; enlisted helper; specified shared-residence part; complainant residence; workplace/study; prevention of entry/remain; open residual specified act | Positive/negative regressions cover all seven routes, actor identity where supplied, helper distinctness, shared-residence part, complainant-place association, ordinary-residence condition and order specification. Paragraph (d) does not import (c)'s best-interests proviso. Paragraphs (c) and (gA) remain dedicated modules. Exact-head full CI [52294959911](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52294959911) passed at `61e7b7b6caea34317c8c13b6e70e5fc563fdab14`. Source: `source/dva-section7-remaining-prohibition-routes-2026-12-28.md`. |
| s 8(1)–(6) | DVA 116 of 1998 s 8; s 8(1) substituted by Act 14 of 2021 s 14(a) | `Section8WarrantLifecycle.lean` + `Section8BreachResponse.lean`: mandatory warrant authorisation/suspension; validity; further warrant; live-warrant/affidavit handover; s 8(5) four-factor harm assessment; immediate arrest or prescribed notice; duplicate-original forwarding and prima facie effect; simultaneous-charge explanation | Regressions cover both further-warrant grounds, identity continuity, warrant validity/termination, arrest and notice branches, all harm factors, notice particulars, duplicate prima facie effect and charge-right explanation. Exact-head full CI [52297023445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52297023445) passed at `7813146e117cd4f75d47577f4252fa50c9542529`. Sources: `source/dva-section8-warrant-lifecycle-2026-12-28.md`; `source/dva-section8-police-breach-response-2026-12-28.md`. |
| s 9(1)–(4) | Act 14 of 2021 s 15, whole-section substitution of DVA s 9 | `DVAActOnly/Section9WeaponSeizure.lean`: both seizure grounds; paragraph (a) SAPS retention and clerk record referral; paragraph (b) marking/custody/return/forfeiture; final s 6 order notification; station commander authorisation/fitness decision and report | Regressions cover threat and best-interests grounds, threat target and related-person routes, paragraph (a)/(b) weapon classes, custody, return recipient by ownership, all three forfeiture grounds, final-order notification and same-decision fitness reporting. Exact-head full CI [52298320494](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52298320494) passed at `aa4db53af9e4726824d415ce4bf829b328dfd546`. Sources: `source/section-9-exact-gazette-collation.md`; `source/dva-section9-weapon-seizure-2026-12-28.md`. |
|---|---|---|---|
| s 1, "functionary", para (b); s 2A(1)(a) | Person belonging to a class/category of persons; Ministerial designation by Gazette notice | `DVASection2A1DesignationFacts`, `DVASection2A1DesignationRoute.personBelongingToClassOrCategory`, `DVASection1FunctionaryEvidence.additionalPersonDesignatedUnderSection2A1` | Positive route and negative absent-Minister/absent-Gazette cases |
| s 1, "functionary", para (b); s 2A(1)(b) | Person in the employ of a class/category of entities; Ministerial designation by Gazette notice | `DVASection2A1DesignationRoute.personEmployedByClassOrCategoryOfEntities` | Positive route; shared designation gates |
| s 2A(1)(a)–(b) | Two statutory designation alternatives | `dvaSection2A1DesignationRoutes`; theorem `dva_s2a1_has_two_designation_routes`; core theorem `act_only_core_s2a1_designation_route_inventory` | Executable inventory prints the two-route count |
| s 1, "domestic relationship" and "related person" | Six domestic-relationship routes; court-assessed close relationship and same-party linkage; separate related-person routes | `DVAActOnly/Relationships.lean` | Positive/negative fixtures for route gates, six factors and identity mismatch; exact-head CI pending |

The source transcription is `source/domestic-violence-act-116-of-1998.md`. The section 2A designation source record is `source/dva-section2a1-designation-routes-2026-12-27.md`. The s 2A trigger composition is documented in `source/dva-section2a-functionary-reporting-2026-12-27.md`.


# Current accepted source-to-Lean additions — 27 December 2026

| DVA anchor | Statutory content | Lean representation | Verification |
|---|---|---|---|
| s 1, sexual abuse | Abusing, humiliating, degrading or otherwise violating sexual integrity, irrespective of external sexual-offence classification | `DVAActOnly/SexualAbuse.lean` | Four positive effects, negative case and independence theorem |
| s 1, economic abuse (a)–(d) | Deprivation; unauthorised disposal; unauthorised use; coercion | `DVAActOnly/EconomicAbuse.lean` | Positive/negative route regressions; 4 route, 5 resource, 2 property, 2 coercion inventories |
| s 2A(1)(a)–(b) | Two Ministerial designation routes by Gazette notice | `DVASection2A1DesignationFacts`, `DVASection2A1DesignationRoute` | Both positive routes and absent-Minister/absent-Gazette negatives |
| s 2A(2)(a) | Report without delay, prescribed form, reasons, prescribed manner, social worker or SAPS recipient | `DVASection2AReportProcedureFacts`, `DVASection2AFullCompliance` | Both recipients; missing-form/reasons and report-identity negatives |
| s 2A(3) and s 2B(3) | Good-faith reporting protection and identity confidentiality with interests-of-justice exception | `DVAActOnly/ReportingProtection.lean` | Same-report/same-reporter links and positive/negative protection cases |
| s 18B(1)–(4) | Five issuing DG portfolios, seven Cabinet consultations, three other offices, Gazette, eight minimum topics, conditional disciplinary coverage, Parliament before effect | `DVAActOnly/Section18BDirectives.lean` | Consultation/Gazette, topic, disciplinary and parliamentary timing regressions |

**Accepted exact-head verification:** [52164865994](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52164865994), code head `1a4d2b618bffed7dc7725abb150aeec3a2ad2b27`, full Lean build and executable inventory passed.

---

# Source-to-Lean traceability status

**Last reviewed:** 25 December 2026  
**Status:** Partial — no complete bidirectional machine-checkable crosswalk exists yet.

## Current architecture

- `source/domestic-violence-act-116-of-1998.md`: base Act transcription, updated to 3 April 2024, with later amendments reconciled in the source register.
- `source/regulations-and-commencement-supplement.md`: regulations, forms and commencement instruments.
- `source/instruments/2023-2026-instruments.md`: provenance and status of identified delegated/operational instruments.
- `ontology/domestic-violence-act-ontology.md`: conceptual domain vocabulary and cross-section relationships.
- `DomesticViolence/WholeAct.lean`: 35 Act components and 93 `ActRule` catalogue records. Each record carries an anchor string, actor, force, effect and descriptive trigger/consequence.
- Other Lean modules provide selected predicates, procedures, institution duties, sanctions, regulations and delegated-instrument models.

## What is not yet traceable

The current string anchor does not uniquely identify a source paragraph version, Gazette page, effective interval or conversion provenance. The 93 records are not all substantive legal predicates. A source-to-Lean traceability claim cannot be made merely because an anchor string exists.

## Required traceability record

Each legal rule must ultimately have a stable record with:

1. immutable source ID and source hash;
2. instrument name, provision, subsection, paragraph and Gazette/page locator;
3. source text or a tightly scoped excerpt reference;
4. commencement/effective-from and effective-to interval;
5. amendment lineage and supersession links;
6. ontology concept IDs;
7. Lean declaration(s) and module path;
8. assumptions/open-textured standards;
9. positive, negative and boundary regression tests;
10. legal-review status and reviewer/date.

## Required automated checks

- every in-force operative provision has at least one disposition;
- every semantic Lean declaration points back to a source record;
- no source record is silently duplicated or orphaned;
- historical versions remain addressable;
- changed source text invalidates or flags dependent model/test records;
- descriptive metadata is explicitly marked as such and cannot be counted as formal semantics.

Until these checks and the provision-by-provision review are implemented, traceability remains partial.


## Additional source evidence (19 December 2026)

The targeted source audit is preserved at [source/SOURCE_CURRENCY_AUDIT_2026-12-19.md](../source/SOURCE_CURRENCY_AUDIT_2026-12-19.md). Proclamation 199 of 2024 was identified and added to the instrument register. It transfers administration and powers/functions for the Act to the Minister of Justice and Constitutional Development. The current model has not yet encoded this as a typed effective-dated transfer; source-to-model traceability remains partial.

The current Justice Department forms index distinguishes public-facing Forms 1–6 from a selected set of forms issued by court officials. The form workstream must enumerate actual prescribed forms and classify issuer, recipient and procedural stage before attempting field-level schemas. A continuous 1–42 applicant-form assumption is not supported by the departmental index.


## Form availability traceability (19 December 2026)

The 2026-12-19 Justice Department index classification is recorded in [source/forms-index-2026-12-19.md](../source/forms-index-2026-12-19.md) and encoded in `DomesticViolence/Regulations.lean`. Nineteen forms are classified public-facing, 23 court-official-issued, and Form 6A as an office-use-only attachment. This is administrative distribution metadata, not a field-level or recipient/service-path crosswalk. Complete bidirectional traceability remains open.


## Section 18(1) traceability addition — 19 December 2026

The typed refusal/withdrawal gate is implemented in `DomesticViolence/Prosecution.lean` and regression-covered in `DomesticViolence/Verification.lean`. Its statutory source and interpretation boundary are documented in [the section 18/18B source-status review](../source/prosecutorial-directives-and-18b-status-2026-12-19.md). The model separates the section 17(1)(a) limb from the aggravated other-offence limb, and requires DPP authority or a written DPP designation for a senior member before refusal/withdrawal. Section 18(2)'s NDPP policy-determination and directive-issuance duty, including consultation with the Minister and Directors of Public Prosecutions, is now also modelled in that module. The complete Part 28 directive is not yet available in the source corpus. This is a provision-level traceability increment, not completion of the 93-rule bidirectional crosswalk or independent legal review.


## Section 5B(6) provider challenge good-cause traceability — 19 December 2026

DVA s 5B(6) permits the court to vary/set aside the provider removal order on good cause shown. `Section5BRemovalChallengeFacts.goodCauseAssessment` now uses `GoodCauseAssessment.CourtDetermined`; the provider's application or affidavit is not itself treated as the judicial finding. Positive and wrong-actor negative regressions cover the court's variation and outcome-notification branch.

## Sections 2A and 2B source traceability — 20 December 2026

DVA ss 2A and 2B are now linked to `source/sections-2a-2b-exact-gazette-collation.md`: Act 14 of 2021 s 4, GG 45824 printed pp. 18 and 20, effective 14 April 2023. The record distinguishes the functionary designation/evaluated-information gateway, mandatory reporting and risk assessment, discretionary referral, adult residual reporting duty, good-faith protection, identity confidentiality and the offence attached to s 2B(1). The source comparison found and corrected a missing terminal full stop in the current s 2B(4) transcription. This establishes source provenance and a bounded text correction; it does not certify complete semantic modelling or legal review.

## Section 3A source traceability — 20 December 2026

DVA s 3A is now linked to `source/section-3a-exact-gazette-collation.md`: Act 14 of 2021 s 6, GG 45824 printed p. 22, effective 14 April 2023. The record distinguishes the two factual gateway conditions, the permissive warrantless-entry power, its limited evidence-gathering purpose, the mandatory audible demand/purpose notice, and the reasonably-necessary-force qualification. It records the express Criminal Procedure Act 1977 s 26 cross-reference without asserting a complete external-statute model. This establishes source provenance for the provision; it does not assert that every related Lean declaration is semantically complete or independently reviewed.

## Section 4A(6) joint-residence and personal-safety grounds — 19 December 2026

Section 4A(6) makes the notice-issuing gateway depend on sworn/affirmed information supporting both reasonable grounds to believe the parties share a joint residence and reasonable grounds to suspect a threat to personal safety. The two grounds are now distinct court-attributed assessments: `ReasonableBeliefAssessment.CourtDetermined` and `ReasonableSuspicionAssessment.CourtDetermined`. Regressions reject an applicant's belief and a peace officer's suspicion as substitutes for the court's findings.

## Good-cause determination traceability — 19 December 2026

DVA s 10(2) makes good cause one of the court's conditions for variation/set-aside. R.3289 reg 20(6)(a) requires the court to be satisfied that good cause has been shown before issuing the Form 27 variation/set-aside order. Both now use `GoodCauseAssessment.CourtDetermined`. Evidence provenance is separate under `GoodCauseAssessment.Valid` and is not imposed as an additional statutory element. Regressions reject an applicant-attributed assertion and test the regulation 20 conditional order path.

## National Instruction paragraph 10 actor attribution — 19 December 2026

National Instruction 7/1999 V04.00, R.3364/GG 48517, paragraphs 10(2) and 10(3)(c), attributes the suspicion assessment to "the member". The Act s 3(2) remains a distinct reasonable-grounds-belief threshold attributed to a peace officer. `NationalInstructionAudit.lean` now represents the Instruction's paragraph 10(3)(c) suspicion as `ReasonableSuspicionAssessment.SAPSMemberDetermined` and the Act threshold as `ReasonableBeliefAssessment.PeaceOfficerDetermined`. Paragraph 10(2) private-entry suspicion is also SAPS-member-attributed. Regressions reject an assessment by the wrong actor. This does not resolve the substantive threshold conflict.

## Whole-Act reporting alias reconciliation — 19 December 2026

`WholeAct.FunctionaryReportAssessment` and `WholeAct.AdultReportAssessment` are now aliases to `Reporting.Section2AReportFacts` and `Reporting.Section2BReportFacts`; their compliance predicates alias the operative `Section2ACompliant` and `Section2BCompliant` rules. The parallel Boolean-only whole-Act route has been removed. The regression uses the full section 2A compliance theorem, including the role-specific reasonable-grounds assessment.

## Section 15(1) discretionary costs traceability — 19 December 2026

The Act's section 15(1) costs power is conditioned on the court being satisfied that a party acted frivolously, vexatiously or unreasonably. Model `Section15ConductAssessment` requires the decision-maker to be `.court` and preserves the three statutory alternatives independently. `Section15ConductAssessment.Valid` separately checks the evidence basis; `Section15DiscretionaryCostsPermitted` does not impose evidence-record sufficiency as an additional statutory element. Regression cases cover each alternative and reject a non-court decision-maker.

## Regulation 32(15) alternative-service likelihood traceability — 19 December 2026

Government Notice R.3289, GG 48428 (14 April 2023), reg 32(15), printed p. 284, and Form 41, printed p. 360: the person requesting alternative service must provide reasons why the proposed method will result in successful service; Form 41 attributes the belief to its declarant. Model `Regulation32NonServiceAndAlternative.proposedServiceLikelihoodAssessment` uses `LikelihoodAssessment.ServiceRequesterDetermined`. The court's subsequent authorisation and Form 42 are separate conditions. Positive/negative regression cases reject a court-attributed belief and a non-positive applicant conclusion. The evidence-basis record is not made an extra statutory requirement.

## Regulations 4 and 5 reporting-trigger traceability — 19 December 2026

Government Notice R.3289, GG 48428 (14 April 2023), printed p. 270, regs 4(1)–(2) and 5(1)–(2): reg 4 assigns the reasonable-grounds belief/suspicion to the functionary; reg 5 assigns knowledge or reasonable-grounds belief/suspicion to the adult reporter. Lean predicates `Regulation4ReportingTrigger` and `Regulation5ReportingTrigger` use role-specific `ReasonableGroundsAssessment` gates. The adult's knowledge alternative remains separate. Positive and negative regression examples in `DomesticViolence/Verification.lean` preserve the distinct actors and the hand/electronic channel limitation. The source-to-code map is still partial pending all remaining regulation subparagraphs and form-field validation.

## Sections 2A and 2B traceability increment — 19 December 2026

The separate section 2A/2B pathways are modelled in `DomesticViolence/Reporting.lean`, with regression projections in `DomesticViolence/Verification.lean` and statutory-source interpretation in `source/sections-2a-2b-reporting.md`. The functionary model requires explicit functionary status, occupational acquisition, evaluation, a functionary-attributed reasonable-grounds belief or suspicion, report without delay, prescribed form, reasons, prescribed submission and risk assessment. The adult model requires the residual-route condition, adult status, and either knowledge or an adult-reporter-attributed reasonable-grounds belief or suspicion, followed by reporting as soon as possible, prescribed form, reasons and prescribed submission. Recipient stages are not collapsed: s 2A uses an individual social worker or SAPS member; s 2B(1) uses a social worker or the SAPS institution; s 2B(2)(c) uses a social worker or SAPS member for prescribed submission. The initial and prescribed-submission recipients may differ.

Good-faith immunity, reporter confidentiality and the interests-of-justice exception are distinct. Section 2A further services are represented as discretionary after risk-assessment evaluation. Section 2B's offence predicate is confined to omission of the subsection (1) report where its trigger applies. `ReasonableGroundsAssessment` is shared as a typed assessment but its role-specific predicates require `.functionary` for s 2A and `.adultReporter` for the s 2B belief/suspicion limb; a generic determination by the other role cannot satisfy the duty. The knowledge limb does not use that assessment. Regressions reject a wrong-actor assessment and a missing belief/suspicion determination.

This remains partial traceability: the prescribed form schemas, operational risk-assessment methodology, information-flow and retention rules, section 18B service standards, and exact Gazette/page-level crosswalk have not been completed. The earlier exact-code CI run [50409059704](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50409059704) passed for commit `956a9ed97c9076770a1ef0cb9135be7f84f3d54e`. The new actor-attribution regression batch is commit `7a1437b799aaa09d20a0bc36c790877523e0edb7`; its exact-commit CI is pending at [run 50500469018](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500469018).


## Sections 3 and 3A traceability increment — 19 December 2026

- **Section 3(1):** official Justice consolidation, section 3(1); model `Section3MayArrest`; tests in `DomesticViolence/Verification.lean`. Conditions: peace officer; attendance at domestic-violence scene; a reasonable-suspicion assessment made by that peace officer; act constitutes an offence under any law. The respondent-at-scene condition is intentionally absent from this limb.
- **Section 3(2):** official Justice consolidation, section 3(2); model `Section3MustArrest`. Conditions: peace officer; attendance at scene; respondent at scene; reasonable-grounds belief assessed by that peace officer; offence contains an element of violence against complainant.
- **Section 3(3):** model `Section3AssistanceCompliant`; models non-SAPS responding peace officer, medical necessity, no-order/no-pending-application branch, prescribed list, qualified notice/explanation duties and further section 18B assistance.
- **Section 3A(1)-(2):** model `Section3AMayEnter` and `Section3AEntryProcedureCompliant`; models SAPS membership, report, alleged physical-violence offence, domestic incident, the explicit presence of the potential information-holder in a private residence, member-attributed suspicion, purpose-limited warrantless entry, audible demand, purpose notification, and force only where admission is refused and resistance against entry exists, with a member-determined necessity assessment. The Whole-Act `EvidenceEntryAssessment` is now an alias of the operative facts and `EvidenceEntryCompliant` composes the operative gateway and procedure; the former duplicate model was removed. Positive and negative gateway/force regressions are in `Verification.lean`.

Primary-source interpretation and explicit exclusions: `source/sections-3-3a-arrest-and-entry.md`. This increment does not model the general Criminal Procedure Act, custody, release/bail, statement admissibility or National Instruction paragraph-level requirements. Source-to-code traceability is provision-level at this increment; page/paragraph IDs and complete bidirectional coverage remain open.


## Expanded provision-to-module crosswalk — 19 December 2026

The following provision-level mappings were added after the earlier traceability review. They are not yet source-hash/Gazette-page bidirectional records; they identify the current Lean proof surfaces and regression suite.

| Provision / instrument | Lean module(s) | Source record | Verification |
|---|---|---|---|
| ss 4(1)–(7), 4A(1)–(12) | `Application.lean` | `source/section-4-application.md` | `Verification.lean` |
| s 5(1)–(9), s 5A | `InterimOrders.lean` | `source/sections-5-5a-interim-orders.md` | `Verification.lean` |
| s 5B, s 5C | `ElectronicCommunications.lean` | `source/sections-5b-5c-electronic-communications.md` | `Verification.lean` |
| s 6(1)–(7) | `FinalOrders.lean` | `source/section-6-final-protection-order.md` | `Verification.lean` |
| s 6A (conditional on commencement) | `Repository.lean` | `source/section-6a-repository-governance.md` | `Verification.lean` |
| ss 7–9 | `ProtectionOrders.lean` | `source/sections-7-9-protection-orders-warrants-weapons.md` | `Verification.lean` |
| ss 10–16 | `ProceedingsAndCosts.lean`; existing jurisdiction model | `source/sections-10-16-procedure-service-costs.md` | `Verification.lean` |
| s 17 offences and maxima; s 19(2); s 21 savings | `Offences.lean` | `source/sections-17-19-21-offences-regulations-savings.md` | `Verification.lean` |
| DVA s 17(1)(d), substituted by Act 15 of 2023 s 19, effective 3 April 2024 | Qualifying route: s 8(4)(a) affidavit OR declaration relating to any application contemplated in the Act; plus material falsity AND wilfulness. Current rule is not a temporal selector for pre-commencement conduct. | `Section17FalseStatementFacts`; `Section17FalseStatementOffenceCommitted` in `Offences.lean` | Independent positive affidavit/declaration cases; negative unrelated-declaration, non-wilfulness and non-materiality cases in `Verification.lean` | `source/judicial-matters-amendment-act-15-2023-domestic-violence.md`; Act 15 of 2023 s 19 (GG 50430, 3 Apr 2024) |
| National Instruction 7/1999 V04.00 selected operational clusters | `NationalInstruction.lean`; `Instruments.lean` | `source/national-instruction-7-1999-r3364.md`; `source/national-instruction-7-1999-formalisation.md` | `Verification.lean` |

Section 17(1)(d) has been corrected to include both the section 8(4)(a) affidavit and a declaration relating to any application contemplated in the Act, following section 19 of the Judicial Matters Amendment Act 15 of 2023. The 14 April 2023 Justice consolidation is not current for that paragraph.

The ministerial responsibility transfer under Proclamation 199 of 2024 is represented by the effective-dated ministerial office/portfolio model in `DomesticViolence/Institutions.lean`; the earlier statement that this was not yet encoded is superseded.

**Remaining traceability gaps:** stable immutable source IDs and hashes; Gazette/page/paragraph locators for every declaration; effective intervals on every rule; generated reverse coverage from every source paragraph; orphan/duplicate checks; complete 93-row semantic crosswalk; all form and instrument schemas; independent legal review. The new table is a navigation crosswalk, not a closure of F1.


### Form and National Instruction source mappings — 19 December 2026

- Forms 1, 2, 3, 4, 6, 11, 18 and 19 have structured content/field inventories in `DomesticViolence/FormSchemas.lean`; their official PDF URLs and coverage limits are in `source/prescribed-form-field-schemas-2026-12-19.md`. Form 6A's 53 fields remain in `DomesticViolence/Regulations.lean`.
- National Instruction 7/1999 V04.00 operational clusters for topics 6–21 are represented in `DomesticViolence/NationalInstruction.lean`; topic-level and paragraph coverage limits are in `source/national-instruction-7-1999-formalisation.md`.

These are provision/form-level navigation records. They do not yet carry immutable source hashes, Gazette page/paragraph locators for every field, field cardinality/conditionality or reverse coverage guarantees.


### Schedule amendment crosswalk — 19 December 2026

The four target enactments in section 20/Schedule are now mapped to `DomesticViolence/Schedule.lean` and `source/schedule-consequential-amendments.md`: CPA s 40(1)(q); Firearms Control Act Schedule 2 item 7(e); PHA ss 1(2) and 10(5)(a); Superior Courts Act s 47(1). The model covers the DVA interface only; external Act currency, amendment history and full semantic interfaces remain open.


## Section 18A / R.3282 source-to-model increment — 19 December 2026

`source/section-18a-r3282-clerk-directives.md` records Gazette 48419, Regulation Gazette 11571, 14 April 2023, pages 6–9. All nine numbered directives are mapped in `DomesticViolence/ClerkDirectives.lean`: directive 1 definitions; directive 2 compliance, training and resources; directive 3 after-hours rosters; directive 4 Form 1 notice; directive 5 Form 6/online application assistance; directive 6 platform and off-platform electronic receipt; directive 7 confidentiality; directive 8 service/forwarding; and directive 9 misconduct. The section 18A(2) parliamentary-submission condition is explicit in `R3282InstrumentStatus`; no effective date is inferred without proof of submission before effect. This is a source-to-module increment, not completion of the repository-wide bidirectional traceability requirement.


### Section 18B operational-content increment — 19 December 2026

`source/section-18b-departmental-directives.md` maps s 18B(1)–(4) to the issuing-department, Cabinet/institutional consultation, Gazette, parliamentary-submission, eight-subject and discipline requirements. `DomesticViolence/DepartmentalDirectives.lean` adds typed operational acceptance fields for each statutory subject cluster. These are statutory minimum content requirements, not transcribed paragraphs of a final directive. Final instrument paragraph locators, DG signatures, consultation evidence, Gazette publication, parliamentary tabling and effective-date evidence remain absent; C5 and bidirectional traceability remain open.


### Section 18B statutory-minimum and issuer precision — 19 December 2026

The final model in `DomesticViolence/DepartmentalDirectives.lean` represents the five named Directors-General separately; it does not assume one combined Gazette notice. The operational-content predicate now tracks only the enacted s 18B(2)(a)–(h) requirements and s 18B(3) discipline: three protected classes and protective handling, adult services, SAPS and peace-officer assistance to complainants and affected children, public education and complaint institutions, designation of accredited shelters and service standards/minimum conditions, risk assessment linked to service/referral, and adequate disciplinary steps. It deliberately omits unlegislated assumptions about staffing ratios, clinical protocols, accreditation criteria, risk scores or shelter capacity. Regression projections cover each content cluster, the five separate DG issuances and the prior-submission lifecycle gate. Exact code commit `67590acb23447ea5b27a9e4d5e018082e82d5b72` passed full build and executable inventory in [run 50476137861](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50476137861). This verifies the formal model, not the existence or contents of final departmental instruments.


### Section 19A failure-reporting refinement — 19 December 2026

The enacted s 19A text is reproduced in Act 14 of 2021, s 26 (GG 45824, 28 January 2022), and the Justice consolidated Act, s 19A. The model in `DomesticViolence/Sanctions.lean` links the 12-month period to assent on 25 January 2022 (the Act was published and s 19A commenced on 28 January 2022), the submission deadline of 25 January 2023, and the initial failure-report deadline before the end of February 2023. It identifies the six directive-reporting offices separately and the Ministerial regulation-reporting office, with subsequent reporting only at intervals Parliament determines. `source/section-19a-reporting-status-2026-12-19.md` records National Assembly Question Paper 11/2026 questions 1875/1876 and expressly classifies them as questions, not answers or reports. Paragraph-level traceability to actual reports remains impossible until those primary records are obtained; C6 remains open.


### Section 18(2) prosecution policy instrument — evidence update

Section 18(2) is modelled in `DomesticViolence/Prosecution.lean`; the new evidence predicate requires NDPP issue, Minister consultation, consultation with the Directors of Public Prosecutions, the complete directive text, official parliamentary tabling record/date and amendment currency review. The 3 December 2025 Ministerial oral replies and Hansard state that the Minister tabled the National Policy Directives during 2025. This statement supports the fact of tabling but not the exact date or the directive's paragraph content. **Correction:** the statutory first submission deadline under s 18(5)(a) was 15 June 2000, six months after the principal Act commenced on 15 December 1999. The 2021 amendment did not reset the deadline. The exact historical first-submission record remains outstanding. See `source/section18-reporting-obligations.md`. See `source/section-18-prosecution-policy-directives-status-2026-12-19.md`; paragraph-level traceability awaits the actual Part 28 instrument.


### National Instruction 7/1999 V04.00 source audit

The official SAPS V04.00 PDF (57 pages, 21 numbered topics; effective 24 April 2023) and R.3364/GG 48517 are mapped in source/national-instruction-7-1999-v04-source-audit.md. Existing typed models in DomesticViolence/NationalInstruction.lean cover selected operational clusters only. DomesticViolence/NationalInstructionAudit.lean explicitly records the paragraph 8(5)(b) penalty conflict with DVA s 17(4), and the paragraph 10(3)(c) arrest-threshold wording against DVA s 3(2); paragraph 10(2) entry wording is also distinguished from s 3A. Full paragraph-level forward/reverse traceability is not yet achieved; C8 remains open.


### R.3281 and R.3283 instrument traceability

R.3281 is mapped in source/r3281-ecsp-tariff-source-audit.md to three tariff events and s 5B(9)–(10); DomesticViolence/Instruments.lean models event, enabling paragraph, amount, VAT, effective date, initial payer and separate judicial cost-allocation/refund logic. R.3283 is mapped in source/r3283-weapon-value-source-audit.md to s 9(3); the dated R200 determination is modelled in Instruments.lean and the threshold/other forfeiture grounds in Sanctions.lean. Official Justice index searches found no later instrument through 19 December 2026; this is a bounded search, with future Gazette currency checks retained.

### Delegated instrument register

DomesticViolence/DelegatedInstrumentRegister.lean is the typed discovery/evidence index; source/delegated-instrument-register-2026-12-19.md provides the official source index and unresolved searches. Each instrument status is distinct (Gazette text, ministerial tabling confirmation, draft evidence, bounded not-located search, or commencement awaiting proclamation). This register does not replace paragraph-level source-to-Lean traceability. C11 remains open pending exhaustive instrument discovery and full mapping.


### Prescribed forms inventory

R.3289 Arrangement of Forms (printed pp. 267–268; individual templates follow) is mapped to Forms 1–42 in DomesticViolence/PrescribedFormRegister.lean. R.5966 is mapped to the replacement Form 6 and separate Form 6A. The current Justice forms page is cross-referenced in source/prescribed-forms-inventory-r3289-r5966-2026-12-19.md; because it publishes only a subset, it is not used as the exclusive inventory authority. Field-level and per-form page traceability remains incomplete under D2–D4.


### R.3289 regulation headings

The official Gazette Arrangement of Regulations (GG 48428, printed pp. 266–267) is inventoried as regulations 1–37 in DomesticViolence/RegulationRegister.lean; source/r3289-regulation-heading-inventory.md records the exact titles and the special consultation conditions for regs 22/32 (Finance) and 35 (Legal Aid SA). This heading index is not operative paragraph traceability; full subregulation modelling remains outstanding.


### R.5966 amendment overlay

R.5966 (GG 52228, 7 March 2025) is mapped to regulation 7(1A), substitution of Form 6 Part 1 and substitution of Form 6 Part 2 with Form 6A. DomesticViolence/Regulations.lean now records publication/effective date and affected form identities; Form6InformationHandling models office-only personal particulars and non-service to respondent; Form6A field inventory is in Regulations.lean. D2/D4 retain full field-level and exact-page reconciliation.


### Primary Act chronology

`DomesticViolence/AmendmentChronology.lean` maps the original Act and the five identified amending Acts to affected provisions, assent/publication/commencement dates and official source URLs. `source/primary-act-amendment-chronology.md` records the Gazette locators and the important currency limitation: the official Justice consolidation identifies itself as updated only to GG 48419 (14 April 2023), so Act 15 of 2023 s 19 (GG 50430, 3 April 2024) must be overlaid to obtain the current s 17(1)(d). The chronology is not yet a full paragraph-level redline.

### 2026 section 19A/18B parliamentary questions

Source notes record NA Question Paper 10/2026 questions 1500–1501 and Paper 11/2026 questions 1875–1876. These are questions to four departmental Ministers, not proof of answers, tabling or failure. No inference is made about the fifth s 18B department or s 18A.


The R.3289 typed regulation and form registers have been checked against the official PDF's exact arrangement headings; selected exact-string assertions now compile in `Verification.lean`. Commencement chronology represents s 6A with `none` and s 19A separately from the 2023 general-commencement event.


### Current Form 6 field structure

R.5966 Form 6 (printed pp. 25–31) is mapped at section/field-group level in `DomesticViolence/Form6CurrentVersion.lean`; `source/form6-current-field-schema-r5966.md` records the source mapping. It supplements the earlier 23-field high-level inventory with more than 60 detailed field groups and explicit repeatable incident/property structures. Exact coordinate/conditionality/validation mapping remains outstanding.


### Section 18(5) deadline anchor correction

Section 18(5)(a)–(b) uses the commencement of the principal Act, not the commencement of the 2021 Amendment Act. The typed deadline is 15 June 2000. The 14 October 2023 date previously stated in some notes was erroneous and is superseded by source/section18-reporting-obligations.md and the corrected Instruments.lean regression.


Historical evidence for section 18(5)(a) now includes the Justice Department 1999 annual report and a 2001 UCT first-year implementation report (printed p. 15) expressly describing “National Prosecution Policy Directives on Domestic Violence”, and a 2003 National Assembly debate referring to a “National Directive on Domestic Violence”. The NPA 2024/25 Annual Report separately records national GBV directives covering domestic violence, a SOCA TCC protocol and a Gauteng DPP Circular 2 of 2024; these are not conflated with the Part 28 national instrument. These are evidence of development/existence by 2003, not proof of the first submission to Parliament by 15 June 2000. The 2025 Ministerial statement remains a separate later tabling assertion. The historical evidence gate is formalised in `Section18InitialSubmissionEvidence`.


### National Instruction V04.00 page-located index

`nationalInstruction7TopicEntries` in `DomesticViolence/Instruments.lean` now maps all 21 numbered topics to their official V04.00 PDF page ranges and conservative coverage status. Verification proves the page ranges lie within the 57-page source and that the titles match the complete contents list. This remains a navigation/coverage index, not paragraph-level semantic formalisation.


The section 18(5) model now distinguishes historical first-submission evidence (including NDPP consultation with the Minister and DPPs, SAPS Gazette publication, and each first parliamentary submission record) from recurring reports. `Section18PeriodicReportFacts` requires a six-month interval, parliamentary submission and authority-specific content for the Secretariat or National Commissioner. The model does not invent calendar dates for recurring reports where the Act states only “every six months”.


### R.7372 parliamentary record and corrected NPA entry

R.7372 is now linked to the corrected ATC chronology: No. 44–2026 (12 March) originally listed amended NPA directives; No. 68–2026 (21 April) replaced that item with Amended Domestic Violence Regulations 2026; No. 79–2026 (8 May) referred R.7372 to the Justice Portfolio Committee. The 12 March corrected tabling precedes Gazette publication on 17 April 2026, subject to obtaining the underlying submission/receipt paper. The initial 12 March entry is not evidence of NPA directives tabling. R.7372 was tabled after 25 January 2023; whether s 19A(2)(a) separately applies to this later amendment or principally to the initial necessary regulations package requires legal interpretation. The R.7372 record does not establish the original R.3289 submission date. The Minister's s 19A(2)(b) failure report and reasons remain unlocated.


The 2026 parliamentary questions' phrase “directives of section 19A and section 18B” is not adopted as legal terminology: s 19A governs submission/reporting of directives issued under ss 18A/18B; it does not itself confer a directive-issuing power. See the s 19A and s 18B source status notes.


The Act 31 of 2008 chronology locator has been corrected against the official Gazette: GG 31579, 5 November 2008 (assent 1 November 2008; commencement 9 August 2010). The earlier GG 31642 / 24 November 2008 citation was erroneous and is superseded in the typed chronology and source register.


The delegated-instrument register also proves the R.3289 Gazette publication date (14 April 2023) falls after the s 19A(2) twelve-month date (25 January 2023). It does not infer the prior parliamentary submission date from publication; the Ministerial submission/receipt record and any s 19A(2)(b) report remain outstanding.


### External parliamentary-source transcription checks

The 2025 Parliamentary Guide to Tabling of Papers (printed p. 19) still refers to the Independent Complaints Directorate for DVA s 18(5)(c); the current amended Act uses the Secretariat following IPID Act 1 of 2011. The formal model follows the current Act. The 21 April 2026 replacement ATC entry for R.7372 also misstates the principal Act number as 118 of 1998; the correct number is 116 of 1998. These source errors are recorded rather than propagated into the model.


### Section 6A commencement

Source audit `source/section-6a-commencement-audit-2026-12-19.md` reconciles Act 14/2021 s 12, Proclamation 117/2023 and the 3 December 2025 Ministerial reply. No later express proclamation was located in the bounded official-source search dated 19 December 2026. `Repository.lean` makes commencement evidence-gated; repository development or general statements about commencement do not suffice.


### Section 1 close relationship

Official Justice consolidation s 1(1), “close relationship” paras (a)–(e), lines 122–134; “domestic relationship” para (f), lines 168–178. Lean: `CloseRelationshipEvidence` and `CloseRelationshipJudicialAssessment` in `Model.lean`; `DomesticRelationshipEvidence.closeRelationshipAssessment` and `DomesticRelationshipEstablished` in `Definitions.lean`; same-party/residence correlation in `DomesticRelationshipResidenceDefinitionLinked`. The s 1(1)(f) route now requires a present valid typed assessment plus shared/formerly-shared residence and qualifying same-party residence evidence. The former Boolean placeholder has been removed; the typed assessment is the sole judicial-evaluation input. The related-person close route consumes the typed assessment but does not inherit the residence condition. The court's evaluative conclusion remains an input, not automated fact-finding. U-083 remains open. See `source/section-1-close-relationship-definition-audit.md`.


The s 1(1)(f) route also binds the assessment to the complainant/respondent pair in the DomesticRelationship record. Positive matching-party and negative mismatched-respondent tests are in Verification.lean.


### Section 2 assistance and rights notice

Original Act 116/1998, GG 19537, printed p. 6, plus Act 14/2021 s 3, GG 45824, printed p. 18; the opening clause and paragraphs (a)–(c) are separate B1 units. Lean predicate: Section2AssistanceAssessment.Compliant in DomesticViolence/Model.lean; positive/negative conditional-duty regressions in DomesticViolence/Verification.lean. Assistance required by circumstances is unconditional; notice handover in the chosen official language and explanation of remedies/criminal-complaint right are conditional on reasonable possibility. Context-dependent timing/assistance facts remain inputs. See `source/section-2-assistance-and-rights-notice-audit.md`, `source/section-2-exact-gazette-collation.md` and `source/section-2-primary-source-unit-reconciliation-2026-12-25.md`.


### Section 1 complainant, respondent and third-party actor

Official Justice consolidation s 1(1), complainant lines 138–139; respondent lines 337–340; third-party actor lines 357–363; attribution s 1(2)(c), lines 369–375. Lean structures: ComplainantDefinitionAssessment, RespondentDefinitionAssessment and ThirdPartyActorDefinitionAssessment in DomesticViolence/Model.lean. Verification covers child-in-care extension, third-party attribution and the outsider condition. Source note: source/section-1-complainant-respondent-third-party-definitions.md.


The existing ThirdPartyAttribution structure in Model.lean now independently encodes the outsider requirement, respondent conspiracy/procurement/use alternatives, and commission/alleged commission versus aiding/alleged aiding alternatives. Verification includes positive cases for commission and aiding and a negative case for an actor within the domestic relationship. This replaces the earlier overcompressed conjunction.



### DVA section 1(2)(a)–(b) — third-party remedy and concurrency

Act 14 of 2021 s 2, GG 45824, printed pp. 16–18; DVA s 1(2)(a)–(b), effective 14 April 2023 under Proclamation R.117/2023. Source note: `source/section-1-third-party-remedy-and-concurrent-application.md`.

| Statutory rule | Lean declaration | Regression coverage | Boundary |
|---|---|---|---|
| s 1(2)(a): preserved PHA remedy against a qualifying third-party actor where the conduct would be DVA domestic violence if committed by a respondent and constitutes PHA harassment | `Section1ThirdPartyHarassmentRemedyFacts`; `Section1ThirdPartyHarassmentRemedyAvailable` in `DomesticViolence/Model.lean` | Positive case; separate negatives for actor qualification, DVA counterfactual and PHA harassment | PHA harassment qualification remains an explicit external-law input; no PHA-wide formalisation |
| s 1(2)(b): paragraph (a) application may be made simultaneously with a DVA s 4 application | `Section1ConcurrentApplicationFacts`; `Section1ConcurrentApplicationRouteAvailable` | Positive concurrent case; negatives for missing paragraph (a) application, missing s 4 application and non-simultaneity | Represents a concrete concurrent filing route, not a duty to file both applications |

This advances the two previously unmodelled s 1(2) routes. Paragraph (c) remains separately represented by `ThirdPartyAttribution` and `RespondentDefinitionAssessment`; the three paragraphs must not be conflated. A5 remains partial.

### Section 1 child and care-giver definitions

Official Justice consolidation s 1(1), care-giver lines 117–118 and child lines 119–120. Lean: IsChildByAge and CareGiverDefinitionAssessment in DomesticViolence/Model.lean; age and alternative-limb regressions in DomesticViolence/Verification.lean. Source: source/section-1-child-and-caregiver-definitions.md.


### Section 1 disability definition

Official Justice consolidation s 1(1), “disability”, lines 165–167. Lean: DVAImpairment, DVALimitationSeverity and DisabilityDefinitionAssessment in DomesticViolence/Model.lean; positive/negative boundary regressions in DomesticViolence/Verification.lean. Source note: source/section-1-disability-definition-audit.md.


### “Older person” external definition

DVA s 1(1) relies on Older Persons Act 13 of 2006 s 1 for the current age definition: male 65+, female 60+. Older Persons Amendment Act 1 of 2025 would replace this with 60+ but is listed by gov.za as awaiting proclamation. Lean: OlderPersonStatutoryCategory and olderPersonAgeDetermination in Model.lean; threshold regressions in Verification.lean. Source audit: source/older-person-definition-external-statute-audit-2026-12-19.md.


### Section 1 educator and electronic communications — 19 December 2026

| s 1 educator; electronic network/service/provider; identity number; communication distinction | `Definitions.lean` | `source/section-1-educator-electronic-communications-audit.md` | `Verification.lean` |

The model distinguishes statutory activity and institution classes for educator status, including the extracurricular appointment clause. Electronic communications predicates preserve the DVA's ECA incorporation, computer-system inclusion, broadcast exclusion and licensing/exemption requirement. The source note records the precise statutory scope and evidence limits. This is a targeted mapping, not full A5 or E1–E2 closure.


### Section 1 institutional and repository definitions — 19 December 2026

| s 1 court, clerk, sheriff, social worker, peace officer, SAPS member, capture, repository, prescribed, protection-order context | Definitions.lean | source/section-1-institutional-repository-definitions.md | Verification.lean |

The model represents each imported office/qualification as an external evidence predicate and preserves the statutory appointment/registration provisions. Capture requires repository establishment, directive-prescribed manner and format, and actual storage. The section 6-specific exclusion of interim protection orders is explicit. This is a targeted mapping; external enactment currency and complete bidirectional traceability remain open.


### Section 1 electronic disclosure and emergency monetary relief — 19 December 2026

| s 1 electronic disclosure and emergency monetary relief | Definitions.lean | source/section-1-electronic-disclosure-emergency-relief-audit.md | Verification.lean |

The three disclosure routes remain distinct; view/copy/download accessibility is required only for network storage and link disclosure. Emergency relief is modelled as alternative compensation and maintenance branches with their own statutory conditions. The source note documents all enumerated compensation heads and the maintenance beneficiary/duty/pending-proceedings conditions. The model does not determine quantum or grant discretion.


### Section 1 electronic communication and medical practitioner — 19 December 2026

| s 1 electronic communication; general communication; medical practitioner | Definitions.lean | source/section-1-electronic-disclosure-emergency-relief-audit.md | Verification.lean |

The electronic payload definition remains non-exhaustive and requires disclosure by means of a qualifying service. The general communication term is expressly non-electronic; medical practitioner status is tied to Health Professions Act registration. This targeted mapping does not close the incorporated ECA/HPA source currency work.


### Section 1 functionary — incorporated National Health Act qualification gates — 19 December 2026

| s 1 “health care personnel” and “official in the employ of a public health establishment”; s 18B designation condition | Definitions.lean | source/section-1-functionary-definition.md | Verification.lean |

Health-care personnel require both NHA s 1 status and DG Health designation. Public-health officials require employment by a qualifying NHA public health establishment plus DG Health designation. These conditions are separate from the content of the actual directives, which remains C5 evidence work.


### R.3289 regulations 2–8 — 19 December 2026

| R.3289 regs 2–8 | RegulationSemantics.lean | source/r3289-regulations-full-formalisation.md | Verification.lean |

The module models notice correspondence, explanation and delivery conditions, functionary/adult reporting, Form 4/5 distribution, Form 6 filing/affidavit/representative-consent details and Form 8 pre-application clerk information/confirmation. It keeps reasonable-possibility and portal-only conditions conditional. Reg 7's literal material-interest affidavit requirement versus s 4(3)'s separate functionary route is flagged for legal review. Regs 9–37 remain open.


### R.3289 regulations 9–10 — 19 December 2026

| R.3289 regs 9–10 | RegulationSemantics.lean | source/r3289-regulations-full-formalisation.md | Verification.lean |

Regulation 9 has a closed 19-document type, a completeness theorem, and capture metadata/format/reference/timing requirements. Regulation 10 models Form 9/10 and actor-specific timing, preserving successful-service and non-service as alternatives rather than requiring both returns. Repository operational status and s 6A commencement are not inferred. Regulations 11–37 remain open.


### R.3289 regulations 11–13 — 19 December 2026

| R.3289 regs 11–13 | RegulationSemantics.lean | source/r3289-regulations-full-formalisation.md | Verification.lean |

The interim-order and show-cause forms, respondent/complainant service, 24-hour in-person limit, immediate complainant notice and original-warrant delivery are separately represented. Regulation 32 remains a referenced service dependency; its detailed rules remain outstanding.


### R.3289 regulation 14 — 19 December 2026

| R.3289 reg 14 | RegulationSemantics.lean | source/r3289-regulations-full-formalisation.md | Verification.lean |

The model distinguishes witness and production subpoenas, form/content requirements, service, 10-day notice, production and objection deadlines, and conditional audio-visual procedure. Regulations 15–37 remain open.


### R.3289 regulations 15–22 — 19 December 2026

| R.3289 regs 15–22 | RegulationSemantics.lean | source/r3289-regulations-full-formalisation.md | Verification.lean |

The ECSP procedural chain is formalised from Form 16 direction through Forms 18–28, including provider affidavit, extension/cancellation, additional evidence, outcome, urgent removal, conditional 14-day challenge and good-cause variation, provider-list changes and conditional State refund. Optional events are modelled conditionally.


### R.3289 regulations 23–31 and 33–37 — 19 December 2026

| R.3289 regs 23–31, 33–37 | RegulationSemantics.lean | source/r3289-regulations-full-formalisation.md | Verification.lean |

The model covers final-order variants, service, interim extension/discharge notices, warrants, breach affidavits, written appearance notice, final-order notifications, variation/set-aside, appeal/review register, discretionary service-cost assistance, legal-aid cross-reference, repeal/transitional rule and commencement date. Regulation 32 remains outstanding and is a shared dependency.


### R.3289 regulation 32 — 19 December 2026

| R.3289 reg 32(1)–(18) | RegulationSemantics.lean | source/r3289-regulations-full-formalisation.md | Verification.lean |

Common service actor/method, service returns, non-service returns, 24-hour filing, electronic proof, substituted/alternative service and amended-document capture are separately modelled. Section 13(1)(b) remains an explicit condition. The regulation set now has typed model coverage from regs 1–37; paragraph-level reconciliation and legal review remain outstanding.


### Forms 5, 7–10 and 12–15 — 19 December 2026

| Forms 5, 7–10, 12–15 | FormSchemas.lean | source/forms-5-15-field-schema-audit.md | Verification.lean |

Field/content inventories and count assertions now cover these forms; Form 8 includes a separate receipt confirmation, Form 10 distinguishes the non-service annexure, and Forms 14/15 distinguish witness and production subpoenas. Full typed field metadata and form scenarios remain open.


### Forms 16–17 and 20–28 — 19 December 2026

| Forms 16–17, 20–28 | FormSchemas.lean | source/forms-16-28-field-schema-audit.md | Verification.lean |

Structured field/content inventories and count assertions now cover the ECSP provider forms. Together with prior forms, Forms 1–28 are inventoried. Exact field datatypes, optionality, conditional visibility, validation, coordinates and scenarios remain open.


### Forms 29–42 — 19 December 2026

| Forms 29–42 | FormSchemas.lean | source/forms-29-42-field-schema-audit.md | Verification.lean |

All Annexure Forms 1–42 now have content/field inventory coverage. Form 6A remains a separate office-use-only schema. Exact PDF reconciliation, typed field metadata, conditionality, validation, privacy and end-to-end scenarios remain outstanding.


### R.7372 of 2026 — regulation 1(1) “sign” — 19 December 2026

| R.7372, GG 54519, 17 April 2026 | Regulations.lean | source/r3289-regulations-full-formalisation.md | Verification.lean |

The model distinguishes affixing/appending, ordinary initials/name intended as signature, and ECTA advanced electronic signature. It does not infer identity or authenticity.


### Form 6 — R.5966 current-version field locators

R.5966, GG 52228 (7 March 2025), Form 6, printed pp. 25–31. `DomesticViolence/Form6CurrentVersion.lean` maps every detailed `Form6CurrentField` group to one of twelve prescribed sections and the exact printed page or page span. Compile-time regressions require every inventory field to have a non-empty page locator within pp. 25–31 and a valid section locator. The source qualifiers are separately preserved: representative-applicant fields are conditional on an application being made on behalf of the complainant; respondent particulars are qualified by availability; requested prohibitions/additional conditions are requests rather than findings/orders. Exact coordinates, all field validation and complete privacy/service flows remain open under D2/D4/D5. The completion-qualifier function distinguishes the express 'if applicable', 'if known'/availability, urgency-context, applicant-selection/where-necessary, repeatability, fixed-annexure and oath-option-deletion cues; it deliberately does not infer mandatory status from silence.

### Form 6A — R.5966 of 2025 — 19 December 2026

| R.5966, Form 6A, pp. 31–34 | Regulations.lean | source/form6a-2025-field-schema-audit.md | Verification.lean |

53 semantic fields are grouped, applicability-classified and office-use-only; affected-person rows are fixed at four and witness rows at two. The no-service-on-respondent rule is enforced. Exact datatypes, field-level validation and end-to-end service-bundle isolation remain open.


### Form 6A field-to-page and privacy traceability — R.5966

R.5966, GG 52228 (7 March 2025), Form 6A, printed pp. 31–34. `DomesticViolence/Regulations.lean` maps all 53 `Form6AField` constructors to the printed page or page span. Compile-time regressions require non-empty in-range page locators and preserve the office-use-only/not-for-respondent-service privacy class for every field. This does not yet prove the information-flow property of an actual assembled respondent service bundle; that remains D4/D5 work. PDF page-image inspection also corrected the field-type model: blank gender/race/marital-status, audio-visual preference and oath-answer cells are free-entry; the consent declaration is a distinct consent-path choice. The `Form6AInformationBundle` type now separates office-use records from respondent-service bundles and proves that any compliant respondent bundle contains no Form 6A fields. The remaining D4 information-flow task is to integrate and test the actual bundle assembler against this invariant. The three consent-exception boxes are the only controlled-choice fields identified; the source contains no generic yes/no input.

### Form 6A typed data classes — 19 December 2026

53 fields now have a total data-type mapping in Regulations.lean, alongside group, applicability, multiplicity and privacy metadata. Regression tests cover representative types; exhaustive Lean pattern matching checks the full constructor set. Exact choice values, requiredness, validation and end-to-end isolation remain open.


### National Instruction 7/1999 V04.00 topics 1–5 — front matter and definitions

Official SAPS V04.00, Consolidation Notice 06 of 2023, effective 24 April 2023: topic 1 Background p. 2; topic 2 Purpose p. 2; topic 3 Scope p. 3; topic 4 Regulatory framework p. 3; topic 5 Definitions pp. 4–15. Lean: `DomesticViolence/NationalInstructionFrontMatter.lean`. Topics 1–2 are classified as context/interpretive purpose, not standalone duties; topic 3 applies to SAPS members including reservists; topic 4 inventories all 15 listed instruments; topic 5 maps all 23 defined terms to exact printed pages and canonical Act semantic anchors, with separate CSC commander and weapon-definition predicates. The NI-specific caregiver and educator definitions are now executable: care-giver age must be strictly over 18 plus daily-needs responsibility or substantial contact; its predicate is proved equivalent to the Act's canonical `IsCareGiver`, and the NI disability definition reuses the Act's six-domain `DisabilityStatus` model; educator scope enumerates eight listed institution categories and teaching/training or professional educational-service alternatives; the special therapy/educational-psychology route is school-only. Exclusive extracurricular appointment is expressly non-disqualifying. External CPA/FCA currency and other incorporated instruments remain E2/C8 dependencies. The topic register in `Instruments.lean` now marks topics 1–5 as front-matter/definition-crosswalk coverage, not source-index-only. The 23 term constructors and 23 semantic anchors are both compile-time checked for uniqueness.

### National Instruction V04.00 topic 11 — general assistance and docket registration

Official SAPS V04.00 printed pp. 26–27. Lean: `NIGeneralAssistanceFacts` in `DomesticViolence/NationalInstruction.lean`. A laid criminal charge requires opening and registering a docket for investigation; counselling/conciliation cannot be substituted. Reasonably required assistance is rendered. Family/friend support contact remains optional and qualified by reasonableness. The member's compliance with external National Instruction 2 of 2012 is recorded as a cross-instrument dependency, not an invented model of that instruction. Positive/negative regressions cover the docket, diversion and optional-contact conditions.

### National Instruction V04.00 topics 12–13 — shelter, medical treatment and assistance records

Official SAPS V04.00 printed pp. 27–30. Lean: `NIShelterAssistanceFacts`, `NIMedicalTreatmentAssistanceFacts` and `NIAssistanceRecordingFacts` in `DomesticViolence/NationalInstruction.lean`. Coverage includes provider particulars and shelter assistance; requested organisation contact and transport; police-vehicle transport only as last resort where available and no other transport exists, with own-risk warning; medical-treatment enquiry and conditional assistance; J88/SAPS 308 issuance for registered-practitioner completion when a charge is laid; transport to a registered practitioner when possible and available; and Occurrence Book/CAS versus SAPS 206 recording, with injury descriptions for medical records. Verification exercises positive and negative branches. Station-order implementation and external victim-empowerment referral details remain open.

### National Instruction V04.00 topic 20 — incidents involving a member

Official SAPS V04.00 printed pp. 54–56. Lean: `NI508cMemberRespondentReportingFacts`, `NIMemberRespondentFirearmControlFacts`, `NICommanderPrecautionaryFirearmDispossessionFacts`, `NI508dMemberComplainantReportingFacts` and `NIMemberComplainantSupportAndConfidentialityFacts`. Coverage includes SAPS 508(c) routing with two separate 48-hour clocks and four offices; member reporting of a protection order/charge; command placement and firearm-authorisation review; NI 4/2016 and NI 3/2019 interfaces; statutory firearm-disqualification gate; precautionary removal of official and private firearms pending s 102 inquiry; SAPS 508(d) and support for member complainants; and confidentiality. Regressions test missing recipients, firearm disqualification, dispossession and the member-complainant route. External firearms and discipline procedures remain dependencies.

### National Instruction V04.00 topic 21 — implementation oversight

Official SAPS V04.00 printed p. 57. Lean: `NIProvincialImplementationOversightFacts` and `NIDivisionalCommissionerImplementationAuthorityFacts` in `DomesticViolence/NationalInstruction.lean`. The Provincial Commissioner's compliance-monitoring duty and response to identified contravention are mandatory, including disciplinary steps and criminal charges where applicable. The Divisional Commissioner's SOP/monitoring/evaluation powers remain permissive; the model does not turn "may" into "must". Regressions cover mandatory response, omission of disciplinary action and the no-action permissive case.

### National Instruction V04.00 topic 19 — monthly incident reporting return

Official SAPS V04.00 printed pp. 52–53. Lean: `NIIncidentMonthlyReturnFacts` in `DomesticViolence/NationalInstruction.lean`. All fourteen categories are represented as optional typed values, preserving reported zero versus omitted data; the s 102 inquiry item includes both count and per-inquiry status, and seized arms/weapons are counted when kept in SAPS 13. Compliance requires every category, supporting documents, station return before the third working day, district consolidation of all stations before the seventh working day, and provincial consolidation of all areas before the tenth working day. Verification includes complete all-zero, omitted-category and missed-deadline regressions.

### National Instruction V04.00 topic 16 — incident register and file control

Official SAPS V04.00 printed pp. 44–47. Lean: `NIIncidentRegisterEntryFacts`, `NIMunicipalPoliceIncidentTransferFacts` and `NIIncidentFileControlFacts` in `DomesticViolence/NationalInstruction.lean`. Covers SAPS 508(a)/(b) incident recording, fresh entries regardless of prior entries, station-commander accuracy, municipal-police first-report transfer (copy/contact, red ink, municipal serial in column 6 and CAS docket), monthly 39/4/2/3 files, no-charge/no-arrest reasons in Pocket Book and Occurrence Book, SAPS 264 registration under SO(G)307, separate 39/4/3/1 protection-order/notice/warrant files, SAPS 5 service records, inspection and approved disposal. Positive/negative regressions exercise the principal branches. External register/inspection procedures remain dependencies.

### National Instruction V04.00 topic 15(2) — court-ordered weapon seizure and custody

Official SAPS V04.00 printed pp. 38–39. Lean: `NICourtOrderedWeaponSeizureFacts` in `DomesticViolence/NationalInstruction.lean`. Covers the s 7(2)(a) court-order trigger, respondent possession/control, station hand-in, SAPS 13 tag, court-period retention, FCA ss 102/103 handling for the source-listed categories, NI 8/2017 and Standing Order (General) 336 exhibit procedures, court-only disposal/return, and final-order licence/permit/competency and s 102 fitness-inquiry controls. The available text rendering's "initiation firearm" wording is preserved as a separate constructor, not silently corrected to "imitation firearm"; see U-051.

### National Instruction V04.00 topic 15(1) — safety-monitoring execution

Official SAPS V04.00 printed pp. 33–38. Lean: `NISafetyMonitoringAssignmentFacts`, `NISafetyMonitoringInteractionFacts` and `NISafetyMonitoringFileControlFacts` in `DomesticViolence/NationalInstruction.lean`. The model covers immediate assignment, court-directed monitoring intervals, danger response, respondent service within 24 hours without the Annexure, mode-specific authority explanation, post-service complainant contact, whereabouts assistance, 12-hour service/non-service returns, interaction enquiries and records, conditional medical/shelter/charge referrals, email/visit book entries and signatures, single Form 11 within 48 hours, monthly 39/4/2/3 file and proof of clerk receipt. Topic 15(2)–(4) are not closed by this increment.

### National Instruction V04.00 topic 14 — Form 1 language and acknowledgement

Official SAPS V04.00 printed pp. 30–33. Lean: `NIForm1LanguageFacts`, `NIForm1LanguageRouteCompliant`, `NIForm1AcknowledgementFacts` and `NIForm1AcknowledgementCompliant` in `DomesticViolence/NationalInstruction.lean`. The model distinguishes official-language translation routes from non-official-language communication routes; member, available interpreter/communicator, found-after-reasonable-search and not-found-after-search branches; Occurrence Book versus SAPS 206 recording; CAS number when a docket is opened; complainant signature request and third-person witness certification; and the same procedure for a representative. Verification includes positive and negative route regressions. Cross-referenced National Instruction 2 of 2012 and remaining paragraph-level details are not yet closed.

### National Instruction V04.00 topic 16 — records, clerk copies and inspections

Official printed pp. 45–47. Lean: `NIIncidentRegisterEntryFacts`, `NIMunicipalPoliceIncidentTransferFacts`, `NIIncidentFileControlFacts`, `NIClerkCertifiedCopyDistributionFacts` and `NIIncidentRecordInspectionFacts` in `DomesticViolence/NationalInstruction.lean`. The model covers SAPS 508(a)/(b) entries and new-entry rules, municipal-police transfer and red-ink/column-6/CAS controls, SAPS 264 process-register and file controls, the clerk's certified-copy forwarding to the complainant's chosen CSC, and distinct first-level, second-level and provincial inspection references. External SO/NI contents remain separate dependencies. Regression tests exercise clerk-copy routing and rejection of missing inspection prescripts.

### National Instruction V04.00 topics 15(3)–(4) — warrant breach and protection-order service

Official printed pp. 39–43. Lean: `NIWarrantBreachExecutionFacts`, `NIWarrantBreachExecutionCompliant`, `NIProtectionOrderServiceFacts` and `NIProtectionOrderServiceCompliant` in `DomesticViolence/NationalInstruction.lean`. Topic 15(3) joins the member's suspicion assessment to the four harm factors, immediate arrest, the intoxication override, the Form 36 notice/docket/first-court-day route and simultaneous-charge advice. Topic 15(4) distinguishes interim/final and shared/non-shared residence service routes, personal versus hand/electronic service, 24-hour/48-hour deadlines, Form 40, complainant copy/warrant delivery, electronic proof, non-service and SAPS 5/Pocket Book/Occurrence Book records. Verification includes positive and adversarial route cases. Cross-referenced form and records-management content remains an external dependency.

### National Instruction V04.00 topic 15(5) — property collection

Official printed pp. 43–44. Lean: `NIPropertyCollectionAssistanceFacts`, `NIPropertyCollectionEntryPowerFacts`, `NIPropertyCollectionAssistanceCompliant`, `NIPropertyCollectionForceAuthorised` and `NIPropertyCollectionArrestAuthorised` in `DomesticViolence/NationalInstruction.lean`. The model limits accompaniment to the court-specified place/property, imposes complainant-safety rather than ownership-adjudication duties, requires audible demand and notice of purpose before private-dwelling entry, models alternative scheduling if no other peace officer is available, and treats force/arrest as conditional powers after refusal. Regression coverage checks the safety, scheduling and entry conditions. Topics 15(3)–(4) now have explicit route models; residual external form/procedure detail remains open.

### National Instruction V04.00 topics 17–18 — misconduct and reporting

Official SAPS V04.00 printed pp. 48–52. Lean: `DomesticViolence/NationalInstruction.lean`, structures `NIMisconductDisciplineFacts`, `NIExemptionApplicationFacts`, `NIProvincialDisciplineOversightFacts`, `NI508eInitialReportFacts`, `NIStationMisconductRegisterFacts`, `NI508MonthlyReturnFacts`, `NI508fOutcomeReportFacts` and `NIContinuingMisconductCaseFacts`. Topic 17 models the discipline duty, exemption application/document bundle, 30-day/14-day escalation, immediate provincial submission, status follow-up, monthly oversight and forum designation. Topic 18 models SAPS 508(e) and 508(f) as separate 48-hour reports to three recipients, station records, third/seventh/tenth working-day monthly returns, original-serial carry-forward and the seven outcome codes. Regression tests reject missing recipients, missed deadlines and serial changes. Topic 19 incident statistics remain a separate return. Cross-referenced Discipline Regulations and Civilian Secretariat procedures remain external dependencies.

### National Instruction V04.00 topics 9–10 — member attendance and scene safety

Official SAPS V04.00 printed pp. 21–26. Lean: `DomesticViolence/NationalInstruction.lean`, structures `NIMemberSceneAttendanceFacts`, `NISceneSafetyAssessmentFacts`, `NIPrivatePremisesEntryRecordFacts`, `NIArrestAtSceneFacts` and `NIIncidentWeaponSeizureFacts`. Coverage includes the topic 9 scene danger/security and post-security assistance/Form 1/shelter/medical/investigation duties; topic 10(1) location/interview/immediate-danger branches; 10(2)(c) SAPS 206 record/withdrawal duties; 10(3)(b) discretionary and 10(3)(c) mandatory arrest as distinct SAPS-member suspicion thresholds, including all suspected respondents; separation only where necessary (the source says it may be required); and 10(4) both weapon-seizure grounds, statutory purpose, licence check and unlicensed-firearm charge. The qualified "should not go alone" text remains a recommendation. The Act's reasonable-grounds-belief standard is not merged with the Instruction's suspicion wording. Verification regressions include positive, negative and conditional cases. These are expanded clusters, not closure of all topic 9–10 subparagraphs.

### National Instruction 7/1999 V04.00 — expanded topic 6–21 models — 19 December 2026

| SAPS NI V04.00 topics 6–21 selected paragraphs | NationalInstruction.lean | source/national-instruction-7-1999-v04-source-audit.md | Verification.lean |

Topics 6–8 now separately type the station support-directory consultation/content/update requirements, CSC and attending-vehicle document availability, mandatory station-order content, conditional radio-control distribution, regular training, third-party intake and dispatch, crew briefing, in-person CSC response, professional/no-turn-away treatment, Form 2/Form 3 routes and adult-reporter confidentiality. Topics 9–21 additionally cover shelter/medical documentation, service and return deadlines, incident records, monthly incident reports, member-involved incidents, misconduct and provincial oversight. These remain expanded selected clusters; full paragraph formalisation and discrepancy resolution remain open.


### Domestic Violence Amendment Act 14 of 2021 — 26 amendment sections / 30 principal-Act targets

| Act 14/2021 ss 2–27 | AmendmentChronology.lean: dva2021AmendmentMap | source/act14-2021-provision-amendment-map.md | compile-time count and grouped-target regressions |

The map includes Act 14 s 27's substitution of DVA s 20 and insertion of the four-row Schedule. It distinguishes the uncommenced DVA s 6A insertion (Act s 12) from s 19A (Act s 26, commenced 28 January 2022) and the general 14 April 2023 commencement. Full redline and transitional/savings analysis remain open.


### External dependency interfaces — 25 enactments

| 25 external enactments | WholeAct.lean: externalDependencyInterfaces | source/external-dependency-interface-register.md | compile-time count/status regressions |

The typed register distinguishes direct/integrated/candidate/historical bases and does not invent version intervals. Twenty-four current or potentially current enactments still lack verified effective intervals and full provision interfaces; the Prevention of Family Violence Act is historical-only.


### Section 1 “related person” — 19 December 2026

| DVA s 1(1) “related person” | Definitions.lean: RelatedPersonDefinitionEvidence | source/section-1-related-person-definition-audit.md | Verification.lean |

Family, household and close-relationship alternatives are separate. The related-person close-relationship route requires judicial assessment but does not inherit the shared-residence condition specific to s 1(1)(f) domestic relationship.


### Section 1 — all 52 defined terms

| DVA s 1(1)–(2) | Definitions.lean and Model.lean | source/section-1-definitions-coverage-matrix.md | definition-specific regressions in Verification.lean |

All 52 terms in the working consolidated text have a corresponding Lean declaration/type/predicate. The previous matrix omitted “capture”; `IsDvaCapture` was already present in `Definitions.lean` and is now included. Incorporated external versions and cross-section usage remain open.


### Open-textured standards — B10 evidence provenance

| DVA ss 2 and 4(3), plus standard families | Model.lean: evidence-backed assessments | source/open-textured-standards-audit.md | Verification.lean |

The operative s 2, s 3A, s 4(3), s 4(5), s 8 breach, Schedule CPA s 40 and selected National Instruction/whole-Act entry paths use explicit actor-attributed assessments. The framework distinguishes substantive determination from evidence-record quality. Remaining modules still contain bare proposition fields and require migration.


### National Instruction V04.00 topic 21 — implementation oversight and delegated authority

Official printed p. 57. Lean: `NIProvincialImplementationOversightFacts` and `NIDivisionalCommissionerImplementationAuthorityFacts` in `DomesticViolence/NationalInstruction.lean`. The Provincial Commissioner monitors compliance and, where a member contravenes the National Instruction, ensures that the member's commander institutes disciplinary steps and criminal charges where applicable. The model separates the Provincial Commissioner's ensuring duty from the commander's action and does not broaden the trigger to every Act contravention. The Divisional Commissioner's SOP, monitoring and evaluation powers remain permissive; when exercised, the actor and scope must match the Instruction. Positive, negative and boundary regressions cover these distinctions. Exact code commit `aa641ace7fc6308a8d39128dc8ac319af9134ef7` passed full pinned CI, including executable model inventory, in [run 50516234700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50516234700). Topic 21 remains expanded, not a substitute for formalising cross-referenced instruments.


## National Instruction topics 1(1)–(3) and 2 traceability — 19 December 2026

SAPS V04.00 printed p. 2 is mapped to `NIBackgroundFacts` / `NIBackgroundStatementsRecorded` and `NIPurposeAssessment` / `NIPurposeConsistent` in `DomesticViolence/NationalInstructionFrontMatter.lean`. Topic 1's descriptive context is not represented as an independent duty. Topic 2's purpose relation is tested for both clear direction and the Act-compliance objective when a member responds to a complaint. Verification regressions are in `DomesticViolence/Verification.lean`. The topic 4 reference inventory is additionally proved duplicate-free; external instrument currency and legal effect remain unresolved dependencies.


## National Instruction topic 7(2)–(3) — endeavour/dispatch separation

Official SAPS V04.00 topic 7(2)–(3), printed p. 18, requires an endeavour to obtain sufficient information, not guaranteed successful acquisition. The ensuing dispatch duty is separately triggered by receipt through either specified reporting route and requires dispatch without unreasonable delay plus the three prescribed crew particulars (alleged violence/threat, complainant identity, respondent firearm possession). NIComplaintIntakeDispatchCompliant now models the endeavour predicate independently; Verification includes a positive case where the endeavour is made despite incomplete information and a negative case omitting the endeavour. This prevents an impossible-success condition from becoming an invented dispatch precondition.


## Topic 8(4)–(5) — prescribed submission routes

SAPS V04.00, printed pp. 19–20, permits Form 2 and Form 3 reports to be submitted by hand or electronically to a social worker or police official. NIReportingSubmissionRoute represents the four channel/destination combinations as a closed sum type, used by both NISection2AForm2ImplementationFacts and NISection2BForm3ImplementationFacts. The underlying statutory triggers remain in Reporting.lean; the NI layer separately adds the prescribed form/affidavit and adult-report confidentiality. The paragraph 8(5)(b) five-year statement remains expressly discrepant from Act s 17(4)'s three-month maximum and is not treated as amending the Act.


**Implementation correction:** the initial route refinement did not successfully attach the route field to the Form 2/Form 3 structures, and its first Verification edit contained escaped newline text. Both defects were corrected in code commits `4a7545a45814c89175ad1b20272dfea42e5232d2` and `234ac5dce86006efb2b818c821f0c57afb2368f5`. The current model records the typed route on both implementation records; the four-case inventory is checked in Verification. Exact-head CI passed in [run 51348678237](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51348678237) for code head `1b58ef011673e77f141e7aff381e39823e984d5e` (pinned Lean 4.19.0, full build and executable inventory).


## Topic 8(6)–(10) — reception, dispatch and complainant-at-CSC branches

The source audit now separates topic 8(6) reception safeguards (serious treatment, no turning away, action under paragraph 8) from topic 8(7) professional treatment/reassurance and the conditional dispatch route in topics 7(2)–(3)/8(8)–(9). Topic 8(10) remains a separate branch: where the complainant personally reports at the CSC, the commander ensures paragraph 9(2)(a)–(d) steps. The detailed intake predicate retains the source's 'endeavour' standard and the 'without unreasonable delay' dispatch standard with all three crew particulars.

Removed the earlier NIComplaintDispatchCompliant summary predicate. It used 'without delay' and a generic incident-information record, which could be read as stricter than the source and did not preserve the three distinct crew-briefing particulars or correct source routing. The remaining NIComplaintReceptionCompliant predicate is now narrowly scoped to paragraph 8(6), with criminal-charge/docket duties left to topic 11. Added positive/negative reception regressions. Code commits: 669576319940e93cd0c337c63159a7a506d0c740, a44713dc5e44620b5590f76e7fd74fead8d3ab0d, 526f5c140209ec7973fb8bca4b9e8521dba467b5, f64644b3e4ff36615604db0d3fe324a3b4650ea5, 518d4275e2424e67aa98ed002aa4e570040f4336. Exact-head Lean CI passed in [run 51377000145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377000145) for code head 35de430956d93198f1e84fd9e703c9bd6a352ca1; pinned toolchain, whitespace, proof-hole, Lake, full build and executable inventory passed.


**Verification corrections and current source state:** the first route-field regressions exposed two Lean issues: constructor notation was ambiguous in the record literals, and removal of the obsolete dispatch summary block also removed the route type declaration. Both were corrected by fully qualifying all four constructors in Verification and restoring the closed `NIReportingSubmissionRoute` declaration/list/theorem in `NationalInstruction.lean`. Current corrective code commit: `9981cc85b4feb8888e35c2e04972e464cd6251b0`; preceding Verification correction: `6c6e08af22d74544ccf27e60608f2b5233d1da98`. The restored route definition subsequently passed the full workflow, including executable inventory, in run 50511600913. Earlier intermediate failures are retained as genuine failures, not hidden.


**Route closure refinement:** exact code commit `9981cc85b4feb8888e35c2e04972e464cd6251b0` passed the full pinned Lean workflow, including executable model inventory, in [CI run 50511600913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511600913). Added constructive theorems proving that every Form 2 and Form 3 record's route belongs to the four permitted route set, with Verification projections, in commits `a25c7c25e78d09071cb47347475be94c515b1324` and `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`. The additional route-membership proofs passed the full workflow, including executable inventory, in [run 50511724762](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511724762). Latest main head `850eeb5561ac2979b2f065994215b9f19b9bb1f0` contains only documentation changes after verified code commit `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`; no workflow run is associated with that exact README head.

## National Instruction paragraph 10(2) private-residence entry — 19 December 2026

SAPS V04.00 paragraph 10(2)(a)–(c), printed pp. 23–24: the no-warrant entry route is permissive and has two cumulative gateways—information that an offence containing an element of violence was committed against the complainant, and the SAPS member's reasonable suspicion that a person who may furnish information is in the private residence. Entry is limited to interrogation/obtaining a statement; an audible demand and purpose notice are required. Force is optional and limited to what is reasonably necessary if an occupier does not provide admission. NIParagraph10_2EntryPowerAvailable separates availability from exercise; NIPrivatePremisesEntryCompliant tests exercise conditions and the force gate. Regressions cover a valid exercise, non-exercise despite availability, wrong decision-maker and unnecessary force. Paragraph 10(2)(c) records, withdrawal and danger-response remain separately modelled. The Act s 3A physical-violence wording remains distinct from the Instruction's “element of violence” wording; no equivalence or override is presumed.

## National Instruction paragraph 10(3)(c) respondent nexus — 19 December 2026

V04.00 paragraph 10(3)(c), printed p. 25, requires a respondent at the scene, a suspected offence containing an element of violence against a complainant, and the SAPS member's reasonable suspicion. NIParagraph10_3cMandatoryArrestRequired now explicitly requires the domestic-relationship/respondent nexus and offence-against-complainant nexus as well as scene presence, violence element and the member-attributed suspicion. The positive multiple-respondent regressions now satisfy these gates; a negative regression rejects violence unconnected to the complainant. Paragraph 10(3)(b)'s discretionary arrest route remains distinct. Act s 3(2)'s reasonable-grounds-belief standard remains separately represented and unresolved against the Instruction's suspicion wording.

## National Instruction paragraph 10(4) search/seizure distinction — 19 December 2026

V04.00 paragraph 10(4)(a)–(b), printed p. 26, creates a permissive warrantless power to search a place/person and seize arms/ammunition for Firearms Control Act s 102(1)(a)–(e) purposes, subject to either of two member-attributed reason-to-believe grounds. The model now distinguishes search from seizure: a search-only exercise does not imply that a weapon was found or seized; an actual seizure requires an arm/ammunition seizure; and a firearm seizure requires the licence check and, if unlicensed, recording of the relevant charge. Regression fixtures cover search without seizure and the existing seizure/licensing route.

## National Instruction topics 11–13 assistance traceability — 19 December 2026

SAPS V04.00 topics 11–13, printed pp. 26–29: the general-assistance model now scopes the docket trigger to a criminal charge laid by the complainant; keeps station-order assistance distinct; and applies the National Instruction 2 of 2012 referral only where the member attends to the complainant. The external NI 2/2012 procedure is referenced but not invented or treated as formalised. The recording model preserves the CSC Occurrence Book route (CAS number where a docket is opened) and the other-location Pocket Book route; medical-assistance records include observed injuries. Shelter and medical assistance models now explicitly include station-order compliance, with existing conditional request, medical treatment, J88/SAPS 308, practitioner transport and police-vehicle last-resort conditions retained. Regressions cover conditional referral, station-order omission, missing CAS number and missing injury record. Source locator: official SAPS V04.00, topics 11–13, printed pp. 26–29. C8 remains open for paragraph-level coverage of all 21 topics and external instrument dependencies.

## National Instruction topic 14 Form 1 traceability — 19 December 2026

SAPS V04.00 topic 14, printed pp. 30–32: the Form 1 handover/explanation predicate remains conditional on reasonable possibility. The model distinguishes official-language translation/interpreter routes from non-official-language communication routes, including reasonable search and no-interpreter/no-communicator outcomes. Acknowledgement is separately scoped to paragraph 14(4)(c) language-search records: CSC Occurrence Book with CAS number where a docket is opened, or SAPS 206 elsewhere; complainant signature request; and witness certification where the complainant refuses/cannot sign. Representative handling under paragraph 14(7) remains separately represented. New positive/negative regressions test reasonable-possibility handover and the conditional signature sequence. Code commit e65f0fb1e57d3ab2b787e477340d940f4c101ef8; Code commit fec49d37da130c8640e6ad282c8817298bea74ae passed full pinned Lean CI, including executable model inventory, in [run 50514405795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50514405795).

## National Instruction topic 16 records and register traceability — 19 December 2026

SAPS V04.00 topic 16, printed pp. 45–47: replaced the broad incident-record trigger with distinct triggers for SAPS 508(a) response documentation, SAPS 508(b) register entries for station-reported incidents, attended complainants, protection-order receipt and reported contraventions. Added the municipal-police transfer path (municipal SAPS 508(a) retrieval, red-ink register entry, Column 6 source serial and CAS docket), no-charge/no-arrest reasons in both Pocket Book and Occurrence Book, clerk forwarding to the complainant's chosen CSC, SAPS 264 process-register entry before filing, separate 39/4/3/1 file/case-number/after-hours controls, and inspection/disposal governance. Positive/negative regressions cover the major event boundaries and omitted controls. External dependencies (SO (G) 307, Registration and Record Control Procedure, inspection prescripts and approved disposal authorisation) remain explicitly external. Code commit 813433310eca9c15fa64d1989f334b83d246fbbd; exact-code CI passed all gates, including executable model inventory, at code head `bff81d33b4b6c6bf1bdac0e3d46f1ecc03d91842`.


**Topic 16 verification and trigger correction:** duplicate topic 16 definitions were removed in favour of the repository's canonical existing typed models; the regression suite was reconciled to those models. Commit 05de95063f0996efd0f9daf413a4db082e071efe passed full workflow run 50513779425. A subsequent audit removed an unconditional inspection requirement from NIIncidentFileControlCompliant; record inspections remain separately conditional on records existing in NIIncidentRecordInspectionCompliant. The code correction is in commits 74c304b5d435ec718925ffe7e03c223686bee7ee and ead6545d1115028c3242d8978eea543566cc7c38; exact-code CI pending.


**Topic 16 final trigger refinement:** commit ead6545d1115028c3242d8978eea543566cc7c38 passed full CI, including executable inventory, in run 50513883686. Removed the unused NIIncidentRecordControls predicate because its generic incidentOccurred trigger conflated SAPS 508(a), SAPS 508(b), and process/file-control duties. The event-specific NIIncidentRegisterEntryFacts, NIIncidentRecordFacts, NIMunicipalPoliceIncidentTransferFacts and NIIncidentFileControlFacts models remain authoritative. Removal commit 7025460abc6e7b03681a6df0b86c5c5972cbbc53; exact-code CI pending.


## National Instruction topic 17 exemption and discipline interaction — 19 December 2026

The default topic 17(1)–(3) duty to institute disciplinary proceedings is now linked to the paragraph 17(4)–(8) exemption route. NIMisconductDisciplineCompliant permits non-institution only where the Civilian Secretariat has actually granted an exemption; a commander's view or a pending application is insufficient. NIMisconductResolutionCompliant links that grant to a compliant application with the prescribed report, supporting documents where applicable, 30-day commander-to-district step, district agreement/14-day submission, and provincial agreement/immediate submission. Positive/negative regressions cover discipline, valid grant and an incomplete approval chain. Code commit 8f2f3abdff495bc960daa0fa37a64140a1cafda7 passed full pinned Lean CI, including executable model inventory, in run 50514184852.


## National Instruction topic 20 SAPS 508(c) trigger — 19 December 2026

The alleged-member-respondent branch now requires the attending member's report to reach the attending member's commander, explicitly establishing the commander-informed event that starts the distinct 48-hour SAPS 508(c) completion/forwarding clock. Added a negative regression where the commander is not informed despite the attending member's report. Code commit fec49d37da130c8640e6ad282c8817298bea74ae passed full pinned Lean CI, including executable model inventory, in [run 50514405795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50514405795).


## National Instruction topic 21 actor and trigger correction — 19 December 2026

Official SAPS National Instruction 7/1999 V04.00, topic 21(1), printed p. 57 (official PDF: https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf), expressly triggers the Provincial Commissioner's ensuring duty where a member contravenes **the National Instruction**. The trigger is not generalised to every Act contravention. `NIProvincialImplementationOversightFacts` now distinguishes (i) Provincial Commissioner monitoring, (ii) the Instruction-contravention trigger, (iii) the Provincial Commissioner's duty to ensure the member's commander institutes disciplinary steps, and (iv) the commander's resulting action. Criminal-charge ensuring/action is a separate conditional branch where applicable. Topic 21(2)'s Divisional Commissioner powers remain permissive. Positive, negative and boundary regressions cover the actor distinction and conditional charge branch in `DomesticViolence/Verification.lean`. This is a targeted paragraph correction; C8 and full paragraph-level NI reconciliation remain open.


## National Instruction topic 6(8) — conditional radio-control distribution

| Provision | Primary source | Ontology / legal concept | Lean model | Regression evidence | Status |
|---|---|---|---|---|---|
| Topic 6(8) | SAPS V04.00, printed pp. 15–16 | Conditional multi-station radio-control area | `NIStationCommanderOperationalControlsCompliant`; `NIRadioControlDirectoryDistributionCompliant` | No-area non-trigger; area positive; area missing-contact negative | Partial; topic 6 paragraph audit remains open |


## National Instruction topic 6(7)(c) — discretionary station-order content

| Provision | Primary source | Ontology / legal concept | Lean model | Regression evidence | Status |
|---|---|---|---|---|---|
| Topic 6(7)(c) | SAPS V04.00, printed pp. 16–17 | Station commander necessity determination; conditional additional station order | `NIStationOrdersFacts`; `NIStationOrdersCompliant` | No additional matter required; required matter included; required matter omitted; mandatory baseline order issuance retained | Targeted correction; full topic 6 reconciliation remains open |


## National Instruction topics 6(3)–(4) — unconditional medical-resource directory

| Provision | Primary source | Ontology / legal concept | Lean model | Regression evidence | Status |
|---|---|---|---|---|---|
| Topics 6(3)–(4) | SAPS V04.00, printed pp. 15–16 | Directory compilation, medical-resource inclusion, original retention and six-monthly update | `NIStationSupportDirectoryFacts`; `NIStationSupportDirectoryCompliant` | Empty support-organisation result still requires medical-resource directory; missing medical resources is non-compliant | Targeted correction; full topic 6 reconciliation remains open |


**Topic 6(1) actor/outcome boundary:** `NIStationSupportDirectoryCompliant` requires liaison with the prescribed local representatives, not the existence of an organisation willing and able to provide services. The actual identification result is a conditional trigger for paragraph 6(2) data collection. This prevents the model from making the station commander strictly liable for the absence of a willing local provider.


## National Instruction topic 8(6)–(10) — reception and dispatch trigger separation

| Provision | Primary source | Ontology / legal concept | Lean model | Regression evidence | Status |
|---|---|---|---|---|---|
| Topic 8(6)–(7) | SAPS V04.00, printed p. 20 | Service reception; no-turn-away; professional treatment/reassurance | `NIComplaintReceptionFacts`; `NIComplaintIntakeDispatchFacts` | Universal Service-report no-turn-away; member-report professional-treatment trigger | Targeted correction |
| Topic 8(8)–(10) | SAPS V04.00, printed pp. 20–21 | Third-party/telephone dispatch trigger; complainant in-person CSC route | `NIComplaintIntakeDispatchFacts` | No-trigger/no-turn-away; telephone dispatch and crew briefing; in-person CSC cross-reference | Partial; full topic 8 reconciliation remains open |


**Topic 8 no-turn-away boundary:** the no-turn-away implication includes the general Service-report fact and all explicit report-mode flags, including complainant in-person CSC reports. This is deliberately distinct from the dispatch implication, which remains limited to telephone reports to the CSC/radio control unit and third-party in-person CSC reports. The legacy reception abstraction has been reduced to receipt, serious treatment and no-turn-away only; it no longer imposes the paragraph 8(8)–(9) dispatch action universally.


**Topics 7(2) / 8(8) language:** the source uses "must endeavour". The formalisation names the fact `endeavourMadeToObtainSufficientIncidentInformation`, avoiding an imported "reasonable" qualifier. The successful outcome remains distinct from making the required endeavour.


## National Instruction topic 8(5)(c) — adult reporter confidentiality exception

| Provision | Primary source | Ontology / legal concept | Lean model | Regression evidence | Status |
|---|---|---|---|---|---|
| Topic 8(5)(c) | SAPS V04.00 p. 20; DVA s 2B(3)(b) | Reporter identity confidentiality; interests-of-justice disclosure exception | `NIAdultReporterConfidentialityFacts`; `NISection2BForm3ImplementationFacts`; `ReportingIdentityConfidentialityCompliant` | Confidential by default; disclosure without exception fails; interests-of-justice disclosure passes | Targeted correction |


**CI verification:** integrated code commit `572ca2962a7ceed0f508a8d5b5b83d9634fe33f8` passed all workflow steps, including executable model inventory, in [run 50517950263](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50517950263). Earlier failures were stale regression-proof structure/fixture fields after the model refinements; corrected in source and verified. The run does not cover later documentation-only commits.


**Final CI confirmation:** integrated code commit `572ca2962a7ceed0f508a8d5b5b83d9634fe33f8` completed successfully in [run 50517950263](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50517950263). All steps passed, including the executable model inventory. The later changes to source audit, ontology, traceability, checklist and progress ledger are documentation-only and are not represented as exact-head CI-tested.


## National Instruction topic 9(2)(a) — assistance necessity trigger

| Provision | Primary source | Ontology / legal concept | Lean model | Regression evidence | Status |
|---|---|---|---|---|---|
| Topic 9(2)(a) | SAPS V04.00, printed p. 21 | Circumstance-dependent assistance duty | `NIMemberSceneAttendanceFacts`; `NIMemberSceneAttendanceCompliant` | No assistance reasonably required; assistance required and rendered; assistance required but omitted | Targeted correction; broader topic 9–10 audit remains open |


**CI confirmation:** code commit `48bde599500adbb6c1619f932192e368b05263bd` passed all pinned Lean workflow steps, including executable model inventory, in [run 50518176606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518176606). Later documentation-only commits are not claimed as exact-head CI-tested.


**Legacy aggregate removal:** removed the unused `NIAssistanceFacts` / `NIAssistanceCompliant` abstraction because it bundled topics 11–14 as unconditional conjuncts and duplicated the more precise paragraph-specific models. Repository search found no callers. The specific shelter, medical, Form 1 and language models remain; this is a removal of an unused abstraction, not an operative-duty deletion. Code commit `c903b2a0ca3e360fa0f9b01a176a6fac6f10d6b0`; CI pending.


**CI confirmation:** code commit `c903b2a0ca3e360fa0f9b01a176a6fac6f10d6b0` passed all pinned Lean workflow steps, including executable model inventory, in [run 50518353768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518353768). The cleanup is verified; later documentation-only commits are not claimed as exact-head CI-tested.


## National Instruction topic 10(2)(a)–(b) — private-premises entry and force

| Provision | Source | Legal concept | Lean predicate | Required regressions | Status |
|---|---|---|---|---|---|
| 10(2)(a) | SAPS V04.00, printed pp. 22–23 | Information of violent-element offence; member's reasonable suspicion; information-holder present; permissive entry | `NIParagraph10_2EntryPowerAvailable`; `NIPrivatePremisesEntryCompliant` | Power not exercised; supported grounds; unsupported suspicion rejected | Targeted evidential-strength correction |
| 10(2)(b) | SAPS V04.00, printed pp. 22–23 | Audible demand, purpose notice, refusal, force only as reasonably necessary | `NIPrivatePremisesEntryCompliant`; `NecessityAssessment.Valid` | Supported member necessity; unsupported necessity rejected | Targeted evidential-strength correction |

The formalisation remains distinct from the Act s 3A entry model. The source wording interaction is an open legal issue; this implementation does not resolve it.


**CI verification:** model commit `562d2a0af78b6a9572f071480a81fb08b0df3251` and regression commit `f220a9c1030c8c613b7ba5b7222dacc1851dafed` passed the full pinned Lean workflow in [run 50518750549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518750549). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all completed successfully. No check was bypassed. Later documentation-only commits are not claimed as exact-head CI-tested.


## Topic 10(3)–(4) — arrest and weapon seizure statutory traceability

| Source provision | Statutory/Instruction rule | Lean representation | Verification |
|---|---|---|---|
| NI 10(3)(b); DVA s 3(1) | Instruction suspicion wording kept distinct from amended Act's scene-attendance, domestic-violence-act and offence conditions | NIParagraph10_3bInstructionThreshold; DVASection3_1ArrestPowerAvailable; NIParagraph10_3bDiscretionaryArrestAvailable | Supported assessment; statutory gateway blocks Instruction-only overreach |
| NI 10(3)(c); DVA s 3(2) | Instruction suspicion trigger is not equated with Act reasonable-grounds belief; statutory threshold drives mandatory arrest | NIParagraph10_3cInstructionThreshold; DVASection3_2ArrestRequired; NIParagraph10_3cInstructionStatutoryConflict | Suspicion-only conflict; statutory belief independently sufficient; all suspected respondents |
| NI 10(4); FCA s 110(1)–(2); CPA s 20 | Listed article scope and CPA article grounds, including FCA-added s 20(d) | NIChapter2ArticleGrounds; NIChapter2WarrantlessSearchAssessment | Article-scope and statutory-ground negative/positive cases |
| FCA s 110(1); CPA s 22 | Warrantless route: consent, or reasonable grounds for warrant plus delay defeating object | NIChapter2WarrantlessSearchAssessment.Available | Consent, urgent route, and missing-urgency regressions |
| CPA s 27 | Force reasonably necessary; audible demand/purpose notice unless destruction/disposal exception | NIChapter2ForceAssessment.Compliant | Necessity and demand/exception regressions |
| NI 10(4); FCA s 102(1)(a)–(e) | Five statutory purposes enumerated separately | NISection102PurposeGrounds.Satisfied | Individual category and empty-ground regressions |

**Unresolved:** the Instruction's “any weapon” wording versus FCA s 110(1)'s enumerated article scope, and whether risk factors such as inclination to violence or substance dependence alone satisfy CPA s 20 where the FCA s 110(2) addition is limited to physical/mental condition causing incapacity or danger. No extra seizure authority is inferred.


**CI verification:** the complete topic 10(3)–(4) code and regression set at code commit `951b267f5cc3fa83db91336a010410c81aab96c9` passed the pinned Lean workflow in [run 50519880451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50519880451). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all passed. Earlier runs in this increment exposed stale predicate references, fixture elaboration and proof-unfolding errors; these were corrected in source and the final run passed without bypassing any check. Documentation-only commits following the verified code commit are not represented as exact-head CI-tested.


| FCA s 110(1); CPA s 25(1) | Premises-entry warrant issued by magistrate/justice on sworn information plus either State-security/law-and-order meeting ground or offence/preparation ground; territorial competence subject to s 25(1A) | NIChapter2Section25WarrantAssessment.SubstantiveGrounds; .TerritorialCompetence; .Available | Both alternative grounds; listed-offence territorial exception; out-of-area non-listed offence rejected |
| CPA s 25(2) | Warrant remains effective until execution or cancellation | NIChapter2PremisesEntryAssessment.warrantInForce | Executed/cancelled warrant rejected for fresh entry |
| FCA s 110(1); CPA s 25(3) | Warrantless entry only on supported SAPS-member reasonable-belief assessments for warrant-availability and delay defeating object; article presence requires supported suspicion | NIChapter2Section25WarrantlessEntryAssessment.Available; NIChapter2PremisesEntryAssessment.WarrantlessAuthorityAvailable | Both beliefs, attribution and evidence support; unsupported belief/urgency/article location rejected |
| CPA s 25(1)(i)–(iii) | Reasonable time, investigation/prevention or grounded s 20 search, consequential seizure only of article found | NIChapter2Section25Execution.PurposeCompliant | Invalid article ground and unsupported seizure rejected |
| DVA s 3A; FCA s 110(1); CPA Chapter 2 | DVA s 3A remains separate from FCA s 110 / CPA Chapter 2 premises-entry/search authority | NIPrivatePremisesEntryFacts; NIChapter2PremisesEntryAssessment | No cross-authorisation or purpose expansion |

CPA s 22 remains a distinct warrantless-search gateway; it is not treated as the complete premises-entry analysis.

| FCA s 110(1); CPA Chapter 2 | FCA s 110(1) incorporates Chapter 2; it is not itself a warrantless power. NI 10(4)'s no-warrant wording must be grounded in the relevant CPA route | NIChapter2WarrantlessSearchAssessment.Available; NIChapter2PremisesEntryAssessment.WarrantlessAuthorityAvailable | Rejects s 110-only authority; separates s 22 search from s 25(3) entry; s 20(d) alone does not prove s 25(3) premises nexus |
| FCA s 110(2); CPA s 20(d); CPA s 25(3) | Added article ground and premises-entry gateway remain cumulative, independent requirements | NIChapter2ArticleGrounds.Satisfied; NIChapter2Section25WarrantlessEntryAssessment.Available | Condition/danger article ground does not by itself establish s 25(1)(a)/(b) warrant grounds or delay |
| FCA s 110(4); CPA s 19; DVA s 3A | Savings clauses preserve independent legal powers without expanding their scope | NIPrivatePremisesEntryFacts; NIChapter2PremisesEntryAssessment | No cross-authorisation between DVA s 3A and firearm search/seizure routes |



**CPA s 25 implementation verification:** model commit `aa518823bcfed4ed4f16362e60404af8b14783a3` and complete regression commit `3ec449fb11ab4935deeb390d97edcfdf26eede29` passed all pinned Lean workflow steps in [run 50522033199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50522033199), including proof-hole scan, Lake resolution, full build and executable model inventory.

## FCA s 102 Registrar procedure — operative and uncommenced variants

| Source provision | Rule / commencement status | Lean representation | Verification |
|---|---|---|---|
| FCA s 102(1), opening words | Information in a statement under oath or affirmation; operative text refers to firearm | FCASection102RegistrarDecisionFacts.informationInStatementUnderOathOrAffirmation | Positive and negative declaration cases |
| FCA s 102(2)(a)–(b) | Hand-delivered notice to appear at specified time/place and reasonable opportunity to advance reasons; operative | noticeDeliveredByHandCallingPersonToAppearAtSpecifiedTimeAndPlace; reasonableOpportunityToAdvanceReasons | Required by active predicate |
| FCA s 102(2)(c) | Operative wording: Registrar has duly considered the matter | matterDulyConsidered | Positive and negative due-consideration cases |
| FCA s 102(2)(d) | Registrar satisfied person is unfit on an operative s 102(1) ground | registrarSatisfiedPersonIsUnfitOnSection102_1Ground | Required by active predicate |
| FCA s 102(2)(e) | Operative original bar: no sole reliance on same firearm-conviction facts where court found person not unfit under s 103(1)/(2) | firearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2 | Negative active regression |
| Act 28 of 2006 s 30(f) | Proposed evidence-specific replacement of s 102(2)(c); marked awaiting proclamation | FCASection102UncommencedEvidenceSafeguardCompliant | Conditional positive evidence-route regression |
| Act 28 of 2006 s 30(g) | Proposed extension of s 102(2)(e) prior-court safeguard to muzzle-loading firearms; marked awaiting proclamation | FCASection102UncommencedMuzzleLoadingPriorCourtSafeguard | Negative proposed-amendment regression |
| Act 28 of 2006 s 30(h) | Proposed s 102(2A) inquiry despite non-attendance after proof of delivery/tender; marked awaiting proclamation | FCASection102UncommencedInquiryMayProceed | Positive proposed-amendment regression |

**Version boundary:** the original 2001 Act text is the baseline for operative s 102. The SAPS-hosted Juta consolidation expressly marks the relevant Act 28 of 2006 s 30 amendments as awaiting proclamation. The s 102(1)(aA) insertion by Protection from Harassment Act 17 of 2011 and s 102(1)(f) insertion by Act 28 of 2006 are also marked as awaiting proclamation in the source set. NI topic 10(4)'s s 102(1)(a)–(e) reference is retained as an instruction scope; it does not make uncommenced amendments operative. See `source/fca-section-102-registrar-process.md`.

| FCA s 102(1)(c); FCA s 110(1)–(2); CPA s 20(a)–(d); NI 10(4) | FCA s 102(1)(c) risk factors are not interchangeable with CPA s 20(d); the latter requires condition-caused incapacity/danger. NI “any weapon” does not enlarge the FCA s 110(1) article list. | NIChapter2ArticleGrounds.Satisfied; NIChapter2WarrantlessSearchAssessment.Available | Negative tests: risk factor without an article ground rejected; out-of-scope article rejected despite consent |


| FCA s 102(3)(a)–(c) | Appearing person may be represented, request a statement-maker be called, and examine a person called under s 102(1) or on request | FCASection102AppearanceRightsFacts; FCASection102AppearanceRightsCompliant | Positive exercise of all rights; negative denial-of-representation case |
| FCA s 102(4)(a); CPA s 183(1) | CPA s 183 applies with necessary changes to the person called under s 102(2)(a) and every witness called under s 102; an adapted written-advice trigger activates the address-updating duty until final disposal or official release | FCASection102WitnessProcedureFacts; FCASection102CPA183AddressDutySatisfied | Person/witness scope; address duty; terminal-event boundary |
| CPA s 183(2), via FCA s 102(4)(a) | Failure to keep the required address current is a separate offence trigger; historical penalty text is not treated as a current penalty value | FCASection102CPA183OffenceTriggered | Positive offence-trigger regression while requirement remains active |
| FCA s 102(4)(c); CPA s 181 | Necessary travel and sojourn expenses are payable on demand at service only where the requested witness is subpoenaed outside the relevant magisterial district and must travel | FCASection102CPA181ExpensesDue; FCASection102WitnessProcedureCompliant | Positive demanded-expense payment; negative no-duty boundary; non-payment regression |


## Primary Act amendment crosswalk — 19 December 2026

The provision-level amendment register in `DomesticViolence/AmendmentChronology.lean` now links the following primary-source amendments to their exact DVA targets and effective dates:

| Amending provision | DVA target | Effective |
|---|---|---|
| Act 55 of 2003, s 19 | s 5(1A) | 31 March 2005 |
| Act 31 of 2008, Schedule 1 item 1 | s 1, “court” definition | 9 August 2010 |
| Act 1 of 2011, Schedule 1 item 1(a) | s 18(4)(a)–(b) | 1 April 2012 |
| Act 1 of 2011, Schedule 1 item 1(b) | s 18(5)(c)–(d) | 1 April 2012 |
| Act 15 of 2023, s 19 | s 17(1)(d) | 3 April 2024 |

Each entry carries the official instrument URL. The chronology contains six entries, with exclusive end dates and superseding amendment references where a later substitution is identified. Lean assertions cover the historical intervals; Verification.lean repeats the projections as regressions. Source descriptions and exact Gazette references are in [the primary Act amendment chronology](../source/primary-act-amendment-chronology.md).

Act 14 of 2021 s 9 expressly substitutes s 5 as amended by Act 55 of 2003; s 2 substitutes s 1 as amended by Act 31 of 2008; and s 23(b) further amends only s 18(4)(a) from the 2011 changes. The crosswalk therefore ends those earlier text versions at 14 April 2023 and keeps s 18(4)(b) separate. A missing exclusive end date means no later substitution is asserted in this limited crosswalk, not that global currency has been certified.\n\nThis is amendment-lineage traceability, not full paragraph-level source-to-model coverage. A1/A2 remain open for complete historical wording, all paragraph redlines, savings/transitional provisions and effective intervals.


## Original Act source baseline — A1 (19 December 2026)

| DVA anchor | Original instrument locator | Evidence | Status |
|---|---|---|---|
| Long title, Preamble, ss 1–22 | Act 116 of 1998, GG 19537, 2 Dec 1998, printed folios 2–20; section-specific index | Official South African Government Gazette PDF and Parliament-hosted copy; see `source/original-act-gazette-reconciliation.md` | Original structure indexed; exhaustive redline outstanding |
| s 1 | Original s 1(iv), (vii), (viii) and definitions (i)–(xxiv) | Original Gazette; historical differences noted in reconciliation register | Historical version identified; every amendment paragraph still to reconcile |
| s 17(d) | Original affidavit-only false-statement offence | Original Gazette; compare Act 15 of 2023 s 19 | Historical/current distinction recorded |
| s 18 | Original Independent Complaints Directorate and statutory reporting text | Original Gazette; compare Act 1 of 2011 and Act 14 of 2021 | Historical/current distinction recorded |
| ss 20–22 | Consequential CPA amendment; repeal/savings; commencement | Original Gazette, printed folio 20 | Structure indexed; full legal effect and later transitional interaction remain open |




## DVA s 1 amendment lineage — A1/A2 (19 December 2026)

| DVA anchor | Amending provision | Effective interval | Evidence / model boundary | Status |
|---|---|---|---|---|
| s 1, complete text | Act 14 of 2021 s 2 | 14 April 2023 onward | Whole-section substitution expressly of s 1 as amended by Act 31 of 2008; official GG 45824, printed pp. 4–18; see `source/section-1-lineage-audit.md` | Lineage established; full definition-level redline open |
| s 1, “court” | Act 31 of 2008, Schedule 1 item 1 | 9 August 2010 to 14 April 2023 | Substitution removing the former family-court alternative; then superseded by the whole-section 2021 replacement | Historical version identified; full text collation open |
| s 1, original definition sequence | Act 116 of 1998, s 1 | 15 December 1999 to the 2008 amendment commencement boundary only for the affected definition; other original wording persists until 2021 substitution | Original Gazette s 1, printed folios 2–6; original definitions (i)–(xxiv) | Original source indexed; exhaustive redline open |

**Boundary note:** Act 14 of 2021 s 2 is a complete replacement, not a set of additive definition patches. Examples of its visible deletions/revisions/additions are documented in the source audit but are not represented as exhaustive. The s 6A commencement exception does not defer s 1's 14 April 2023 commencement.


## Section 1 statutory-lineage to Lean impact audit — 20 December 2026

The targeted impact register in `source/section-1-lean-impact-audit.md` maps the Act 14 of 2021 s 2 changes to existing Lean declarations, including domestic-relationship evidence, court qualification, harassment mechanisms, violence forms, weapon classes, emotional/economic/physical abuse, intimidation, related-person status and third-party attribution. It distinguishes a declaration's logical proof status from source-version fidelity and records where historical-version selectors are absent.

**Source correction:** the Gazette text `share or [recently] shared the same residence` marks “recently” as an omission under the Act's express square-bracket convention. The prior audit incorrectly described it as inserted. The source note and checklist have been corrected. No Lean change is required for this qualifier; the working consolidated transcription and current model do not impose it.

This is a targeted traceability increment, not a complete per-definition redline, bidirectional crosswalk, or legal review. No Lean code changed. The remaining work is exact source text reconciliation, term-level semantic disposition, historical interval modelling where the wording differs, and cross-section use reconciliation.

## Section 1 defined-term identity crosswalk — 20 December 2026

| Source anchor | Statutory identity result | Source/interval | Formalisation consequence | Status |
|---|---|---|---|---|
| Original DVA s 1(i)–(xxiv) | 24 original defined-term identities fully accounted for; 3 deleted (arm, dangerous weapon, stalking) and 21 continuing | Act 116 of 1998, GG 19537, printed folios 2–8; whole-section replacement by Act 14 of 2021 s 2 effective 14 April 2023 | Do not map by ordinal position; continue exact text and semantic review by term identity | Identity pass complete; exact redline open |
| Act 31 of 2008, Schedule 1 item 1 | DVA “court” definition separately substituted | 9 August 2010 to 14 April 2023 | Historical court version boundary; not a general s 1 amendment | Event identified; full Act reconstruction open |
| Act 14 of 2021 s 2 | 31 new defined-term identities; 21 continuing identities; 52 terms in replacement | GG 45824, printed pp. 4–18; effective 14 April 2023 | Reconciled against corrected 52-term coverage matrix; no historical Lean selector inferred | Identity/count pass complete; exact redline and semantic qualification open |

The detailed term-by-term register is `source/section-1-definition-identity-crosswalk.md`. “Continuing” does not mean unchanged: damage to property, domestic relationship, domestic violence, economic abuse, emergency monetary relief, emotional/verbal/psychological abuse, harassment, intimidation, physical abuse, residence, respondent and sexual abuse are among the materially revised identities. This register is not a word-level redline or a substitute for cross-section source-to-Lean verification.

## Section 1 paragraph-level source collation — 20 December 2026

| Source anchor | Statutory delta / operation | Effective interval | Source-to-model consequence | Status |
|---|---|---|---|---|
| Original s 1(i)–(xxiv); Act 31 of 2008 Sch 1 item 1; Act 14 of 2021 s 2 | Paragraph-level dispositions for 21 continuing identities, 3 deletions and 31 additions are registered in `source/section-1-statutory-text-collation.md` | Original DVA commencement 15 Dec 1999; court version from 9 Aug 2010; whole s 1 replacement from 14 Apr 2023 | Keep versioned court definition; do not infer historical predicates from current text | Paragraph-level classification done; full text/page audit open |
| Act 14 of 2021 s 2, new DVA s 1(2)(a)–(c) | Protection from Harassment Act interface, concurrent application and third-party actor attribution | From 14 Apr 2023 | Treat as operative statutory rules, not definition rows | Source delta recorded; full Lean cross-use audit open |
| Act 14 of 2021 s 2, harassment para (a)(i) | Enacted Gazette retains “stalking”; Justice 2023 consolidation rendering omits it | From 14 Apr 2023 | Working Act text retains stalking in harassment; do not delete on basis of consolidation rendering | U-053 open; official correction search bounded |

The collation audit also records textual differences between the enacted Gazette and the 2023 consolidation in “educator”, “electronic communications identity number”, “residence” and “health care personnel”. The enacted Gazette is treated as the controlling source for the substituted text pending any official erratum.

### Section 1(2) paragraph-level model coverage

- **s 1(2)(a):** DVA-preserved Protection from Harassment Act remedy against a qualifying third-party actor. The external Act is listed as a dependency, but no distinct executable remedy/eligibility predicate is identified. A5 gap.
- **s 1(2)(b):** simultaneous application with a DVA s 4 application. No distinct executable concurrency predicate is identified. A5 gap.
- **s 1(2)(c):** personal attribution to a respondent who uses a third-party actor. Partially represented by `ThirdPartyAttribution` and `RespondentDefinitionAssessment`, with verification cases. See `source/section-1-complainant-respondent-third-party-definitions.md`.

Do not infer full s 1(2) coverage from the paragraph (c) model. The minimum (a)/(b) interface is deferred until A1/A2 source reconstruction is complete; no general Protection from Harassment Act formalisation is authorised.


## Act 31 of 2008 — DVA court-definition source verification (20 December 2026)

| DVA anchor | Amending source | Operative interval | Source-to-model consequence | Status |
|---|---|---|---|---|
| s 1, definition of “court” | Act 31 of 2008, Schedule 1, Act 116 of 1998 row, item 1; GG 31579, 5 Nov 2008 | 9 Aug 2010 to 14 Apr 2023 | Removes the former family-court alternative; does not add regional-division courts to the DVA definition. Superseded by Act 14 of 2021 s 2 whole-section substitution. | Primary Gazette wording and commencement verified; full historical text/model reconciliation remains open. |
| s 1, definition of “court” — commencement | Proclamation R.41 of 2010, GG 33448, folio 3 | Effective 9 Aug 2010 | Chronology boundary is explicit in the proclamation. Gazette publication-date metadata conflict (2 Aug facsimile vs 6 Aug landing page) is U-054. | Effective date verified; publication metadata clarification outstanding. |

Source audit: `source/act31-2008-dva-court-definition-audit.md`. No separate DVA protection-order transitional rule is identified in Act 31 ss 9–10; those provisions address legacy Divorce Courts and institutional conversion. Do not infer a DVA-specific savings effect without legal authority.


## Act 55 of 2003 / Act 1 of 2011 — DVA amendment source-to-model traceability (20 December 2026)

| DVA anchor | Amending provision | Effective interval / boundary | Source-to-model consequence | Status |
|---|---|---|---|---|
| s 5(1A) | Act 55 of 2003 s 19, GG 26206, printed folio 16 | 31 Mar 2005 to 14 Apr 2023; whole s 5 substituted by Act 14 of 2021 s 9 | Conditional discretionary Family Advocate investigation for welfare of affected minor/dependent child; preserve as historical version only. | Primary wording and commencement verified; full semantic/code audit open. |
| s 18(4)(a) | Act 1 of 2011 Sch 1 item 1(a), GG 34298, printed pp. 34 and 36 | 1 Apr 2012 to 14 Apr 2023; amended by Act 14 of 2021 s 23(b) | Secretariat notified of reported SAPS non-compliance; 2021 amendment updates enabling Act year and “forthwith” to “immediately”. | Primary wording/commencement verified; model reconciliation open. |
| s 18(4)(b) | Act 1 of 2011 Sch 1 item 1(a) | From 1 Apr 2012; not replaced by Act 14 of 2021 s 23(b) | SAPS must institute disciplinary proceedings unless Secretariat directs otherwise in a specific case. | Primary wording/commencement verified; surviving current paragraph identified. |
| s 18(5)(c)–(d) | Act 1 of 2011 Sch 1 item 1(b) | From 1 Apr 2012; not replaced by Act 14 of 2021 s 23 | Six-monthly Secretariat and National Commissioner reporting. Paragraph (d) is substituted as a whole; use the exact replacement, not an assumed carry-over. | Primary wording/commencement verified; paragraph-level semantic audit open. |

Detailed source note: `source/act55-2003-and-act1-2011-dva-amendment-audit.md`. These links do not authorise general formalisation of the Mediation in Certain Divorce Matters Act, the Civilian Secretariat for Police Service Act or the IPID Act.


## Act 14 of 2021 — DVA section 20 and Schedule traceability (20 December 2026)

| DVA anchor | Amending source / target | Effective interval | Source-to-model consequence | Status |
|---|---|---|---|---|
| s 20 and Schedule, row 1 | Act 14 of 2021 s 27; Criminal Procedure Act s 40(1)(q) | From 14 Apr 2023 | DVA s 1 supplies the domestic-violence concept for the amended arrest ground; the Schedule removes the “violence is an element” limitation in the quoted offence qualification. No general CPA model is authorised. | Gazette text and page image checked; external provision remains an interface only. |
| s 20 and Schedule, row 2 | Act 14 of 2021 s 27; Firearms Control Act Schedule 2 item 7(e) | From 14 Apr 2023 | Replaces the specified DVA s 18(1)(a) reference with a reference to the DVA generally and adds the PHA. | Gazette text and page image checked; firearms-law consequences not formalised. |
| s 20 and Schedule, row 3 | Act 14 of 2021 s 27; Protection from Harassment Act ss 1(2), 10(5)(a) | From 14 Apr 2023 | Removes “or stalking” from the PHA's DVA cross-references; DVA s 1(1) still expressly includes stalking within harassment, and DVA s 1(2)(a)–(b) creates a distinct third-party remedy/concurrency route. | Gazette text and page image checked; PHA not formalised generally. |
| s 20 and Schedule, row 4 | Act 14 of 2021 s 27; Superior Courts Act s 47(1) | From 14 Apr 2023 | Adds an express exception for DVA applications to the specified restriction on civil proceedings/subpoenas involving Superior Court judges. | Gazette text and page image checked; no general Superior Courts Act model. |

The commencement boundary is Act 14 s 28(1) read with Proclamation R.117/2023, GG 48419, 14 April 2023. The separate publication commencement of s 19A under s 28(2) is not applicable to s 20 or the Schedule. Detailed source and interpretation limits: `source/act14-2021-s20-schedule-audit.md`. No Lean declarations or tests were changed.


## Act 14 of 2021 — DVA ss 2–4A traceability tranche (20 December 2026)

| DVA anchor | Amending source | Effective interval | Source-to-model consequence | Status |
|---|---|---|---|---|
| s 2(c) | Act 14 of 2021 s 3 | From 14 Apr 2023 | Explain notice content, remedies under the Act and applicable criminal-complaint right where reasonably possible. | Gazette source/page image checked; model reconciliation open. |
| ss 2A–2B | Act 14 of 2021 s 4 | From 14 Apr 2023 | Separate functionary reporting/risk-assessment regime from residual adult reporting duty; retain distinct triggers, destinations, timing, immunity, confidentiality and offence. | Gazette source/page image checked; model reconciliation open. |
| s 3 | Act 14 of 2021 s 5 | From 14 Apr 2023 | Preserve discretionary any-law arrest threshold separately from mandatory violence-element offence threshold; non-SAPS assistance duties have their own condition. | Gazette source/page image checked; model reconciliation open. |
| s 3A | Act 14 of 2021 s 6 | From 14 Apr 2023 | Narrow warrantless entry power for SAPS evidence gathering, conditional on reported physical-violence offence, reasonable suspicion of information-holder in residence, demand/notice and reasonable-force limits. | Gazette source/page image checked; model reconciliation open. |
| s 4 | Act 14 of 2021 s 7 | From 14 Apr 2023 | Electronic and urgent application routes; representative standing/material interest; restricted consent exceptions; independent child route; harm threshold; repository capture and immediate court submission. | Gazette source/page image checked; model reconciliation open. |
| s 4A | Act 14 of 2021 s 8 | From 14 Apr 2023 | Joint-residence safety-monitoring notice; dual reasonable-grounds threshold; conditional police contact/visit/entry; annexure confidentiality; service, capture and expiry reporting. | Gazette source/page image checked; model reconciliation open. |

Detailed source audit: `source/act14-2021-sections-3-to-8-amendment-audit.md`. The corresponding Gazette page images (printed folios 18, 20, 22, 24 and 26) were inspected. This is source-to-provision traceability only; it does not assert that any existing Lean type/predicate is semantically complete. No code or regression mapping was changed.

## Act 14 of 2021 — DVA ss 5–12 traceability tranche (20 December 2026)

| DVA anchor | Amending source | Effective interval | Source-to-model consequence | Status |
|---|---|---|---|---|
| s 5 | Act 14 of 2021 s 9 | From 14 Apr 2023 | New interim-order threshold requires prima facie domestic violence, harm suffered/may be suffered, and immediate necessity; includes two child-investigation routes, evidence, service, return-date and repository processes. | Gazette text/page images checked; model reconciliation open. |
| ss 5A–5C | Act 14 of 2021 s 10 | From 14 Apr 2023 | Adds witness subpoena/attendance offences, ECSP particulars and removal/disablement process, and existing/reciprocal order coordination. | Gazette text/page images checked; model reconciliation open. |
| s 6 | Act 14 of 2021 s 11 | From 14 Apr 2023 | Differentiates default/contested final-order routes, non-appearance outcomes, cross-examination safeguards, service, legal effect and appeal treatment. | Gazette text/page images checked; model reconciliation open. |
| s 6A | Act 14 of 2021 s 12 | Not established; expressly excluded from 14 Apr 2023 proclamation | Director-General repository and administrator duties plus consultation/directive framework. | Enacted text checked; commencement remains unverified (U-055). |
| s 7 | Act 14 of 2021 s 13 | From 14 Apr 2023 | Revises prohibited conduct and additional conditions; inserts substance-abuse enquiry interface; strengthens address confidentiality and alternative-remedy treatment. | Gazette text/page images checked; model reconciliation open. |
| s 8 | Act 14 of 2021 s 14 | From 14 Apr 2023 | Revises warrant suspension and breach response; arrest threshold is reasonable grounds to suspect harm, with specified assessment factors and notice alternative. | Gazette text/page images checked; model reconciliation open. |
| s 9 | Act 14 of 2021 s 15 | From 14 Apr 2023 | Replaces weapon seizure grounds, distinguishes weapon categories/custody and adds firearm fitness notification route. | Gazette text/page images checked; model reconciliation open. |
| s 10 | Act 14 of 2021 s 16 | From 14 Apr 2023 | Adds written notice/opposition within 10 days, material change/good cause/service requirements and free/voluntary complainant application safeguard. | Gazette text/page images checked; model reconciliation open. |
| s 11(2) | Act 14 of 2021 s 17 | From 14 Apr 2023 | Replaces party-identity publication restriction and court non-publication direction, with bona fide law-report exception. | Gazette text/page images checked; model reconciliation open. |
| s 12(1)–(2) | Act 14 of 2021 s 18 | From 14 Apr 2023 | Establishes jurisdictional connections and expressly removes a specific minimum-period requirement for the listed connections. | Gazette text/page images checked; model reconciliation open. |

Detailed source audit: source/act14-2021-sections-9-to-18-amendment-audit.md. The corresponding official Gazette page images for printed folios 28, 40, 42, 44, 46, 48, 50, 52 and 54 were inspected. No Lean declaration, test or ontology mapping was changed. This table records source-to-provision traceability only and does not certify existing model coverage.


### Act 14 of 2021 ss 19–26 — DVA ss 13, 15–19A

| DVA provision | Primary amendment source | Source-level delta recorded | Model status |
|---|---|---|---|
| s 13(1) | Act 14/2021 s 19, GG 45824, folio 54 | Immediate service; specified personal hand-service where parties share residence; court-directed alternative only where prescribed service cannot be effected. | Source audit only; subsection-level model reconciliation open. |
| s 15 | Act 14/2021 s 20, folio 54 | Discretionary misconduct-based costs and mandatory respondent costs on final order for enumerated service/ECSP expenses. | Source audit only; differentiated costs semantics open. |
| s 16 | Act 14/2021 s 21, folio 56 | Magistrates' Courts Act and Superior Courts Act appeal/review framework. | Narrow external references; no external-Act formalisation. |
| s 17 | Act 14/2021 s 22, folios 56–58; Act 15/2023 s 19 | Four offence bases and differentiated penalty bands; paragraph (1)(d) later amended in 2024. | Source audit only; exact current paragraph and offence model reconciliation open. |
| s 18(1)–(2), (4)(a) | Act 14/2021 s 23, folio 58; Act 1/2011 Schedule 1 item 1 | Prosecutorial restrictions/policy; s 18(4)(a) updated only, with earlier 2011 replacements to other paragraphs preserved. | Source audit only; cross-amendment version reconciliation open. |
| ss 18A–18B | Act 14/2021 s 24, folios 58–60 | Separate clerk-directive and cross-departmental directive authorities, consultations, subjects, discipline and parliamentary submission. | Source audit only; directive actor/workflow reconciliation open. |
| s 19 | Act 14/2021 s 25, folios 60–62 | Regulation subjects include financial assistance/legal aid; prior-parliamentary-submission and finance consultation conditions. | Source audit only; regulation model reconciliation open. |
| s 19A | Act 14/2021 s 26, folios 62–64 | Separate 12-month directive and regulation submission/reporting duties measured from assent; late submission does not invalidate subsequent instruments. | Source audit only; deadline and consequence semantics open. |

Detailed source audit: `source/act14-2021-sections-19-to-26-amendment-audit.md`. No Lean declaration or regression is asserted by this table.


### Act 14 of 2021 — DVA sections 13, 15–20 and commencement (20 December 2026)

| DVA provision | Amending source | Operative delta / effective interval | Model status |
|---|---|---|---|
| s 13(1) | Act 14 of 2021 s 19, GG 45824, folio 54 | Immediate service; shared-residence personal service split by recipient/document; court-authorised alternative form where prescribed service cannot be effected; from 14 Apr 2023. | Source mapped; subsection-level model audit open. |
| s 15 | Act 14 of 2021 s 20, folio 54 | Discretionary conduct-based costs and mandatory respondent costs on final order for listed service/ECSP costs; from 14 Apr 2023. | Source mapped; model audit open. |
| s 16 | Act 14 of 2021 s 21, folio 54 | Appeal/review incorporates Magistrates’ Courts Act 1944 and Superior Courts Act 2013; from 14 Apr 2023. | External interfaces remain bounded; model audit open. |
| s 17 | Act 14 of 2021 s 22, folios 56–58 | Four principal offence routes plus distinct s 5A, s 5B and s 2B penalties; from 14 Apr 2023, later amended at s 17(1)(d) by Act 15 of 2023 from 3 Apr 2024. | Existing offence model requires full subsection reconciliation. |
| s 18(1)–(2) | Act 14 of 2021 s 23(a), folio 58 | Prosecutorial constraints and NDPP policy/directive duty; from 14 Apr 2023. | External NPA interface bounded; model audit open. |
| s 18(4)(a) | Act 14 of 2021 s 23(b), folio 58 | Secretariat Act reference updated to 2011 and notification timing to “immediately”; from 14 Apr 2023. | Reconcile with Act 1 of 2011 history. |
| ss 18A–18B | Act 14 of 2021 s 24, folios 58–60 | Separate clerk and cross-departmental directive regimes, including consultation, Gazette publication, discipline and parliamentary submission; from 14 Apr 2023. | Directive source/model audit open. |
| s 19 | Act 14 of 2021 s 25, folios 60–62 | Replaced regulation-making subjects, parliamentary submission and finance consultation; from 14 Apr 2023. | Delegated-instrument work remains downstream of A gate. |
| s 19A | Act 14 of 2021 s 26, folio 62 | 12-month submission/reporting duties for ss 18A–18B directives and necessary/required regulations; late submission does not invalidate; commenced 28 Jan 2022. | Deadline/evidence model audit open; distinguish assent-based clock from commencement. |
| s 20 | Act 14 of 2021 s 27, folio 64 and Schedule folio 66 | Schedule cross-reference; Schedule's four external-law amendments commence 14 Apr 2023. | Narrow DVA dependency register in separate Schedule audit; no external statute formalisation. |

Act 14 s 28 supplies the temporal rule: s 19A commenced on publication (28 Jan 2022); the general commencement is 14 Apr 2023 except s 6A. Act 14 ss 19–28 do not amend DVA s 14 or s 18(4)(b), s 18(5)(c)–(d); the latter retain their Act 1 of 2011 history. Full source note: `source/act14-2021-sections-19-to-28-amendment-audit.md`. No Lean declarations or tests were changed in this increment.


## Section 14 legal-representation continuity — 20 December 2026

DVA s 14 (Act 116 of 1998, GG 19537) provides that any party to proceedings under the Act may be represented by a legal representative. The source audit `source/section-14-version-continuity-audit.md` checks the provision against the DVA amendment targets recorded for Acts 55/2003, 31/2008, 1/2011, 14/2021 and 15/2023; none targets s 14. The resulting 15 December 1999–present version interval is a bounded source finding, not certification of the complete amendment corpus.

The existing `Section14RepresentationEntitlement` in `DomesticViolence/ProceedingsAndCosts.lean` maps the party condition to the entitlement. `DomesticViolence/Verification.lean` contains both a positive party regression and a negative non-party regression (`partyToProceedings := False`). The model does not impose a duty to retain counsel. The statutory predicate's party boundary is covered; independent legal review remains outstanding.


## Section 1 Gazette transcription corrections — 20 December 2026

The working statutory text at `source/domestic-violence-act-116-of-1998.md`, s 1, was corrected against the original Act 116 of 1998 Gazette and Act 14 of 2021 s 2: 19 statutory citations now use the enacted “Act No.” form; “judgment”, “Director-General” and `section 6A(3)(i)` are corrected. The correction register is `source/section-1-gazette-transcription-corrections.md`. These edits concern transcription fidelity and do not assert a change in legal effect. The full 52-term redline and A5 semantic reconciliation remain open.


## Section 1 Gazette page-image verification — 20 December 2026

All eight pages containing Act 14 of 2021 s 2 (printed pp. 4, 6, 8, 10, 12, 14, 16 and 18) have now been visually inspected against the working transcription. The pass confirmed the principal amendment markup and resolved an OCR false positive: the enacted spelling in the physical-abuse definition is “judgement”, not “judgment”. The source transcription retains “judgement”. The complete word-for-word redline and original 1998 Gazette page-image pass remain open.


## Section 1 primary Gazette page-image coverage — 20 December 2026

The original 1998 s 1 printed folios 2, 4 and 6 have been visually inspected. The Act 14 of 2021 s 2 replacement pages (printed pp. 4, 6, 8, 10, 12, 14, 16 and 18) have also been visually inspected. This closes the page-image inspection subtask for those two s 1 source segments only; the exact 52-term redline, complete intermediate 2008 collation and Act-wide page-image verification remain open.


## Sections 2 and 3 source-version traceability — 20 December 2026

The source lineage for DVA s 2(a)–(c), s 3(1)–(3) and inserted s 3A is recorded in source/sections-2-and-3-historical-text-lineage-audit.md. Original s 2(a)–(b) continue in the checked amendment record; s 2(c) is replaced by Act 14/2021 s 3. Original s 3 is wholly replaced by Act 14/2021 s 5, and s 3A is inserted by s 6. These changes commenced 14 April 2023. This is a source-version crosswalk only: it does not assert complete Lean declaration/test traceability or close B3/B4.


## Sections 4–6 source-version traceability — 20 December 2026

The original-to-current source lineage for DVA ss 4–6 is recorded in source/sections-4-to-6-historical-text-lineage-audit.md. Section 4 was wholly substituted by Act 14/2021 s 7; s 4A was inserted by s 8. Section 5 was amended by Act 55/2003 s 19 (former subsection (1A)) and wholly substituted by Act 14/2021 s 9; ss 5A–5C were inserted by s 10. Section 6 was wholly substituted by s 11. These 2021 operations commenced 14 April 2023. This is source-version traceability only; no complete Lean declaration/test mapping is asserted and no B item is closed by this record.


## Sections 7–12 source-version traceability — 20 December 2026

The original-to-current lineage for DVA ss 7–12 is recorded in `source/sections-7-to-12-historical-text-lineage-audit.md`. Act 14/2021 s 13 partially amends s 7 and inserts s 7(4A); s 14 partially amends s 8; s 15 substitutes the whole of s 9; s 16 substitutes s 10(1)–(2); s 17 substitutes s 11(2); and s 18 substitutes s 12(1)–(2). These operations commenced on 14 April 2023. The audit preserves continuing original subsections and records two verified transcription corrections (s 9 heading; s 7(4A)(a)). This is source-version traceability only; no complete Lean declaration/test mapping is asserted and no B item is closed.


## Sections 13–22 source-version traceability — 20 December 2026

The original-to-current version sequence for DVA ss 13–22 is recorded in `source/sections-13-to-22-historical-text-lineage-audit.md`. Act 14/2021 s 19 replaces s 13(1); s 14 remains unchanged in the bounded five-Act amendment register; ss 15–17 are wholly replaced by Act 14 ss 20–22, with s 17(1)(d) later amended by Act 15/2023 s 19; s 18 has staged Act 1/2011 and Act 14/2021 amendments; ss 18A–18B and 19A are insertions; ss 19 and 20 are wholly replaced by Act 14 ss 25 and 27; and ss 21–22 remain unchanged in the checked amendment register. The distinct 28 January 2022 s 19A commencement and 14 April 2023 general commencement are preserved. This is source-version traceability only; no complete Lean declaration/test mapping is asserted and no B item is closed.


## Sections 4–6 page-image source verification — 20 December 2026

For DVA ss 4–6 and the intermediate former s 5(1A), the source audit `source/sections-4-to-6-historical-text-lineage-audit.md` now records direct visual inspection of original Act 116/1998 GG 19537 folios 8 and 10; Act 55/2003 GG 26206 folio 16, s 19; and selected Act 14/2021 GG 45824 folios 22, 24, 28, 30, 32, 40 and 42. This strengthens the source-version evidence for the original procedural text, the 2003 insertion, and the 2021 whole-section substitutions. It remains source-level traceability: no complete declaration-by-declaration or regression mapping is asserted, and no B item is closed.


## Sections 2–3 page-image source verification — 20 December 2026

For DVA ss 2(a)–(c), 3(1)–(3) and inserted s 3A, the source audit `source/sections-2-and-3-historical-text-lineage-audit.md` now records visual inspection of original Act 116/1998 GG 19537 printed folio 6 and Act 14/2021 GG 45824 printed folios 18, 20 and 22. The images corroborate the original s 2 and s 3 structures, the limited substitution of s 2(c), the whole-section substitution of s 3 and the insertion of s 3A. This is source-level traceability only; no complete Lean declaration/test mapping is asserted and no B item is closed.


## Sections 2–3 primary Gazette page-image verification — 20 December 2026

The original DVA s 2 and s 3 page on GG 19537, printed folio 6, and Act 14/2021 amendment pages printed pp. 18, 20 and 22 have been visually inspected. The images confirm the original s 2(a)–(c) and single discretionary s 3 rule, Act 14 s 3's limited substitution of s 2(c), s 5's whole-section substitution of s 3, and s 6's insertion of s 3A. A subsequent focused word-and-paragraph comparison identified two s 3 transcription defects, now corrected and separately recorded in the source audit. This is a targeted visual verification, not a full word-for-word redline or A1/A2 closure.


## Section 3 transcription correction trace — 20 December 2026

Act 14/2021, GG 45824, s 5, printed p. 20 (PDF page 10), visually confirms that DVA s 3(2) uses “whom they” and that s 3(3)(c) is a separate paragraph following s 3(3)(b)(iii). The working transcription has been corrected accordingly. Source audit: `source/sections-2-and-3-historical-text-lineage-audit.md`. These are source-text/paragraph-structure corrections; no Lean declaration or regression mapping changed.


## Sections 7–9 transcription-correction trace — 20 December 2026

Act 14/2021 GG 45824 printed pp. 46, 48 and 50–52 are the primary source for the amended s 7–9 text. The working transcription now restores the prescribed-form phrase in s 8(4)(c), the related-person language and correct coordination in s 9(1)(a)–(b), and the s 7 subsection reference/punctuation. Exact source-to-text changes are recorded in `source/sections-7-to-9-gazette-transcription-audit.md`. This is source-text traceability only; no Lean declaration or regression mapping changed and no B item is closed.


## Sections 10–12 Gazette cross-check — 20 December 2026

The working text for DVA ss 10(1)–(3), 11(1)–(2) and 12(1)–(3) was checked against Act 14/2021 GG 45824 printed pp. 52 and 54. The amended provisions and the retained s 11(1)/s 12(3) boundaries match the targeted page-image review; no new transcription discrepancy was found. Source audit: `source/sections-7-to-12-historical-text-lineage-audit.md`. This is not a complete provision-to-Lean/test trace.


## DVA sections 13(2) and 14 — regulatory assistance and representation

| DVA anchor | Source | Ontology / Lean semantics | Regression coverage | Status |
|---|---|---|---|---|
| s 13(2) | `source/domestic-violence-act-116-of-1998.md`, s 13(2); Act 14/2021 does not replace s 13(2) | `Section13FinancialAssistanceScheme` and `Section13FinancialAssistanceProvisionRequired` in `DomesticViolence/ProceedingsAndCosts.lean`; required scheme covers complainants and respondents without means for fees of any service under the Act. | Projection theorem plus negative case where only complainants are covered. | Partial; regulatory scheme scope modelled, actual regulations/form implementation and individual eligibility/administration remain separate. |
| s 14 | `source/domestic-violence-act-116-of-1998.md`, s 14; no later amendment identified in the checked amendment register | `Section14RepresentationEntitlement` in `DomesticViolence/ProceedingsAndCosts.lean`; `ActActor.partyToProceedings` in `WholeAct.lean`. | Positive party case and negative non-party case. | Partial; statutory entitlement represented; procedural/legal-aid interfaces are not imported. |


## DVA section 13(1) — service routes and judicial alternative

| DVA anchor | Source | Lean semantics | Regression coverage | Status |
|---|---|---|---|---|
| s 13(1)(a) | `source/domestic-violence-act-116-of-1998.md`, s 13(1)(a); substituted by Act 14/2021 s 19, effective 14 April 2023 | `Section13ServiceFacts` / `Section13ServiceCompliant`: typed actor and place, immediacy and prescribed manner; `Section13ServiceRecipientIdentityLink` correlates the person affected by the document to the person actually served. | Positive same-recipient; wrong-recipient and missing-recipient rejection. Residence place requires `IsDvaResidence`. Exact-head CI [51416087730](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416087730). | Bounded identity consistency complete; physical proof of service, prescribed operational procedure and full document workflows remain outside this predicate. |
| s 13(1)(b) | Same source, s 13(1)(b), read with its expressly enumerated DVA document cross-references | `Section13SharedResidenceServiceCompliant` plus `Section13SharedResidenceDefinitionLink`: both hand-service branches require a qualifying shared residence and matching complainant/respondent identities. | Positive same-party; wrong-respondent rejection; no-shared-residence boundary. Exact-head CI [51415179515](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51415179515). | Bounded residence/party join complete; exhaustive document packet and service-event schemas remain outside this predicate. |
| s 13(1)(c) | Same source, s 13(1)(c) | `Section13AlternativeServicePermitted`: court order is permitted only where the court is satisfied prescribed service cannot be effected and specifies the alternative form/manner. | Positive court-authorised alternative; negative order without the court satisfaction condition. | Partial; judicial gateway modelled; procedural evidence and service execution remain outside the predicate. |


## Section 15(2) mandatory costs — 20 December 2026

Act 14 of 2021 s 20, effective 14 April 2023, substituted DVA s 15(2). On issue of a final protection order under s 6, the court must make a costs order against the respondent in respect of four enumerated heads: process/document service; obtaining s 5B(1)(b) information; providing s 5B(6) information; and removal/disabling access under s 5B(7). `Section15MandatoryCostsDuty` now makes the respondent costs order unconditional on the final-order trigger, while each head's inclusion is conditional on costs under that head having been incurred. Regressions cover no costs incurred, one incurred head included, omission of incurred service costs, and omission of the mandatory order. This models the statutory order duty without asserting that all four kinds of expense necessarily arise in every case. Costs quantification/taxation remains outside this predicate.


## Section 16 appeal/review incorporation — 20 December 2026

DVA s 16, substituted by Act 14 of 2021 s 21 (effective 14 April 2023), provides that the appeal and review provisions contemplated in the Magistrates' Courts Act 1944 and Superior Courts Act 2013 apply to any proceedings under the DVA. The previous model incorrectly gated incorporation on an appeal/review proceeding already existing and made Superior Courts Act applicability conditional on a proceeding before a superior court. The revised `Section16ExternalProcedureInterface` is triggered by a proceeding under the DVA and records applicability of both incorporated bodies of appeal/review provisions. It does not claim that an appeal has already been instituted or that both routes are exercised simultaneously. Regressions cover both required incorporated bodies, the pre-appeal stage and the non-DVA boundary. External procedure content remains out of scope.


## DVA section 11(1)(b) — non-derogation of other court powers

| DVA anchor | Source | Lean semantics | Regression coverage | Status |
|---|---|---|---|---|
| s 11(1)(b) | `source/domestic-violence-act-116-of-1998.md`, s 11(1)(b) | `Section11OtherCourtPower` distinguishes in-camera hearing and exclusion of any person; `Section11OtherCourtPowerPreserved` states that s 11 does not limit an independently existing power. | Positive cases for both preserved power classes; negative case rejects a limitation of an independently existing power. | Partial; preservation boundary modelled. The source and conditions of other court powers are not formalised. |


## DVA section 11 attendance and non-derogation — model refinement

| DVA anchor | Source | Lean semantics | Regression coverage | Status |
|---|---|---|---|---|
| s 11(1)(a) | `source/domestic-violence-act-116-of-1998.md`, s 11(1)(a)(f)–(g) | `Section11SupportPurposeParty` and `Section11SupportAttendancePermitted` attribute the three-person cap to the party receiving support. | Positive cases for each party with the other party's count above three; negative fourth-person and unclassified-support cases. | Partial; attendance class and separate caps represented. |
| s 11(1)(b) | Same source, s 11(1)(b) | `Section11OtherCourtPowerPreserved` preserves independent in-camera and exclusion powers. | Positive cases for both power classes; negative limitation case. | Partial; non-derogation only; independent powers not formalised. |


## DVA section 12 — jurisdiction and enforcement

| DVA anchor | Source | Lean semantics | Regression coverage | Status |
|---|---|---|---|---|
| s 12(1) | `source/domestic-violence-act-116-of-1998.md`, s 12(1)(a)–(c); substituted by Act 14/2021 s 18, effective 14 April 2023 | `Section12JurisdictionConnection` enumerates all ten complainant/respondent residence, study, business and employment connections plus cause-of-action location; `CourtHasSection12Jurisdiction` requires a non-empty set. | Eleven positive cases, one for each connection; empty-set negative. | Partial; location/court-area fact is represented by the typed connection value; no fact-finding is automated. |
| s 12(2) | Same source, s 12(2) | `Section12PartyConnectionNoMinimumPeriodRequired` rejects a specific minimum-period requirement. | Positive no-minimum case and negative imposed-period case. | Partial; rule represented for party-based connectors. |
| s 12(3) | Same source, s 12(3) | `Section12NationwideEnforceability` requires enforceability of an issued order at a location within the Republic. | Positive nationwide case and negative case where an issued order is not enforceable at an in-Republic location. | Partial; does not model execution procedure or cross-border recognition. |


### Act 14 of 2021 provision-level commencement — A2

| Amending provision | DVA anchor | Source and commencement | Lean mapping / regression | Status |
|---|---|---|---|---|
| Act 14/2021 ss 19–27; Act 15/2023 s 19 | DVA ss 13, 15–20, 18A–18B; s 17(1)(d) version boundary | `dvaPrimaryAmendmentLinks` (17-entry chronology) | Exact amendment provision, DVA target, effective date, s 17(1)(d) supersession and s 19A publication date assertions | Selected version links complete for this tranche; whole-Act paragraph intervals remain partial |
| Act 14/2021 ss 2–27 | Corresponding 30 DVA amendment targets in the 26-section map | GG 45824; Proclamation R.117/2023; Act 14 s 28(2) | `dva2021AmendmentCommencements` aligned to `dva2021AmendmentMap`; count, sequence, s 12 exception and s 26 publication, s 27 target and commencement assertions in `DomesticViolence/AmendmentChronology.lean` | Provision-level commencement states mapped; full historical paragraph intervals and savings effects remain open |

### DVA transitional and savings effects — A2

| Source anchor | DVA connection | Source record / disposition | Lean / regression | Status |
|---|---|---|---|---|
| DVA s 21(1)–(2); Act 31/2008 s 9(1)–(5); Act 1/2011 s 35(6); Act 14/2021 s 5C and s 28; Act 15/2023 s 19 | DVA s 21, s 1 “court”, ss 5C, 17(1)(d), 18(4)–(5) | `source/transitional-and-savings-effects-register.md` distinguishes the express DVA saving, potentially relevant court transition, external institutional handover, existing-order/pending-application coordination, commencement partition and bounded absence of bespoke savings. | Source-only increment; no temporal selector or external-statute predicate added pending legal interpretation. | Partial; explicit clauses classified, but pending-case application and offence-version temporal questions require South African legal review. |

### Section 1 defined-term use reconciliation — A5

| Source anchor | Defined-term group | Source record / Lean consumers | Regression / status |
|---|---|---|---|
| DVA s 1(1), read with s 1(2), s 2A, ss 5B and 7 | Defined terms with no exact literal hit outside s 1 | `source/section-1-zero-hit-definition-use-disposition.md`; mapped to `ViolenceForm`, `Definitions.lean` predicates, functionary routes, close-relationship dependencies and electronic-disclosure predicates | First-pass classification; `PhysicalAbuseQualifies`, `EconomicAbuseQualifies`, `HarassmentQualifies` and `SpiritualAbuseQualifies` encode the four previously category-only forms and passed exact-head CI in run 50561932983. `DomesticViolenceFormEvidence` / `DomesticViolenceDefinitionQualifies` now compose all sixteen form evidence constructors with the incident classification; paragraph (j)'s harm/reasonable-belief condition remains internal to residual evidence; composition and Verification passed exact-head CI in run 50562058487. The complainant-direction refinement passed exact-head CI in run 50562262392. U-057 is resolved for this four-predicate/composition tranche; complete 52-term cross-section reconciliation and functionary-route linkage remain open. Complete 52-term operative-use reconciliation and functionary-route linkage remain open. |


## A5 cross-reference increment — functionary qualification and reporting

| DVA anchor | Source-to-model link | Regression / boundary |
|---|---|---|
| s 1(1) “functionary”; s 2A(1)–(2) | `FunctionaryQualification` / `IsFunctionary` in `Definitions.lean`; `Section2AFunctionaryDefinitionLink`, coherence and linked-compliance predicates in `WholeAct.lean`; source audit `section-1-functionary-definition.md` | Linked compliance projects both statutory qualification and section 2A compliance; negative case rejects a reporter-status assertion unsupported by any statutory route; health-care route retains NHA and s 18B designation conjunction. |

This closes the identified modelling gap between the section 1 occupational definition and the section 2A reporter-status input. Exact-head CI passed in run 50562917896 for code commit `3ee0f3f9bc72b30c150c191f39e900e3b0edf24a`. It does not establish the existence/content of designation notices or complete the wider 52-term cross-section reconciliation. A5 remains partial.


## Section 1 clerk identity → operative clerk duties — 20 December 2026

| DVA anchor | Source → ontology/model | Regression / boundary |
|---|---|---|
| s 1(1) “clerk of the court”; ss 4(2), 4(7)(a)–(b), 4A(4), 5(7)–(8), 10(3), 13(1)(a) | Source audit: `source/section-1-institutional-repository-definitions.md`; qualification: `ClerkQualification` / `IsDvaClerkOfCourt` in `Definitions.lean`; duty wrappers: `Section4ClerkDefinitionLink`, `Section5ClerkDefinitionLink`, `Section10ClerkDefinitionLink`, `Section13ClerkDefinitionLink` in `WholeAct.lean`. | Positive qualification projections for each linked duty family; negative unappointed-person case; positive assistant-clerk inclusion; s 13 condition applies only when clerk is selected, leaving sheriff/peace-officer alternatives available. |

**Section 8(3) clerk-use verification:** exact-head CI passed in [run 51039456107](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51039456107) for code commit `3dfefb00904531092db38c6a732a2645361632c5`.

| s 1(1) “clerk of the court”; s 8(3) | The clerk who issues a second or further warrant must satisfy the section 1 clerk/assistant-clerk qualification when the prescribed affidavit and existing-warrant trigger conditions are met. | Section8ReplacementWarrantClerkDefinitionLink; Section8ReplacementWarrantDuty. | Rejects an unappointed issuer; preserves appointed assistant clerk; no qualification gate without the affidavit trigger. |
| s 1(1) “clerk of the court”; s 9(2) | For paragraph (a) weapons, the court directs the clerk to refer the evidentiary record to the station commander; the clerk actor is linked to the appointed clerk/assistant-clerk qualification. | Section9CustodyClerkDefinitionLink; Section9CustodyFacts; Section9CustodyCompliant. | Rejects an unappointed referrer; accepts an appointed assistant clerk; does not impose the s 9(2) referral route on other weapons. |
**Section 9 clerk-use verification:** exact-head CI passed in [run 51038885052](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51038885052) for code commit `8ede00ef3653f2b9d4fdc83c1c3578dbce841fd0`.

| s 1(1) “clerk of the court”; s 9(4)(a) | Following a final protection order, the clerk's notice to the station commander and National Commissioner is linked to the statutory qualification and must be timely and in the prescribed manner. | Section9FinalOrderClerkDefinitionLink; Section9FinalOrderFirearmReviewDuty. | Rejects missing prescribed manner; no-final-order case leaves both the notification duty and qualification gate inactive. |

The linked predicates preserve the existing provision-specific duty predicates and add the section 1 identity gate. Exact-head CI passed in run 50563683601 for code commit `7a1b76eecc2b69fb80f39c880a3a3f8d2b88d11f`. They do not formalise the Magistrates' Courts Act itself or claim exhaustive reconciliation of every “clerk” occurrence in the Act/instruments.




**Section 10(3) conditional actor-qualification correction — 23 December 2026:** the prior Whole-Act wrapper required a qualified clerk even when no variation or setting-aside order existed. It now requires the s 10(3) outcome-administration duty and activates the section 1 clerk qualification only when `orderVariedOrSetAside` is true. Verification includes (i) a no-outcome case with no clerk qualification and no notifications, which remains compliant, and (ii) an actual outcome with both notices but an unqualified clerk, which is rejected. This corrects the trigger boundary without weakening either mandatory notification. Dedicated positive regressions now exercise all three related-person target routes. Exact-head CI passed in [run 51349118350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51349118350) for code head `3a6fd479f63ed3a0e0b5566ed4023c9e831bbf14` (pinned Lean 4.19.0, full build and executable inventory).

## Section 1 electronic disclosure → section 5B provider direction — 20 December 2026

| DVA anchor | Source → model | Regression / boundary |
|---|---|---|
| s 1(1) “disclose by means of an electronic communications service”; s 5B(1) | `ElectronicDisclosureFacts` / `IsDvaElectronicDisclosure` in `Definitions.lean`; `Section5BDirectionGateway` in `ElectronicCommunications.lean`; `Section5BElectronicDisclosureDefinitionLink` in `WholeAct.lean`; source audit `section-1-electronic-disclosure-emergency-relief-audit.md`. | Linked direction entails the defined disclosure predicate and the existing s 5B gateway. Negative cases reject stored/link content not capable of being viewed, copied or downloaded. Sending routes do not inherit that storage condition. |

This link makes the defined disclosure routes an explicit dependency of the s 5B direction gateway. Exact verification-head CI passed in run 50563883891 for commit `ff9be56aa3a68c422e22368ecca80f487f4e636a`. It does not collapse the gateway's necessity or provider-capability inputs into the definition, and does not formalise the ECA.


## Section 1 electronic communications service provider → section 5B — 20 December 2026

| DVA anchor | Source → model | Regression / boundary |
|---|---|---|
| s 1(1), “electronic communications service provider”; s 5B(1)(b), (2)–(8), (11) | ElectronicCommunicationsProviderQualification / IsDvaElectronicCommunicationsServiceProvider in Definitions.lean; Section5BProviderDefinitionLink / Section5BProviderDefinitionLinkedDirectionPermitted in WholeAct.lean; source audit section-1-electronic-service-provider-section-5b-link.md | Positive licensed-provider route; negative absence of both licence and exemption; negative where the court's separate belief that the provider can furnish particulars is absent. |

The linked predicate requires both the statutory provider qualification and the independent s 5B direction gateway. It does not infer actual licensing, exemption, provider capability or inclusion on the s 5B(8) list. Exact-head CI run [50564565908](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50564565908) was queued at documentation time; verification remains pending. A5 remains partial.


## Sections 13–22 historical source lineage

The provision/subsection lineage for DVA ss 13–22 is recorded in [the sections 13–22 historical text lineage audit](../source/sections-13-to-22-historical-text-lineage-audit.md). It maps original Act 116/1998 folios 16–20 to the identified Act 1/2011, Act 14/2021 and Act 15/2023 amendment operations, including effective-date boundaries and the staged s 18 sequence. The audit records visual inspection of the original Gazette folios and the identified Act 14 amendment pages, and documents the corrected s 18(4)(a) spacing and s 18(5)(c)–(d) amendment annotation.

This source record is not yet a paragraph-level source-to-Lean crosswalk: it does not prove that every retained phrase has been redlined, nor that every semantic Lean declaration has a unique immutable source record. The bounded negative findings for ss 14, 21 and 22 are limited to the five identified amending Acts and remain subject to the Act-wide source-corpus gate. A1/A2 remain open.


## Proclamation R.41 — Gazette publication metadata (U-054 resolved, 20 December 2026)

| Source locator | Primary evidence | Disposition |
|---|---|---|
| Proclamation R.41, GG 33448, printed folio 3 | Official Gazette facsimile header: 2 August 2010; South African Government notices archive lists P 41 under 2 August 2010. | Publication date best-supported as 2 August 2010. |
| Act 31 of 2008 s 11(1); Proclamation R.41 | Proclamation dated 1 August 2010 expressly fixes commencement at 9 August 2010. | Effective date verified and unaffected by the publication metadata discrepancy. |

The 6 August date remains visible in the Government Act landing-page citation and Juta-rendered commencement tables, but is outweighed by the contemporaneous facsimile and the Government's dated notices index. U-054 is closed as an unresolved issue; the conflicting metadata is retained as a provenance note. Detailed evidence: `source/act31-2008-dva-court-definition-audit.md`.

## Section 5B(10)(b) source-text correction — 20 December 2026

Act 14 of 2021, GG 45824, printed p. 36 (PDF p. 18), s 10 inserting DVA s 5B(10)(b), confirms the phrase “taken into consideration”. The comparison transcription's line-wrapped “taken int consideration” has been corrected. Source record: `source/section-5b-transcription-correction.md`. This is textual provenance, not a new semantic predicate or Lean mapping; no code change was required.

## Retained text — DVA ss 10(3), 11(1), 12(3), 13(2) and 14

Original Act 116 of 1998, GG 19537, printed folios 16–18, was compared with the working consolidated transcription. The specific amendment operations in Act 14/2021 ss 16–19 were checked to distinguish retained units from substituted ones. No discrepancy was identified in the five retained blocks. Detailed locators, amendment boundaries and limitations: `source/sections-10-to-14-retained-text-collation.md`. No semantic-model coverage is inferred from textual retention.

## DVA s 6A — commencement versus implementation evidence (20 Dec 2026)

Act 14/2021 s 12 inserted DVA s 6A, but Proclamation R.117/2023 expressly excepted it from the 14 April 2023 commencement event. The Department of Justice 2025/2026 Annual Report reports IER Phase 2 development finalised as at June 2026 and says the administrator still had to be hired. That report is implementation evidence, not a commencement instrument under Act 14 s 28. No later commencement proclamation was located in this targeted review; retain no commencement date and keep U-055 open. Full evidence and limitations: `source/section-6a-commencement-status-update-2026-12-20.md`.


## Sections 21–22 retained-text collation — 20 December 2026

The focused audit `source/sections-21-to-22-retained-text-collation.md` checks DVA ss 21–22 against original Act 116/1998, GG 19537, printed folio 20 (PDF page 11). Section 21(1)–(2) matches the Gazette and preserves the limited deeming scope for applications, proceedings and interdicts under the specified repealed provisions of the Prevention of Family Violence Act 133 of 1993. Section 22's operative sentence matched, but the working transcription heading omitted “and commencement”; it is corrected to the Gazette heading “Short title and commencement”. No identified amendment among Acts 55/2003, 31/2008, 1/2011, 14/2021 and 15/2023 targets either section; this remains a bounded source-corpus finding. No Lean semantics changed. A1/A2 remain open.


## DVA section 20 Schedule — regression coverage (B9)

The existing typed interface predicates in `DomesticViolence/Schedule.lean` now have focused Verification examples for all Schedule effects: CPA s 40(1)(q) with an offence-under-any-law negative boundary; FCA Schedule 2 item 7(e)'s order-against-person condition; PHA s 1(2) concurrent application; both PHA s 10(5)(a) non-possession/non-application routes; and the Superior Courts Act s 47(1) DVA-application exception plus its independent subpoena-consent safeguard. The tests exercise only the DVA-facing Schedule changes and do not formalise the external Acts. Code commit: `e461ee0926544dae89620e6df81ceec7e17d4ff9`; CI pending at documentation time.


## Section 17(1)(b)–(c) incorporated publication elements — 20 December 2026

The source-to-model boundary for the two s 11 publication offences is now explicit in `source/section-17-publication-offence-elements.md`. `Section17Subsection1Facts` separates (i) information capable of identifying a party from the publication event, and (ii) issuance of a court direction under s 11(2)(b) from failure to comply. Verification rejects non-publication, non-identifying publication, breach without an issued direction and compliance with an issued direction. A positive paragraph (b) case confirms that paragraph (d)'s express wilfulness field is not imported as an additional enacted element. The model does not decide the general common-law mens rea/defence question; that remains open for authoritative legal analysis. See code commits `b67d0fb3c3fe9588809c0cdf8b333765a10ffff3` and `9b2f4d6b8239d3cb1c7e50d4ea63dca4f7d3d64b`.


## DVA s 18(5)(d) — corrected statutory text and lineage

Act 1 of 2011 Schedule 1 item 1(b), GG 34298 printed pp. 34 and 36, substitutes paragraphs (c) and (d) of DVA s 18(5). The replacement paragraph (d) contains only subparagraph (iii): the National Commissioner's six-monthly report on steps taken as a result of Secretariat recommendations. The original paragraph (d)(i) and (ii) are not reproduced in the replacement and have been removed from the working consolidated transcription. The prior retained-text treatment was incorrect. The source audit and historical lineage record have been corrected. Full evidence: `source/section-18-5d-gazette-substitution-correction.md`.


## DVA s 1 enacted-text discrepancies — official-copy/corrigendum disposition (A1/A2)

| Source anchor | Gazette / consolidation difference | Disposition and evidence | Status |
|---|---|---|---|
| Act 14/2021 s 2, DVA s 1(1), GG 45824 pp. 4–18 | Known differences in harassment/stalking, educator, electronic communications identity number, residence and health-care personnel wording | Targeted official-copy/corrigendum check of Justice and OCJ Gazette-hosted copies and the South African Government Act entry located no corrigendum or later amendment in the bounded 20 Dec 2026 search. Preserve signed Gazette text in the working consolidation. Full source note: `source/act14-section-1-official-copy-corrigendum-check.md`. | Targeted erratum-search step complete; full s 1 redline and Act-wide A1/A2 remain open |


## A2 complete source interval index — DVA ss 1–22 and Schedule

The documentary source-of-truth version index is `source/dva-provision-version-interval-register.md`. It supersedes the selected 17-record Lean crosswalk for source coverage and enumerates amended, retained and inserted provision units, half-open effective intervals, commencement sources and the identified transition/savings dispositions. The selected Lean crosswalk remains a testable subset, not a complete temporal model. Case-specific temporal questions are reserved in the source register; no unsupported selector is encoded. A2 source chronology/index is complete within the bounded five-amending-Act corpus. A1 exact text reconciliation remains open.


## A1 retained text — DVA ss 2, 7 and 8

Original GG 19537 folios 6, 12 and 14 were collated for s 2(a)–(b), s 7(3), (4), (6)(a)–(b), and s 8(2)–(3). Act 14/2021 ss 3, 13 and 14 establish that these units are retained outside the amended subsections. No textual discrepancy was identified in this bounded collation. Evidence: source/sections-2-8-retained-text-collation.md. This does not close A1's full retained-text redline.


## A1/A2 retained text — DVA s 18(3), s 18(5)(a)–(b)

Original GG 19537 folio 20 was collated for these three retained units. Act 1/2011 Schedule 1 item 1 and Act 14/2021 s 23 do not substitute them. No discrepancy was identified. Evidence: source/section-18-retained-text-collation.md. The separate 2011 replacements in s 18(4) and s 18(5)(c)–(d), including the corrected paragraph (d), remain separately traced.


## A1 source collation — long title and preamble (20 December 2026)

| Statutory unit | Primary source | Working transcription | Collation record | Result |
|---|---|---|---|---|
| Long title; preamble recitals 1–3; enacting formula | Act 116 of 1998, GG 19537, printed folio 2 (page image inspected) | `source/domestic-violence-act-116-of-1998.md` | `source/long-title-and-preamble-retained-text-collation.md` | No discrepancy identified in this tranche; no claim of Act-wide A1 closure. |


## A1/A2 source lineage — DVA s 18(4) paragraph-specific versions (20 December 2026)

| DVA unit | Primary operation | Effective interval | Working text / evidence | Disposition |
|---|---|---|---|---|
| s 18(4)(a) | Act 1/2011 s 36(1) replacement, then Act 14/2021 s 23(b) substitution of paragraph (a) only | 1 Apr 2012–14 Apr 2023; 14 Apr 2023–current | `source/domestic-violence-act-116-of-1998.md`; `source/section-18-4b-version-collation.md` | Annotation narrowed to exact paragraph. |
| s 18(4)(b) | Act 1/2011 s 36(1) replacement; not amended by Act 14/2021 s 23(b) | 1 Apr 2012–current | `source/section-18-4b-version-collation.md` | Wording checked; annotation narrowed to exact paragraph. |


## A1/A2 master source-control index (20 December 2026)

| Gate | Controlling evidence | Status | Closure condition |
|---|---|---|---|
| A1 — authoritative text reconciliation | `source/a1-master-collation-ledger.md`; `source/original-act-gazette-reconciliation.md`; provision-specific collation/audit records | Open | Complete historical s 1 redline; verify all DVA-targeting Gazette pages; complete every amendment and retained-text token redline; disposition every discrepancy; independent legal review. |
| A2 — documentary chronology/version index | `source/dva-provision-version-interval-register.md`; `source/primary-source-instrument-manifest.md`; `source/transitional-and-savings-effects-register.md` | Complete within the five identified amending Acts | Case-specific transition questions remain reserved; no universal temporal rule is inferred. |
| Combined A1/A2 source-authority gate | A1 + A2 records above | Open (A1 blocker) | A1 acceptance evidence complete; reserved legal questions remain explicit and separately reviewed. |


| DVA unit | Historical source versions | Exact text collation | Disposition |
|---|---|---|---|
| s 1(1) “court” | Act 116/1998 s 1(iv); Act 31/2008 Schedule 1 item 1; Act 14/2021 s 2 | `source/section-1-court-definition-exact-lineage.md` | Three version intervals and both amendment operations reconciled; no current-text discrepancy identified. |


## A1 — historical s 1 amendment page evidence (20 December 2026)

| Instrument | Gazette page image checked | Exact operation confirmed | Remaining s 1 work |
|---|---|---|---|
| Act 31/2008, Schedule 1 item 1 | GG 31579, printed p. 5 (PDF index 4) | Substitution of the “court” definition only; replacement is the district magistrates' court formulation. | Complete identity-by-identity word-for-word historical redline of the original definitions and their 2021 dispositions. |
| Proclamation R.41/2010 | GG 33448, printed p. 3 | Commencement fixed at 9 August 2010. | No date gap identified for the 2008 “court” interval. |

The page-image inspection and source wording are recorded in `source/section-1-statutory-text-collation.md`; the three-version interval comparison is in `source/section-1-court-definition-exact-lineage.md`. This closes the 2008 DVA-row image check only. A1 remains open.


## Section 1 historical identity traceability — 20 December 2026

The original 24 defined-term identities are now mapped in `source/section-1-historical-definition-identity-ledger.md` to their original Gazette folios, the sole 2008 DVA s 1 amendment, and the 2021 whole-section replacement operations. This is source/version identity traceability, not the completed bidirectional source-to-Lean crosswalk. The detailed paragraph-level changes and known enacted-text/consolidation discrepancies remain in `source/section-1-statutory-text-collation.md`; A1's character-level and Act-wide retained-text redlines remain open.


## Section 1 retained-definition traceability — 20 December 2026

Seven original s 1 definitions now have explicit full-definition retained-text comparisons against GG 19537 and Act 14 of 2021 s 2: clerk of the court, complainant, member of the South African Police Service, peace officer, prescribed, protection order and sheriff. The evidence is in source/section-1-historical-definition-identity-ledger.md. The comparison does not complete the source-to-Lean semantic crosswalk.


## Section 5 / ss 5A–5C source traceability — 20 December 2026

Act 14/2021 printed pp. 30, 32, 34, 36 and 38 have a dedicated page-image-to-working-text collation in `source/section-5a-5c-gazette-page-image-collation.md`. The current transcription of the s 5 continuation and inserted ss 5A–5C matches the inspected text and paragraph structure in this tranche. This is textual source verification, not a semantic source-to-Lean review.


## A1 exact s 1 damage-to-property and economic-abuse collation — 20 December 2026

The original and Act 14/2021 replacement wording for “damage to property” and “economic abuse” is recorded in `source/section-1-damage-to-property-economic-abuse-exact-collation.md`, including exact omission markup, replacement limbs and current transcription comparison.

## A1 section 3 exact source collation — 20 December 2026

The full original and substituted s 3 text is collated in `source/section-3-exact-gazette-collation.md`, including amendment markup, Gazette locators, commencement and the current transcription comparison. All three subsections are covered in this bounded tranche.

## A1 section 2 exact source collation — 20 December 2026

The complete original s 2 and Act 14/2021 s 3 amendment are recorded in `source/section-2-exact-gazette-collation.md`, including the paragraph-specific replacement, retained text, Gazette locators and commencement interval. The current working transcription matches the enacted text.

## A1 s 1 concluding definition and interpretation collation — 20 December 2026

The final s 1 definition (“this Act”) and new s 1(2)(a)–(c) have exact source records in `source/section-1-this-act-and-subsection-2-exact-collation.md`, including the 2021 punctuation markup and comparison with the current working transcription.

## A1 exact s 1 definition collation — residence, respondent and sexual abuse — 20 December 2026

The original and substituted wording for the s 1 definitions “residence”, “respondent” and “sexual abuse” is collated against GG 19537 and Act 14/2021 s 2 in `source/section-1-residence-respondent-sexual-abuse-exact-collation.md`. The source record gives the Gazette folios, exact text, version boundary and current transcription disposition. This is a bounded definition tranche only.

## A1 exact historical “court” definition collation — 20 December 2026

The original 1998, Act 31/2008 and Act 14/2021 versions of DVA s 1(1), “court”, have a complete wording/markup collation in `source/section-1-court-definition-exact-gazette-collation.md`. The artefact links the three enacted versions to their Gazette folios, commencement intervals, current consolidated wording and discrepancy disposition. It supplements the version identity and chronology record; it does not close the remaining historical definitions or Act-wide retained-text redline.

## A1 page-image coverage closure — 20 December 2026

The A1 page-image coverage register now records the complete Act 14/2021 ss 9–18 printed-page sequence, pp. 28–54, including the previously unrecorded pp. 30, 32, 34, 36 and 38. This closes the page-image coverage subtask for the identified five-amending-Act corpus. The evidence is linked from `source/a1-gazette-page-image-coverage-register.md` and `source/section-5a-5c-gazette-page-image-collation.md`.

This does not close the token-level redline, retained-text completeness, historical s 1 definition comparison or discrepancy-disposition requirements. Independent South African legal review remains outstanding. A1 remains open; no A1/A2 gate exit is claimed.


## A1 exact source collation — DVA section 4

The original DVA s 4 (GG 19537, printed p. 8), the full substitution enacted by Act 14/2021 s 7 (GG 45824, printed pp. 22–24), and the current working transcription are collated in `source/section-4-exact-gazette-collation.md`. The page images were inspected; the current text matches within this provision. The source note records the amendment operations and 14 April 2023 version boundary. This is a provision-specific textual closure, not an Act-wide A1 sign-off.


## A1 exact source collation — DVA section 4A

The complete twelve-subsection insertion enacted by Act 14/2021 s 8 is collated in `source/section-4a-exact-gazette-collation.md`. The official Gazette page images, printed pp. 24 and 26, and the current working transcription were checked, including the page-break continuation in subsection (6). The transcription matches. Section 4A is new and has no prior version in Act 116/1998. The collation records the express statutory dependencies and limits; it is a provision-specific closure, not Act-wide A1 sign-off.


## Section 6 source traceability — 20 December 2026

DVA s 6 is linked to `source/section-6-exact-gazette-collation.md`: Act 14 of 2021 s 11, GG 45824 printed pp. 40 and 42, effective 14 April 2023. The collation distinguishes the s 5(3) prima-facie no-appearance route from the s 5(4) balance-of-probabilities hearing route, the separate complainant non-appearance paths, the protected-questioning conditions, service/repository duties and service-based effectiveness. It preserves the duplicated inner paragraph labels in s 6(3)(b) because they appear in the Gazette. This establishes source provenance and transcription fidelity for the provision; it does not certify complete semantic coverage of `DomesticViolence/FinalOrders.lean` or independent legal review.


## A5 — s 13 sheriff and peace-officer actor qualification links (22 December 2026)

| DVA provision | Section 1 definition | Lean qualification | Operative consumer link | Regression evidence |
|---|---|---|---|---|
| s 13(1)(a), sheriff service alternative | “sheriff” | `IsDvaSheriff` (`SheriffQualification`) | `Section13SheriffDefinitionLink`; `Section13SheriffDefinitionLinkedCompliant` in `WholeAct.lean` | `Verification.lean`: qualification projection; unappointed sheriff rejected; acting-sheriff appointment accepted |
| s 13(1)(a), peace-officer service alternative | “peace officer” | `IsDvaPeaceOfficer` (`PeaceOfficerQualification`) | `Section13PeaceOfficerDefinitionLink`; `Section13PeaceOfficerDefinitionLinkedCompliant` in `WholeAct.lean` | `Verification.lean`: qualification projection; unqualified actor rejected |

The links apply the defined-term qualification only when the corresponding actor is selected. They leave the clerk and other service alternatives distinct and retain the independent s 13 service conditions. External Act qualification predicates remain evidence inputs; no E2 external-law formalisation is claimed.


### Section 1 actor definitions → sections 5 and 6 service events — 22 December 2026

| DVA provision | Source-to-consumer connection | Lean model | Regression coverage |
|---|---|---|---|
| s 1(1) “clerk of the court”, “sheriff”, “peace officer”; s 5(3)(a); s 13(1)(a) | Selected actor for the respondent's interim-order service is qualified under its incorporated definition; peace-officer route additionally requires court identification. Typed service facts carry the s 13 place, immediate-service, affected-person and prescribed-manner conditions. | DvaServiceActorDefinitionLink; Section5InterimServiceDefinitionLink; Section5InterimServiceDefinitionLinkedCompliant in WholeAct.lean | Sheriff qualification projection; unappointed sheriff rejected; peace-officer qualification and court-identification projection. |
| s 1(1) same definitions; s 6(5); s 13(1)(a) | Respondent and complainant service are separate typed events; each selected actor is independently linked to the relevant section 1 qualification. The administration predicate now requires the statutory authorised-actor condition. | Section6FinalOrderServiceDefinitionLink; Section6FinalOrderServiceDefinitionLinkedCompliant in WholeAct.lean; Section6FinalOrderAdministrationCompliant in FinalOrders.lean | Missing authorised-actor condition rejected; complainant peace-officer qualification/identification projection. |

The link records include explicit event-correspondence propositions because a role label or aggregate “served by authorised actor” flag is not itself evidence of which actor performed which service event. The model treats the statutory qualifications as evidenced inputs; it does not import the external Acts' substantive appointment/qualification law.


### Section 1 peace-officer definition → section 3 arrest and assistance — 22 December 2026

| DVA provision | Source-to-consumer connection | Lean model | Regression coverage |
|---|---|---|---|
| s 1(1) “peace officer”; s 3(1) | The attending officer exercising discretionary arrest is tied to the incorporated peace-officer qualification; the reasonable-suspicion threshold remains distinct. | Section3ArrestDefinitionLink; Section3MayArrestDefinitionLinkedPermitted in WholeAct.lean | Positive qualification projection; negative unqualified-officer case. |
| s 1(1) “peace officer”; s 3(2) | The officer exercising mandatory arrest is tied to the same definition; the reasonable-grounds belief and violent-offence threshold remains separate. | Section3ArrestDefinitionLink; Section3MustArrestDefinitionLinkedRequired in WholeAct.lean | Positive qualification projection; negative unqualified-officer case. |
| s 1(1) “peace officer”; s 3(3) | The responding non-SAPS officer who owes the assistance duties is linked to the incorporated definition. | Section3AssistanceDefinitionLink; Section3AssistanceDefinitionLinkedCompliant in WholeAct.lean | Positive qualification projection; negative unqualified-officer case. |

The links use an explicit same-person correspondence input. They do not treat the CPA qualification as a conclusion derived from arrest facts and do not formalise the external CPA definition.


## Section 1 clerk qualification → section 18A(3) / R.3282 directive 9 — 22 December 2026

| DVA / instrument anchor | Source → Lean | Regression / boundary |
|---|---|---|
| DVA s 1(1) “clerk of the court”; s 18A(3); R.3282 directive 9(1)–(2) | `ClerkQualification` / `IsDvaClerkOfCourt` in `Definitions.lean`; `R3282DisciplinaryFacts` and `R3282DisciplinaryConsequence` in `ClerkDirectives.lean`; new `R3282ClerkDisciplinaryDefinitionLink` and `R3282ClerkDisciplinaryDefinitionLinkedCompliant`. | Rejects unappointed clerk; preserves appointed assistant clerk; does not apply clerk qualification to court-manager, office-manager or supervisor. Same-actor identity remains an explicit evidence input. |

Exact-head Lean CI passed in [run 51040302207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51040302207) for code commit `f60009a1e60442c1f3d381ee99bd57646a553c0f`. The link does not establish R.3282's legal effect; the s 18A(2) prior-parliamentary-submission record remains outstanding under U-015.


## Section 1 Director-General → section 18A(1) / R.3282 issuer — 22 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “Director-General”; s 18A(1)–(2) | `DirectorGeneralQualification` / `IsDvaDirectorGeneral` in `Definitions.lean`; `R3282InstrumentStatus`; new `R3282IssuerDefinitionLink` and `R3282InstrumentIssuerDefinitionLinkedCompliant` in `ClerkDirectives.lean`. | When issuance by the Director-General is asserted, the same office-holder must satisfy the section 1 qualification. A negative case rejects a non-holder. Publication and prior parliamentary submission remain separate effect conditions. |

Exact-head Lean CI passed in [run 51040846452](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51040846452) for code commit `1438832d55e781bf833d71ce5b0b2382ff78f1bc`. U-015 remains open; the model does not infer prior parliamentary submission from Gazette publication.


## Section 1 Minister → section 2A(1) designation issuer — 22 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “Minister”; s 2A(1) | `MinisterQualification` / `IsDvaMinister` in `Definitions.lean`; `ministerResponsibleOn` in `Institutions.lean`; `Section2AMinisterialDesignationDefinitionLink`, `Section2AMinisterialDesignationDefinitionLinked` and `Section2AOtherPersonNotOtherwiseEnumerated` in `WholeAct.lean`. | Both Gazette-designation alternatives; same Minister and same designated person; portfolio effective on designation date; s 2A commencement gate; rejection of non-Minister, pre-commencement use and direct-enumerated person misuse. No actual notice is asserted. |

Exact-head Lean CI passed in [run 51043351530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51043351530) for code commit `f65b8c4600791b33176727c8120deab721062064`. The verification suite also rejects a designation without Gazette publication. Source: Act 14 of 2021 s 2 (Minister definition) and s 4 (s 2A(1)), GG 45824, 28 January 2022, printed pp. 14 and 18; Proclamation R.117 of 2023, GG 48419, 14 April 2023.
## Section 1 clerk definition → section 6(6)(a) forwarding duty — 22 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “clerk of the court”; s 6(6)(a) | ClerkQualification / IsDvaClerkOfCourt in Definitions.lean; Section6ClerkForwardingDefinitionLink and Section6ClerkForwardingDefinitionLinkedCompliant in WholeAct.lean; source record section-1-institutional-repository-definitions.md. | Qualified-clerk projection; same-qualified-clerk forwarding correspondence; immediate-forwarding duty after final-order issuance; negative unqualified-clerk case. Service duties and s 6(6)(b) repository capture remain distinct. |

The link is limited to the clerk's forwarding duty to the complainant's chosen police station. It does not assert that the clerk personally performs either party-service event, and it does not treat the repository capture duty as evidence that s 6A has commenced.


## Section 1 Minister → section 18A(2) parliamentary submission

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “Minister”; s 18A(2) | MinisterQualification / IsDvaMinister in Definitions.lean; R3282MinisterialSubmissionDefinitionLink and R3282MinisterialSubmissionDefinitionLinkedCompliant in ClerkDirectives.lean. R3282MayTakeEffect now requires a Ministerial submission as well as pre-effect submission. | Positive qualification projection; negative no-Minister-submission effect case; negative unqualified submitter. The actual parliamentary submission record remains unverified; Gazette publication is not proof of tabling. |

The statutory Ministerial submission actor is now distinct from the Director-General issuer under s 18A(1). The s 19A(1)(a) 12-month deadline and s 19A(1)(b) failure-report duty remain separate temporal obligations and are not discharged by this actor link.



## Section 1 Minister → section 18(2) consultation actor — 23 December 2026

| DVA anchor | Source → Lean | Regression / evidence boundary |
|---|---|---|
| s 1(1) “Minister”; s 18(2) | Act 14 of 2021 s 23(a), GG 45824, printed pp. 56–58; `MinisterQualification` / `IsDvaMinister` in `Definitions.lean`; `Section18PolicyDirectiveFacts.ministerConsultationMinisterIdentity` and `Section18MinisterConsultationDefinitionLink` / `Section18MinisterConsultationDefinitionLinkedCompliant` in `Prosecution.lean`. | The consultation actor must satisfy the section 1 Minister qualification and match the identity recorded on the consultation facts. The complete NDPP policy/directive duty remains required, including the separate DPP consultation. Regressions reject an unqualified consultee, identity mismatch and missing Minister consultation. Exact-head CI passed in run 51323642304. |

The amendment and commencement boundary are established by the section 18 Gazette collation: Act 14 of 2021 s 23(a), effective 14 April 2023 under Proclamation R.117/2023. This link models the statutory office identity; it does not prove actual consultation, NDPP issuance, the Part 28 text or parliamentary tabling. Those remain open under C7.

## Section 1 Director-General → section 19A(1)(b) failure-report duty

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “Director-General”; ss 18A and 19A(1)(b) | `DirectorGeneralQualification` / `IsDvaDirectorGeneral`; `Section19A18AReportingDefinitionLink` and `Section19A18AReportingDefinitionLinkedCompliant` in `Sanctions.lean`. | Same responsible office-holder must satisfy the statutory Director-General qualification; initial failure-report duty remains conditional on missing the 12-month submission deadline. Tests preserve the statutory dates and reject an unqualified actor. |

This links only the Justice Director-General's s 18A reporting route. The five s 18B Director-General routes remain separately enumerated. The model does not assert actual non-submission, a failure report, or any later reporting interval absent primary evidence.


## Section 19A(1)(b) continuing-report traceability

| DVA anchor | Source → Lean | Regression / evidence boundary |
|---|---|---|
| s 19A(1)(b), read with s 18A and s 1(1) “Director-General” | Section19AContinuingReportsCompliant and Section19A18AReportingDefinitionLinkedCompliant in Sanctions.lean. | Initial failure report and any subsequent reports at Parliament-determined intervals are separate conditions. Regressions reject omission of a later report once intervals are determined. Actual parliamentary submission/report records remain unverified; see source/section-19a-parliamentary-record-search-2026-12-22.md. |


## Section 19A(2) Ministerial reporting traceability

| DVA anchor | Source → Lean | Regression / evidence boundary |
|---|---|---|
| s 1(1) “Minister”; s 19A(2)(a)–(c), read with s 19(2) | MinisterQualification / IsDvaMinister; Section19ARegulationReportingDefinitionLink and Section19ARegulationReportingDefinitionLinkedCompliant in Sanctions.lean. | Duty applies only where regulations are necessary or required for proper implementation/administration. The linked route requires the same Minister identity and statutory qualification when the scope trigger is active. A missed deadline requires initial failure-and-reasons reporting and reports at Parliament-determined intervals. Actual submissions/reports remain unverified. Exact-head CI: run 51275146377; later aggregate Lean run 51321763182. |


## Section 19A(2) reporting projection correction — 22 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 19A(2)(a)–(c) | `Section19ARegulationDutySatisfied` and `section19a_regulation_reporting_is_scope_conditioned` in `Sanctions.lean`; verification asserts the complete projection. | The projected result retains timely submission OR failure-and-reasons reporting together with the conditional duty to report at every Parliament-determined interval. This corrects a theorem-result omission without changing or weakening the underlying compliance predicate. Exact-head CI passed in run 51275146377; the later aggregate Lean run 51321763182 also passed. |

The five s 18B departmental Directors-General are not modelled as the section 1 defined “Director-General”, which is specifically the Director-General: Justice and Constitutional Development. Their separate qualification type and s 19A(1)(b) reporting link are now implemented below.


## Section 1 departmental office-holders → section 19A(1)(b) reporting duty for section 18B directives

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 18B(1), read with s 19A(1)(b) | `Section18BDepartmentalDirectorGeneralQualification`, `Section19A18BReportingDefinitionLink` and `Section19A18BReportingDefinitionLinkedCompliant` in `Sanctions.lean`. | The selected Health, Social Development, Basic Education, Higher Education and Training, or Communications and Digital Technologies reporting office must match its own departmental qualification and same-office-holder correspondence. Initial and Parliament-determined continuing report conditions are retained. Positive Health and negative cross-department substitution regressions are present. |

The five s 18B Directors-General are kept distinct from the s 1 defined “Director-General” (Justice and Constitutional Development). The model does not incorrectly reuse the Justice qualification for the five departmental offices. Positive end-to-end fixtures exercise all five offices; mismatched departmental qualification is rejected. Exact-head CI passed in run 51275146377, and the later aggregate Lean run 51321763182 passed the current Lean code tree.


## Section 18B reporting-office regression correction — 22 December 2026

The initial model-inventory run compiled the production `Sanctions.lean` mapping but failed in verification because three examples used non-existent shorthand `Section19AReportingOffice` constructors. Those examples now reference the exact constructors defined by the reporting-office type. A positive regression also establishes that all five correctly populated departmental qualifications satisfy their respective office mapping. The prior run is recorded as failed at the verification stage; the corrected exact-head workflow remains the acceptance gate.


The verification layer now includes five end-to-end `Section19A18BReportingDefinitionLinkedCompliant` fixtures using each of the five exact office constructors. Each fixture supplies the matching departmental qualification and the initial plus Parliament-determined continuing reporting facts. This supplements the individual mapping equalities and cross-department substitution rejection; it is not a substitute for successful CI execution.


## Section 4A(9) conditional repository-capture model — F-11

The clerk-administration predicate now requires application capture, but conditions notice capture and certified-copy forwarding on actual notice issuance; complainant notification on respondent service or receipt of the respondent return; and each return-capture obligation on receipt of the corresponding respondent or station-commander return. Regression cases include no notice issued, missing notice capture, and receipt/capture of both returns. Code commits: `9f5a0ffbb3b4049cd645ecaf5a49f7eda4b5e7f7`, `cc63b85e292027924e4bd1138fd8f661ed0ed03a`. Exact-head CI [51169466354](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169466354) passed. Source: DVA s 4A(9), Act 14 of 2021 s 8; see `source/section-4a-exact-gazette-collation.md`.

## Section 8(4)–(5) harm assessment and response exclusivity — F-12

The section 8 breach response now uses `Section8HarmSuspicionAssessment`, explicitly targeting reasonable suspicion that the complainant is suffering or may suffer harm as a result of the alleged breach, attributed to the SAPS member. The insufficient-grounds opinion is separately attributed to the SAPS member. Arrest and written-notice actions are mutually exclusive. The notice route represents prescribed form, respondent name/address/occupation particulars, court and appearance date/time, the s 17(1)(a) charge, signed handoff/explanation certificate, immediate handoff and immediate duplicate-original forwarding. Regressions cover the correct and incorrect actors, the harm target and action exclusivity. Code commits: `5dc05ae40a23630377fca7ff01287af4acb69971`, `d709e0a3dce67e598ca31c31d6e906695d24dc90`, `248c8c9fc6572108112fe8cc06fee0045a28fc93`, `5b43b658e334265d928fc818ffd52daa7d6ddc89`. Exact-head CI [51170033338](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170033338) passed. Source: DVA s 8(4)(b)–(d), s 8(5), Act 14 of 2021 s 14(b); see `source/section-8-exact-gazette-collation.md`.


## Section 4A(2) route-specific application lodgement — F-13

`Section4ALodgementFacts` now pairs the selected route with the actual filing action. `Section4AApplicationFacts` carries that record and `Section4AApplicationPermitted` requires the route-specific filing fact: clerk filing requires lodgement with the clerk; electronic filing requires submission to the electronic address of the court having jurisdiction. Regressions cover both permitted routes and reject a mismatch between the selected route and the asserted filing action. Code commits: `17dee4facccb16bf53fbf7d0982d7b92e4c0fa48`, `8a231fe411c9b6449232127fad661a64cd6ed4d2`, `3878f4df6f2328449593741626e8a1c895fc08e4`. Exact-head CI [run 51170731410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170731410) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. The first fixture-layout attempt failed; the corrected exact head passed. Source: DVA s 4A(2), Act 14 of 2021 s 8; see `source/section-4a-exact-gazette-collation.md`.


## Section 4A(4)–(5) clerk submission before court consideration — F-14

`Section4AProcessingFacts` now includes `clerkSubmissionPrecedesCourtConsideration`, required whenever an application is lodged. The two “as soon as reasonably possible” obligations remain independent; the ordering proposition is an explicit event-order input, not a derived timestamp comparison. Positive and negative regressions added. Code commits: `1b5c942703d83927d72aae5370dcbb13984f6b97`, `f4b081ecc8fbda5af6ae5126afcddcaafc852c59`. Exact-head CI [run 51171138856](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171138856) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. Source: DVA s 4A(4)–(5), Act 14 of 2021 s 8; see `source/section-4a-exact-gazette-collation.md`.


## Section 4A(6) sworn-information source identity — F-15

The notice-issuance gateway now requires both court assessment record IDs (joint residence and personal safety threat) to equal the ID of the information record identified as being on oath or affirmation. This ties both court findings to one declared source record while retaining separate court-determination requirements. Positive and negative source-identity regressions added. Code commits: `239cffaed81d62bbe82a25e5924334379c8e68bf`, `e4cb8de228b8e8b8a59e28ab0daacc06c9018222`. Exact-head CI [run 51171575936](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171575936) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. This source-ID link does not prove the information's factual sufficiency or replace the wider F-02 evidence-validity audit. Source: DVA s 4A(6), Act 14 of 2021 s 8; see `source/section-4a-exact-gazette-collation.md`.


## Section 4A(12) conditional national-instruction duty — F-16

The National Commissioner must consult the Justice Director-General. The duty to issue national instructions is conditional on such instructions being necessary; where necessary, issuance must follow consultation. The facts now name both responsible offices. Regressions cover consultation without unnecessary issuance, necessary instructions issued after consultation, and failure to issue necessary instructions. Code commits: `85c65da4f289aac3b90283443f197b01422c929f`, `c99789d9359e6543dcc76e95f15a713d76b8b12f`. Exact-head CI [run 51171952417](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171952417) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. Source: DVA s 4A(12), Act 14 of 2021 s 8; see `source/section-4a-exact-gazette-collation.md`.


## Section 4A(11) expiry-report submitter identity — F-17

The expiry-report facts now carry a closed `Section4AExpiryReportSubmitter` role type restricted to `stationCommander` or `stationCommanderDelegate`; filing is separately represented and required on expiry, together with prescribed information and manner. Regressions cover both roles and failure to file. Code commits: `9c6fa18d1b0f1c2df5a130738e11e96e9f78d06d`, `da8b8b0df95d8c8280aab0ae4ee7ee94cffdece3`. Exact-head CI [run 51172459776](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51172459776) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. Source: DVA s 4A(11), Act 14 of 2021 s 8; see `source/section-4a-exact-gazette-collation.md`.


## Section 4A(7) station-command relationship — F-18

`Section4AMonitoringTerms` now requires the directed SAPS member to be under the command of the station commander servicing the complainant's area. The predicate and projection theorem expose this condition; positive and negative regressions cover the compliant and non-compliant assignment. Code commits: `77283faa2a591096021150dafb6f51fe959fe298`, `9e0ea0c454b03973dd47e914f7e15e517d725c9b`, `316c5602bb67defccfe12f9cbfc4146e162b9c4c`. Exact-head CI [run 51172885258](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51172885258) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. Source: DVA s 4A(7), Act 14 of 2021 s 8; see `source/section-4a-exact-gazette-collation.md`.


## Section 4A(8) prescribed service manner — F-19

The notice-service predicate now separately requires service in the prescribed manner, in addition to service on both the station commander and respondent. The annexure remains prohibited from disclosure to the respondent. A theorem projects the prescribed-manner condition; positive and negative regressions cover compliant service, improper manner and annexure disclosure. Code commits: `9de4094c80418f69928245772be1b72d8c6d3b85`, `2aec1163ebec8c88b486731dbfb915968e5ed687`. Exact-head CI [run 51173410131](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51173410131) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. Source: DVA s 4A(8), Act 14 of 2021 s 8; see `source/section-4a-exact-gazette-collation.md`.


## Section 8(6) conditional simultaneous-charge information — F-20

When a warrant is handed to a SAPS member, the complainant-information duty activates. The explanation of the right to lay a simultaneous criminal charge and the method of doing so are now required only if such a charge is applicable. Regressions cover inapplicability, full compliance when applicable, and omission of the method explanation. Code commits: `8d957d63835e24ee885fe1e854f8324e64b87d80`, `2e62e2a593a0c584fa2d1dcf1cff7df3a7f82572`, `ba8bed9285b780a70b2793c04a07f796d74a3ad8`. Exact-head CI [run 51173836255](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51173836255) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. Source: DVA s 8(6), Act 14 of 2021 s 14(c); see `source/section-8-exact-gazette-collation.md`.


## Section 8(4)(b)–(c) unified SAPS assessment outcome — F-21

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 8(4)(b)–(c), read with s 8(5) | `Section8HarmAssessmentOutcome`, `Section8HarmSuspicionAssessment` and `Section8BreachResponseCompliant` in `ProtectionOrders.lean`. | One SAPS-member assessment outcome selects mandatory immediate arrest or the insufficient-grounds notice route. All four risk factors remain required. Regressions cover positive arrest/notice, wrong actors, missing immediate handoff and incompatible simultaneous actions. |

Source: `source/section-8-exact-gazette-collation.md`. Exact-head code/regression commit [12198e8cf1ed83f07cddd81698c6c669473f4573](https://github.com/zharia/legal-za-domestic-violence-act/commit/12198e8cf1ed83f07cddd81698c6c669473f4573) passed [CI run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544).

## Section 4A(1) complainant applicant and conditional form requirement — F-22

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 4A(1)(a)–(b) | `Section4AApplicationFacts`, `Section4AFormAndMannerSatisfied` and `Section4AApplicationPermitted` in `Application.lean`. | Applicant must be the complainant. Prescribed form/manner is required only for the subsection (1)(b) route while an interim/final order is in force; both (1)(a) routes remain distinct. |

Source: `source/section-4a-exact-gazette-collation.md`. Regressions cover non-complainant, both (1)(a) windows and missing (1)(b) form.

## Section 4A(7)(c)(ii) actual resistance before force — F-23

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 4A(7)(c)(i)–(ii) | `Section4AMonitoringTerms` and `Section4AMonitoringTermsCompliant` in `Application.lean`. | If force is used, actual resistance against entry, the conditional entry authority and reasonable necessity are required. Positive force-with-resistance and negative no-resistance regressions added. |

Source: `source/section-4a-exact-gazette-collation.md`, printed p. 26.

## Section 4A(6)–(11) connected notice lifecycle — F-24

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 4A(6)–(11) | `Section4ANoticeLifecycleFacts` and `Section4ANoticeLifecycleCompliant` in `Application.lean`. | An issued notice must pass the court-attributed sworn-information gateway and prescribed service. Clerk issue/service/return records are linked; optional monitoring terms/execution and expiry reporting are connected. The no-issue route remains valid without fictitious notice records. |

Source: `source/section-4a-exact-gazette-collation.md`. Exact-head code/regression commit [12198e8cf1ed83f07cddd81698c6c669473f4573](https://github.com/zharia/legal-za-domestic-violence-act/commit/12198e8cf1ed83f07cddd81698c6c669473f4573) passed [CI run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544).

**Superseded disposition (23 December 2026):** the later `Section4AClerkContinuityLink` / `Section4AClerkContinuityLinkedCompliant` composite now binds the exact processing record, section 4 qualification, notice-lifecycle qualification and processing/notice clerk correlation tokens; a mismatch-rejection theorem is present. The earlier residual is closed for model-level section 4A continuity. Opaque token provenance, real-world identity/appointment authentication and the wider F2/F3 audits remain open.


## F-21 — section 8(4)(b)–(c) unified SAPS assessment outcome
s 8(4)(b)–(c), read with s 8(5) → `Section8HarmAssessmentOutcome`, `Section8HarmSuspicionAssessment` and `Section8BreachResponseCompliant` in `ProtectionOrders.lean`. One SAPS-member outcome selects immediate arrest or insufficient-grounds notice; all four risk factors remain mandatory. Regressions cover both positive routes, wrong actors, missing immediate handoff and incompatible simultaneous actions.

## F-22 — section 4A(1) complainant applicant and conditional form
s 4A(1)(a)–(b) → `Section4AApplicationFacts`, `Section4AFormAndMannerSatisfied` and `Section4AApplicationPermitted` in `Application.lean`. Applicant must be the complainant; prescribed form/manner applies only to subsection (1)(b) while an interim/final order is in force.

## F-23 — section 4A(7)(c)(ii) actual resistance before force
s 4A(7)(c)(i)–(ii) → `Section4AMonitoringTerms` and `Section4AMonitoringTermsCompliant`. If force is used, actual resistance, the conditional entry authority and reasonable necessity are required.

## F-24 — section 4A(6)–(11) connected notice lifecycle
s 4A(6)–(11) → `Section4ANoticeLifecycleFacts` and `Section4ANoticeLifecycleCompliant`. An issued notice must pass the court gateway and prescribed service; clerk issue/service/return records, optional monitoring/execution and expiry reporting are linked. The no-issue route creates no fictitious records.

Final code/regression commit [12198e8cf1ed83f07cddd81698c6c669473f4573](https://github.com/zharia/legal-za-domestic-violence-act/commit/12198e8cf1ed83f07cddd81698c6c669473f4573) passed exact-head [CI run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544). Residual: section 4A clerk-administration facts are not yet tied to a typed identity for the same person who satisfies the section 1 clerk qualification; `WholeAct.Section4ClerkDefinitionLink` still consumes only section 4A processing.

| DVA s 1(1) “clerk of the court”; s 4A(6)–(11) | `Section4AClerkAdministrationFacts` carries a stable clerk identity and `ClerkQualification`; `Section4ANoticeLifecycleClerkDefinitionLink` binds those values into the Whole-Act actor map. | Lifecycle, qualification-record and identity equality are required. Regression rejects an unappointed person and preserves the assistant-clerk route. Exact-head CI: [run 51258801858](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51258801858), code `f5fe671310a60bfa837ff6c9dd5c04880339ae9e`. The identifier is an opaque correlation token, not real-world identity proof. |

| DVA s 1(1) “clerk of the court”; s 4A(4)–(11) | `Section4AProcessingFacts.clerkIdentity`, `Section4AClerkContinuityLink`, `Section4ClerkDefinitionLink` and `Section4ANoticeLifecycleClerkDefinitionLink` connect the submission and notice-administration stages. | The exact processing record is shared with the section 4 actor link; the lifecycle and section 4 qualification evidence must match; clerk tokens must be equal. Projection and mismatch-rejection theorems are present. Token equality is not real-world identity authentication. Exact-head CI: [run 51259590363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51259590363) (pending at entry). |

| DVA s 6(2A)(a) | `Section6MandatoryExtensionNoticeFacts` / `Section6MandatoryExtensionClerkDefinitionLink` in `FinalOrders.lean` / `WholeAct.lean`. | Complainant absence triggers extension, return-date extension and complainant notice; respondent notice is additionally required where both parties were absent; prescribed form/manner is required. Qualified-clerk link and positive/negative regressions. Exact-head CI passed: [run 51260201173](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51260201173), code `339e459de8a9ebbe7bc213c1f0046f0ac7317a15`. |

| DVA s 6(2B)(a)–(b) | `Section6DiscretionaryNewDateNoticeFacts` / `Section6DiscretionaryNewDateClerkDefinitionLink` in `FinalOrders.lean` / `WholeAct.lean`. | Optional disposition preserves court discretion; prior evidence is considered when the power is exercised; new-date branch alone requires prescribed notice to both parties by a qualified clerk. Discharge branch creates no fictitious notice. Exact-head Lean CI passed in [run 51378048701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51378048701) for code head 55b1ba173dda7b2d43233b5328dcc182c8ce19aa; pinned toolchain, whitespace, proof-hole, Lake, full build and executable inventory passed. |


**Section 6(6)(a) conditional clerk-qualification correction — 23 December 2026:** the same activation-boundary defect was found in `Section6ClerkForwardingDefinitionLinkedCompliant`: the final-order forwarding duty is conditional on a final order, but clerk qualification had been required unconditionally. The wrapper now requires the final-order administration predicate and activates same-qualified-clerk identity plus immediate forwarding only when `finalOrderIssued` is true. Verification includes a no-final-order/no-clerk case that remains compliant. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


**Verification follow-up — 23 December 2026:** exact-head Lean workflow [51264143412](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51264143412) passed on code head `58d281f2f2c3b2fedbd4b8b16effc9597d7a8fa8`. Whitespace check, proof-hole scan, Lake resolution, full Lean build and executable model inventory all succeeded. This run verifies both the section 10(3) and section 6(6)(a) conditional clerk-qualification corrections and their boundary regressions. Earlier fixture/theorem failures remain documented in the progress history and were corrected before this exact-head pass.

**Clerk identity-correlation audit — 23 December 2026:** source review found six remaining same-clerk fields typed as unconstrained `Prop` in WholeAct.lean: ss 6(6)(a), 6(2A)(a), 6(2B)(b), 8(3), 9(2) and 9(4)(a). Unlike the Section 4A token-equality pattern, these do not expose a checkable correlation between actor records. See `source/clerk-identity-correlation-audit-2026-12-23.md`. This records a formalisation limitation, not a statutory interpretation defect; implementation and CI remain outstanding.


**Clerk identity-correlation implementation — 23 December 2026:** the six proposition-valued same-clerk fields identified in the bounded audit have now been replaced in `WholeAct.lean` by explicit equality checks between qualification-record and action-actor `Nat` tokens. The six paths cover ss 6(6)(a), 6(2A)(a), 6(2B)(b), 8(3), 9(2) and 9(4)(a). Trigger boundaries and the s 9 other-weapon exclusion are preserved. Verification fixtures retain the assistant-clerk route; six mismatch-rejection theorems were added. Code commits: [7b598c7](https://github.com/zharia/legal-za-domestic-violence-act/commit/7b598c743c64d416ea790bb2948378b9f38b7e52), [f27e1ea](https://github.com/zharia/legal-za-domestic-violence-act/commit/f27e1eaba7c6c6b00108b373038d06c8f0a7d8a5), [0d9be86](https://github.com/zharia/legal-za-domestic-violence-act/commit/0d9be86ad9773b05a9feed0022e8b0ed1e0eb970). All three early identity-token CI runs passed the standalone Lake build but failed in the subsequent executable model-inventory step while compiling Verification.lean because fixture fields were misindented. Fixture correction commit `2426ca7a906d08b5693b13f97eeac7f43e090183` passed exact-head workflow [51268163171](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51268163171), including the executable model inventory. Tokens are opaque correlation identifiers, not real-world identity proof. See `source/clerk-identity-correlation-audit-2026-12-23.md` for scope and residual provenance work.

**Record-level clerk identity provenance — 23 December 2026:** action-side tokens now reside in their corresponding operation records, not in the Whole-Act actor-link wrappers: `Section6FinalOrderAdministration.forwardingClerkIdentity`; `Section6MandatoryExtensionNoticeFacts.notificationClerkIdentity`; `Section6DiscretionaryNewDateNoticeFacts.notificationClerkIdentity`; `Section8ReplacementWarrantFacts.issuerClerkIdentity`; `Section9CustodyFacts.referralClerkIdentity`; and `Section9FinalOrderFirearmReview.notifierClerkIdentity`. The Whole-Act links compare these values with the qualification-record token under the existing statutory triggers. Exact-head CI [51269416339](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51269416339) passed all Lean validation and inventory steps on `86753974b412d0dbde7e3027f8e3cfc9396b421d`. Correlation identifiers remain model-level tokens, not proof of real-world identity or appointment.

| s 5(3) / s 5(4) return-date track → s 6(2A) / s 6(2B) | `Section6ReturnDateTrack`; `Section6MandatoryExtensionNoticeCompliant`; `Section6DiscretionaryNewDateNoticeCompliant` | `source/section-6-exact-gazette-collation.md` | `Verification.lean` cross-track negative regressions | The s 6(2A) route requires the s 5(3) interim-order track; s 6(2B) requires the s 5(4) no-interim-order track. Exact-head CI passed in [run 51282263150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282263150) for code head `457e6eb4e41f3109c3c6146b5af68fe3f0428e4f`. |


**Formalisation CI refresh — 23 December 2026:** exact-checkout Lean workflow [51284718619](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51284718619) passed on `ba60e2c7a3b22fad239ec67e06359a38e199de77`. Pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake workspace resolution, full aggregate build and executable model inventory all succeeded. Two non-fatal unused-variable warnings remain at `ClerkDirectives.lean:312` and `Verification.lean:9792`. This confirms build/inventory integrity at that checkout; it is not legal validation or a new statutory-semantic increment. The current audit refresh is `docs/FORMALISATION_AUDIT_2026-12-22.md` (live-state addendum dated 23 December).


## Section 5B service completion → response clock — 23 December 2026

| DVA provision | Source → model | Consumer / regression | Boundary |
|---|---|---|---|
| s 5B(2); s 5B(3)(a)–(b) | Act 14/2021 s 10, GG 45824, printed pp. 34–36; Section5BDirectionServiceCompletion and Section5BDirectionServed in DomesticViolence/Section5BServiceTiming.lean | Section5BServiceLinkedDefaultResponseCompliant, Section5BServiceLinkedExtensionPermitted and Section5BServiceLinkedCancellationPermitted; regressions for direct service, unserved directions, authorised alternative service, missing court satisfaction, incomplete alternative service and prescribed-form affidavit gateway | The response clock is linked to a modelled service-completion event. Ordinary-court-day calculation and factual proof/authentication of service remain external inputs. Base timing predicates remain component abstractions; the new service-linked predicates are the complete linked route. Exact-head CI passed in run [51314594496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51314594496) for documented head `475431e47e4b16b054d8600e7c1d5bb00305bc2a`. |


## Section 5B(11)(a) failure-to-furnish → section 17(3) — 23 December 2026

| DVA provision | Source → model | Consumer / regression | Boundary |
|---|---|---|---|
| ss 5B(3)(a)–(b), 5B(11)(a); s 17(3) | Act 14/2021 s 10, GG 45824, printed pp. 34–38; Section5BFailureToFurnishAssessment / Section5BFailureToFurnishInTime in DomesticViolence/Section5BServiceTiming.lean | Projects to Section17ECSPOffenceFacts / Section17ECSPOffenceCommitted; day-five/day-six and day-ten/day-eleven boundaries, valid/invalid extension, cancellation and furnishing cases | Consumes completed service and explicit cancellation/non-furnishing facts. Ordinary-court-day count and factual findings remain inputs. Initial CI attempt failed on a tuple projection; corrected exact head b6620db6d7dd026efb75788c45def36cf5605041 passed all configured checks, including executable inventory, in run 51315251205. |


## Section 5B(4) provider outcome communication — 23 December 2026

| DVA provision | Source → model | Consumer / regression | Boundary |
|---|---|---|---|
| s 5B(4)(a)–(d) | Act 14/2021 s 10, GG 45824, printed p. 34; Section5BProviderApplicationDecision.providerInformedOfOutcomeInPrescribedManner in ElectronicCommunications.lean | Section5BProviderApplicationDecisionCompliant now requires both prescribed form and prescribed manner; positive projection and negative omission regression in Section5BServiceTiming.lean | Closes only the missing manner limb. Same-direction application/decision correlation remains open. Exact-head code CI passed in [run 51316065504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316065504); documentation-head CI passed in [run 51316208005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316208005). |

## Section 1 peace officer → section 7(2)(a)(ii) personal-property accompaniment condition — 23 December 2026

| DVA anchor | Source → Lean | Regression / evidence boundary |
|---|---|---|
| s 1(1) “peace officer”; s 7(2)(a)(ii) | Act 14 of 2021 s 13(a), GG 45824, printed pp. 44–48; `PeaceOfficerQualification` / `IsDvaPeaceOfficer` in `Definitions.lean`; `Section7PeaceOfficerAccompanimentFacts`, `Section7PeaceOfficerDefinitionLink` and `Section7PeaceOfficerDefinitionLinkedCompliant` in `ProtectionOrders.lean`. | The court's condition is discretionary and subject to reasonable necessity. If imposed, the place and personal-property-collection purpose must be represented; the officer must meet the section 1/CPA qualification and match the identity token on the condition. Regressions reject an unqualified officer, identity mismatch and incomplete condition; no-condition boundary passes. Exact-head CI passed in run 51324490475. |

The link models the officer named by the order condition, not the later factual performance of accompaniment. The s 18B(2)(d)–(e) directive-subject references remain separately bounded by the missing directive corpus; see C5/C7 and the section 1 textual-use inventory.

## Section 1 social worker → section 5(1A)(b) designated investigation actor — 23 December 2026

| DVA anchor | Source → Lean | Regression / evidence boundary |
|---|---|---|
| s 1(1) “social worker”; s 5(1A)(b) | Act 14 of 2021 ss 2 and 9, GG 45824; effective 14 April 2023. `SocialWorkerQualification` / `IsDvaSocialWorker` in `Definitions.lean`; `Section5DesignatedSocialWorkerInvestigationFacts`, `Section5DesignatedSocialWorkerDefinitionLink` and `Section5DesignatedSocialWorkerDefinitionLinkedPermitted` in `InterimOrders.lean`. | The selected person must satisfy both the DVA s 1 registration definition (Social Service Professions Act s 17) and the separate Children's Act s 47 designation. The qualification token must match the person selected for the investigation. Regressions reject missing registration, missing designation and identity mismatch; the no-investigation branch requires neither. Exact-head CI passed in run 51325640047. |

The two external statutory requirements remain evidence inputs; this link does not formalise the Social Service Professions Act or Children's Act generally, and does not prove actual designation or registration. The other textual social-worker uses in ss 2A and 2B are recipient routes and remain separate A5 work.

## Section 1 social worker / SAPS member → sections 2A and 2B report recipients — 23 December 2026

| DVA anchor | Source → Lean | Regression / evidence boundary |
|---|---|---|
| s 1(1) “social worker” / “member of the South African Police Service”; s 2A(2)(a)(ii), s 2B(1), s 2B(2)(c) | Act 14 of 2021 s 4, GG 45824 printed pp. 18 and 20; `ReportRecipientQualification`, `ReportRecipientDefinitionLink`, `Section2ARecipientDefinitionLinkedCompliant`, `Section2BInitialRecipient`, `Section2BInitialRecipientEvidence` and `Section2BRecipientDefinitionLinkedCompliant` in `Reporting.lean`. | Section 2A's individual recipient and s 2B(2)(c)'s prescribed-submission recipient must match a qualified social worker or SAPS member and identity. Section 2B(1) separately permits a social worker or the SAPS institution; only the social-worker branch requires individual qualification. The two s 2B recipient stages are not required to share identity. Tests cover both branches and a combined case with institution-first/member-submission. Exact-head CI passed in run 51331990804. |

The section 2A functionary reporting duty and section 2B residual adult-reporting duty remain distinct. Section 2B models the initial recipient and prescribed-submission recipient separately; the initial institutional SAPS branch is not treated as an individual SAPS member. The linked wrappers add qualification without imposing a same-recipient condition across the two stages. Model identity tokens do not authenticate real-world identity or prove actual registration/membership.

## Section 1 SAPS member → section 8(6) warrant recipient — 23 December 2026

| DVA anchor | Source → Lean | Regression / evidence boundary |
|---|---|---|
| s 1(1) “member of the South African Police Service”; s 8(6) | Act 14 of 2021 s 14(c), GG 45824 printed pp. 48–50; effective 14 April 2023. `SAPSMemberQualification` / `IsDvaSAPSMember` in `Definitions.lean`; `Section8ComplainantInformationFacts`, `Section8SAPSMemberDefinitionLink` and `Section8SAPSMemberDefinitionLinkedCompliant` in `ProtectionOrders.lean`. | Where the warrant is handed to a SAPS member, the qualification must satisfy the section 1/SAPS Act route and match the handover identity. The gate does not depend on whether a simultaneous charge is applicable. Regressions reject unqualified member, identity mismatch and missing identity; the no-handover boundary passes. Exact-head CI passed in run 51328278670. |

The link is confined to the s 8(6) recipient of the warrant. The s 8(4) arrest/notice and s 8(5) harm-assessment actors, s 9 seizure actor and other member-of-SAPS references remain separate A5 consumers.


## Section 1 Minister — ss 5B(9), 9(3)(b)(i) and 19(1) traceability — 23 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “Minister”; s 5B(9) | R.3281, GG 48419 (14 Apr 2023), dated 31 Mar 2023; `Section5BMinisterialTariffDefinitionLink` in `Instruments.lean`. | Qualification, same notice-issuer identity, effective-dated portfolio, Gazette publication, explicit reasonableness input and exact three-event schedule. |
| s 1(1) “Minister”; s 9(3)(b)(i) | R.3283, GG 48419 (14 Apr 2023), dated 31 Mar 2023; `Section9MinisterWeaponValueDefinitionLink` in `Instruments.lean`. | Qualification, same determination-issuer identity, effective-dated portfolio, Gazette publication and R200 determination. Court's below-threshold opinion remains separate. |
| s 1(1) “Minister”; s 19(1) | `Section19MinisterRegulationDefinitionLink` / `Section19MinisterialRegulationMakerFacts` in `Instruments.lean`. | Qualification, same maker identity and effective-dated portfolio apply only if the discretionary power is exercised. Section 19(2) remains separate. |

Exact-head Lean CI passed in run 51329373385 for code head `491ac0224a8f344344ab5e854b145ae12ed5656b`. Identity tokens correlate model records; they do not authenticate a real-world office-holder or prove that a notice/regulation was issued.


## Section 1 SAPS-member definition → section 9(1) mandatory seizure actor — 23 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “member of the South African Police Service”; s 9(1) | Act 14 of 2021 s 15, GG 45824 printed pp. 50 and 52; `Section9SAPSMemberDefinitionLink` in `ProtectionOrders.lean`. | When a seizure order is made, the named member must satisfy `IsDvaSAPSMember` and match the identity recorded on the seizure facts. Positive, unqualified, mismatch, missing-identity and no-order regressions. Existing mandatory seizure trigger and post-seizure custody/forfeiture rules are preserved. Exact-head CI passed in run 51330103939. |

The model identity token does not establish real-world membership or identity. The South African Police Service Act qualification remains an external evidence input.


## Section 1 SAPS-member definition → section 3A(1) warrantless-entry actor — 23 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “member of the South African Police Service”; s 3A(1) | Act 14 of 2021 s 5, GG 45824 printed pp. 34–36; `Section3ASAPSMemberDefinitionLink` in `ArrestAndEntry.lean`. | Warrantless entry requires qualified same-identity member, complete entry gateway and compliant entry procedure. Positive, unqualified, mismatch, missing-identity and non-SAPS regressions. Exact-head CI passed in run 51331689330. |

Identity tokens do not establish actual SAPS membership or identity. The South African Police Service Act qualification remains an external evidence input.


## Section 1 SAPS-member definition → sections 8(4)–(5) and 4A(6)–(7) actors — 23 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “member of the South African Police Service”; ss 8(4)–(5) | Act 14 of 2021 s 14(b), GG 45824 printed pp. 48–50; `Section8BreachSAPSMemberDefinitionLink` in `ProtectionOrders.lean`. | Qualified same-identity actor when breach affidavit is presented; preserves arrest/notice exclusivity and all four factors. Positive arrest/notice, unqualified, mismatch, missing-identity and no-affidavit regressions. Exact-head CI run 51332388061. |
| s 1(1) “member of the South African Police Service”; ss 4A(6)–(7) and 4A(10) | Act 14 of 2021 s 8, GG 45824 printed pp. 38–42; `Section4ASAPSMemberDefinitionLink` and `Section4AExecutionMemberContinuityLink` in `Application.lean`. | Qualified member assigned to monitoring terms; any directed visit/entry must be executed by the same member. Positive, unqualified, mismatch, missing execution identity and no-execution regressions. Monitoring link exact-head CI run 51332682491; continuity exact-head CI run 51336319599. |

Identity tokens are model correlations, not proof of actual SAPS membership or identity. The South African Police Service Act qualification remains an external evidence input.


## Section 1 peace-officer definition → section 3(1)–(3) actors — 23 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “peace officer”; ss 3(1)–(2) | Act 14 of 2021 s 4, GG 45824 printed pp. 32–34; `Section3PeaceOfficerArrestDefinitionLink` in `ArrestAndEntry.lean`. | Either arrest route requires qualification and same-actor identity; positive, unqualified, mismatch and no-arrest regressions. Exact-head CI run 51333904162. |
| s 1(1) “peace officer”; s 3(3) | Existing `Section3AssistanceDefinitionLink` in `WholeAct.lean`. | Non-SAPS responding peace officer qualification, same identity and mismatch rejection; assistance duties remain separate. |

The Criminal Procedure Act s 1 qualification is an external evidence input. No duplicate s 3(3) link was added.


## Section 1 SAPS-member definition → section 18(4)(a)–(b) misconduct subject — 23 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “member of the South African Police Service”; s 18(4)(a)–(b) | Act 14 of 2021 s 23(b) (para (a), effective 14 Apr 2023); Act 1 of 2011 s 36(1) (para (b), effective 1 Apr 2012); `Section18SAPSMemberMisconductDefinitionLink` in `Instruments.lean`. | Reported established failure requires immediate Secretariat notification; alleged failure requires proceedings unless Secretariat directs otherwise. Qualification/same identity required on allegation or report. Positive, unqualified, mismatch, missing-identity, immediate-notice, proceedings, exception and no-allegation regressions. Exact-head CI run 51335217245. |

Sections 18(3) and 18B(2)(d)–(e) are retained as class-level instruction/directive audience uses rather than artificial individual event actors. Operational member tasks are linked to section 1 qualification at their task-specific provisions.


Section 18B(2)(d)–(e) is a class-level directive-content use, not an individual appointment or event actor: the directives must address assistance by SAPS members attending incidents and identify complaint institutions for complaints against SAPS members. `Section18BSceneAssistance` and `Section18BPublicEducation` preserve these subject matters. The section 1 definition is therefore not attached to a fictitious person identity at the directive-content layer. Actual individual members are qualified at the operative event provisions when an identified member acts.


## Section 1 functionary definition → section 4(3) representative applicant — 23 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “functionary”; s 4(3)–(4) | Act 14 of 2021 s 6, GG 45824 printed pp. 34–36; `Section4RepresentativeFunctionaryDefinitionLink` in `WholeAct.lean`, using `FunctionaryQualification` / `IsFunctionary`. | Functionary route requires statutory qualification and same applicant identity; independent material-interest route remains available. Positive, unqualified, mismatch and material-interest-alternative regressions. Exact-head CI run 51337315433. |

The functionary and material-interest eligibility routes remain alternatives; the section 4 consent/exception rules are unchanged. Identity and occupational qualification remain evidence inputs.


## Section 1 functionary definition → Regulations 4(1) Form 2 reporting actor — 23 December 2026

| DVA / instrument anchor | Source-to-model link | Regression / boundary |
|---|---|---|
| DVA s 1(1) “functionary”; GN R.3289 reg 4(1), GG 48428, printed p. 270 | Regulation4FunctionaryReport.functionaryIdentity; Regulation4FunctionaryDefinitionLink and Regulation4FunctionaryDefinitionLinkedCompliant in RegulationSemantics.lean; FunctionaryQualification / IsFunctionary in Definitions.lean. | When the functionary-attributed reasonable-grounds trigger is active, the reporter must satisfy a section 1 qualification and the identity must match the Form 2 reporting record. Qualified, unqualified, mismatch and no-trigger regressions. Exact-head workflow [51338117126](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51338117126) passed the pinned toolchain, whitespace, proof-hole, Lake resolution, full build and executable model inventory. |


## Section 1 functionary definition → section 18B(3) disciplinary subject class — 23 December 2026

| DVA anchor | Source-to-model link | Regression / boundary |
|---|---|---|
| s 1(1) “functionary”; s 18B(3) | Section18BSubject.functionaryNonComplianceDisciplinarySteps in Instruments.lean; section18b_requires_functionary_noncompliance_subject. | The nine-part directive subject register expressly includes disciplinary steps for functionaries who fail to comply with the Act/directives. This is a class-level subject-matter requirement, not an individual misconduct finding. Exact-head CI run 51338783174 passed the full build and executable inventory. Actual directive text and parliamentary-submission evidence remain open under C4/C5. |


## Section 1 weapon definition → section 18(1) weapon-threat aggravator — 23 December 2026

| DVA anchor | Source → Lean | Regression / boundary |
|---|---|---|
| s 1(1) “weapon”; s 18(1) other-offence aggravator | Act 14 of 2021 ss 2 and 23(a), GG 45824 printed pp. 16, 18 and 56–58; `WeaponDefinitionEvidence` / `IsDvaWeapon` in `Definitions.lean`; `Section18AggravatingFacts.WeaponThreatDefinitionLinked` and `WeaponThreatEvidenceQualified` in `Prosecution.lean`. | Six FCA categories require external FCA s 1 classification; residual-object category requires the DVA likelihood condition. Weapon-threat assertion and optional evidence must correspond. Missing evidence, contradictory assertion, invalid FCA qualification and residual-object likelihood regressions; s 17(1)(a) branch remains independent. Exact-head CI run 51339565025. |

The FCA itself is not modelled. The six-category classification, actual weapon identity and threat facts remain evidence inputs.


## Section 1 “related person” → section 18(1) aggravated target traceability — 23 December 2026

DVA s 18(1), as amended by Act 14 of 2021 s 23(a), identifies the complainant or a related person as the target of grievous bodily harm, a dangerous wound or a weapon threat. The section 1 “related person” definition is now consumed directly by the s 18(1) model. `Section18AggravatingFacts` separates complainant-targeted facts from typed related-person evidence for all three aggravating routes. `Section18ProtectedProsecution.RelatedPersonTargetsQualified` requires the related person's evidence to identify the same complainant as the prosecution record and satisfy `IsRelatedPersonByStatutoryDefinition`. Regressions accept the family-member route and reject a target with no statutory route or a relationship tied to a different complainant. The complainant-only weapon route and independent s 17(1)(a) route remain intact. Source: `source/section-18-exact-gazette-collation.md`; section 1 definition source: `source/section-1-related-person-definition-audit.md`. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## Section 1 complainant / child → section 4(1)(a) applicant traceability — 23 December 2026

Source: DVA s 1(1), “complainant” and “child”; s 4(1)(a), as substituted by Act 14 of 2021 s 7, GG 45824, printed pp. 22–24; commencement 14 April 2023 under Proclamation R.117/2023.

Model: ComplainantDefinitionAssessment.Qualifies now requires the applicant either to be the principal complainant or to be a child in that person's care who is under eighteen. In both cases, the principal complainant must satisfy the domestic-relationship and subjected/allegedly-subjected limbs. The shared IsChild predicate is located in Model.lean so this definition can consume it without a dependency cycle. Section4ComplainantDefinitionLinkedCompliant connects the identified s 4(1) applicant to the assessed complainant identity and retains the ordinary s 4(1) application conditions.

Regressions: principal complainant accepted; 17-year-old child in care accepted; mismatched applicant identity rejected; 18-year-old care-dependent rejected; child-in-care route rejected when the principal complainant lacks the required domestic-violence status. Evidence of age, care, identity and the underlying allegation remains an input, not a fact proved by Lean. Exact-head CI passed in [run 51354414540](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354414540) for code head `b55dd85c8074430a0b5010a9c43a9c48e9d9cfb8` (pinned Lean 4.19.0, full 74-target build and executable inventory).


## Section 1 “child” → section 4(4) independent application capacity — 23 December 2026

Source: DVA s 1(1), “child”; s 4(4), as substituted by Act 14 of 2021 s 7, GG 45824, printed pp. 22–24; effective 14 April 2023 under Proclamation R.117/2023.

Section4ChildApplicationCapacityAvailable consumes the shared IsChild under-eighteen predicate and permits either the child personally or another person acting on the child's behalf. It does not impose parental, guardian or other-person consent/assistance as a precondition. It is separate from s 4(1)(a)'s complainant-applicant definition link and s 4(3)'s representative-applicant eligibility. Regressions accept a 17-year-old child and a person acting on behalf of a child, and reject age 18 and an unrelated adult who is not acting on behalf of the child. This is an applicant-capacity predicate only, not a complete s 4 application or order-entitlement model. Exact-head Lean CI passed in [run 51354970097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354970097) for code head `04df62a5ab808621a7ee9e07f18f90ce2d430a25` (pinned Lean 4.19.0, full 74-target build and executable inventory).


## Section 1 weapon definition → section 9 custody traceability — 23 December 2026

The two limbs of the s 1(1) “weapon” definition are now connected to their exact statutory consumers in ss 9(2)–(3). `Section9CustodyClassForWeapon` maps the six FCA-referenced paragraph (a) categories to the paragraph (a) SAPS-retention/evidentiary-referral route and the residual-object paragraph (b) category to the distinct marking/court-period custody route. `Section9WeaponDefinitionLink` requires a qualifying definition assessment, matching item identity and the corresponding custody class. Regressions cover both positive routes, all seven constructor mappings, an invalid FCA qualification, an identity mismatch and an incorrect custody class. Source: `source/section-1-weapon-definition-section-9-consumer-link.md`. This is a narrow A5 definition-to-use increment; it does not formalise FCA law generally or close A5. Exact-head Lean CI passed in [run 51359391528](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51359391528) for regression commit `740fe15b37cf8b8bde154da9e3bf03579b4a4d96`, including pinned Lean 4.19.0 installation, whitespace and proof-hole checks, the full formalisation build and executable model inventory.


## Section 1 communication definitions → section 7(1)(gA) traceability — 23 December 2026

The s 7(1)(gA) communication prohibition now consumes the two distinct s 1 object definitions through `Section7CommunicationDefinitionLink`. Its evidence sum distinguishes an electronic communication (which must satisfy `IsDvaElectronicCommunication`) from a general non-electronic communication (which must satisfy `IsDvaCommunication`, including the express electronic exclusion). The link requires the object to be specified in the protection order and requires the order/evidence identity tokens to match. Regressions accept both branches and reject an unspecified object, identity mismatch, electronic object misclassified as general communication, and evidence attached to a different s 7 prohibition. Source: `source/section-1-communication-definition-section-7-consumer-link.md`; primary anchors Act 14 of 2021 ss 2 and 13(a), GG 45824, printed pp. 6–8 and 44–46, effective 14 April 2023. This is a narrow A5 definition-to-use increment; it does not formalise the ECA or decide the merits of an order. Exact-head Lean CI passed in [run 51367606350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51367606350) for regression commit `05792992103152b655c55ac837314307dd71b885`. Pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed.


## Section 1 medical-practitioner definition → sections 2A(2) and 4(3) functionary routes — 23 December 2026

DVA s 1(1) defines “medical practitioner” by registration under the Health Professions Act 1974. The typed `MedicalPractitionerQualification` / `IsDvaMedicalPractitioner` predicate is now required whenever the medical-practitioner route is asserted within `FunctionaryQualification`. `Section2AFunctionaryMedicalPractitionerDefinitionLink` preserves this at the section 2A reporter consumer; `Section4RepresentativeMedicalPractitionerDefinitionLink` preserves it at the s 4(3) functionary representative consumer. The material-interest alternative and all other functionary routes remain independent. Regressions reject an unsupported unregistered medical-practitioner route and project the registration condition from both consumers. Source: `source/section-1-medical-practitioner-functionary-consumer-link.md`; enacted definition: Act 14 of 2021 s 2, GG 45824 printed p. 14, effective 14 April 2023. Exact-head CI passed for corrected code head `4149c0e8eea8491f93d6d745e4d88a77c5005f8d` in [run 51371084253](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371084253), including pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full build and executable model inventory. The initial run 51370672968 caught a namespace-placement error in the appended regressions; this was corrected before the passing run. This closes only the identified medical-practitioner route gap; it does not formalise the Health Professions Act generally or close A5.


## Section 1 social-worker definition → sections 2A(2) and 4(3) functionary routes — 23 December 2026

DVA s 1(1) defines a social worker by registration under s 17 of the Social Service Professions Act 1978. The existing typed `SocialWorkerQualification` / `IsDvaSocialWorker` predicate is now required whenever the social-worker branch of `FunctionaryQualification` is asserted. `Section2AFunctionarySocialWorkerDefinitionLink` carries that condition into the s 2A reporter consumer; `Section4RepresentativeSocialWorkerDefinitionLink` carries it into the s 4(3) functionary representative consumer. The separate s 4(3) material-interest alternative and other functionary routes remain independent. Regressions reject an asserted but unregistered social-worker route and project registration through both consumers. Source: `source/section-1-social-worker-functionary-consumer-link.md`; exact wording record: `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`. Exact-head CI passed in [run 51371759766](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371759766) for code head `ec2764228e05c3aea83db557c8242898647a89d1`, including pinned Lean 4.19.0, whitespace/proof-hole checks, Lake resolution, full build and executable model inventory.


## Section 1 educator definition → sections 2A(2) and 4(3) functionary routes — 23 December 2026

The DVA educator definition is represented by `EducatorQualification` / `IsDvaEducator`, preserving the qualifying institution classes and educational activities. That typed definition is now required whenever the educator branch of `FunctionaryQualification` is asserted. `Section2AFunctionaryEducatorDefinitionLink` carries the condition through the s 2A reporter consumer; `Section4RepresentativeEducatorDefinitionLink` carries it through the s 4(3) functionary representative consumer. The s 4(3) material-interest alternative and other functionary routes remain independent. Regressions reject an asserted educator route without a qualifying educational activity and project the definition through both consumers. Source: `source/section-1-educator-functionary-consumer-link.md`; underlying definition audit: `source/section-1-educator-electronic-communications-audit.md`. Exact-head CI passed in [run 51372258609](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372258609) for code head `d1fad4796ff381c25c55c4a8ea4fc7699c0166c4`, including pinned Lean 4.19.0, whitespace/proof-hole checks, Lake resolution, full build and executable model inventory.


## Section 1 care-giver definition → sections 2A(2) and 4(3) functionary routes — 23 December 2026

The care-giver definition is now carried by typed `CareGiverQualification` / `IsDvaCareGiver`, reusing `IsCareGiver` so the strict over-eighteen threshold and alternative daily-needs/substantial-contact limbs remain authoritative. `FunctionaryCareGiverRouteCoherent` requires that qualification whenever the care-giver branch of `FunctionaryQualification` is asserted. `Section2AFunctionaryCareGiverDefinitionLink` and `Section4RepresentativeCareGiverDefinitionLink` carry the condition through the s 2A reporter and s 4(3) representative consumers. Other functionary routes and the s 4(3) material-interest alternative remain independent. Regressions cover the positive alternative-contact route, age-18 rejection and both consumer projections. Source: `source/section-1-care-giver-functionary-consumer-link.md`; semantic source: `source/section-1-child-and-caregiver-definitions.md`. Exact-head CI passed in [run 51372834955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372834955) for code head `8b6c17f351b38eacceb480e3088dd51f77a3ca70`, including pinned Lean 4.19.0, whitespace/proof-hole checks, Lake resolution, full build and executable model inventory.


## Canonical section 1 functionary routes — typed evidence enforced by IsFunctionary — 23 December 2026

Adversarial review found that the first medical-practitioner, social-worker, educator and care-giver consumer wrappers were optional: the original `IsFunctionary` predicate still accepted those four route flags as bare propositions. The canonical model has now been corrected. `FunctionaryQualification` carries optional typed evidence for all four routes, and `IsFunctionary` requires the asserted route flag, a matching embedded evidence value and satisfaction of the corresponding s 1 predicate. The existing section 2A, section 4(3) and regulation 4 consumers therefore cannot bypass the typed qualification by using their original generic link. Route-specific wrappers additionally require equality with the embedded evidence. Four explicit negative regressions reject each bare route flag without typed evidence. The NHA / DG Health, public-health-employment / DG Health and Ministerial Gazette routes remain separate. Source: `source/section-1-functionary-canonical-typed-route-evidence.md`. Exact-head CI passed in [run 51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843) for code head `16c27471103dae5d06d6c647de7bb99a224b1ca3`, including pinned Lean 4.19.0, whitespace and proof-hole checks, Lake resolution, full build and executable model inventory. This closes the canonical direct-route bypass only; A5 remains partial.


### Section 1 emergency monetary relief → section 7(4)

| DVA source | Lean consumer | Source record | Verification |
|---|---|---|---|
| s 1(1), “emergency monetary relief”; s 7(4) | EmergencyMonetaryReliefKind, QualifiesAsEmergencyMonetaryRelief, Section7EmergencyReliefDefinitionLink and Section7EmergencyReliefDefinitionLinkedCompliant in Definitions.lean / ProtectionOrders.lean | source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md; source/section-7-exact-gazette-collation.md | Both compensation and maintenance branches are accepted only when ordered relief satisfies the defined qualification; missing/invalid category evidence is rejected; no-order discretion remains. Exact-head CI passed in [run 51384355264](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51384355264) for `a83c616cb154d3ae1ca37b556475b00e094f8ef1`. |

The link preserves s 7(4)'s independent financial-needs/resources consideration and civil-judgment effect conditions. It does not determine quantum or prove the underlying monetary loss, care relationship, duty of care or pending maintenance proceedings.


### Section 1 child definition → section 7(5)(c) address-protection link

| DVA source | Lean consumer | Source record | Verification |
|---|---|---|---|
| s 1(1), “child”; s 7(5)(a)–(c) | IsChild; Section7AddressProtectionDefinitionLink; Section7AddressProtectionDefinitionLinkedCompliant in Model.lean / ProtectionOrders.lean | source/section-1-child-definition-section-7-address-protection-link.md; source/section-7-exact-gazette-collation.md | Requires under-eighteen typed age and same protected-subject correlation when the child route is asserted; preserves all existing s 7(5) safeguards. Exact-head CI pending. |


### Section 1 related person → section 7(5) address-protection link

| DVA source | Lean consumer | Source record | Verification |
|---|---|---|---|
| s 1(1), "related person"; s 7(5)(a)–(c) | RelatedPersonDefinitionEvidence; IsRelatedPersonByStatutoryDefinition; Section7RelatedPersonAddressProtectionDefinitionLink / Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant in Definitions.lean / ProtectionOrders.lean | source/section-1-related-person-definition-section-7-address-protection-link.md; source/section-7-exact-gazette-collation.md | Requires definition evidence for the same complainant/address-subject pair; complainant route has its own identity boundary; composes with child-age link. Exact-head CI passed in [run 51381773487](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51381773487) for `c44ec080f12dcfc21c2a6bcf2ee4ea6a97c3b1f9`. |

The close-relationship alternative deliberately has no shared-residence condition. The family, household and judicial-evaluation facts remain evidence inputs; identity values are model correlation tokens.


### Section 1 related person → section 9(1) seizure grounds

| DVA source | Lean consumer | Source record | Verification |
|---|---|---|---|
| s 1(1), "related person"; s 9(1)(a)–(b) | Section9RelatedPersonSeizureDefinitionLink / Section9RelatedPersonSeizureDefinitionLinkedCompliant in ProtectionOrders.lean | source/section-1-related-person-definition-section-9-seizure-link.md; source/section-9-exact-gazette-collation.md | Separate typed target evidence for threat and best-interests branches; exact complainant linkage; other target categories remain independent. Exact-head CI passed in [run 51382450022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51382450022) for `1a46510fc3649ffbe533904eeb97f596ba039a4f`. |

The close-relationship route deliberately does not require shared residence. The two s 9(1) related-person branches may identify different persons.


### Section 1 related person → section 8(5)(a), (d) assessment factors

| DVA source | Lean consumer | Source record | Verification |
|---|---|---|---|
| s 1(1), "related person"; s 8(5)(a), (d) | Section8BreachSAPSMemberDefinitionLink and Section8RelatedPersonEvidenceMatchesComplainant in ProtectionOrders.lean | source/section-1-related-person-definition-section-8-breach-assessment-link.md; source/section-8-exact-gazette-collation.md | Separate typed targets for related-person risk and prior harm; same-complainant qualification; complainant-only branch retained. Exact-head CI pending. |


### Section 1 related person → section 1 harassment and related-person abuse

| DVA source | Lean consumer | Source record | Verification |
|---|---|---|---|
| DVA s 1(1), "related person abuse" | Act 14/2021 s 2; DVA related-person definition | `DVASection1RelatedPersonAbuseRoute`; `DVASection1RelatedPersonAbuseFacts`; `DVASection1RelatedPersonAbuseQualifies` in `DVAActOnly/RelatedPersonAbuse.lean` | Four routes; threats and completed acts distinguished; physical-violence/property-damage alternatives disjunctive; common complainant-harm condition; same-complainant/same-related-person and actor/respondent identity links. Exact-head full CI [52169554951](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52169554951) passed. | `source/dva-section1-related-person-abuse-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-related-person-abuse-2026-12-27.md` |


The s 1 "related person" definition now has verified consumer links in s 1 harassment/related-person abuse, s 7(5), s 8(5)(a)/(d), s 9(1)(a)/(b) and s 18(1). These links are bounded to the cited operative routes; they do not close the full 52-term reconciliation or external-definition effective-date work.


## Section 2B(4) / section 17(4) exact offence link — 23 December 2026

The previous s 17(4) model accepted disconnected `section2BTriggerApplies` and `reportOmitted` propositions. It now stores the complete `Section2BReportFacts` and defines `Section17AdultReportingOffenceCommitted` as the existing `Section2BFailureOffence`. Proofs establish definitional identity and projection; regressions reject absence of the epistemic trigger and a report made as soon as possible. The three-month/fine/both penalty profile remains separate from the offence predicate. See `source/section-2b-17-4-offence-link.md`. Exact-head CI is pending.


## B2 ActRule mapping status — 23 December 2026

The 93-rule catalogue has been rebuilt from the exact Lean `wholeActRules` inventory. AR-001–AR-074 now have declaration/proof mappings; AR-004 and AR-006 remain partial, AR-075–AR-093 remain unassessed, and the exact B1 source-unit join remains open. The AR-048/049 ordinal correction restores s 6A to the right positions. See `source/b2-actrule-93-row-crosswalk-2026-12-23.md`.


## Sections 18(3)–(5) and 18A — exact Lean links

New models now cover s 18(3) national instructions/member compliance; s 18(4) misconduct, immediate Secretariat notice and disciplinary action; s 18(5) Parliament submissions and six-monthly reports; and s 18A(1)–(4) clerk-directive issuance, Gazette publication, prior Parliamentary submission, disciplinary content and like-manner amendment/withdrawal. Exact-head CI passed in runs 51402859086 and 51403008586. The concrete R.3282 directive remains separately evidenced. See the two source formalisation notes.


## B2 declaration-level map — all 93 ActRules

Every `wholeActRules` entry now has a candidate Lean declaration/proof mapping. AR-004 and AR-006 remain partial due to the missing same-report/actor link in the generic reporting-protection model. The exact B1 source-unit join and unit-by-unit legal-effect reconciliation remain open. The new s 18(3)–(5) and s 18A code models passed exact-head CI in runs 51402859086 and 51403008586. See the B2 crosswalk.


| s 13(1)(b) | DVA s 1(1) “residence” and s 13(1)(b), substituted by Act 14/2021 s 19 | `Section13SharedResidenceDefinitionLink` / `Section13SharedResidenceDefinitionLinkedCompliant` binds a qualifying `IsDvaResidence` to the same complainant/respondent and the two separate personal-hand-service branches. | Positive same-party case; wrong-respondent rejection; no-shared-residence boundary. Exact-head CI [51415179515](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51415179515). | Bounded definition/consumer join complete; packet schema and service execution remain separate. |

| s 13(1)(c) | DVA s 13(1)(c), substituted by Act 14/2021 s 19 | `Section13AlternativeServiceJudicialLink` composes the statutory alternative-order gateway with a supported assessment made by the court itself. | Positive supported court finding; wrong decision-maker and unsupported-basis rejection; no-order boundary. Exact-head CI [51416606028](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416606028). | Bounded judicial gateway complete; actual service-attempt evidence and execution remain external facts. |

| s 15(2) respondent identity | DVA s 15(2), substituted by Act 14/2021 s 20 | `Section15MandatoryCostsRespondentLink` binds the mandatory costs-order recipient to the respondent named in the final protection order. | Positive same-respondent; wrong-respondent and missing-identity rejection. Exact-head CI [51417201081](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51417201081). | Bounded recipient-identity join complete; cost quantification and upstream s 5B cost-generation evidence remain separate. |


**Section 15(2) cross-reference anomaly:** s 15(2)(c) refers to providing information under s 5B(6), while s 15(2)(d) refers to removal/disabling under s 5B(7). The enacted s 5B(6) is the removal/disabling order and s 5B(7) is respondent notification. The mismatch is preserved as U-076; the model's field names retain literal enacted references and do not silently transpose them. See source/section-15-exact-gazette-collation.md.

| s 10(1)–(2) applicant role | DVA s 10(1)–(2), Act 14/2021 s 16 | `Section10ApplicationMeritsLink` binds the complainant/respondent applicant recorded on the written application to the role used by the merits assessment; the complainant-only free-and-voluntary proviso cannot be switched off or incorrectly imposed. | Positive complainant and respondent routes; mismatched role rejection. Exact-head CI [51418944812](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51418944812). | Bounded role-consistency join complete; prescribed Form 25 and proof-of-service remain separate. |

| s 1(1) “court”; s 12(1) | DVA s 1(1) definition and s 12(1), Act 14/2021 s 18 | `CourtQualification` / `IsDvaCourt` and `Section12CourtDefinitionLink` require a qualifying Magistrates' Court for the same district used in the territorial-jurisdiction test. | Positive same-district; wrong-district and non-Magistrates' Court rejection; cause-of-action alternative preserved. Exact-head CI [51420705037](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51420705037). | Section 12 consumer linked; other judicial-power consumers remain open under A5. |

| s 1(1) “court”; s 11(2)(b) | DVA s 1(1) definition and s 11(2)(b), Act 14/2021 s 17 | `Section11CourtRestrictionDefinitionLink` requires the discretionary additional-publication direction to be made by a Magistrates' Court satisfying `IsDvaCourt`, and only in the interests of justice. | Positive; missing interests-of-justice rejection; non-Magistrates' Court rejection; no-direction boundary. Exact-head CI [51421322164](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51421322164). | s 11(2)(b) consumer linked; broader court-term consumer audit remains open. |

| s 1(1) “court”; s 13(1)(c) | DVA s 1(1) definition and s 13(1)(c) | `Section13AlternativeServiceJudicialLink` requires an alternative-service order to rest on a supported court finding and a decision-maker satisfying `IsDvaCourt`. | Positive; wrong decision-maker, unsupported evidence and non-Magistrates' Court rejection; no-order boundary. Exact-head CI [51422529786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51422529786). | Bounded s 13(1)(c) consumer complete; other court uses remain open. |


## DVA section 10 — B1 source hierarchy reconciliation (24 December 2026)

| Source unit | Primary source / version | Lean correspondence | Status |
|---|---|---|---|
| s 10(1)(a) | Act 14/2021 s 16, GG 45824 p. 52; effective 14 Apr 2023 | `Section10ApplicationFacts`, `Section10ApplicationOrderIdentityLink` | B1 hierarchy reconciled; B2 partial |
| s 10(1)(b) | Act 14/2021 s 16, GG 45824 p. 52; effective 14 Apr 2023 | `Section10OppositionFacts`, `Section10VersionedOppositionFacts` | B1 hierarchy reconciled; B2 partial |
| s 10(2)(a)–(c) | Act 14/2021 s 16, GG 45824 p. 52; effective 14 Apr 2023 | `Section10VersionedMeritsFacts`, `Section10VersionedOrderPermitted`, `Section10ApplicationMeritsLink` | Three cumulative limbs mapped; B2 partial |
| s 10(3) | Original Act 116/1998, GG 19537 p. 16; retained by Act 14/2021 s 16 | `Section10OutcomeAdministration`, `Section10OutcomeNoticeRecipientLink` | Retained-source hierarchy reconciled; B2 partial |

The B1 ledger records the eight labelled source units and their parent-child structure. The comparison-text line numbers in the stable B1 IDs are navigation locators only; the Gazette folios above are the primary-source locators. Full source/version disposition: `source/b1-primary-source-reconciliation-section-10-2026-12-24.md`. This mapping does not certify complete semantic coverage or independent legal review.


## Section 1 weapon definition → section 7(2)(a)(i) seizure condition — 24 December 2026

| DVA source | Lean consumer | Source record | Verification |
|---|---|---|---|
| s 1(1) “weapon”; s 7(2)(a)(i); s 9 | `Section7WeaponSeizureConditionFacts`, `Section7WeaponDefinitionLink`, `Section7WeaponDefinitionLinkedCompliant` in `ProtectionOrders.lean` | `source/section-1-weapon-definition-section-7-seizure-condition-link-2026-12-24.md`; Act 14/2021 ss 2 and 13(a), GG 45824 pp. 16 and 44–48; effective 14 Apr 2023 | Both s 1 limbs; reasonable-necessity and respondent possession/control gates; same respondent and item identity; no-condition boundary. Negative cases reject missing FCA qualification, absent possession/control, respondent/item mismatch and unreasonable condition. Exact-head full CI [51624614987](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51624614987) passed for code head `d5d58a7a91e0bcae77bdea579c082637c1328d98`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. |

The s 7 condition is a prospective judicial order, not evidence of completed seizure. Actual seizure and the distinct s 9(1)–(3) custody process remain separate legal events.


## Court definition → section 4(1) application consumer

| DVA source | Lean consumer | Source record | Verification | Residual boundary |
|---|---|---|---|---|
| s 1(1) “court”; s 4(1)(a), (b)(i) | DVA s 1 current definition; Act 14/2021 ss 2 and 7, GG 45824 pp. 6, 22–24; effective 14 Apr 2023 | `Section4CourtDefinitionLink` / `Section4CourtDefinitionLinkedPermitted` in `Application.lean` | Positive same court/same district; negative non-Magistrates' Court, court identity mismatch, district mismatch and missing jurisdiction. Source note `source/section-1-court-definition-section-4-application-link-2026-12-24.md`. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. | The DVA court class is connected to the s 4 application recipient; the separate territorial-jurisdiction assessment remains an explicit input. Other court consumers remain open. |


## Court definition → section 5(1)–(2) interim-order process — 24 December 2026

| DVA source | Lean consumer | Source record | Verification / boundary |
|---|---|---|---|
| s 1(1) “court”; s 5(1)–(2) | `Section5CourtDefinitionLink`, `Section5CourtDefinitionLinkedConsiderationCompliant`, `Section5CourtDefinitionLinkedInterimOrderMustIssue` in `DomesticViolence/InterimOrders.lean` | Act 14/2021 ss 2 and 9, GG 45824 pp. 6, 28–30; effective 14 Apr 2023; `source/section-1-court-definition-section-5-interim-process-link-2026-12-24.md` | Positive qualified-court and linked s 5(1) consideration cases; negative non-Magistrates’ Court, decision identity mismatch, non-district court and outside-Magistrates’ Courts Act cases. Existing s 5(2) three-findings threshold is preserved. Correlation tokens do not authenticate the court or establish territorial jurisdiction. |


## Court definition → section 5A(1)–(2)(b) witness powers — 24 December 2026

| DVA source | Lean consumer | Source record | Verification / boundary |
|---|---|---|---|
| s 1(1) “court”; s 5A(1), s 5A(2)(b), read with s 5A(3) | `Section5ACourtDefinitionLink`, `Section5ASubpoenaCourtLinkedPermitted`, `Section5AWitnessWarningCourtDefinitionCompliant` in `DomesticViolence/InterimOrders.lean` | Act 14/2021 s 10, GG 45824 p. 32; effective 14 Apr 2023; `source/section-1-court-definition-section-5a-witness-powers-link-2026-12-24.md` | Positive subpoena and warning cases; negative non-Magistrates’ Court, identity mismatch, non-district, outside-Act court, absent attendance and subpoenaed-person warning; no-subpoena/no-warning boundaries. Existing subpoena conditions preserved. s 5A(3) warning-to-offence person-identity join remains open. |


## Section 5B court-definition traceability — 24 December 2026

DVA s 1 “court” is now linked to both judicial powers in s 5B(1): adjournment under paragraph (a) and the provider direction under paragraph (b). `Section5BCourtDefinitionLink` binds the proceedings court, decision-making court and qualification record to the same `IsDvaCourt` instance. The adjournment and direction remain distinct powers but share all three statutory gateway facts: a s 4 application, an electronic communication used to commit domestic violence, and necessity to determine whether the respondent disclosed it. The direction additionally retains the provider-belief condition. Regressions cover valid exercise, non-qualifying court, identity mismatch and the no-adjournment boundary. Source: `source/section-1-court-definition-section-5b-judicial-powers-link-2026-12-24.md`. This is a narrow consumer link, not complete s 5B or A5 closure.


## Section 18B — B1 source hierarchy and existing semantic anchors (24 December 2026)

| Provision/source unit | Primary source/version | B1 hierarchy/legal effect | Existing Lean correspondence | Acceptance boundary |
|---|---|---|---|---|
| s 18B heading | Act 14/2021 s 24, GG 45824, folios 58–60; effective 14 Apr 2023 | Inserted component heading only | — | Navigation only; no independent rule. |
| s 18B(1), (a)–(b) | Same | Five-DG mandatory framework; seven Cabinet consultations; three additional office consultations; Gazette publication and purpose gateway | `Section18BJointIssuanceIdentityLink`, `Section18BConsultationIdentityLink`, `Section18BInstrumentLifecycleEstablished` | B1 source hierarchy reconciled; actual issuance/consultation/publication/submission evidence remains U-003. |
| s 18B(2), (a)–(h) | Same | Mandatory, non-exhaustive eight-part minimum content | `Section18BOperationalContentComplete` and the vulnerable-services, adult-services, scene-assistance, public-education, shelter-governance and risk-assessment predicates | B1 classification complete for these units; B2 adversarial semantic assessment remains open. |
| s 18B(3) | Same | Mandatory disciplinary-content safeguard | `Section18BDisciplineComplete` | Does not prove any actual directive contains the safeguard. |
| s 18B(4) | Same | Mandatory prior Parliamentary submission before effect | `Section18BInstrumentLifecycleEstablished` / `Section18BFullDirectiveCompliant` | Distinct from s 19A's 12-month deadline and failure-reporting rules. |

Source record: `source/b1-primary-source-reconciliation-section-18b-2026-12-24.md`. The older locator-ledger IDs are retained as extraction snapshots and are not interchangeable with the current canonical nested-register IDs. The plural statutory subject does not by itself settle whether compliance is evidenced by one combined Gazette notice or multiple coordinated instruments; the shared directive-set identity in the existing model remains a model-level assumption, not a B1 conclusion. No Lean code changed and no CI was run in this source-only increment.


## Sections 19 and 19A — B1 source hierarchy and existing model anchors (24 December 2026)

| Provision/source unit | Primary source/version | B1 hierarchy/legal effect | Existing Lean correspondence | Acceptance boundary |
|---|---|---|---|---|
| s 19 | Act 14/2021 s 25, GG 45824, folios 60–62; whole-section substitution effective 14 Apr 2023 | Permissive regulation-making power across the enumerated subjects; separate mandatory/conditional controls in subsection (2) | `Section19RegulationMatter`, `Section19MinisterialRegulationMakerFacts`, `Section19MinisterRegulationDefinitionLink` | Subject and Minister identity anchors exist; the full s 19(2) submission, finance-consultation and delegated offence semantics remain B2 gaps. |
| s 19A(1) | Act 14/2021 s 26; insertion effective on publication 28 Jan 2022 | Separate directive submission, failure/reasons reporting and late-validity saving track; 12 months run from assent 25 Jan 2022 | `Section19AComplianceFacts`, `Section19AFailureReportFacts`, `Section19AInitialFailureReportCompliant`, `Section19AContinuingReportsCompliant`, `Section19ALateInstrumentValidityPreserved` | Actual directive submissions, reports and Parliament-determined later intervals remain unverified. |
| s 19A(2) | Same | Separate scope-conditioned implementation-regulation submission, failure/reasons reporting and late-validity saving track | `Section19ARegulationScopeFacts`, `Section19ARegulationDutySatisfied`, `Section19ARegulationReportingDefinitionLink` | Actual qualifying regulations, Ministerial reports and intervals remain unverified. |

Source record: `source/b1-primary-source-reconciliation-sections-19-and-19a-2026-12-24.md`. The s 19A assent-based 12-month submission/reporting framework is not collapsed into s 19's 14 April 2023 commencement or its pre-Gazette submission rule. The s 19A late-validity savings are not treated as deleting s 19(2)(a) or the s 18A/s 18B prior-effect conditions. Existing Lean anchors are candidate correspondences, not B2 closure. No Lean code changed and no CI was run in this source-only increment.


## Section 20 and Schedule — B1 source hierarchy and DVA interface anchors (24 December 2026)

| Source unit | Primary source/version | B1 hierarchy/legal effect | Existing Lean correspondence | Acceptance boundary |
|---|---|---|---|---|
| Current s 20 operative sentence | Act 14/2021 s 27, GG 45824, printed folio 64; effective 14 Apr 2023 | Operative cross-reference incorporating the Schedule amendments; original s 20 CPA amendment is superseded historical text | Schedule DVA interface; no standalone new predicate claimed | Source hierarchy closed for the current sentence; historical original s 20 kept distinct. |
| Schedule row 1 / CPA s 40(1)(q) | Act 14/2021 s 27 and Schedule, printed folio 66 | Parent enactment row plus paragraph substitution creating the DVA-related reasonable-suspicion arrest ground | `ScheduleCPASection40Facts`, `ScheduleCPASection40Ground` | DVA Schedule interface only; full CPA regime and current history remain outside scope. |
| Schedule row 2 / FCA Schedule 2 Item 7(e) | Same | Parent enactment row plus offence-category cross-reference substitution | `ScheduleFirearmsOffenceBasis`, `ScheduleFirearmsUnfitnessEnquiryFacts`, `ScheduleFirearmsUnfitnessEnquiryGround` | DVA Schedule interface only; full FCA licensing/unfitness regime remains outside scope. |
| Schedule row 3 / PHA ss 1(2), 10(5)(a) | Same | One parent row with two sibling amendment units; s 10(5)(a) has two nested protected outcomes | `ScheduleProtectionFromHarassmentSection1Facts`, `ScheduleProtectionFromHarassmentSection10Facts` | DVA Schedule interface only; full PHA procedure remains outside scope. |
| Schedule row 4 / SCA s 47(1) | Same | Parent enactment row plus procedural exception/consent safeguard substitution | `ScheduleSuperiorCourtsActSection47Facts`, `ScheduleSuperiorCourtsActSection47Compliant` | DVA Schedule interface only; full SCA procedure remains outside scope. |

Source record: `source/b1-primary-source-reconciliation-section-20-and-schedule-2026-12-24.md`. Four Schedule parent groups and five operative amendments are distinguished; the PHA (i)/(ii) outcomes are not miscounted as extra Schedule amendment operations. Existing printed p. 66 image evidence confirms CPA target (q), resolving OCR (g). No Lean code changed and no CI was run in this source-only increment.


## Sections 21 and 22 — B1 source hierarchy and interpretation boundary (24 December 2026)

| Source unit | Primary source/version | B1 hierarchy/legal effect | Existing Lean correspondence | Acceptance boundary |
|---|---|---|---|---|
| s 21(1) | Original Act 116/1998, GG 19537, printed folio 20; no amendment in bounded five-Act corpus | Express partial repeal of PFVA ss 1, 2, 3, 6 and 7 | `section21RepealedProvisions` and exact-five/distinctness proofs | Does not repeal the whole PFVA. |
| s 21(2) | Same | Deeming/savings rule for three matter classes: applications made, proceedings instituted and interdicts granted under the repealed provisions | `Section21SavedMatter`, `Section21TransitionSavingsFacts`, `Section21TransitionSavingsRule` | U-081: current model adds pending-at-commencement as a condition not expressly stated in the text; legal interpretation required. |
| s 22 short-title clause | Same | Statutory short-title designation | `TransitionAndCommencement` | Split from same sentence by legal effect; no separate event implied. |
| s 22 commencement clause | Same; actual date fixed by Proclamation R.97 | Proclamation-based commencement mechanism | `TransitionAndCommencement`, `AmendmentChronology` | Actual commencement 15 Dec 1999 is source-evidenced by Proclamation R.97. |

Source record: `source/b1-primary-source-reconciliation-sections-21-and-22-2026-12-24.md`. The two s 22 units share one Gazette source line because the enacted sentence is compound. U-081 remains open: the model's pending-at-commencement conjunct must not be presented as express statutory wording. No Lean code changed and no CI was run in this source-only increment.


## Long title, Preamble, enacting formula and Arrangement — 24 December 2026

The long title, all 15 Preamble propositions and the formal enacting formula are source-located to Act 116/1998, GG 19537, printed folio 2. The existing page-image checked retained-text collation is reused; the new B1 note assigns bounded legal-effect classes. The Preamble's six recognitions, two constitutional regards, four international regards/named referents and three purposes remain typed inventory values in `DomesticViolence/Preamble.lean`; none is promoted into a free-standing offence, remedy, deadline or actor-specific duty. The named UN Conventions are recorded as Preamble referents without deciding treaty status, direct effect or incorporation.

The Arrangement is a separate source unit inserted by Act 14/2021 s 1, GG 45824, printed folios 2 and 4, and effective 14 April 2023 under Proclamation R.117/2023, GG 48419, printed folio 3. It contains 34 entries (33 numbered section headings plus Schedule); the repository's 35-component inventory separately includes the Preamble. The Arrangement is navigation metadata, not 34 additional rules. Source note: `source/b1-primary-source-reconciliation-preamble-and-arrangement-2026-12-24.md`. This is B1 source/legal-effect disposition only; A1 global and B2 semantic closure remain open.


## Section 1 “capture” definition — B1 hierarchy and A5 gap (24 December 2026)

Act 14/2021 s 2, GG 45824, printed p. 4, defines “capture” through a parent term and two conjunctive children: manner (a) and format (b), both qualified by the integrated-repository/directive continuation. The current canonical source units are `DVA:s-1:L101:1`, `DVA:s1-def:L103:capture`, `DVA:s-1:L105:a` and `DVA:s-1:L107:b`. The original locator ledger's snapshot IDs remain stable and are mapped in `source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md`.

`DvaCaptureEventEvidence` now binds statutory section, actor identity, document identity and `CaptureQualification`. Document-specific wrappers link s 4(7)(a), s 4A(9), ss 5(7)–(8) and s 6(6)(b) to their respective event triggers and clerk administration paths. Section 4 maps aggregate capture flags to enumerated application/affidavit/prescribed-information documents; section 4A maps the application, notice and returns; section 5 separates respondent and complainant service returns; section 6 enumerates the final order, warrant and service returns. Exact-head full CI [51655691226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51655691226) passed at code head `20c983461e9a83604d9fe38384dc367f8bdc2268`, including Lean build and executable inventory. U-082 remains open for complete document-universe assurance and external repository/directive evidence. The s 6A commencement exception and directive availability remain separate under U-010/A3. Source: `source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md`.


## Section 1 communication → harassment paragraphs (c), (d), (h), (i) — 24 December 2026

`HarassmentCommunicationContent`, `HarassmentCommunicationEvent` and `HarassmentCommunicationEvidence` in `DomesticViolence/Definitions.lean` now provide typed, identity-joined evidence for the section 1 “communication” and “electronic communication” distinction. Paragraph (c) preserves repeated sending/delivery and leaving-for-discovery as separate non-electronic communication events; package/other-object routes remain separate. Paragraph (d) requires typed evidence for unauthorised access to either content class. Paragraph (h) distinguishes electronic disclosure to the complainant from causing receipt of a non-electronic communication. Paragraph (i) distinguishes electronic disclosure to another person from making a non-electronic communication available to that person. Regressions in `DomesticViolence/Verification.lean` cover both alternatives, wrong class, missing evidence and identity mismatch. Exact-head CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) was pending the executable inventory at this update; see U-084 and `source/b1-primary-source-reconciliation-section-1-communication-2026-12-24.md`.


**Disposition — RESOLVED (bounded communication-to-harassment tranche), 24 December 2026.** Exact-head CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) passed at code head `f0024a42b079b4cb1e3005c1ac5131c08371632c`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The typed event/content classes and identity join are now accepted for the identified paragraph (c), (d), (h) and (i) routes. This closes U-084 only; it does not close all harassment semantics or the wider A5 52-term consumer audit.


## Complainant definition — domestic-relationship input boundary (24 December 2026)

The section 1 “complainant” definition is B1-validated as one unnumbered parent; its child-in-care extension is age-qualified through `IsChild`, and the s 4(1) applicant link binds applicant identity to the assessed person. U-085 records a separate dependency question: `ComplainantDefinitionAssessment` receives an abstract `DomesticRelationship` record from `Model.lean` but does not consume the route-specific `DomesticRelationshipEvidence` / `DomesticRelationshipEstablished` predicate in `Definitions.lean`. The close-relationship-and-shared-residence route therefore needs either an explicit upstream prequalification contract or a direct same-party evidence link. This does not reopen the existing child-in-care age or s 4 applicant-identity regressions. Source: `source/b1-primary-source-reconciliation-section-1-complainant-2026-12-24.md`.


## Section 1 complainant/respondent — evidence-backed relationship qualification (24 December 2026)

RelationshipBasis.toStatutoryRoute maps the six abstract core relationship labels to the six statutory s 1(1)(a)–(f) evidence routes. Section4ComplainantDefinitionLinkedCompliant now requires DomesticRelationshipResidenceDefinitionLink, matching complainant/respondent identities, route alignment and DomesticRelationshipResidenceDefinitionLinked. The close-relationship route additionally requires the court assessment, shared/formerly-shared residence, a qualifying residence and a same-party residence relation tied to that residence. Existing child-in-care and applicant identity conditions remain unchanged. The adjacent RespondentDefinitionRelationshipLink applies the same evidence-backed relationship contract to the respondent definition and preserves the personal-commission OR third-party-use alternatives. Regressions cover all six route mappings, missing close-route conditions, positive respondent qualification and respondent-identity mismatch. Run [51650628753](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650628753) compiled the project but exposed four unfinished simp goals because the reusable marriage-evidence fixture was not unfolded. The proof lists now unfold it at code head `83f370734b3e3d0d7d2e1ed8812ed1bc47c79cf2`. Exact-head full CI [51650965786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650965786) passed at code head `83f370734b3e3d0d7d2e1ed8812ed1bc47c79cf2`, including executable model inventory. U-085 is resolved for the bounded section 4 complainant consumer; U-086 remains open for the third-party actor outsider condition. Source records: source/b1-primary-source-reconciliation-section-1-complainant-2026-12-24.md and source/section-1-complainant-respondent-third-party-definitions.md.


## Section 1 third-party actor — outsider relationship evidence (24 December 2026)

The third-party actor outsider condition is now represented by `DomesticRelationshipOutsiderEvidence` and `DomesticRelationshipOutsiderEstablished` in `DomesticViolence/Definitions.lean`. The evidence record binds actor and complainant identities and requires explicit exclusion of all six domestic-relationship routes. `ThirdPartyActorOutsiderDefinitionLink` and `ThirdPartyAttributionOutsiderLink` connect the evidence to the existing assessment and attribution predicates without altering the respondent-involvement or actor-conduct alternatives. Regressions in `DomesticViolence/Verification.lean` cover positive qualification, each omitted route exclusion, and actor/complainant identity mismatches. Source note: `source/section-1-third-party-actor-outsider-evidence-2026-12-24.md`. Exact-head CI for `a121292ab100ba58976346fad91c53b5d07cce02` is pending; this row is implementation-recorded, not yet CI-accepted. Formal evidence inputs do not authenticate underlying real-world facts.


**Verification correction — 24 December 2026:** the first U-086 implementation attempt failed at the Lean build because the appended model declarations were outside the `DomesticViolenceAct` namespace. The definitions and regression suite have been moved inside the namespace. Corrected code head `6e78a2820de497e853e61c113f2641cfe416dcbd` awaits exact-head CI; no acceptance is claimed.


## Section 1 third-party actor — U-086 bounded acceptance (24 December 2026)

Exact-head full CI [51652300281](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51652300281) passed for `d2b939206c1468cf29d05c7616a6e544f6852459`, including Lean build and executable model inventory. `DomesticRelationshipOutsiderEvidence` binds actor and complainant identities and requires all six domestic-relationship route exclusions. Definition-level and attribution-level links are tested. Conspiracy, procurement, use, commission and aiding remain separate alternatives. U-086 is closed for this bounded contract only; proposition-valued evidence does not authenticate real-world facts.

## Section 1 “child” — B1 definition and A5 use audit (24 December 2026)

The Act 14/2021 s 2 substitution defines “child” as a person under 18. The existing `IsChild` predicate uses the strict inequality `ageInYears < 18`; the boundary is therefore 17 qualifies and 18 does not. Identified consumers include the complainant child-in-care extension, section 4(4) child application capacity, section 7(5) child-address protection, and the National Instruction defined-term alias. These consumers do not collapse into one legal effect: age qualification, application capacity and address non-disclosure remain distinct. The age predicate and consumer regressions do not establish actual age or identity; those remain evidence inputs. See `source/section-1-child-definition-use-audit-2026-12-24.md`. This is a bounded audit, not closure of every child-related provision or external enactment.

## U-082 — section 1 “capture” operative-use audit (24 December 2026)

The initial no-consumer finding is superseded. `DvaCaptureEventEvidence` and document-specific wrappers now link s 4(7)(a), s 4A(9), ss 5(7)–(8) and s 6(6)(b) to event triggers, document identities and clerk qualification. Exact-head full CI passed in run 51655691226 at code head `20c983461e9a83604d9fe38384dc367f8bdc2268`, including the executable inventory. U-082 remains open for complete document-universe assurance, omission/duplication resistance, provenance and external repository/directive evidence. Section 6A commencement remains separate under U-010/A3.


## Section 1 “care giver” — definition and consumer audit (24 December 2026)

The enacted definition requires a person older than 18, a recipient in one of the three specified classes, and either responsibility for daily needs or substantial contact. `CareGiverDefinitionAssessment.Qualifies` carries the recipient-class condition; `CareGiverQualification`/`IsDvaCareGiver` reuse `IsCareGiver` for the strict age and alternative limbs. `IsFunctionary` requires matching typed evidence when the direct care-giver route is asserted; the section 2A(2) and section 4(3) links carry that route without collapsing other functionary or material-interest alternatives. Exact-head CI is recorded in [51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843). Source note: `source/section-1-care-giver-definition-use-audit-2026-12-24.md`. Actual age, care and contact remain external evidence inputs.

## U-082 — section 4(7)(a) first document-specific consumer tranche (24 December 2026)

Added `DvaCaptureEventEvidence`: the capture qualification's `DocumentId` must equal the event document identity; actor identity is represented separately; an occurred event requires capture completion and `IsDvaCapture` (integrated repository, prescribed manner, prescribed format and storage). Added `Section4RepositoryCaptureEvidence` to enumerate the application and each supplied affidavit/prescribed-information document separately, and `Section4ClerkCaptureDefinitionLink` to require a qualified clerk and the existing section 4 capture record. Regressions cover the positive route, wrong-document identity, missing manner and missing format. This is a first tranche only: the current wrapper still does not bind each existing Boolean capture field to a full per-document inventory, and sections 4A, 5 and 6 remain outstanding. U-082 stays open pending exact-head CI and the remaining consumer links. Source changes: `DomesticViolence/Definitions.lean`, `Application.lean`, `WholeAct.lean`, `Verification.lean`.


## Latest formalisation increment — capture consumers and typed close-relationship assessment (24 December 2026)

The section 4A(9), 5(7)–(8) and 6(6)(b) capture links were added to the section 4(7)(a) model. `Section4ANoticeLifecycleCaptureLink`, `Section5ClerkDefinitionAndCaptureLink` and `Section6ClerkDefinitionAndCaptureLink` bind event records to clerk identity and qualification. Section 4 aggregate capture facts are explicitly equated to the document-level application and enumerated affidavit/prescribed-information evidence. Exact-head full CI passed in run 51655691226; U-082 stays open for document-universe and external evidence assurance.

`DomesticRelationshipEvidence` now carries an optional `CloseRelationshipJudicialAssessment`; s 1(1)(f) cannot qualify without a present valid assessment. A new negative regression rejects a missing typed assessment despite otherwise valid residence evidence. The related-person alternative continues not to require shared residence. U-083 remains open.


## Section 1 domestic-violence forms → sections 4(1) and 5(2) — 24 December 2026

The section 1 complainant definition is now joined to a typed `Allegation` at the section 4(1) consumer through `Section4ComplainantAllegationLink` / `Section4ComplainantAllegationLinkedCompliant` in `Application.lean`. The alleged act's target and relationship parties must match the principal complainant/respondent; the allegation-support proposition is the same proposition used by the complainant assessment. The actor must be the respondent or be linked through the statutory third-party attribution alternatives. This remains an allegation-stage qualification, not a finding on the merits.

Section 5(2)'s prima facie domestic-violence limb is now linked to a typed incident classification and `DomesticViolenceFormEvidence` through `Section5InterimDomesticViolenceEvidenceLink` / `Section5InterimDomesticViolenceEvidenceLinkedCompliant` in `InterimOrders.lean`. The target must be the complainant, the form classification must match the typed evidence form, and the actor must be the respondent or a properly attributed third party. The prima facie threshold is tied to evidence of the complete selected constituent form; paragraph (j)'s internal harm/reasonable-belief threshold applies only when residual conduct is selected. The model deliberately does not require a final constituent-form finding. The s 5(2) complainant-harm and immediate-necessity findings remain independent and cumulative.

Regressions reject target mismatch and an unattributed third-party actor. Exact-head full CI passed for expanded code head `1438c95f6ed2ba375e90d43af35790d68cc96413` in [run 51657087659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51657087659), including the executable model inventory. Source note: `source/section-1-domestic-violence-consumer-links-sections-4-and-5-2026-12-24.md`.


## Section 1 child definition → sections 4(4) and 5(1A) consumer audit — 24 December 2026

The bounded A5 audit in `source/section-1-child-consumer-audit-sections-4-and-5-2026-12-24.md` records the existing s 4(4) independent-application capacity predicate and the two distinct s 5(1A) discretionary investigation routes. It identifies the remaining missing child-identity joins for the affected-child and involved/affected-child predicates, and preserves the court's separate “appears to be in need of care and protection” assessment. This is a consumer-audit increment, not closure of the child term or A5; Children's Act effective-version verification remains under E2.

## Sections 4 and 5 allegation/evidence provenance boundary — 24 December 2026

The audit `source/section-4-5-allegation-prima-facie-provenance-audit-2026-12-24.md` maps the s 4 allegation, permissive supporting affidavit, application capture, s 5 receipt/record inclusion and s 5(2) prima facie threshold as separate legal/process objects. It specifies a staged provenance design and expressly separates origin, receipt, authentication, admissibility, judicial weight and final findings. No provenance predicate has yet been added to Lean: the prescribed process and source-document identifiers must first be anchored, and opaque ID equality must not be treated as authentication. U-087 remains open.

## Section 5(1) and 5(1A) identity continuity — 24 December 2026

The current s 5 model now has per-instance identity links for the additional-evidence record and for each distinct child-investigation route:

- `Section5AdditionalEvidenceRecordLink` binds a received additional-evidence item to the same item included in the court record. This models receipt-to-record continuity only; it does not assert authenticity, admissibility, truth or judicial weight.
- `Section5FamilyAdvocateChildIdentityLink` binds the child affected by proceedings to the child whose welfare is investigated under s 5(1A)(a).
- `Section5DesignatedSocialWorkerChildIdentityLink` binds the child involved in or affected by proceedings to the child to whom the s 5(1A)(b) care-and-protection appearance relates.

Each link has a conditional same-identity theorem, a wrong-identity rejection theorem and a no-event/no-order proof showing that identity matching does not activate where the relevant event is absent. The two investigation routes remain distinct, discretionary and separately governed by their respective incorporated Acts. These are correlation tokens, not real-world identity verification.

Source anchors: `source/section-5-1a-exact-gazette-collation.md` and the s 5(1) / s 5(1A) enacted wording. U-087 and U-088 remain open pending exact-head CI and further source/consumer review.
## Child definition — section 4(4) and section 5(1A) identity/age continuity — 24 December 2026

The s 4(4) child-capacity route now has Section4ChildApplicationSubjectLink, which binds the child whose under-18 status grounds capacity to the application subject and the child named in the application record. It preserves the applicant alternatives: the child may apply personally or another person may apply on the child's behalf. It does not equate the representative applicant with the child, or import s 4(1) complainant status or s 4(3) representative eligibility.

Both s 5(1A) investigation links now also require the supplied child age to satisfy IsChild when the corresponding court investigation order is made. The Family Advocate and designated-social-worker routes remain separate and discretionary. Regressions reject age 18 and wrong-child identity under an order, while no-order examples demonstrate that neither age nor identity conditions are activated absent an order.

Source and implementation detail: source/section-4-5-child-identity-age-continuity-2026-12-24.md. This is a formal age-input/identity-correlation contract, not authentication of real-world identity or age. E2 Children’s Act version verification remains open.

## Evidence lifecycle source boundary — sections 4 to 6 (24 December 2026)

`source/section-4-6-evidence-lifecycle-source-boundary-audit-2026-12-24.md` reconciles the relevant enacted stages: optional supporting affidavits under s 4(6); distinct s 4(7)(a) repository capture and s 4(7)(b) immediate submission duties; s 5(1) consideration/receipt/record inclusion; s 5(3) evidence record in the service packet; and the distinct hearing-stage further oral/affidavit evidence under s 6(1A) and s 6(2). Form 6, Form 6A and Form 3 are kept distinct; no unsupported claim is made that Form 3 is the exclusive s 4(6) supporting affidavit.

No additional provenance code was added. U-087 remains open. Authentication, admissibility, truth, judicial weight, prima facie sufficiency and final findings remain distinct from receipt, record inclusion and capture. Section 6A commencement/operability remains separate from the commenced s 4(7)(a) duty.


## Evidence lifecycle — stage-specific implementation (24 December 2026)

The s 4–6 source audit now has corresponding Lean stage links. `DvaEvidenceForm` represents oral and affidavit forms; `DvaEvidenceLifecycleStage` keeps application accompaniment, s 5(1) initial consideration and s 6 hearing distinct. `Section5AdditionalEvidenceLifecycleLink` requires same-item/same-stage record inclusion only when s 5(1) additional evidence is received. `Section6FurtherEvidenceLifecycleLink` requires same-item/same-stage proceedings-record inclusion when court-directed s 6 further evidence is adduced. Regression fixtures cover oral and affidavit forms, wrong-stage substitution, wrong-item inclusion and inactive triggers. These identity/stage links do not prove authenticity, admissibility, truth, weight or findings. Exact-head CI is pending for the implementation head; U-087 remains open.


## Section 6 hearing evidence — discretionary direction and per-item linkage (24 December 2026)

The s 6(1A) no-interim route and s 6(2) opposed-hearing route now preserve two distinct propositions: prior s 5(1) evidence must be considered; further oral/affidavit evidence is considered only when the court directs it. The earlier model had made further evidence unconditionally mandatory and has been corrected.

`Section6NoAppearanceEvidenceLifecycleLinkedCompliant` and `Section6OpposedHearingEvidenceLifecycleLinkedCompliant` bind the route-level direction trigger to `Section6FurtherEvidenceLifecycleLink`. Where further evidence is adduced, the same item must be recorded at the s 6 hearing stage. The underlying evidence form remains oral or affidavit; no universal prescribed form is inferred. Regression coverage includes absence of a direction, direction without consideration, positive same-item linkage, wrong stage/item and direction-flag mismatch. This does not establish authentication, admissibility, truth, weight or merits.


## Section 5B provider identity continuity — Act 14 of 2021 (24 December 2026)

The DVA s 5B model now has explicit identity links across three points in the statutory sequence: (1) the provider believed able to furnish particulars and the provider named in the direction; (2) the provider actually served, which is the event from which the five ordinary court-day response period runs; and (3) the provider whose service hosts or discloses the communication and the recipient of the removal/disable-access order under s 5B(6). Regression fixtures accept identity continuity and reject mismatched providers at each boundary.

This is identity correlation, not proof of provider record accuracy, authorship, disclosure, admissibility or truth. The s 5B(1) direction remains discretionary. The increment is limited to the Act and amendments; it does not formalise regulations, forms, tariffs or administrative systems. Detail: `source/section-5b-provider-identity-continuity-2026-12-24.md`.


## DVA section 5B — direction/service/removal identity links (24 December 2026)

Section 5B(1)-(3) now links the provider believed able to furnish particulars, the direction target and the provider actually served. The joined `Section5BDirectionAndServiceProviderIdentityChain` ensures that service—and the five ordinary court-day response clock—belongs to the provider named in the direction. Section 5B(6) separately links the removal/disable-access order recipient to the provider whose service hosts or discloses the communication. The latter is not forced to be the same entity as the information provider. Positive and mismatched-provider regression cases are in `Verification.lean`. Source boundary: `source/section-5b-provider-identity-continuity-2026-12-24.md`.

The earlier section 6 lifecycle projection correction passed exact-head full CI in run 51666910424. The later combined section 5B code head is `2b0a24ec44740eabe0f8f518cacfb930731a18de`; exact-head CI remains to be confirmed.


## Section 5B(7)-(8) and section 17(3) — notification, provider-list and offence continuity (24 December 2026)

The model now binds the s 5B(7) respondent notification to the same provider, respondent and information item, while preserving the continuous 48-hour window and all statutory notice-content conditions. A separate s 5B(8) identity link ties the provider to its maintained-list entry and change notification. These are identity/correlation constraints, not proof of actual notice transmission or administrative list operation.

The s 5B(11)(b)-(d) routes now project independently into s 17(3): materially false statements in either statutorily specified affidavit context; non-compliance with a removal/disable-access order linked to its proper provider recipient; and failure to notify after information has been furnished. The actor-specific s 17(3) penalty model is now guarded by explicit boundary theorems: service provider fine ceiling R10,000 and no imprisonment; employee fine, imprisonment up to six months, or both. The employee fine ceiling is not numerically specified in the model and is not inferred to be unlimited. Actor identity is separately linked to the relevant service provider, distinguishing the provider as actor from an employee of that provider.

The offence projections preserve the distinct statutory offence routes and do not collapse them into one generic failure. The amendment chronology remains: Act 14 of 2021 substituted s 17 with effect from 14 April 2023; Act 15 of 2023 added the declaration alternative to s 17(1)(d) with effect from 3 April 2024. The existing date gate for subsections (2)-(4) remains applicable.

Implementation note: source/section-5b-notification-and-section-17-offence-continuity-2026-12-24.md. Exact-head CI for this latest code head is pending.


## Section 4(7) route and document traceability (24 December 2026)

The s 4(7)(a) capture route now distinguishes both s 4(1)(b) filing classes: ordinary s 4(1)(b)(i) and urgent direct s 4(1)(b)(ii). Capture applies to both. The separate s 4(7)(b) immediate-submission duty is activated only for the ordinary route, and the submitted application must be the same document as the captured application. The urgent route requires the statutory urgency, timing and court-direction gateway but does not acquire the ordinary submission requirement. This does not certify actual repository availability or directive issuance.

## Section 6 further-evidence trigger refinement (24 December 2026)

The s 6(1A)(b)/s 6(2)(b) lifecycle predicate now distinguishes a court direction from actual adduction. A direction without adduced evidence does not require a fictitious evidence form or record item. Conversely, an item cannot be classified as further evidence under this route unless the court directed it. If adduced, the evidence must be oral or affidavit, be considered through the joined hearing route, and be linked by identity to the same proceedings-record item at the s 6 hearing stage. This does not purport to prohibit evidence received under a distinct procedural power.

## Section 4(7)(a) capture inventory uniqueness (24 December 2026)

The s 4(7)(a) document-level capture model now rejects duplicate document identities across the application, supporting affidavits and prescribed-information items. Existing count checks remain, and each item still requires its own section/clerk/event/capture-qualification predicates. The new regression reuses the application identity as a supporting affidavit and is rejected. This is a model integrity condition, not proof that the real-world inventory is complete or that repository capture actually occurred.

## U-082 verification correction — 24 December 2026

The first exact-head run for the duplicate-identity increment failed only in the positive capture-fixture proof: the new identity-list helper was not unfolded, so Lean retained a `List.Nodup` goal. The model and all other modules compiled. The proof now unfolds `Section4RepositoryCaptureDocumentIdentities`; the corrected head is `a5505aff02e06c40db39d96d472c7af69220904e`. Re-run full CI including executable inventory before acceptance.

## Section 5 evidence-form/record theorem (24 December 2026)

Added a named projection theorem joining the conditional s 5(1) duties: given a submitted s 4 application and actual receipt of additional evidence, a form must be identified, the evidence must enter the record, and received/recorded identities and stages must agree. Receipt remains optional. Regression coverage rejects a received item with no evidence form.

## Exact-head CI checkpoint — 24 December 2026

Section 4(7)(a) duplicate document-identity resistance passed full exact-head CI, including executable inventory, at `a5505aff02e06c40db39d96d472c7af69220904e` (run 51672647618). A subsequent section 5 evidence-form/record projection is present at `d13fa8c8fa5796652ce042cbad96d31451620e96`; its exact-head build and static checks passed, but executable inventory was still in progress at run 51672818537's last poll.

## Section 5B(6) provider challenge and evidence continuity — 24 December 2026

The s 5B(6) model now carries the provider identity chain from the removal-order recipient through service and the provider's challenge, and to outcome notification where the court varies or sets aside the order. Further affidavit evidence actually received on the challenge is correlated to the same record item. The corresponding implementation and limits are recorded in [the section 5B(6) continuity note](../source/section-5b-6-provider-challenge-and-evidence-continuity-2026-12-24.md).

These additions close two specific identity/record-correlation gaps, not the entire s 5B semantic audit. They do not establish actual service, real-world identity, authorship, authenticity, admissibility or truth. Exact-head CI for code head `ef01425b9255bd62debe934d0d13ad37d8e20964` remains pending confirmation.

The s 5B(6) provider identity join is conditional on an actual application to vary or set aside; when no challenge is made, the identity fields do not activate. Notification identity is conditional on a variation/set-aside order being made. This avoids converting dormant procedural facts into mandatory conditions. See the updated [section 5B(6) implementation note](../source/section-5b-6-provider-challenge-and-evidence-continuity-2026-12-24.md). Exact-head CI for the refined code is pending.



## Section 5B(6) provider-chain composition and section 17(3) employee identity — 24 December 2026

| DVA provision | Source → model | Consumer / regression | Boundary |
|---|---|---|---|
| s 5B(6)(a)–(d) | Act 14/2021 s 10, GG 45824, printed pp. 34–38; Section5BRemovalOrderProviderIdentityLink + Section5BRemovalChallengeProviderIdentityLink composed by Section5BRemovalChallengeContinuityLink in DomesticViolence/ElectronicCommunications.lean | Positive same-provider chain; negative challenge/order-recipient mismatch; projection theorem requires challenge applicant to equal hosting/disclosing provider when an application is made | Identity correlation only; no proof of actual identity, service, hosting, disclosure or court action. |
| s 17(3), read with s 5B(11)(a)–(d) | Act 14/2021 s 22, GG 45824, printed p. 56; Section17ECSPActorIdentityLink and Section17ECSPOffenceActorRouteLink in DomesticViolence/Offences.lean | Provider branch identifies provider; employee branch identifies employee separately and links employer to provider; negative regression rejects an employee offence route paired with a provider identity actor | No real-world identity or employment verification; offence/fault evidence and legal review remain external. |

| s 5B(6)(c) | Act 14/2021 s 10, GG 45824, printed pp. 34–38; Section5BRemovalChallengeEvidenceLinkedCompliant in DomesticViolence/ElectronicCommunications.lean | Same-affidavit/record identity applies only when a provider challenge is made and further affidavit evidence is received; regression confirms an uninvoked challenge does not activate it | Correlation only; no authorship, authenticity, admissibility, truth or weight finding. |

Implementation record: source/section-5b-provider-chain-and-section-17-actor-identity-2026-12-24.md. Current-head CI is pending; do not extend the preceding baseline run to this code increment.


## Section 4–6 evidence continuity — 25 December 2026

| DVA provision | Source → Lean | Regression / boundary |
|---|---|---|
| ss 5(1), 6(1A)(b), 6(2)(b) | `Section6PriorEvidenceContinuityLink` in `DomesticViolence/FinalOrders.lean`; joined to the no-interim and opposed-hearing routes | Positive continuity on both routes; rejects a substituted s 6 hearing item; no-receipt boundary remains dormant. Identity and hearing-stage constraints apply only where the selected s 5(1) item is actually considered. |
| ss 4(7)(a)–(b) | `Section4SupportingAffidavitSubmissionIdentityLink` in `DomesticViolence/Application.lean`; uses the captured per-document affidavit inventory | Ordinary s 4(1)(b)(i) route requires a permutation-equal submitted set; omission/substitution fails. Urgent direct s 4(1)(b)(ii) route does not activate the immediate-submission condition. |

Implementation record: `source/section-4-to-6-evidence-continuity-2026-12-25.md`. Exact-head CI for `24900931046ddc8f01f6598b1bcc483faad31411` is pending in [run 51675242674](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675242674). These are identity/stage contracts, not proof of actual document completeness, submission, repository operation, authenticity, admissibility or truth. U-082 and U-087 remain open.

**Verification correction — 25 December 2026:** the first exact-head run 51675242674 failed during executable inventory due to two malformed tactic-proof blocks in the new section 6 projection theorems; the full Lean build had succeeded. The proofs were corrected in `c1b62083e1c1bb651caaece514ba234387de0f83`. Corrected exact-head CI is pending in [run 51675417813](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675417813).

## Section 2A–2B reporter qualification links — 25 December 2026

| Provision | Lean link | Regression / limit |
|---|---|---|
| s 2A(2), read with s 1 functionary definition | `Section2AFunctionaryDefinitionLink` in `DomesticViolence/Reporting.lean` | Same reporter identity is bound to a `FunctionaryQualification` satisfying `IsFunctionary`; mismatched identity rejected. Does not infer course-of-duties or reasonable-grounds facts. |
| s 2B(1)–(2) adult reporter | `Section2BAdultReporterDefinitionLink` and `IsDvaAdultReporter` | Same reporter identity is bound to age ≥18; wrong identity and age 17 rejected. Does not merge initial and submission recipient stages. |

Implementation record: `source/section-2a-2b-reporter-qualification-2026-12-25.md`. Exact-head CI for `30fded1e769aeda2891b754697da4a678d790a5c` is pending in [run 51675816001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675816001).

**Consumer reconciliation:** initial exact-head run 51675816001 failed during executable inventory because the whole-Act section 2A consumers retained the previous `report` / `qualification` field names. Reconciled in code commit `272e3a629ec7d96fae31029032149c3d313d5aa1`; corrected exact-head CI [51676005079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676005079) is queued.

## Section 2B protection and offence identity joins — 25 December 2026

| Provision | Lean link | Regression / limit |
|---|---|---|
| s 2B(3), read with s 2B(1)–(2) | Section2BReportingProtectionAdultReporterLink in DomesticViolence/Reporting.lean | Joins the report identity and adult reporter identity in the protection record to the age-qualified reporter; wrong identity and age 17 rejected. It does not establish actual good faith, identity or age documentation. |
| s 2B(4), read with s 2B(1) | Section2BFailureOffenceIdentityLink in DomesticViolence/Reporting.lean | Joins the failure-offence conditions to the same identified adult reporter and age witness; wrong identity and age 17 rejected. Models statutory conditions only, not guilt or conviction. |

The section 2A verification fixtures and occupational route tests were reconciled to facts, reporterIdentity and reporterQualification; this removes stale references to the former link shape without weakening medical-practitioner, social-worker, educator or care-giver qualification checks. Implementation record: source/section-2a-2b-reporter-qualification-2026-12-25.md. Exact-head workflow [51676394246](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676394246) for code head 0150674cf111d196c227ce48c0dd235c0a9bc3c2 is queued.


**Verification correction — 25 December 2026:** exact-head run 51676394246 failed after the full Lean build: four section 4 representative verification tests were incorrectly changed to use the s 2A reporterQualification field. The section 4-specific qualification field was restored in code head 114504e8da4090e66c227ce48c0dd235c0a9bc3c2. Corrected exact-head workflow [51676576954](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676576954) is running.


## Section 2A further-services and section 2B recipient-stage continuity — 25 December 2026

| Provision | Formalisation | Regression / boundary |
|---|---|---|
| s 2A(2)(c) | `Section2AFurtherServicesReportLink` binds further-services/referral facts to the originating report and functionary identities, while retaining the compliant report and risk-assessment evaluation prerequisites. | Positive identity continuity and wrong-report rejection. The power to provide services remains discretionary and is not added to mandatory s 2A(2)(a)–(b) compliance. |
| s 2B(1)–(2) | End-to-end `Section2BRecipientDefinitionLink` regression with independently qualified initial social-worker and later SAPS-member recipients. | Demonstrates distinct valid identities and rejects a mismatched initial recipient; no same-person identity condition is invented between stages. |

Source note: `source/section-2a-2b-recipient-and-further-services-2026-12-25.md`. Code head `eb637f98db3bf00e6b8baeefcf1f1f68947945d1`; exact-head full CI [52345545274](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52345545274) passed, including executable model inventory.


**Exact-head CI checkpoint:** workflow [51677340679](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677340679) for code head `eb637f98db3bf00e6b8baeefcf1f1f68947945d1` has passed whitespace validation, proof-hole scan, Lake workspace resolution and full Lean build. The executable model inventory is still running; the tranche is not yet accepted.


## Section 1 definition-to-report continuity — 25 December 2026

| Provision | Formalisation | Regression / boundary |
|---|---|---|
| ss 1 and 2A | `Section2AReportDefinitionLink` joins a compliant functionary report to qualifying section 1 form evidence and requires exact incident and complainant/target identity continuity. | Positive join; wrong incident and wrong complainant rejected; residual paragraph (j) threshold failure rejected. A report remains an allegation/reporting record, not a finding. |
| ss 1 and 2B | `Section2BReportDefinitionLink` joins the compliant residual adult-reporting route to the same section 1 definition evidence and exact incident/complainant identities. | Positive join and wrong complainant rejection. Reporter/recipient qualifications remain separately modelled. |

Implementation: `DomesticViolence/Reporting.lean`; regressions: `DomesticViolence/Verification.lean`. Code head `eca78df44f301f3a8576472fadd4e2729b358fa0`. Exact-head workflow not yet returned; acceptance pending.


**Exact-head CI:** workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) is queued for the updated `main` head. The current section 1–2 report-definition increment remains unaccepted pending all checks, including executable model inventory.


**CI correction:** initial workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) built the base module but failed while compiling `Reporting.lean`: the new s 2B link had been placed before `Section2BReportFacts` and `Section2BCompliant` were declared. Moved the s 2B link block after those declarations in commit `495179ae33f1151852664bff8f64c28653869e06`. A subsequent exact-head workflow [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) has passed the full Lean build; executable inventory is running. Acceptance remains withheld pending its success.


**CI status correction:** run [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) also checked out the pre-relocation source and failed in executable inventory with the same declaration-order error (`Section2BCompliant` referenced before declaration). The source relocation is in commit `495179ae33f1151852664bff8f64c28653869e06`. Corrected-head workflow [51678117508](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678117508), triggered after that correction, is queued. Acceptance remains withheld pending this run's full success.


## Protected complainant qualification — ss 1, 2A and 2B (25 December 2026)

| Requirement | Lean representation | Regression boundary |
|---|---|---|
| Child | `ageInYears` plus `IsChild` (strictly under 18). | 17 accepted; 18 rejected. |
| Person with disability | `DisabilityStatus.moderatelyToSeverelyLimited` with typed impairment domain. | Moderate/severe limitation accepted; false limitation rejected. |
| Older person | `OlderPersonStatus.qualifiesUnderOlderPersonsAct`. | Imported qualification accepted/rejected explicitly; no DVA-specific age is fabricated. |
| s 2A/2B consumption | Report protected class, report complainant identity and section 1 classification target must match the same qualified person. | Positive route tests and mismatched identity/class rejection. |

Implemented in `DomesticViolence/Reporting.lean`; regressions in `DomesticViolence/Verification.lean`. Code head `1c9f61f235b2405c5514d305edefffa885b99163`. Exact-head CI pending. Previous increment passed workflow 51678117508.


**CI correction record:** workflow [51678589072](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678589072) passed the Lean build but failed executable inventory because the new s 2B protected-complainant predicate preceded the s 2B report-definition predicate it consumes. Relocated that block after the s 2B report-definition declaration in commit `cb4c79ef1918a09642326dcbf2b3a19309a16f52`. Exact-head CI for the corrected source is pending; do not treat the earlier build as acceptance.


**Second CI correction record:** corrected-head workflow [51678734363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678734363) built the project but executable inventory found an orphaned section 2B documentation comment left at the old insertion point after relocating the declaration. Removed that orphan in commit `36b7edf12e7955b3ba4d1ea71804c22e04ddb21e`. The actual s 2B protected-person predicate is now after its s 2B report-definition dependency. Exact-head CI for this cleanup is pending; acceptance remains withheld.


## Section 2A occupational eligibility and section 2B identity boundaries — 25 December 2026

| Provision | Source → Lean | Regression / boundary |
|---|---|---|
| s 2A(2), read with s 1 “functionary” | `Section2AFunctionaryDefinitionLink` / `Section2AFunctionaryDefinitionLinkedCompliant` in `Reporting.lean`; `FunctionaryQualification` / `IsFunctionary` in `Definitions.lean`. | Reporter identity is bound to a qualification satisfying an enacted section 1 route. Course-of-duties, evaluation, reasonable-grounds determination, timeliness and report mechanics remain separate mandatory conditions. Qualification projection and identity-mismatch regressions are in the executable inventory. |
| s 2B(1)–(2), read with s 1 protected-person and recipient definitions | `Section2BAdultReporterDefinitionLink`, `Section2BProtectedComplainantLink`, `Section2BRecipientDefinitionLink` and their linked-compliance predicates in `Reporting.lean`. | Adult reporter is bound to age ≥18; protected complainant is separately bound to the protected class and section 1 target; initial and prescribed-submission recipients are independently qualified. No reporter/complainant or cross-stage recipient identity equality is invented. |

Implementation record: `source/section-2a-2b-occupational-and-identity-safeguards-2026-12-25.md`. Exact-head workflow [51678849950](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678849950) passed all stages, including executable model inventory, at code head `36b7edf12e7955b3ba4d1ea71804c22e04ddb21e`. This closes the stated bounded implementation checkpoint only; it does not close A1, A3, the complete s 2A–2B source audit or independent legal review.

## Section 3(3) assistance actor continuity — 25 December 2026

Section 3(3) assistance is now joined to the subsection (1) or (2) arrest-route facts by `Section3AssistanceArrestLink` in `WholeAct.lean`. Compliance requires the existing non-SAPS assistance/qualification link, one of the two distinct arrest predicates, and the same peace-officer identity across the arrest and assistance records. Verification projects the statutory actor route and rejects identity mismatch. Source/implementation note: `source/section-3-assistance-arrest-actor-continuity-2026-12-25.md`. Exact-head CI is pending; this increment is not accepted until the complete workflow and executable inventory pass.

## Section 3A — supported evidential basis for suspicion and force — 25 December 2026

The section 3A entry predicate now requires a determined SAPS-member reasonable-suspicion assessment **and** a supported evidence basis. If force is used, the refusal/resistance gateway and a determined, SAPS-member-attributed necessity assessment with a supported evidence basis are required. The conditional force assessment does not apply when force is not used. Verification rejects unsupported suspicion and unsupported force-necessity bases. Implementation note: `source/section-3a-supported-evidence-gate-2026-12-25.md`. Exact-head CI pending.


## Section 3A / National Instruction paragraph 10(2) — constructive divergence witnesses — 25 December 2026

`NationalInstructionAudit.lean` now makes the Act-side comparison predicate reflect the current s 3A entry gateway: physical-violence offence element, SAPS-member-attributed suspicion and a supported evidence basis. Two concrete Lean witnesses separately demonstrate (1) the Instruction's broader "element of violence" wording passing without the Act's physical-violence condition, even with supported suspicion, and (2) the Instruction's member-suspicion predicate passing despite an unsupported evidence basis rejected by the Act-level model. These are counterexamples to predicate equivalence, not a legal ruling on enforceability or hierarchy. The Instruction is not imported as an amendment to the Act. Implementation note: `source/section-3a-national-instruction-divergence-2026-12-25.md`. Exact-head CI pending.


**Positive-path coverage added:** Verification now exercises a compliant section 3A force-use route as well as the unsupported-basis and missing-gateway negative cases. The no-force route remains distinct and does not require a force-necessity finding. Code head `cdf4ab10f73263a8292acede78d939072057c0ba`; exact-head CI [51682001245](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51682001245) queued.


### DVA section 1 “court” — section 5C existing/reciprocal-order powers

The section 1 court qualification is now consumed by the three s 5C functions: prior-order inquiry, same-party pending-application directions, and existing-order recording/non-contradiction or urgent override. `Section5CCourtDefinitionLink` binds each activated decision to the same application court and `IsDvaCourt`; the identity gate is conditional on the relevant s 5C event. Positive, non-Magistrates' Court, wrong-court and no-trigger regressions are in `Verification.lean`. Source: `source/section-1-court-definition-section-5c-existing-orders-link-2026-12-25.md`. Exact-head CI pending.


### DVA section 1 “court” — section 6 final-order decisions

The s 1 “court” qualification is now consumed by the three mandatory final-order routes in s 6(1), (1A) and (4). `Section6FinalOrderCourtDefinitionLink` binds proceeding court, final-order decision-maker and qualification record to one identity satisfying `IsDvaCourt`. Separate wrappers preserve the three distinct statutory gateways. Positive and negative regressions are in `Verification.lean`. Source: `source/section-1-court-definition-section-6-final-order-link-2026-12-25.md`. Exact-head CI pending.


**Section 6 extension:** the court-definition link also composes with the s 6(2) opposed hearing, s 6(2A) interim non-appearance route, s 6(2B) no-interim route and s 6(3)(b) protected-questioning power. Qualification is conditional on each event; s 6(5)–(6) clerk/service/capture administration remains distinct. Source note: `source/section-1-court-definition-section-6-final-order-link-2026-12-25.md`. Expanded code head `eb55176700a621422919bcd640ecc62f3cdfb0b0`; exact-head full CI [52345545274](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52345545274) passed, including executable model inventory.


### DVA section 1 “court” — section 7 prohibition and additional-condition powers

`Section7CourtDefinitionLink` binds the court issuing s 7(1) prohibition terms and the activated s 7(2) additional-condition, weapon-seizure and peace-officer-accompaniment routes to one qualified DVA court. Discretionary-condition gates activate only when exercised; the existing necessity, possession, identity, actor and purpose requirements remain. Regressions cover positive and negative court qualification and non-exercise. Source: `source/section-1-court-definition-section-7-order-powers-link-2026-12-25.md`. Exact-head CI pending.


### DVA section 1 “court” — section 8(1) warrant authorisation

`Section8WarrantCourtDefinitionLink` joins the court issuing the underlying s 5(2)/s 6 protection order, the court making the warrant authorisation/suspension order and the section 1 qualification record. It activates only when the underlying protection order has issued; the prescribed-form and suspension conditions remain. Regressions reject non-Magistrates' and mismatched courts and preserve the no-order boundary. Source: `source/section-1-court-definition-section-8-warrant-link-2026-12-25.md`. Exact-head CI pending.


### DVA section 1 “court” — section 9 seizure, custody and return

`Section9CourtDefinitionLink` joins the s 9(1) seizure decision, the other-weapon custody-period decision and a court-ordered return to the same qualified DVA court. Each gate activates only for the relevant decision; the firearm/other-weapon routes and existing evidence, retention, item-identity and return conditions remain separate. Source: `source/section-1-court-definition-section-9-seizure-return-link-2026-12-25.md`. Exact-head CI pending.


## Combined verification acceptance — 25 December 2026

Exact-head full CI [51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876) passed for code head `fdb3d62d27d9795148f1541ac836620563b8da0c`: patch whitespace, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. This combined head includes the bounded s 3A evidence-support/Instruction-divergence regressions; s 5C, s 6, s 7, s 8(1) and s 9 court-definition links; and the s 6(2A)(b) discretionary-discharge correction. It accepts these bounded increments only; it does not close A5, B1/B2, A1/A3 or independent legal review.


### DVA section 1 “court” — section 10(1)(a) variation/set-aside application

`Section10CourtDefinitionLink` composes with the existing order/application identity link and requires the final order's court and written-notice recipient to match a qualification satisfying `IsDvaCourt`. Existing applicant and recipient identity checks remain unchanged. Regressions reject a non-Magistrates' Court and a mismatched qualification identity. Source: `source/section-1-court-definition-section-10-application-link-2026-12-25.md`. Exact-head CI pending.


### DVA section 1 “court” — section 11(1)(a) attendance decisions

`Section11AttendanceCourtDefinitionLink` now requires a qualified DVA court for permission of an otherwise unlisted attendee and for an interests-of-justice exclusion. Enumerated statutory attendee classes remain independent of discretionary permission. The separate s 11(1)(b) non-derogation clause remains a preservation rule. Source: `source/section-1-court-definition-section-11-attendance-link-2026-12-25.md`. Exact-head CI pending.


**Section 10(1)(a) court-definition link accepted:** exact-head full CI [51684261580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684261580) passed for code head `d60f8d202eb93dc7b07eb5c04fd47b5ce7ceb818`, including the executable model inventory. This accepts only the bounded s 10(1)(a) link.


**Section 11(1)(a) attendance court-definition link accepted:** exact-head full CI [51684514577](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684514577) passed for code head `29790f84a120e7b3559e5b6e865f0d195e92a121`, including the executable model inventory. This accepts the discretionary permission/exclusion link only; the remaining s 11 source and semantic review remains open.


### DVA section 1 “respondent” — issued protection-order identity

`RespondentDefinitionProtectionOrderLink` composes the respondent's existing evidence-backed relationship qualification with an actually issued interim or final protection order. It binds the order's complainant and respondent to the same relationship evidence. An application/allegation alone does not activate the defined status. Regressions reject wrong respondent, unissued order and wrong complainant. Source: `source/section-1-respondent-definition-issued-order-link-2026-12-25.md`. Exact-head CI pending.


### DVA section 1 “respondent” — issued protection-order identity

`RespondentDefinitionProtectionOrderLink` binds the evidence-backed respondent assessment to an actually issued interim or final protection order for the same complainant/respondent pair. Exact-head full CI [51685214684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51685214684) passed, including executable model inventory. This closes only the issued-order consumer; broader respondent consumer/source review remains open.


### DVA section 1 “court” — date-versioned section 12 jurisdiction

`Section12VersionedCourtDefinitionLink` composes the original/amended date-sensitive s 12 jurisdiction predicate with the section 1 DVA-court qualification and same-district requirement. It preserves the pre-14 April 2023 exclusion of study, the amended study gateway, and the alternative cause-of-action route. Source: `source/section-1-court-definition-section-12-versioned-jurisdiction-link-2026-12-25.md`. Exact-head CI pending.


### DVA section 1 “court” — section 15(1)–(2) costs powers

The discretionary s 15(1) costs route now requires a qualified DVA court only when exercised. The mandatory s 15(2) route joins the final-order court and costs-order court to the same qualification when a final order issues. Party-target identity and the four statutory cost heads remain unchanged; literal s 5B cross-reference anomalies remain open under U-076. Source: `source/section-1-court-definition-section-15-costs-link-2026-12-25.md`. Exact-head CI pending.


Section 12 versioned court-definition composition is accepted at exact code head `8ab59e23a948434ebb5e68cfc4175fe6624cf9c4`; full build and executable inventory passed in [51685868291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51685868291). This does not close the wider A5 audit.


Section 15(1)–(2) court-definition composition is accepted at exact code head `4f6b1c5c31a83abd60cb1d693bfda8caed1c2391); full build and executable inventory passed in [51686104347](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686104347). The s 15(2)(c)–(d) enacted-reference anomaly remains unresolved under U-076.


### Section 17(1)(a) — issued section 7 order-term breach continuity

`Section17Section7OrderBreachLink` now composes the s 17(1)(a) offence predicate with an issued s 7 protection order, the included order term, the same protection-order identity, the same term identity and the same respondent identity. It does not import this linkage into s 17(1)(b)–(d), determine criminal fault or resolve the proof standard. Source: `source/section-17-1-a-issued-order-term-breach-link-2026-12-25.md`. Exact-head CI pending.


### Section 17(1)(b)–(c) — section 11 publication and court-direction continuity

`Section17IdentityPublicationLink` joins the identity-publication offence to the same section 11 publication and affected party. `Section17CourtDirectionBreachLink` joins failure to comply with a court direction to the same issued direction and qualified court, preserving the original pre-14-April-2023 “further information” scope and the substituted broader scope. The identity-publication prohibition remains distinct from discretionary direction conditions. Source: `source/section-17-1-b-c-section-11-publication-direction-links-2026-12-25.md`. Exact-head CI pending.


### Section 17(1)(d) — section 8(4)(a) affidavit identity continuity

`Section17Section8AffidavitFalseStatementLink` binds the false-statement offence's affidavit alternative to the same breach affidavit presented with the warrant and to the complainant who made it. Material falsity and wilfulness remain cumulative; the separate declaration alternative and temporal versions are unchanged. Source: `source/section-17-1-d-section-8-affidavit-identity-link-2026-12-25.md`. Exact-head CI queued.


### Section 17(1)(d) — declaration/application/declarant continuity

`Section17ApplicationDeclarationFalseStatementLink` binds the post-3-April-2024 declaration alternative to the same DVA application and declarant, inheriting material-falsity and wilfulness from the versioned offence predicate. The affidavit route is separately joined to the s 8(4)(a) presented affidavit and complainant. Source: `source/section-17-1-d-declaration-application-identity-link-2026-12-25.md`. Combined code head `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`; exact-head CI pending.

## A5 capture-definition consumer — section 5(3)(c), 25 December 2026

DVA s 1(1), capture, is now connected to the s 5(3)(c) clerk duty when an interim order issues. Section5InterimOrderCaptureDefinitionLink in DomesticViolence/InterimOrders.lean binds the s 5 event, responsible clerk and same order document to DvaCaptureEventEvidence / IsDvaCapture. The required qualification retains all four defined capture limbs: repository established under s 6A, prescribed manner, prescribed format and storage of the document. DomesticViolence/Verification.lean tests positive capture, wrong document, wrong actor, missing format and the no-order boundary. Source locator: Act 14 of 2021 s 9, GG 45824, printed folio 28; source note source/section-1-capture-definition-section-5-order-link-2026-12-25.md.

This is one consumer-level traceability link only. The remaining s 4, 4A and 6 uses, the operational status of the s 6A repository/directives, and the bidirectional source/Lean traceability system remain open.

## A5 capture-definition consumer — section 5(5)(b), 25 December 2026

DVA s 1(1), “capture”, is now connected to the clerk's s 5(5)(b) duty to capture the respondent's written notice on the anticipated-return-date route. Section5AnticipatedNoticeCaptureDefinitionLink in DomesticViolence/InterimOrders.lean binds the same section 5 event, responsible clerk and notice document to DvaCaptureEventEvidence / IsDvaCapture. The existing Section5ReturnDateCompliant predicate continues to enforce at least 24 hours' written notice to both complainant and court. DomesticViolence/Verification.lean tests positive capture, wrong document, wrong actor, missing prescribed manner and the ordinary ten-day/no-capture boundary. Source: Act 14 of 2021 s 9, GG 45824, printed folio 28; source note source/section-1-capture-definition-section-5-5b-notice-link-2026-12-25.md.

This is a bounded consumer link. It does not close U-082's document-universe assurance, provenance or s 6A operational evidence.

## A5 capture-definition consumer — section 5(4)(c), 25 December 2026

DVA s 1(1), “capture”, is connected to the clerk's s 5(4)(c) duty to capture the return of service on the no-interim-order route. Section5NoInterimServiceReturnCaptureDefinitionLink in DomesticViolence/InterimOrders.lean binds the same section 5 event, clerk and return document to DvaCaptureEventEvidence / IsDvaCapture. DomesticViolence/Verification.lean tests positive same-document capture, wrong document, missing format and the interim-order/no-capture boundary. Source: Act 14 of 2021 s 9, GG 45824, printed folio 28; source note source/section-1-capture-definition-section-5-4c-service-return-link-2026-12-25.md.

This remains a bounded consumer link; U-082's inventory, provenance and s 6A operational-evidence requirements remain open.

## B1 source hierarchy — section 1 “clerk of the court” (25 December 2026)

The canonical source parent DVA:s1-def:L117:clerk-of-the-court is validated as one unnumbered definition parent. Its assistant-clerk inclusion remains part of the parent sentence. The appointment-based definition is retained from the original Act; Act 31/2008 Schedule 1 item 1 affects only the “court” definition, and Act 14/2021 s 2 makes no substantive amendment to this term. The existing IsDvaClerkOfCourt predicate maps the clerk and assistant-clerk-so-appointed alternatives. Source note: source/b1-primary-source-reconciliation-section-1-clerk-of-the-court-2026-12-25.md. No new Lean verification is claimed.

## A5 capture consumer verification — section 5(3)(c), 5(4)(c) and 5(5)(b)

The three distinct section 5 capture events now have document-specific links: interim-order capture (s 5(3)(c)), no-interim service-return capture (s 5(4)(c)), and anticipated-return written-notice capture (s 5(5)(b)). Exact-head full CI passed for s 5(3)(c) at [51689552942](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689552942), s 5(5)(b) at [51689929455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689929455), and s 5(4)(c) at [51690043788](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51690043788). Each run includes the full Lean build and executable inventory. The links preserve distinct event triggers and same-document/clerk identity. U-082 remains open for real-world document-universe assurance, evidence provenance and s 6A commencement/operability.

## B1 source hierarchy — section 1 “damage to property” (25 December 2026)

The canonical definition parent DVA:s1-def:L159:damage-to-property has two validated paragraph children: wilful damage/destruction and threats to damage/destroy. The shared property-nexus text remains a parent-level continuation and applies to both. Existing exact Gazette collation records no wording discrepancy. Source note: source/b1-primary-source-reconciliation-section-1-damage-to-property-2026-12-25.md. This is a source-hierarchy validation only; no new Lean verification is claimed.

## B1 source hierarchy — section 1 electronic-disclosure definition (25 December 2026)

The canonical parent DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service has three validated paragraph children: direct sending, storage and link provision. The service condition applies to all; view/copy/download accessibility applies only to the storage and link routes. Existing exact Gazette collation records no transcription discrepancy. Source note: source/b1-primary-source-reconciliation-section-1-electronic-disclosure-2026-12-25.md. This is a source-hierarchy validation only; no new Lean verification is claimed.

## B1 source hierarchy — section 1 “Director-General” (25 December 2026)

The canonical parent DVA:s1-def:L180:director-general is validated as one unnumbered definition parent with no enacted children. The existing exact Gazette collation records the full office title and colon without discrepancy. Source note: source/b1-primary-source-reconciliation-section-1-director-general-2026-12-25.md. No new Lean verification is claimed.

## B1/B2 — section 1 “disability” definition (25 December 2026)

The definition parent DVA:s1-def:L182:disability is validated as one unnumbered parent with six unlabelled impairment-domain alternatives. IsDvaDisability now requires a moderate-to-severe functional/daily-activity limitation caused by one of those enumerated impairment domains. Six positive and three negative regressions are included; exact-head CI pending. The predicate is not yet claimed as consumed by every operative use of the defined class. Source note: source/b1-b2-primary-source-reconciliation-section-1-disability-2026-12-25.md.

## A5 disability consumers — sections 2A, 2B and 7(4) (25 December 2026)

The defined disability class is now consumed by the s 2A/s 2B protected-complainant qualification and by the s 7(4) emergency-maintenance beneficiary route. Both use IsDvaDisability; child and older-person routes remain distinct. Source note: source/section-1-disability-definition-consumer-links-sections-2a-2b-and-7-4-2026-12-25.md. Exact-head CI pending. This does not establish a diagnosis or close every s 1 disability consumer.

## A5 disability class — s 18B(2)(a)–(b)

The s 18B(2)(a)–(b) service class for complainants with disabilities is now linked pointwise to the section 1 IsDvaDisability predicate. The link is class-level, not an individual medical assessment. Positive and negative membership regressions are included. Exact-head CI pending. The service catalogues, departmental actors, consultation, publication and operational directives remain open. Source note: source/section-1-disability-definition-section-18b-class-link-2026-12-25.md.

The initial disability CI failed only in Verification.lean: the protected-person positive example needed IsDvaDisability unfolded, and nested DisabilityStatus record literals needed explicit separators. Both corrections are committed; the latest combined head must pass full CI before acceptance.

A second CI attempt found only parser ambiguity in nested DisabilityStatus record literals inside the Option-valued regression records. The tests now use named status fixtures, preserving all conditions. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

The named fixture revision exposed two remaining proof simplifications that needed section1DisabilityEvidence unfolded in the s 7(4) and s 2A/s 2B examples. Both are corrected in the latest commit; exact-head CI pending.

The named evidence fixture now has a dedicated theorem proving IsDvaDisability by reducing its three fields; consumer examples use that theorem rather than supplying the structure definition as a simp argument. Exact-head CI pending.

The shared DisabilityStatus fixture and its IsDvaDisability proof now precede all test uses, correcting the unknown-identifier failure. Exact-head CI pending.

The positive consumer proof lists now apply section1DisabilityEvidenceQualifies without expanding IsDvaDisability first; negative cases retain full predicate unfolding. Exact-head CI pending.

## A5 disability definition consumers — sections 2A, 2B, 7(4) and 18B(2)

IsDvaDisability requires the moderate-to-severe threshold, functional/daily-activity limitation, causation by an impairment and one of the six enumerated domains. VulnerableComplainantQualification consumes it for the s 2A/s 2B person-with-disability route; EmergencyMaintenanceFacts consumes it for the s 7(4) disability beneficiary; Section18BDisabilityServiceClassDefinitionLink equates the aggregate s 18B(2)(a)–(b) service class to the same predicate. The s 18B link is class-level, not an individual medical assessment. Exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816) passed for code head a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f. Source notes: source/b1-b2-primary-source-reconciliation-section-1-disability-2026-12-25.md; source/section-1-disability-definition-consumer-links-sections-2a-2b-and-7-4-2026-12-25.md; source/section-1-disability-definition-section-18b-class-link-2026-12-25.md. Further consumers and the concrete s 18B service/actor/consultation/publication/operational duties remain open.

## Section 18B(2)(e) — complaint-institution coverage (25 December 2026)

The public-education complaint-institution element is represented by Section18BComplaintSubject and Section18BComplaintInstitutionRoute. Section18BComplaintInstitutionCoverageComplete requires an exact permutation of the three statutory subjects (functionary, SAPS member, peace officer), with each mapped institution identified in the directive and represented as able to receive complaints against that subject. No distinct-institution requirement is imposed. Numeric institution identity is a correlation token, not authentication. Source: `source/section-18b-2-e-complaint-institution-coverage-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Executable-inventory correction — 25 December 2026

The first exact-head attempt compiled the formalisation module but the executable inventory exposed one stale Verification.lean projection that still named the three superseded Boolean fields. It also identified the need to unfold the new typed route-coverage predicate and fixture in the operational-content and integrated-directive simplification sets. The projection now returns the typed coverage proposition, and the relevant simplification sets include the coverage predicate, required subject list and positive fixture. No statutory requirement was added or removed. Corrected exact-head CI pending.

## Executable proof correction — finite route validity (25 December 2026)

The first executable inventory found that the complaint-route coverage predicate used list membership over a structure containing proposition-valued fields. That formulation did not provide a computable decision procedure for the positive fixture. The per-route validity condition now uses List.Forall over the route list, while exact List.Perm coverage remains over the finite subject enumeration. This preserves the same legal conditions and makes the finite regression executable without requiring decidable equality for the entire evidence record. The projection example now exposes the typed route-coverage proposition. Corrected exact-head CI pending.

## Executable data refinement — 25 December 2026

The next CI run showed that List.Forall over proposition-valued route fields still lacked a decidable instance for the executable inventory. The two route-evidence fields are now Bool values, and the acceptance predicate requires each to equal true. This keeps the route inventory finite and executable while distinguishing the presence of documentary evidence from a proof of the real-world fact. No new substantive statutory criterion has been introduced. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Executable predicate correction — 25 December 2026

The pinned Lean toolchain does not expose List.Forall in the imported core environment. The route-validity conjunct now uses the executable List.all Boolean fold over the two Bool evidence fields, with an explicit equality to true. This retains the intended all-routes condition and is compatible with the repository's core Lean dependency set. Exact-head CI pending.

## Executable coverage correction — 25 December 2026

The pinned core Lean environment does not provide a decidable procedure for the List.Perm proposition used in the initial exact-subject formulation. Coverage now uses a computable equivalent for this fixed three-member enumeration: route-list length must equal the required-subject count, every required subject must occur in the route list, and every route must have both evidence flags true. With exactly three enumerated subjects, these conditions reject both omissions and duplicate-subject substitution while allowing any route order. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B — same-set operational-content traceability (25 December 2026)

Section18BOperationalContent.directiveSetIdentity must equal Section18BJointIssuanceIdentityLink.jointDirectiveSetIdentity under Section18BFullDirectiveCompliant. This joins the content evidence to the same joint directive set as the five issuers and consultation records. A mismatched-set regression is included. Source: `source/section-18b-operational-content-directive-set-identity-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Proof elaboration correction — 25 December 2026

The executable inventory now reduces the positive route-coverage fixture by explicit simplification rather than asking Lean to synthesize a generic Decidable instance for the full proposition. The fixed finite subject list and Boolean evidence fold are unfolded directly. The previous run had already passed the remaining route coverage regressions and operational-content simplifications; this was the sole reported failure. Exact-head CI pending.

## Section 18B(2)(d) — scene-assistance route traceability (25 December 2026)

Section18BSceneAssistanceComplete requires all four responder/recipient pairs under s 18B(2)(d): SAPS member/complainant, SAPS member/affected child, peace officer/complainant and peace officer/affected child. The route inventory rejects omission, duplicate substitution and unspecified assistance. Source: `source/section-18b-2-d-scene-assistance-coverage-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Executable simplification-set completion — 25 December 2026

The scene-assistance route model introduces a named finite four-pair requirement list. The operational-content and integrated-directive regression simplification sets now unfold that list wherever Section18BSceneAssistanceComplete is reduced. This ensures the positive fixture and all surrounding content tests evaluate the four combinations rather than leaving the required-list constant opaque. Exact-head CI pending.

## Scene-assistance positive-proof correction — 25 December 2026

The first scene-assistance inventory run compiled the model but left the positive four-route fixture's required-pair membership proposition opaque inside the generic List.all simplification. Added a named proof for the concrete four-route fixture that unfolds the required route list before decision, and exposed that proof to the broader operational-content regressions. The negative missing/duplicate/unspecified route cases remain independently tested. Exact-head CI pending.

## Section 18B(2)(h) — risk-assessment outcome traceability (25 December 2026)

Section18BRiskAssessmentComplete requires a specified method, a complainant-focused assessment and either further-services direct provision or referral. The alternatives are represented separately and may both be specified. Positive/negative regressions cover each path and the no-path boundary. Source: `source/section-18b-2-h-risk-assessment-service-alternative-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(a) — protected-service class traceability (25 December 2026)

The child-service class is equivalent to IsChild; the older-person service class is equivalent to OlderPersonStatus.qualifiesUnderOlderPersonsAct. The disability-service class remains linked to IsDvaDisability. These are class-level links, not individual evidence requirements. No external older-person age threshold is reconstructed. Source: `source/section-18b-2-a-protected-class-definition-links-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(a)–(b) — vulnerable-person class coverage (25 December 2026)

Section18BVulnerableServicesComplete requires service and protective-handling coverage for child complainants, complainants with disabilities and older complainants. The two statutory dimensions are separate; a common policy may satisfy multiple classes. Negative tests cover omission of each protective-handling class. Source: `source/section-18b-2-a-b-vulnerable-protection-coverage-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Operational-content fixture migration — 25 December 2026

The class-specific protective-handling refinement was applied to the earlier disability-class fixture first; the main integrated operational-content fixture still contained the former aggregate protectiveMannerForThoseComplainantsSpecified field. That remaining fixture now supplies the three class-specific protective-handling propositions. The legal predicate is unchanged from the preceding increment; this is a verification-fixture migration. Exact-head CI pending.

## Verification fixture declaration-order correction — 25 December 2026

The first child/older-person class-link inventory attempt found that both new link fixtures referenced section18bTestOperationalContent before its declaration. Each class-link fixture now supplies its own explicit vulnerable-service record, avoiding a forward reference while retaining the same six positive class/service conditions. Exact-head CI pending.

## Section 18B(2)(c) — adult class traceability (25 December 2026)

Section18BAdultServiceClassDefinitionLinkedCompliant equates the adult service class with the complement of IsChild. The DVA child definition supplies the under-18 boundary; this is a derived interpretation exposed for review, not a separately enacted adult definition. Source: `source/section-18b-2-c-adult-service-class-definition-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Adult-class exclusion proof correction — 25 December 2026

The first adult-class CI run caught an argument-order error in the theorem excluding a child from the derived adult class. The equivalence yields a proof of not-IsChild from an adult-class assumption; that negation must be applied to the child proof. The theorem now applies the two propositions in the correct order. Exact-head CI pending.

## Section 18B(2)(e) — complaint-subject class traceability (25 December 2026)

Section18BComplaintSubjectDefinitionsComplete equates the three route classes with IsFunctionary, IsDvaSAPSMember and IsDvaPeaceOfficer respectively. The class links are exact; no mutual-exclusivity assumption is added. Source: `source/section-18b-2-e-complaint-subject-definition-links-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(d) — affected-child recipient traceability (25 December 2026)

IsDvaAffectedChild is the conjunction of IsChild and a separate affected-by-domestic-violence input. Section18BSceneAssistanceComplete requires its affected-child class definition to be equivalent to that predicate. Source: `source/section-18b-2-d-affected-child-recipient-definition-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B statutory-content tranche — accepted increments (25 December 2026)

The following statutory-content increments have passed exact-head full CI, including the Lean build, proof-hole/workspace checks and executable model inventory:

| Provision | Accepted formalisation | CI |
|---|---|---|
| s 18B(2)(e) | Typed complaint-institution coverage for functionaries, SAPS members and peace officers | [51695444869](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51695444869) |
| s 18B(2)(d) | Four responder/recipient scene-assistance routes | [51696027034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696027034) |
| s 18B(2)(h) | Direct further-services provision or referral alternative | [51696274723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696274723) |
| ss 18B(2)(a)–(b) | Child, disability and older-person service classes plus class-specific protective handling | [51696985632](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696985632) |
| s 18B(2)(c) | Adult service class derived from the DVA child boundary | [51697393425](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697393425) |
| s 18B(2)(e) | Complaint-subject labels linked to functionary, SAPS-member and peace-officer definitions | [51697574325](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697574325) |
| s 18B(2)(d) | Affected-child class linked to the child boundary plus an explicit affectedness input | [51697992305](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697992305) |

The operational-content record is also bound to the same joint directive-set identity as the five departmental issuers and consultation evidence, accepted with run 51695444869.

**U-003 remains open.** These are formalised statutory minima and internal evidence-continuity rules. They do not establish that final directives were issued, consulted upon, published in the Gazette, submitted to Parliament before taking effect, or amended/withdrawn. The actual instruments and external evidence remain required closure evidence.

## Section 18B(2)(e) — functionary-obligation register traceability (25 December 2026)

Section18BFunctionaryObligationCoverageComplete requires the public-education anchor list to equal the functionary-duty anchors derived from wholeActRules. The current register resolves to s 2A(2). This is register-relative; it does not close the Whole-Act/A5 completeness audit. Source: `source/section-18b-2-e-functionary-obligation-coverage-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(e) — functionary-duty component traceability (25 December 2026)

Section18BFunctionaryDuty maps the nine mandatory s 2A(2) reporting components to Section2AReportFacts. Section18BFunctionaryDutySatisfiedBySection2AReport and its compliance theorem connect education topics to the executable s 2A model. Further services under s 2A(2)(c) remain discretionary and are excluded from the mandatory list. Source: `source/section-18b-2-e-functionary-duty-components-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(e) functionary-duty proof correction — 25 December 2026

The first exact-head build of the new Section18BFunctionaryDuty-to-Section2AReport link succeeded, but the executable model inventory exposed a theorem proof that did not project the nine conjuncts of Section2ACompliant into the duty-specific goals. The proof now destructures the established statutory conjunction once and discharges each constructor case from its corresponding fact. No duty has been added or removed; the optional further-services limb remains outside the mandatory list. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(f)–(g) — accredited-shelter service-scope coverage (25 December 2026)

Replaced the opaque shelter-governance propositions with typed service-scope, service-standard and minimum-condition records. Every identified service scope requires at least one specified standard and one specified minimum condition, with no orphan records. Designation remains independent. No substantive service criteria or accreditation thresholds are invented. Positive and negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-f-g-shelter-service-scope-coverage-2026-12-25.md`.

## Section 18B(2)(f)–(g) — shelter service-scope traceability (25 December 2026)

Section18BShelterGovernanceComplete now requires an independent designation limb and complete, scope-bound service-standard and minimum-condition inventories. Each identified scope must be covered by both record types; records outside the directive's scope are rejected. Numeric identities are correlation keys only. Source: `source/section-18b-2-f-g-shelter-service-scope-coverage-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter/duty inventory regression repair — 25 December 2026

The first shelter-scope CI attempt exposed two verification-fixture issues, not a defect in the shelter predicates: the newly expanded positive shelter test retained the tail of the replaced aggregate test's old proof script, and the functionary-duty fixture theorem used `rfl` where list coverage required unfolding the inventory definition. The orphaned proof tail is removed and the duty-coverage theorem now unfolds the exact required list. The substantive model and regression cases are unchanged. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter proof projection refinement — 25 December 2026

The next executable-inventory run isolated the remaining shelter proof issue: the service-scope predicates were not being reduced by the broad integrated `simp` calls. A named, independently proved shelter-governance theorem now discharges the concrete service-scope fixture by computation and is registered as a simplification theorem for the integrated directive tests. The direct shelter negative tests continue to unfold the predicates and test missing/orphaned requirements. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter literal-fixture simp correction — 25 December 2026

The inventory expands the operational-content fixture to a literal shelter-governance record before simplification, so a simp theorem stated only for the fixture projection did not match the residual goal. The regression now proves and registers the exact literal record as a simp theorem, then derives the projection theorem from it. This preserves the model and makes the integrated proof's reduction path explicit. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(e) — registered SAPS duty coverage (25 December 2026)

Public education now requires exact coverage of the six SAPS-member duty anchors currently registered in WholeAct: ss 2(a)–(c), 3A(2), 4A(7)/(10), 8(4), 8(5)–(6), and 9(2)–(3). Positive, omission and duplication regressions added. This is register-relative, not a claim of exhaustive SAPS-duty semantics. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-saps-obligation-coverage-2026-12-25.md`.

## Section 18B(2)(e) — SAPS duty traceability (25 December 2026)

Section18BSAPSObligationCoverageComplete equates the public-education SAPS duty anchor list to the current Whole-Act register, which currently resolves to six anchors: ss 2(a)–(c), 3A(2), 4A(7)/(10), 8(4), 8(5)–(6), and 9(2)–(3). Register-relative only; Whole-Act completeness remains open. Source: `source/section-18b-2-e-saps-obligation-coverage-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter simplifier declaration-order correction — 25 December 2026

The literal shelter-governance simp theorem was correct but declared after the integrated operational-content example that needed it. Lean processes declarations sequentially, so it was unavailable to that earlier proof. The theorem and its projection lemma are now placed immediately after the fixture and before the integrated inventory examples. No predicates or tests were weakened. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B integrated proof projection completion — 25 December 2026

The latest inventory identified two further proof-maintenance points: the literal shelter fixture theorem needed to be explicitly supplied to the integrated simplifier after record reduction, and the public-education projection theorem still exposed the pre-SAPS-coverage conjunction. The integrated simp calls now include the exact literal shelter theorem, and the projection theorem includes the new SAPS duty coverage conjunct. No statutory predicate was relaxed. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter fixture comment cleanup — 25 December 2026

The declaration move left behind the old documentation comment at the former theorem location. It is removed so the risk-assessment regression comment attaches to its example normally. This is a syntax/documentation cleanup only. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Acceptance update — section 18B(2)(e), (f)–(g) (25 December 2026)

The SAPS registered-duty coverage and accredited-shelter service-scope model passed the full Lean build, executable model inventory, proof-hole checks and workspace checks at exact head `b411ce4b8a91927aa9070852107365b5c223d246`. CI: https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51701502455. The Whole-Act SAPS duty list remains register-relative; shelter records establish content coverage only, not actual accreditation or service adequacy.

## Section 18B(3) — disciplinary actor coverage (25 December 2026)

Replaced the two opaque disciplinary propositions with a typed route inventory requiring both the functionary and person labels. The labels are not asserted to be mutually exclusive; distinct sanctions or procedures are not imposed. Omission, duplication and unspecified-step regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-3-disciplinary-actor-coverage-2026-12-25.md`.

## Section 18B(3) — disciplinary actor traceability (25 December 2026)

Section18BDisciplineComplete requires route coverage for both functionary and person labels and specified adequate steps for every route. The labels are not assumed disjoint and no sanction taxonomy is invented. Source: `source/section-18b-3-disciplinary-actor-coverage-2026-12-25.md`. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(3) discipline record-shape correction — 25 December 2026

The first disciplinary-route CI run exposed a record-shape omission: the operational-content field still referenced the former `Section18BDiscipline` record, while the new completeness predicate accepted a bare route list. The model now retains a typed `Section18BDiscipline` wrapper containing the route list, and the direct regression fixtures use that same record shape. This preserves the intended semantics and resolves downstream record-update typing. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(3) disciplinary route proof migration — 25 December 2026

The route-record wrapper is now in place. The first follow-up inventory identified residual verification fixtures from the former two-field structure and a finite-list membership goal not reduced by the prior simp set. The full-directive negative fixture now supplies the typed functionary/person routes; integrated proof lists explicitly unfold the required actor-class inventory, and the positive route proof evaluates the finite record. No disciplinary requirement was removed. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(1) — directive subject-matter and purpose boundary (25 December 2026)

The integrated directive model now requires four cumulative s 18B(1) components: reasonable necessity/expediency, for functionaries or other relevant persons, concerning their dealing with domestic-violence incidents, and directed to achieving the Act's objects. The purpose record must share the joint directive-set identity already used for issuance, consultation and operational content. Open-textured assessments remain explicit inputs. Positive/negative regressions cover missing limbs and mismatched directive-set identity. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-1-directive-purpose-boundary-2026-12-25.md`.

## Section 18B(1) and (3) — accepted formalisation increments (25 December 2026)

- **s 18B(1) purpose boundary:** four cumulative statutory scope/purpose components are represented and linked to the same joint directive-set identity as issuer, consultation and operational-content evidence.
- **s 18B(3) disciplinary actor coverage:** typed routes require both the functionary and person labels, with adequate disciplinary steps specified for each. The labels are not assumed mutually exclusive; no unexpressed sanctions or procedures are invented.

Both increments passed exact-head full CI [run 51747169571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747169571) at code head `f571bc586dcd8b828f8ae839b2cddcccc3fc367f`, including the full Lean build and executable model inventory. The purpose/adequacy standards remain open-textured legal evaluations. External evidence of actual directives and their operation remains outstanding under U-003.

## Section 18A(3) — defined clerk disciplinary class (25 December 2026)

The s 18A(3) disciplinary class is now linked by exact equivalence to the DVA's defined clerk-of-the-court predicate, including the qualifying assistant-clerk alternative. The class link is distinct from any finding that a clerk failed to comply. No sanction or disciplinary procedure is invented; adequacy remains an open-textured statutory evaluation. Positive and negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18a-3-defined-clerk-discipline-class-2026-12-25.md`.

## Section 18A(3) assistant-clerk regression correction — 25 December 2026

The initial class-link tranche included a malformed extra negative example that asserted the valid statutory clerk-class predicate was invalid. That assertion was logically false and has been removed. It is replaced with a direct positive boundary test for the assistant-clerk alternative in the DVA definition. The substantive class-equivalence model and the genuine negative test against an empty class definition are unchanged. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18A(3) — defined clerk disciplinary class acceptance (25 December 2026)

The s 18A(3) disciplinary class is linked by exact equivalence to the DVA's defined clerk-of-the-court predicate, including the qualifying assistant-clerk alternative. The class link is distinct from any finding that a clerk failed to comply. No sanction or disciplinary procedure is invented; adequacy remains an open-textured statutory evaluation. Positive/negative regressions passed exact-head full CI [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571), code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`. Source: `source/section-18a-3-defined-clerk-discipline-class-2026-12-25.md`.

## Section 18A(4) — amendment/withdrawal procedure (25 December 2026)

The model now requires any actual amendment or withdrawal event to follow the original s 18A issuance route: Director-General issuance, Gazette publication, Ministerial submission to Parliament, and submission before taking effect. Officeholder identity may change; the procedural sequence is compared. A no-change path is explicit. Positive/negative regressions cover pre-effect submission and missing change evidence. Exact-head full CI [52332553136](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52332553136) passed; accepted. The construction of "in like manner" remains subject to independent legal review. Source: `source/section-18a-4-amendment-withdrawal-like-manner-2026-12-25.md`.

## Section 18A(4) change-kind refinement (25 December 2026)

The change-event model now distinguishes the two statutory alternatives with a dedicated `Section18AChangeKind` inductive type (`amendment` or `withdrawal`) rather than an uninformative Boolean. Both routes have positive examples and share the same like-manner procedure checks. Exact-head full CI [52341921383](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52341921383) passed at code head `b93c7e1ac3cde9ae74f0daebc8580ffaaae99084` after correcting the conditional-duty projection.

## Section 18A(3) — R.3282 disciplinary implementation link (25 December 2026)

The Act-level clerk disciplinary safeguard is linked to the R.3282 directive 9 clerk route, including the DVA-defined clerk qualification, misconduct consequence, Public Service Regulations/Resolution 2 framework and same-instrument identity. An explicit adequacy assessment remains required; misconduct classification alone is not assumed adequate. Positive/negative regressions cover instrument mismatch and missing adequacy assessment. Exact-head full CI [52344386961](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52344386961) passed, including executable model inventory. Source: `source/section-18a-3-r3282-clerk-discipline-link-2026-12-25.md`.

## Section 18B(2)(e) — public communication about the Act (25 December 2026)

The public-education model now requires both explanation of the Act's provisions and public communication about the Act as distinct mandatory content. No channel, frequency, language or campaign format is invented. Positive/negative regression and projection added. Exact-head full CI [52344823812](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52344823812) passed, including executable model inventory. Source: `source/section-18b-2-e-public-communication-2026-12-25.md`.


## Section 18A(3) R.3282 disciplinary proof projection correction (25 December 2026)

The first integrated R.3282 implementation build found a projection mismatch: the consequence theorem returns both the misconduct finding and the disciplinary-framework application, while the regression asked only for the misconduct component. The verification now explicitly projects the first conjunct. The model's consequence predicate and statutory content are unchanged. Initial CI [52345222099](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52345222099) built Lean but failed executable inventory on an invalid implication projection; corrected in code head `f6c4a9a272e26353c3ae46cce498db0cca388200`, exact-head CI pending.

## Section 18A(3)–(4) acceptance — R.3282 discipline and change procedure (25 December 2026)

The R.3282 directive 9 clerk disciplinary route is linked to the Act-level s 18A(3) safeguard, the DVA-defined clerk class, the misconduct consequence and the Public Service Regulations/Resolution 2 framework. Same-instrument identity and an explicit adequacy assessment are required. Section 18A(4) amendment and withdrawal events are distinguished by a typed change-kind and must follow the original Director-General/Gazette/Ministerial parliamentary-submission sequence. Exact-head full CI [run 51749402272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51749402272) passed for code head `667c7574a745f8b5d450c9fb2b09c4bacc14264b`. Independent legal review of the "in like manner" construction and adequacy of directive 9 remains open.

## Section 18B(2)(e) public communication acceptance (25 December 2026)

Public education now requires explanation of the Act's provisions and public communication about the Act as distinct mandatory content. Exact-head full CI [run 51749484781](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51749484781) passed for code head `71a57a7eda3cecdcbf4ba45c6a8c252c8a5c04b4`. Communication channels, frequency and campaign formats remain unspecified unless supplied by authoritative directives.

## Section 18B(2)(f)–(g) — designated shelter identity linkage (25 December 2026)

Service scopes now carry a shelter identity and must belong to the directive's designated-accredited-shelter class. Standards and minimum conditions are keyed to the same shelter/scope pair; cross-shelter substitution is rejected. Accreditation criteria remain an external qualification input, and no real-world accreditation or adequacy is inferred. Positive/negative regressions added. Initial CI [52346307945](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52346307945) caught fixture actor-identity reduction and invalid capture-kind errors; corrected code head `f735b76957758c5257c031ade8d130a25d7efdc0` passed exact-head full CI [52346573409](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52346573409), including executable model inventory. Source: `source/section-18b-2-f-g-shelter-designated-identity-link-2026-12-25.md`.


## Section 18B shelter identity proof projection correction (25 December 2026)

The new shelter governance predicate adds a designated-class membership conjunct between designation and the standards/minimum-condition predicates. The positive literal fixture proof now explicitly discharges that membership proposition before the two service-record predicates. This is a proof-shape correction; the service/shelter identity requirements are unchanged. Initial CI [52347067480](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52347067480) caught omitted complainant-identity unfolding in fixtures; corrected code head `35c37e32718ba83c14a606b8876357cec8183d12` passed exact-head full CI [52347342538](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52347342538), including executable model inventory.

## Section 18B shelter coverage predicate refinement (25 December 2026)

The first identity-linked implementation used proposition-level list membership inside Boolean list folds; Lean could not synthesize the required decidability for the record expressions. The coverage predicates now use explicit Boolean pairwise identity comparisons using Nat equality with List.any/List.all. The substantive contract is unchanged: every standard and minimum-condition record must correspond to a declared shelter/scope pair, and every declared pair must have at least one record of each kind. Additional regressions reject cross-shelter substitution and orphan standards, alongside the existing missing-record, mismatched-scope, unspecified-content and non-designated-shelter cases. Initial CI [52348245530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52348245530) found a cross-module private fixture reference in executable inventory; corrected with a local fixture in code head `1dada48002e02170b473a32d4b4f3ed8aa77db64`, exact-head CI pending.

## Section 17(1)(a) — typed s 7 order-term and breach-event continuity (25 December 2026)

The s 17(1)(a) offence route now uses a typed `Section7OrderTermRecord` and separately identified `Section7OrderBreachEvent`. The term-source enum distinguishes s 7(1), (2), (3), (4), (4A), (5), (6) and (7)(b); s 7(7)(a) is correctly excluded as a no-refusal rule. The issued order, included term, respondent, alleged breach-event identity and actual conduct-to-term finding must correlate. Positive regressions include both a s 7(1) prohibition and a s 7(2) additional-condition/recommendation term. Negative cases reject missing issuance/inclusion and mismatched order, term, respondent, event identity or contravention finding. Underlying term validity remains governed by the separate s 7 rules; common-law fault, evidential admissibility, proof standards and defences remain open. **Accepted:** exact-head full CI [51756903424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756903424) passed for code head `a39f3ab9f60f690b592b49c4ef4674d3051ec87a`, including the full Lean build and executable model inventory. Source: `source/section-17-1-a-typed-order-term-breach-event-link-2026-12-25.md`.

## Section 17(1)(b)–(c) — identified publication and court-direction breach events (25 December 2026)

The s 17(1)(b) model now uses `Section17IdentityPublicationEvent`, binding the alleged event, publication identity and affected party to the versioned s 11 publication facts. It also requires the generic offence facts to agree with the event on identity-revealing capacity and actual occurrence. The s 17(1)(c) model now uses `Section17CourtDirectionBreachEvent`, binding the alleged breach event to the same issued direction and court, and correlating actual non-compliance with the offence facts. The pre-/post-14-April-2023 direction-scope boundary and DVA court qualification remain intact. Positive and negative regressions cover event, publication, party, direction and court mismatches, non-occurrence, unissued directions and absent non-compliance. **Accepted:** exact-head full CI [51757811280](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51757811280) passed for code head `b37b158c61ca6e03894da110fb2c7706f62826b2`, including the full Lean build and executable model inventory. Common-law fault, evidential admissibility, proof standards and defences remain open. Source: `source/section-17-1-b-c-identified-publication-and-direction-events-2026-12-25.md`.


| DVA s 1(1), “elder abuse” | Act 14/2021 s 2; Older Persons Act s 30(2) cross-reference only | `DVASection1ElderAbuseFacts`; `DVASection1ElderAbuseDomesticRelationshipLinked`; `DVASection1ElderAbuseQualifies` in `DVAActOnly/ElderAbuse.lean` | Older Persons Act s 30(2) qualification is opaque; the DVA's express domestic-relationship condition is enforced using DVA s 1 relationship evidence for the same complainant/respondent; older-person identity is linked to complainant. No external age, conduct, trust, harm/distress or other OPA content imported. Exact-head full CI [52170995552](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52170995552) passed. | `source/dva-section1-elder-abuse-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-elder-abuse-2026-12-27.md` |
| DVA s 1(2)(a)–(b) | Act 14/2021 s 2 | `DVASection1ThirdPartyHarassmentReliefFacts`; `DVASection1ThirdPartyHarassmentReliefQualifies`; `DVASection1ConcurrentThirdPartyApplicationFacts`; `DVASection1ConcurrentThirdPartyApplicationQualifies` in `DVAActOnly/ThirdPartyHarassmentRelief.lean` | Paragraph (a): actual third-party commission, DVA counterfactual and opaque external harassment qualification; consequence is non-preclusion only. Paragraph (b): same complainant/actor, DVA s 4 application, paragraph (a) relief application and simultaneity; no external merits imported. Exact-head full CI [52176677591](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52176677591) passed. | `source/dva-section1-third-party-harassment-relief-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-2-a-b-third-party-relief-2026-12-27.md` |
| DVA s 1(2)(c) | Act 14/2021 s 2 | `DVASection1ThirdPartyDeemingFacts`; `DVASection1ThirdPartyDeemingQualifies`; `DVASection1RespondentPersonalAttribution` in `DVAActOnly/ThirdPartyDeeming.lean` | Where a respondent uses a qualifying third-party actor to commit an act of domestic violence against the complainant, the respondent is separately attributed personal commission for DVA purposes. Same respondent/complainant/actor and actor-evidence identities; the specific "used" route is required. Exact-head full CI [52176561511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52176561511) passed. | `source/dva-section1-third-party-deeming-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-2-c-third-party-deeming-2026-12-27.md` |
| DVA s 1(1), “respondent” and “third party actor” | Act 14/2021 s 2 | `DVASection1RespondentFacts`; `DVASection1ThirdPartyActorFacts`; `DVASection1RespondentQualifies`; `DVASection1ThirdPartyActorQualifies` in `DVAActOnly/RespondentAttribution.lean` | Respondent's DVA domestic-relationship gateway plus direct OR third-party-use route; third-party actor's no-relationship status, three respondent-nexus alternatives and two commission/aiding alternatives; same-party identities. Exact-head full CI [52175049149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175049149) passed. | `source/dva-section1-respondent-third-party-actor-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-respondent-third-party-actor-2026-12-27.md` |
| DVA s 1(1), final definition “this Act” | Act 14/2021 s 2 | `DVASection1ThisActExternalReference`; `dvaSection1ThisActIncludedReferences` in `DVAActOnly/ThisActDefinition.lean` | Preserves the DVA's literal "includes the regulations" reference as one external-reference marker only. No regulation content or operation is imported or formalised. Exact-head full CI [52177056633](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52177056633) passed. | `source/dva-section1-this-act-definition-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-this-act-2026-12-27.md` |
| DVA s 1(1), “weapon” | Act 14/2021 s 2 | `DVASection1WeaponEvidence`; `DVASection1WeaponQualifies` in `DVAActOnly/Weapon.lean` | Six paragraph (a) classes retain an opaque Firearms Control Act s 1 qualification; paragraph (b) is a distinct residual-object route and excludes paragraph (a) objects, requiring likely grievous bodily harm OR likely dangerous wound if used to commit an assault. No Firearms Control Act content imported. Exact-head full CI [52175429146](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175429146) passed. | `source/dva-section1-weapon-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-weapon-2026-12-27.md` |
| DVA s 1(1), “coercive behaviour” | Act 14/2021 s 2 | `DVASection1CoerciveBehaviourFacts`; `DVASection1CoerciveBehaviourQualifies` in `DVAActOnly/CoerciveBehaviour.lean` | Two alternatives: compel abstention from an act the complainant has a lawful right to do, OR compel an act the complainant has a lawful right to abstain from. Common compulsion/force; lawful-right proposition remains opaque; no pattern/frequency/effect requirement added. Exact-head full CI [52171372965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52171372965) passed. | `source/dva-section1-coercive-behaviour-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-coercive-behaviour-2026-12-27.md` |
| DVA s 1(1), “controlling behaviour” | Act 14/2021 s 2 | `DVASection1ControllingBehaviourFacts`; `DVASection1ControllingBehaviourQualifies` in `DVAActOnly/ControllingBehaviour.lean` | Behaviour towards complainant with effect of dependence OR subservience to respondent; four "includes" examples remain non-exhaustive and do not gate qualification. No pattern/frequency requirement added. Exact-head full CI [52171731823](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52171731823) passed. | `source/dva-section1-controlling-behaviour-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-controlling-behaviour-2026-12-27.md` |


| DVA s 1(1), “educator” | Act 14/2021 s 2; external school/FET/higher-education definitions retained as opaque inputs only | `DVASection1EducatorFacts`; `DVASection1EducatorQualifies` in `DVAActOnly/Educator.lean` | Teaching/education/training OR professional educational services (professional therapy, education psychological services, other service); eight public/private institution classes; external qualification only for the three expressly referenced institution groups; exclusively-extracurricular appointment carried without becoming a separate gate. Exact-head full CI [52177572803](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52177572803) passed. | `source/dva-section1-educator-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-educator-2026-12-27.md` |
| DVA s 1(1), “electronic communication” | Act 14/2021 s 2; ECA 36/2005 service/network dependencies | `ElectronicPayload`; `ElectronicCommunicationQualification`; `IsDvaElectronicCommunication` | Open-ended payload list now includes an externally characterised additional representation; disclosure by qualifying service remains a separate proposition; event/service/provider identity linkage remains open. | `source/b1-primary-source-reconciliation-section-1-electronic-communication-2026-12-25.md` |


| DVA s 1(1), “emergency monetary relief” | Act 14/2021 s 2; Maintenance Act 99/1998; DVA child/disability definitions; Older Persons Act s 1 | `EmergencyCompensationFacts`; `EmergencyMaintenanceFacts`; `QualifiesAsEmergencyCompensation`; `QualifiesAsEmergencyMaintenance` | Compensation timing/causation and non-exhaustive loss list; maintenance beneficiary class, care, duty, pending proceedings and beneficiary-specific age/disability gates. | `source/b1-primary-source-reconciliation-section-1-emergency-monetary-relief-2026-12-25.md` |
| DVA s 1(1), “expose a child to domestic violence” | DVA s 1 child definition; Act 14/2021 s 2 | `DVASection1ChildExposureFacts`; `DVASection1ChildExposureQualifies`; `DVASection1ChildExposureUnderlyingEventLinked` in `DVAActOnly/ChildExposure.lean` | Under-18 DVA child, intentionality, see/hear/experience-effects alternatives; same complainant/respondent underlying event; DVA third-party actor attribution preserved as an opaque internal predicate. Underlying event qualification remains an explicit DVA-internal integration input. Exact-head full CI [52182894315](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182894315) passed at the corrected child/event identity fixture head. | `source/dva-section1-child-exposure-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-child-exposure-2026-12-27.md` |
| DVA s 1(1), domestic-violence paragraph (i), unauthorised entry | Act 14/2021 s 2 | `DVASection1UnauthorisedEntryFacts`; `DVASection1UnauthorisedEntryQualifies` in `DVAActOnly/UnauthorisedEntry.lean` | Four premises classes: permanent/temporary residence, workplace and place of study; entry without consent; corresponding non-sharing condition; direct respondent/third-party actor attribution. No extra harm/remaining condition. Exact-head full CI [52173302218](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52173302218) passed. | `source/dva-section1-unauthorised-entry-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-unauthorised-entry-2026-12-27.md` |
| DVA s 1(1), domestic-violence paragraph (j), residual conduct | Act 14/2021 s 2 | `DVASection1ResidualDomesticViolenceFacts`; `DVASection1ResidualDomesticViolenceQualifies` in `DVAActOnly/ResidualConduct.lean` | Six nature alternatives; conduct towards complainant; residual status other than (a)–(i); actual harm OR reasonable belief of potential harm. The harm clause is confined to (j), not imposed on (a)–(i). Exact-head full CI [52173764365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52173764365) passed. | `source/dva-section1-residual-conduct-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-residual-conduct-2026-12-27.md` |
| DVA s 1(1), “harassment” | Act 14/2021 s 2 | `DVASection1HarassmentFacts`; `DVASection1HarassmentQualifiesUnder`; `DVASection1HarassmentCommunicationEvidenceLinked`; `DVASection1HarassmentParagraphABeliefScope` in `DVAActOnly/Harassment.lean` | Nine paragraphs and ten mechanisms; paragraph (f) has two entry alternatives; paragraph (g) requires property exclusively used by or in the complainant's possession (no vested-interest alternative); paragraph (a) belief scope remains U-078. Core integration CI pending. | `source/dva-section1-harassment-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-harassment-2026-12-25.md` |
| DVA s 1(1), “sexual harassment” | Act 14/2021 s 2; DVA related-person definition | `DVASection1SexualHarassmentFacts`; `DVASection1SexualHarassmentQualifies`; `DVASection1SexualHarassmentContentNatureQualifies` in `DVAActOnly/SexualHarassment.lean` | Four independent routes; six paragraph (b) conduct kinds; explicit/implicit modes; disjunctive content natures; same-respondent actor and complainant target; same-complainant related-person link; implied/expressed promise/threat and actual reprisal. Exact-head core CI pending. | `source/dva-section1-sexual-harassment-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-sexual-harassment-2026-12-25.md` |
| DVA s 1(1), “spiritual abuse” | Act 14/2021 s 2 | `DVASection1SpiritualAbuseFacts`; `DVASection1SpiritualAbuseMechanism`; `DVASection1SpiritualAbuseQualifies` in `DVAActOnly/SpiritualAbuse.lean` | Three alternative routes; cumulative hatred/incitement conditions; prevention plus six freedom-interest classes; manipulation to justify/rationalise abuse; same respondent/actor identity. Exact-head full CI [52170088676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52170088676) passed. | `source/dva-section1-spiritual-abuse-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-spiritual-abuse-2026-12-27.md` |
| DVA s 1(1), “damage to property” | Act 14/2021 s 2 | `DVASection1DamageToPropertyFacts`; `DVASection1DamageToPropertyQualifies`; `DVASection1PropertyNexusEvidence` in `DVAActOnly/DamageToProperty.lean` | Actual wilful damage/destruction OR threat; property belonging to, possessed or controlled by complainant, OR vested interest; same property/complainant and actor/respondent links. Exact-head full CI [52170531182](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52170531182) passed. | `source/dva-section1-damage-to-property-2026-12-27.md`; `source/b1-primary-source-reconciliation-section-1-damage-to-property-2026-12-27.md` |
| DVA s 1(1), “emotional, verbal or psychological abuse” | Act 14/2021 s 2 | `EmotionalAbuseFacts`; `EmotionalAbuseQualifies` | General opening standard is modelled; eight “including” examples and their individual qualifiers remain open for typed evidence annotations. | `source/b1-primary-source-reconciliation-section-1-emotional-verbal-psychological-abuse-2026-12-25.md` |


**Combined code verification:** code head `67a95ffc0d7e9756c59c4a2662b14e9f371fbbaf` passed full Lean build and executable inventory in [CI run 51771861073](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771861073). B1 nested register: 678 unique IDs; B1 locator ledger: 663 rows.


## CPA s 60(11B) — expanded bail disclosure interface (25 December 2026)

| Source provision | Lean declaration | Coverage / status |
|---|---|---|
| CPA s 60(11B)(a)(i) | `CPASection60_11B_DisclosureFacts.previousConvictionStatusDisclosed` | Prior-conviction status; implemented; exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489) passed |
| CPA s 60(11B)(a)(ii) | `pendingChargesStatusDisclosed`, `bailStatusForPendingChargesDisclosed` | Pending charges and, conditionally, bail status only where charges are pending; implemented; exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489) passed |
| CPA s 60(11B)(a)(iii) | DVA, PHA and similar-order fields in `CPASection60_11B_DisclosureFacts` | DVA s 5/s 6, PHA s 3/s 9 and other-law similar orders; whether issued and, conditionally, whether still in force; implemented; exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489) passed |
| CPA s 60(11B)(a)(iv) | Four distinct correctional-status disclosure fields | Correctional supervision, day parole, parole and medical parole; implemented; exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489) passed |
| CPA s 60(11B)(b) | `cpa_60_11b_counsel_submission_requires_accused_declaration` | Written/oral counsel submission requires court to require accused declaration; implemented; exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489) passed |
| CPA s 60(11B)(c) | Trial-record and testimony fields plus projection theorem | Paragraph (a) information excluded, remainder of bail record forms part of trial record; testimony warning/admissibility; implemented; exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489) passed |
| CPA s 60(11B)(d) | `cpa_60_11b_wilful_noncompliance_triggers_offence` | Wilful non-disclosure/false information offence trigger; maximum imprisonment represented as 24 months; implemented; exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489) passed |

The composite `Section3CPASection60_11B_Link` ties the expanded disclosure facts to the section 3 arrest execution and existing bail-path accused identity. `CPASection60_11B_LegacyRecordConsistent` requires the overlapping legacy DVA-only and expanded propositions to agree, including the four distinct correctional-status disclosures. The expanded interface is not yet a migration of every legacy DVA-only consumer; the consistency guard prevents contradictory overlap. The full interface passed exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489).


## Sections 4(6)–(7), 5(1) and 6(1A)/6(2) — evidence lifecycle and stage continuity (25 December 2026)

| DVA source | Model | Verified coverage |
|---|---|---|
| s 4(6) | `Section4SupportingAffidavitFacts`, `Section4SupportingAffidavitPermitted` | Knowledgeable-person affidavit is permissive; no universal affidavit filing prerequisite. |
| s 4(7)(a)–(b) | `Section4RepositoryCaptureEvidence`, `Section4CaptureSubmissionBoundaryLink`, `Section4SupportingAffidavitSubmissionIdentityLink` | Capture and immediate submission are distinct; all captured affidavit identities must be submitted on the ordinary route; urgent direct route does not activate the ordinary submission duty. |
| s 5(1) | `Section5AdditionalEvidenceLifecycleLink` | Discretionary additional evidence; oral/affidavit form; same item and initial-consideration record stage when received. |
| s 6(1A)/s 6(2) | `Section6PriorEvidenceContinuityLink`, `Section6FurtherEvidenceLifecycleLink` and joined route wrappers | Prior s 5(1) evidence remains the same item at the hearing; further evidence is separately conditional on court direction and adduction, and must enter the hearing record as the same item. |

Exact-head full CI passed for corrected code head `c1b62083e1c1bb651caaece514ba234387de0f83` in [run 51675417813](https://github.com/zharia/legal-za-domestic-violence-act), including executable model inventory. This closes U-087 for the DVA statutory lifecycle. Document identity and record inclusion do not prove authenticity, admissibility, truth, evidential weight or final findings; those are not additional elements created by the cited DVA provisions. U-082 remains open for complete real-world document inventory, repository/directive operation and the s 6A commencement boundary.


## Section 1 “weapon” — s 18(1)(b)(ii) consumer proof

The s 18(1)(b)(ii) weapon-threat branch is linked to the DVA s 1 “weapon” definition through `Section18AggravatingFacts.WeaponThreatDefinitionLinked` and `Section18AggravatingFacts.WeaponThreatEvidenceQualified` in `DomesticViolence/Prosecution.lean`. Theorems `section18_weapon_threat_requires_dva_weapon` and `section18_no_weapon_threat_no_dva_weapon_evidence` prove the positive classification and negative orphan-evidence boundary. Exact-head full CI passed at code head `2d5009819e66618f71ee7932f74bc9a210fa2633` in run [51813216723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51813216723). U-096 separately preserves the unresolved legal reach of the trailing authorisation proviso.


## Section 19(1)(c) — DVA child recipient qualification (25 December 2026)

| Source | Model | Required relationship |
|---|---|---|
| DVA s 1(1), “child” | `IsChild` | Strictly under 18. |
| DVA s 19(1)(c), substituted by Act 14/2021 s 25 | `Section19LegalAidChildRecipientQualified` | When recipient class is `.child`, the age evidence identity must equal the legal-aid recipient identity and the supplied age must satisfy `IsChild`. |
| DVA s 19(1)(c), five recipient alternatives | `Section19LegalAidWithinPower` | The child gate is composed with the existing disability gate; complainant, respondent, disability and older-person alternatives do not activate the child-age condition. Existing appropriate-case, State-expense, Legal Aid South Africa consultation and protection-order-application-purpose conditions remain. |

Positive/negative regressions cover age 17, missing evidence, identity mismatch, age 18, non-child independence and the substituted regulation-subject wrapper. Exact-head full CI passed for code head `9bb934e6743c2323e5b37623b76e5885ec0ca644` in [run 51814247743](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51814247743), including executable model inventory. U-097 is closed for this bounded consumer. This remains a regulation-making subject, not an individual entitlement; older-person qualification and wider recipient-class reconciliation remain separate.


## Section 19(1)(c) — complainant/respondent recipient definition links (25 December 2026)

| Source | Model | Required relationship |
|---|---|---|
| DVA s 1(1), “complainant” | `ComplainantDefinitionAssessment.Qualifies` | For recipient class `.complainant`, assessment person equals `recipientIdentity` and the statutory complainant definition qualifies. The principal complainant allegation and child-in-care alternative remain represented. |
| DVA s 1(1), “respondent” | `RespondentDefinitionAssessment.Qualifies` | For recipient class `.respondent`, assessment person equals `recipientIdentity` and the statutory respondent definition qualifies. Direct commission OR use of a third-party actor remains represented. |
| DVA s 19(1)(c), substituted by Act 14/2021 s 25 | `Section19LegalAidWithinPower` | The two definition gates are conditional on their own recipient classes; child, disability and older-person alternatives remain independent. The regulation-making subject retains the appropriate-case, State-expense, Legal Aid South Africa consultation and protection-order-application purpose conditions. |

Positive/negative regressions cover same-recipient positive cases, absent evidence, identity mismatch, missing principal allegation and respondent with neither personal act nor third-party use. Exact-head full CI passed for code head `3c4473ce3b28fa73443d74a7ee018a98561b7600` in [run 51817055464](https://github.com/zharia/legal-za-domestic-violence-act), including executable model inventory. U-098 is closed for these two DVA-defined recipient classes. Older-person qualification remains an external dependency.


## Section 19(1)(c) — older-person recipient qualification (25 December 2026)

| Source | Model | Required relationship |
|---|---|---|
| DVA s 19(1)(c), substituted by Act 14/2021 s 25 | `Section19LegalAidOlderPersonRecipientQualified` | For recipient class `.olderPerson`, evidence identity must equal `recipientIdentity` and the supplied `OlderPersonStatus.qualifiesUnderOlderPersonsAct` proposition must hold. |
| Older Persons Act (external statutory qualification) | `OlderPersonStatus` | The DVA model consumes the established external-law qualification interface; it does not invent an age threshold or claim to formalise the external Act in this increment. |

Regressions cover positive same-recipient status, missing evidence, identity mismatch and false external qualification. Exact-head full CI passed for code head `dad668ae702cd64e23065947212df25ee9a6f354` in [run 51818130657](https://github.com/zharia/legal-za-domestic-violence-act), including executable model inventory. U-099 is closed for the DVA s 19 consumer link.


## Section 5A(2)(b) → section 5A(3) warning-offence identity continuity (25 December 2026)

| Source | Model | Required relationship |
|---|---|---|
| DVA s 5A(2)(b) | `Section5AWitnessWarningFacts` | A person attending DVA proceedings, not subpoenaed as a witness, is warned by the court to remain; the warning record carries a person and event correlation token. |
| DVA s 5A(3) | `Section5AWitnessDutyFacts` / `Section5AWarningOffenceIdentityLinked` | The offence route must rely on the warned-person branch, bind the offence subject to the warned person, and bind the offence record to the same warning event. The four enumerated failure alternatives remain unchanged. |

Positive and negative regressions cover same-person/same-event continuity, identity mismatch, missing event identity and subpoena-branch substitution. Exact-head full CI passed for code head `1d69f51e3d9c295ba725cd54c264af2b9fbdcf48` in [run 51819298604](https://github.com/zharia/legal-za-domestic-violence-act), including executable model inventory. U-100 is closed for the warning-specific route; real-world warning validity and offence proof remain evidential questions.


## Section 5A(1) → section 5A(3) subpoena-offence identity continuity (25 December 2026)

| Source | Model | Required relationship |
|---|---|---|
| DVA s 5A(1) | `Section5ASubpoenaFacts` / `Section5ASubpoenaOffenceIdentityLinked` | The prescribed-manner subpoena and qualified-court route must identify the same subpoenaed person and same subpoena event as the s 5A(3) offence record. |
| DVA s 5A(3) | `Section5AWitnessDutyFacts` | The offence route relies on the subpoenaed-person branch, not the separate warned-attendee branch; the existing four enumerated failure alternatives remain unchanged. |

Positive/negative regressions cover same-person/same-event continuity, person mismatch, event mismatch, missing event token and warning-branch substitution. Exact-head full CI passed for code head `8609c8a0600ca95616e1af0a1f5f33859af78e60` in [run 51819827563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51819827563), including executable model inventory. U-101 is closed for the subpoena-specific route; service/receipt and criminal-proof questions remain external/evidential.


## Section 5A(1) → section 5A(3)(d) specified-material identity continuity (25 December 2026)

| Source | Model | Required relationship |
|---|---|---|
| DVA s 5A(1) | `Section5ASubpoenaFacts` | The subpoena record carries the identity of the particular book, document or object specified for production, alongside the existing prescribed-manner, evidence-essentiality and court-power conditions. |
| DVA s 5A(3)(d) | `Section5AWitnessDutyFacts` / `Section5ASubpoenaMaterialOffenceIdentityLinked` | The alleged failure must be non-production; the offence record's material identity must equal the subpoena's material identity. The existing same-person and same-subpoena-event requirements remain prerequisites. |

Positive and negative regressions cover same material, subpoena material mismatch, offence material mismatch and missing subpoena material identity. Exact-head full CI [51823679810](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51823679810) passed for corrected code head `68ecbf2b254a55b2c08f264119125cc4c5540c70`, including executable model inventory. U-102 is resolved for the bounded specified-material identity link. Service, control, legal duty to produce, culpability and criminal proof remain external/evidential questions.


## DVA s 1 “clerk of the court” → R.3282 directive 2(2) annual-training record (25 December 2026)

| Source | Model | Required relationship |
|---|---|---|
| DVA s 1(1), “clerk of the court” | `ClerkQualification` / `IsDvaClerkOfCourt` | A qualifying clerk is appointed under s 13 of the Magistrates' Courts Act or is an assistant clerk so appointed. |
| DVA s 18A(1)–(2); R.3282 directive 2(2) | `R3282ClerkTrainingParticipantLink` / `R3282ClerkTrainingParticipantLinkedCompliant` | The individual training-register entry must identify the same clerk as the DVA qualification record, require clerk compliance and annual training, and carry an individual attendance record. |

Regressions accept both statutory appointment alternatives and reject wrong register identity, absence of both appointment routes and missing attendance evidence. Exact-head full CI [51824841247](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51824841247) passed for code head `fd17c9a9f0f42aecfba18b4fc21f063a64341cbe`, including executable model inventory. U-103 is resolved for this bounded actor-to-training-record link. Identity equality is not authentication; training content/adequacy and R.3282's prior parliamentary-submission/effect evidence remain separate.


## Section 1 “court” → section 4A application and safety-monitoring notice (25 December 2026)

| Source | Model | Required relationship |
|---|---|---|
| DVA s 1(1), “court” | `CourtQualification` / `IsDvaCourt` | The application-receiving court must be a Magistrates' Court for a district contemplated by the Magistrates' Courts Act. |
| DVA s 4A(1)(b), (4)–(6) | `Section4ACourtDefinitionLink` | The application court identity must equal the qualified-court identity. If a notice is issued, the decision-court identity must equal the application court identity. No notice means no fictitious decision-court identity, but does not waive qualification of the application court. |

The existing territorial-jurisdiction and sworn-information assessment predicates remain independent. Regressions cover same-court continuity, non-DVA court, application/qualification mismatch, decision-court substitution and the no-notice boundary. Exact-head full CI [51825814800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51825814800) passed for code head `b06285fda89566095714b88adfee802f5e5e7518`, including executable model inventory. U-104 is resolved for the bounded s 4A court-definition link.


## Section 1 “court” definition — identified operative consumer closure (25 December 2026)

The 3 April 2024 comparison snapshot's identified operative DVA court uses in ss 4, 4A, 5, 5A, 5B, 5C, 6–13 and 15 now have typed court-qualification links. The s 4A link binds the application-receiving court and any issued-notice decision court to the same `IsDvaCourt` identity. Literal hits in s 16 (external statute title), s 18A (clerk actor wording) and the Schedule (amendments to external Acts) are classified separately and are not additional DVA court-power uses. Combined exact-head full CI [51825814800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51825814800) passed for code head `b06285fda89566095714b88adfee802f5e5e7518`, including the s 4A link and executable model inventory. Bounded A5 disposition: the identified “court” consumer tranche is closed for this comparison snapshot; source authority/version and independent legal review remain open.


## Section 1 occupational and ministerial definition-use crosswalk — 25 December 2026

The A5 crosswalk now records the identified direct consumers together rather than leaving the definition matrix at declaration-only status:

- **Functionary / medical practitioner / social worker / educator / care giver:** `IsFunctionary` requires typed embedded evidence for the four direct occupational/care branches; the NHA/designated health-care-personnel, public-health-employment/DG Health, and Ministerial Gazette routes remain distinct. The typed evidence is inherited by the original s 2A(2), s 4(3) and GN R.3289 regulation 4 consumers. Exact-head full CI [51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843) passed for code head `16c27471103dae5d06d6c647de7bb99a224b1ca3`.
- **Social worker:** in addition to the s 5(1A)(b) designated-investigation actor and s 2A/s 2B report-recipient stages, the direct functionary branch now consumes `IsDvaSocialWorker` through the s 2A reporter and s 4(3) representative routes. Registration, Children's Act designation and actual identity remain external/evidence inputs. The canonical functionary invariant prevents bypass of the direct typed qualification.
- **Minister:** the section 1 office qualification is consumed by the s 2A(1) Gazette designation, s 5B(9) tariff notice, s 9(3)(b)(i) weapon-value determination, s 18(2) consultation, s 19A(2) regulation-reporting responsibility and R.3282 parliamentary-submission route. These are separate statutory/instrument events; qualification does not prove that a notice, consultation or submission occurred.

This is a traceability crosswalk, not closure of A5 as a whole. External enactment currency, actual appointment/registration/designation and instrument/source evidence remain separately gated.


## Section 1 peace-officer definition-use crosswalk — 25 December 2026

The peace-officer row now records the identified DVA consumers separately: s 3(1) discretionary arrest, s 3(2) mandatory arrest, s 3(3) non-SAPS assistance, s 5(3)(a) interim-order service, s 7(2)(a)(ii) conditional personal-property accompaniment, s 13(1)(a) alternative service, and s 18B(2)(d)–(e) scene-assistance/complaint-subject classes. These are not one undifferentiated peace-officer power: each retains its own trigger, actor identity and statutory threshold. The incorporated CPA peace-officer qualification remains an external evidence input. Exact-head CI for the s 18B complaint-subject equivalence passed in [run 51697574325](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697574325); the other provision-specific links retain their earlier exact-head verification records.


## Section 1 institutional, electronic-communication and emergency-relief consumer crosswalk — 25 December 2026

- **Director-General:** the section 1-defined Justice office is consumed by the R.3282 s 18A(1) issuer route and s 19A(1)(b) reporting office. The s 19A responsible-Minister reporting link is distinct. The five departmental Directors-General under s 18B are separate office qualifications and are not silently identified with the Justice Director-General. The relevant exact-head reporting verification is [51275146377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275146377); R.3282 issuer evidence is recorded in `source/section-1-institutional-repository-definitions.md`.
- **Electronic communication:** `Section7CommunicationDefinitionLink` consumes the section 1 electronic/non-electronic communication distinction for the s 7(1)(gA) prohibition, binding the specified order communication to the same evidence item. The s 5B disclosure route remains distinct and uses `IsDvaElectronicDisclosure`; it does not collapse the three disclosure modes or import the storage/link accessibility condition into sending. Exact-head CI [51367606350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51367606350).
- **Electronic communications service provider:** `Section5BProviderDefinitionLink` requires the section 1 provider qualification in addition to, not instead of, the court's separate belief that the provider can furnish the particulars. The ECA licence/exemption status remains external evidence; qualification does not establish capability or actual compliance.
- **Emergency monetary relief:** `Section7EmergencyReliefDefinitionLink` binds an ordered s 7(4) relief item to one of the two s 1 categories and preserves the no-order boundary, the domestic-violence causation condition for compensation, the respondent's duty-of-care condition for maintenance, and the separate financial-needs/resources consideration. Exact-head full CI [51377000145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377000145).

These entries consolidate already accepted consumer links into the 52-term A5 crosswalk. They do not establish current external statutory versions, actual provider licensing/capability, the occurrence of real-world events, or legal correctness beyond the bounded source/model correspondence.


## Section 1 domestic-relationship and related-person consumer crosswalk — 25 December 2026

The coverage matrix now records the typed operative consumers of the two relational definitions:

- **Domestic relationship:** the six statutory routes remain distinct. The close-relationship route requires the DVA-defined close-relationship assessment and shared/formerly-shared residence, with typed `IsDvaResidence` and same-party residence evidence. The complainant and respondent definitions consume the evidence-backed relationship; the respondent route additionally binds to the same complainant/respondent pair on an issued protection order.
- **Related person:** family membership, household membership and court-assessed close relationship remain alternative routes. No shared-residence condition is imported. Same-complainant evidence is consumed by harassment, sexual harassment, all related-person-abuse routes, s 7(5) address protection, s 8(5)(a)/(d) breach considerations, s 9(1)(a)/(b) seizure grounds and s 18(1) aggravating targets. The related-person-abuse model separately retains its complainant-harm capability condition.

The model identity values are correlation tokens, not authentication. The open interpretation reservation concerning the number of close-relationship criteria a court must consider remains U-083; this crosswalk does not settle that legal question. See `source/section-1-related-person-definition-audit.md`, `source/section-1-related-person-definition-section-9-seizure-link.md`, `source/section-1-related-person-definition-section-8-breach-assessment-link.md`, `source/section-1-related-person-definition-section-7-address-protection-link.md` and `source/section-18-exact-gazette-collation.md`.


## Section 1 SAPS-member definition-use crosswalk — 25 December 2026

The coverage matrix now groups the identified SAPS-member consumers without conflating their roles: s 2A(2)(a)(ii) and s 2B(1)/(2)(c) report-recipient stages; s 3A(1) evidence-entry actor; s 4A(6)–(7) monitoring member; s 8(4)–(6) warrant recipient and information duty; s 9 seizure actor; s 18(3) member-bound National Instruction and s 18(4)–(5) non-compliance/discipline identity; and s 18B(2)(d)–(e) scene-assistance and complaint-subject classes. The initial s 2B institutional SAPS recipient is not misrepresented as an individual SAPS member; the later submission recipient may be a different person. The Criminal Procedure Act/SAPS Act qualification, actual membership and event records remain evidence inputs. Provision-specific source/CI records remain in `source/section-1-defined-term-textual-use-inventory.md`, `source/section-4-application.md`, `source/sections-3-3a-arrest-and-entry.md`, `source/section-8-exact-gazette-collation.md` and `source/section-18b-2-e-complaint-subject-definition-links-2026-12-25.md`.


## Section 1 DG Health functionary routes — 25 December 2026

The matrix now distinguishes the two s 18B(1) DG Health designation routes within the DVA definition of functionary. Health-care personnel must satisfy the National Health Act s 1 category and belong to a designated category/class. A public-health-establishment official must additionally be employed by an establishment that itself qualifies under the National Health Act and belong to a designated category/class. Both are separate from the four directly enumerated occupational/care routes and from the Ministerial Gazette route. They are consumed through the functionary qualification used by s 2A(2), s 4(3) and GN R.3289 regulation 4(1). No blanket assumption that all health personnel or all public-health employees are functionaries is made. Actual s 18B directive categories and external NHA version/evidence remain open under U-003/E1–E2.


## Section 1 electronic infrastructure → s 5B(1)(b)(i) event continuity — 25 December 2026

`Section5BDisclosureInfrastructureLink` now composes the s 5B direction gateway with typed disclosure, electronic communication, qualifying service, network, provider and originating identity-number evidence. Correlation tokens require the gateway, disclosure and communication to describe the same event; service/network/provider identities must align; and the identity number must refer to that event. The general section 1 identity-number definition accepts origin OR destination, but the s 5B(1)(b)(i) request is specifically for the number from which disclosure occurred, so the consumer requires the origin limb. The court's belief that the provider can furnish particulars remains distinct from the provider's licence/exemption qualification.

Positive and negative regressions have been added for the valid event, destination-only number, network/service mismatch, provider substitution, broadcasting service and event mismatch. **Accepted:** exact-head full CI passed for code head `f50ec5b709e695ada00b97292b165250027e7c64` in [run 51830127862](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51830127862), including the executable model inventory. U-105 is resolved for this bounded consumer. ECA version/licensing, actual provider capability, subscriber identity and real-world event authenticity remain evidence/source dependencies. Source note: `source/section-1-electronic-disclosure-section-5b-infrastructure-link-2026-12-25.md`.


## Section 1 constituent violence-form → sections 4–5 evidence lifecycle crosswalk — 25 December 2026

The coverage matrix now records the remaining constituent-form predicates as inputs to `DomesticViolenceFormEvidence` / `DomesticViolenceDefinitionQualifies` and their bounded statutory consumers. Physical abuse, economic abuse, emotional/verbal/psychological abuse, elder abuse, damage to property, child exposure, harassment, intimidation, sexual abuse, sexual harassment and spiritual abuse are each mapped to their corresponding `ViolenceForm` constructor and the s 4 allegation / s 5 prima facie evidence lifecycle. The typed constituent predicates retain their own statutory thresholds; the umbrella composition does not collapse them into a single generic violence test. Harassment's typed communication and related-person alternatives remain distinct; child exposure retains intentionality and see/hear/experience alternatives; intimidation retains its intent-to-compel and electronic-threat structure. The general domestic-violence composition/regression layer passed exact-head CI in [run 50562262392](https://github.com/zharia/legal-za-domestic-violence-act). This crosswalk does not prove occurrence, truth, admissibility or evidential weight. The Older Persons Act version dependency for elder abuse remains external.


## Section 1 protection-order context → section 8(1) warrant event — 25 December 2026

The previously declaration-only `IsDvaProtectionOrder` predicate now has a bounded operative consumer. `DvaProtectionOrderDefinitionLinked` binds the context assessment to the same issued order: an interim order belongs to the s 5 context, while a final order belongs to the s 6 context and cannot be treated as interim. `Section8WarrantProtectionOrderDefinitionLink` composes this with the existing s 8(1) court qualification and warrant duty, requiring the warrant and assessment to refer to the same order. The gate activates only when the s 5(2)/s 6 order-issued trigger is true.

Regressions cover interim and final routes, interim order exclusion in the s 6 context, assessment/order mismatch, warrant/order substitution and the no-order boundary. **Accepted:** exact-head full CI passed for code head `36a60964ef9aff70bc590b887f956016fd6b1a8c` in [run 51830997026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51830997026), including the executable model inventory. U-106 is resolved for this bounded consumer. This is a bounded s 8(1) consumer; other uses of “protection order” require separate contextual review. Source note: `source/section-1-protection-order-definition-section-8-warrant-link-2026-12-25.md`.


## Section 1 “prescribed” definition → section 5B form/service link — 25 December 2026

`Section5BPrescribedDirectionDefinitionLinkedCompliant` now consumes `IsDvaPrescribed` for the s 5B(1)(b) direction form and, separately, the s 5B(2) ordinary service manner. Each is activated only by its own statutory event and carries separate direction/service and regulation identity correlation. The ordinary service-manner gate applies only when the provider can be served in that manner; court-ordered alternative service remains distinct and requires its own court-specified form condition. Regressions cover valid prescribed evidence, unprescribed form/manner, identity mismatch, no-direction boundary and alternative-service boundary. **Status: pending exact-head full CI; U-107 remains open.** Source: `source/section-1-prescribed-definition-section-5b-link-2026-12-25.md`. This is not a blanket closure of the many other “prescribed” occurrences across the Act.


## Section 5B(11)(b) — direct source-record join audit (25 December 2026)

The accepted `Section5BFalseAffidavitDocumentIdentityLink` still uses duplicated route-context values. The audit identifies the existing source records to consume directly: `Section5BProviderApplicationDecisionIdentityLink` for s 5B(3)(b), `Regulation20ChallengeFilingJoin` for Form 24, and `Regulation20AdditionalEvidenceTo32ServiceJoin` for Forms 25/26. Form 24's current identity structure does not expose a distinct affidavit or deponent identity; challenge identity is not a valid substitute. Form 26 does expose a provider-affidavit identity across capture and court submission and should be the first direct join implemented. The s 5B(1)(b) direction/application route still needs a first-class source-document identity. Audit note: `source/section-5b-11b-direct-source-record-join-audit-2026-12-25.md`. Status: source audit complete; implementation pending; no Lean verification claimed.


## 25 December 2026 — s 5B(11)(b) Form 25/26 provenance trace

The s 5B(11)(b) route for an additional-evidence affidavit under s 5B(6)(c) is now connected to the underlying Regulation 20 Form 25/26 and Regulation 32 source transaction through `Section5BAdditionalEvidenceAffidavitSourceLinked`. The join covers the removal order, challenge, Form 25 request, service event, provider, Form 26 affidavit artifact and deponent. The Regulation 20 identity record separately requires the deponent identity to persist across source, capture and court submission. Positive and negative regression cases are included in `Verification.lean`. Verification status: pending exact-head CI; this trace must not be treated as an accepted milestone until the build and executable inventory pass.


### Form 24 trace — 25 December 2026

The s 5B(11)(b) affidavit under s 5B(6)(b) is now connected to the Regulation 20 Form 24 challenge-filing record by `Section5BRemovalOrderChallengeAffidavitSourceLinked`. The source record distinguishes the Form 24 affidavit artefact and deponent from the challenge identity, and joins the case reference, provider, removal order, challenge, originating Form 23 service event, affidavit artefact and deponent. Positive and negative cross-model regressions are included. Verification remains pending exact-head CI.


### 25 December 2026 — s 5B(11)(b) four-route trace

The four affidavit routes named in s 5B(11)(b) now have source-record joins in Lean:

- s 5B(1)(b): `Section5BDirectionInformationAffidavitSourceLinked` composes the disclosure-infrastructure gateway and prescribed direction/service record with section 4 application, provider, affidavit and deponent identities.
- s 5B(3)(b): `Section5BExtensionCancellationAffidavitSourceLinked` binds the application affidavit/deponent to the provider application/decision, direction, service event and provider identities.
- s 5B(6)(b): `Section5BRemovalOrderChallengeAffidavitSourceLinked` binds Form 24 affidavit/deponent to the Regulation 20 challenge filing and originating Form 23 service event.
- s 5B(6)(c): `Section5BAdditionalEvidenceAffidavitSourceLinked` binds Form 26 affidavit/deponent to the Form 25 request and Regulation 32 service event.

Each route has positive and negative cross-model regression cases. Verification remains pending exact-head CI; these are documentary continuity links, not findings of authenticity, truth or admissibility.


The s 5B(1)(b) route-context, affidavit and court-record copies are aligned to the source bundle's section 4 application, prescribed direction, service event and provider. The s 5B(3)(b) application/decision source join now also verifies affidavit artefact/deponent and service-event identity continuity across the application and court decision records. Verification remains pending exact-head CI.


## 25 December 2026 — s 5B(11)(b) source joins verified

The four source-join predicates are now CI-verified: `Section5BDirectionInformationAffidavitSourceLinked`, `Section5BExtensionCancellationAffidavitSourceLinked`, `Section5BRemovalOrderChallengeAffidavitSourceLinked` and `Section5BAdditionalEvidenceAffidavitSourceLinked`. Exact-head run [51846819425](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51846819425) passed the full Lean build and executable model inventory. The next traceability gap is the s 5B(11)(d) electronic-message provenance chain; U-028 remains open.


## 25 December 2026 — s 5B(11)(d) electronic-message provenance trace

The s 5B(11)(d) notification route now has a first-class provider transmission record and source-provenance predicate. `Section5BProviderTransmissionRecord` records the transmission record, message artefact/content, provider, destination/destination owner, information item, direction and transmission-attempt time. `Section5BRespondentNotificationProvenanceLinked` correlates these to the notification and court-record copies; `Section5BNotificationFailureSourceProvenanceLinked` preserves explicit absence where no notification occurred. Exact-head CI [51847705441](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51847705441) passed. No delivery/read acknowledgement is inferred. Next traceability target: U-028 and s 5B(11)(c) varied-order terms.


## 25 December 2026 — s 5B(11)(d) furnishing-to-notice provenance increment (verification pending)

Implementation on `main` now gives the information furnished to court its own source record, distinct from the later respondent-notification event. `Section5BInformationFurnishingRecord` records the furnishing event, provider, direction, information-item identity, court-record identity, and event time. `Section5BNotificationFailureIdentityLink` now joins that record to the actor/provider, direction and furnished-information identities and checks the corresponding court-file references.

The existing electronic-notice provenance model remains a separate second leg: `Section5BProviderTransmissionRecord` joins message artifact/content, sender, destination and destination owner, information item, direction and transmission time. The source-provenance predicate now requires both the court-furnishing source record and, when a notification occurred, the electronic-message/transmission source record. The explicit no-notification branch remains an explicit absence and does not fabricate a message.

Added negative regressions for a wrong furnishing-record court reference, wrong court-file information-item identity, and wrong furnishing provider. Existing positive and negative notification-message provenance regressions remain. The statutory offence projection remains based on the statutory failure/identity predicate, not on the existence of evidence artifacts; source provenance is an evidential continuity layer and does not alter the substantive offence elements. No delivery/read receipt is inferred.

**Verification status:** Lean build and model inventory were running for commit `16311d718b5ffc4aa4cac633a023904a98b36957` when the additional negative regression commit `015c681e1252e70e1a0faa8fd464bfe587de51a3` was added. Exact-head verification of the latter remains pending. Do not mark this increment complete until its exact-head CI passes.


## 25 December 2026 — Form 23/Form 27 instrument-copy trace

The Regulation 20 Form 23 identity link now requires order-artifact, communication and removal-term identity continuity through order, return and capture. The Form 27 identity link similarly requires variation-artifact, communication and operative-removal-term continuity through variation instrument, return and capture. Exact-head CI [51848656534](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51848656534) passed. These links do not prove authenticity. Next: add authoritative source-record provenance to the existing court-day calendar evidence for U-028.


## 25 December 2026 — s 5B(11)(d) furnishing-source join verified

The furnishing-to-notice increment is now accepted. Exact-head full CI [51848916244](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51848916244) passed for code head `501d53e604a45fefeef8830d83c53a62bac2b51b`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The first two attempts exposed missing simplifier unfoldings for the new identity predicate; the corrected proof set passed. The source provenance model now checks the furnishing record, its court-file identity, provider, direction and information-item identity before evaluating the distinct respondent-notification/transmission leg. Negative regressions reject substituted furnishing-record identity, information-item identity and provider. This is documentary continuity, not source authenticity or proof of delivery/read receipt.

**Next U-028 target:** source-artifact provenance for the original removal order and the Form 27 variation instrument. The existing lifecycle binds artifact/communication/term identities across order, return and capture, but does not yet carry an explicit source-origin/authenticity evidence record. Keep identity continuity separate from an external authenticity determination.


## 25 December 2026 — s 5B(11)(c) order-instrument source provenance in progress

Added `Regulation20CourtInstrumentSourceEvidence` and `Section5BRemovalOrderRegulation20SourceProvenanceLink` in `DomesticViolence/RegulationSemantics.lean`. The new wrapper consumes the accepted Act/Form 23/Form 24/Form 27 lifecycle and binds the original-order source artifact to Form 23 and the Act issuance event; where a Form 27 variation exists, it binds the variation source artifact to the same parent order, communication and operative terms. The explicit original-order/no-challenge route requires no variation source record.

The source record carries source/court-copy identities, issuing court and judicial-officer identities, parent-order identity, and explicit source-origin/authenticity-assessment/copy-correspondence evidence propositions. The model requires an authenticity assessment to be recorded but does not infer that the instrument is genuine from identity equality. Positive and negative regressions were added for both routes, artifact substitution, wrong parent, absent authenticity assessment and court-record source mismatch. Audit: `source/section-5b-11c-order-instrument-source-provenance-audit-2026-12-25.md`.

**Verification pending:** exact-head CI for `f7aeb9258fd9522a4cd4a6e62613800e5a29fdf1` is running. The prior attempt exposed Lean elaboration ambiguity in two pre-existing calendar-source regression record literals; explicit source-structure type annotations were added. Do not mark this source-provenance increment accepted until exact-head CI passes.


## Verification correction — 25 December 2026

The first proof correction (`09f336e3dd2c62257eb1e0445961fe57876532d8`) still left the lifecycle fixture projections opaque in the source-link regression goals. The next correction (`eb4f7167246b0ccf8d5f098c64a8454502677862`) explicitly unfolds the underlying original-order and variation lifecycle fixtures and their Form 23/Form 24/Form 27 source fixtures in the simp sets. Exact-head full CI [51850394660](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51850394660) has passed whitespace, proof-hole, Lake and full Lean build steps; executable model inventory is still running. Do not mark the source-provenance increment accepted until that final step passes.


## Verification correction — 25 December 2026 (latest)

The exact-head run [51850394660](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51850394660) still failed because the source-provenance proofs left the lifecycle predicate opaque. The latest proof revision, `941862f8eb3c0111242c8bb4cbfad84ca1980f15`, now unfolds `Section5BRemovalOrderRegulation20LifecycleLinked` itself in the six source-provenance regression proof sets, in addition to the underlying lifecycle fixtures. Exact-head full CI [51850758100](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51850758100) has passed whitespace, proof-hole, Lake and full Lean build steps; executable model inventory remains in progress. Acceptance remains pending.


## 25 December 2026 — court-day calendar source trace

`Section5BWeekdayAnchorSourceLinked`, `Section5BPublicHolidayScheduleSourceLinked`, `Section5BCourtClosureScheduleSourceLinked` and `Section5BCourtDayCalendarSourceLinked` now form part of `Section5BCourtDayCalendarEvidence.Valid`. The weekday anchor's date/weekday, public-holiday list/publisher/coverage and court-closure list/court/coverage are joined to the calendar used for the count. Exact-head CI [51851318774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851318774) passed. Fixture IDs remain synthetic; actual source reconciliation is outstanding under U-028.


## s 5B(11)(a) documentary provenance — 25 December 2026

| Statutory / prescribed record | Formal representation | Evidence join | Verification |
|---|---|---|---|
| s 5B(1)(b), Form 16 direction | `Regulation15ProviderDirection` | `Section5BDirectionServiceSourceEvidence` | Accepted; run 51853434677 |
| Regulation 15 / Regulation 32 service return | `Regulation15DirectionTo32ServiceJoin` | Direction, return, case, provider and service-event source identities | Accepted; run 51853434677 |
| Electronic service proof | `Regulation32ElectronicProof` | Conditional proof document/artifact tied to the same service event | Accepted; run 51853434677 |
| Regulation 16, Form 18 provider response | `Regulation16FilingJoin` | Optional `Section5BProviderResponseSourceEvidence` | Accepted; run 51853434677 |
| s 5B(11)(a) failure assessment | `Section5BFailureToFurnishIdentityLink` | `Section5BFailureToFurnishDocumentaryProvenanceLink` | Accepted; run 51853434677 |

The source-origin and authenticity-assessment propositions are explicit inputs, not consequences of identifier equality. A missing response artifact is not proof of non-response. A Form 18 artifact does not, by itself, prove timely or sufficient furnishing. The Form 19/Regulation 17 application and Form 22/Regulation 19 outcome/service source join remains outstanding where an extension or cancellation is relied upon.


## s 5B(11)(a) response-time and extension-decision provenance — 25 December 2026

| Record / rule | Formal representation | Status |
|---|---|---|
| Form 18 response filing timestamp | `Section5BProviderResponseSourceEvidence.responseDateSerial` and `responseTimeMinuteOfDay` with court-record copies | CI accepted; run 51854827630 |
| Response deadline | `Section5BProviderResponseTimelinessLinked` and `Section5BProviderResponseWithinApplicablePeriod` | CI accepted; same service-date calendar; five/valid-extension-ten-day check |
| Form 19 application source | `Section5BProviderApplicationSourceEvidence` | Type compiles; scenario verification pending |
| Form 22 outcome and service source | `Section5BProviderOutcomeSourceEvidence` | Type compiles; scenario verification pending |
| Extension/cancellation evidence wrapper | `Section5BFailureToFurnishApplicationDecisionSourceLink` | Type compiles; scenario verification pending |

The base offence projection is restricted to cases where no extension or cancellation is relied upon. The extended source-linked projection requires the paired Form 19/Form 22 decision chain. A filing alone does not create an extension or cancellation.


## Form 19/Form 22 source provenance — implementation pending CI (26 December 2026)

| Instrument / record | Formal representation | Source linkage | Status |
|---|---|---|---|
| Regulation 17, Form 19 | `Regulation17FilingJoin` | `Regulation17ApplicationSourceEvidence` | Implemented; exact-head CI pending |
| Regulation 19, Form 22 | `Regulation19ProviderOutcome` | `Regulation19OutcomeSourceEvidence` | Implemented; exact-head CI pending |
| Regulation 19 outcome service | `Regulation19To32ServiceJoin` | Outcome/service-return/event identities in `Regulation19OutcomeSourceEvidence` | Implemented; exact-head CI pending |
| Combined application/outcome provenance | `Regulation17And19SourceProvenanceLink` | `Regulation17And19SourceProvenanceLinked` | Implemented; exact-head CI pending |

Source-origin and authenticity are explicit inputs. A Form 22 outcome is not proof of service; the source join therefore requires distinct court-record, ICMS, service-return and common-event correspondences.


Form 19/Form 22 source provenance regression coverage now includes wrong Form 22 artifact, wrong Form 19 application submission identity, wrong Form 22 service-return event identity, and wrong requested relief. The negative suite does not yet close all identity dimensions; direction/provider and direct outcome-identity substitutions remain explicit audit targets. Exact-head verification pending for `e25ccebc8caf35d57144d4f3a5a0ec5cf4abb1a8`.

### s 5B(11)(a) Form 19/Form 22 decision provenance — integrated model

The authoritative evidence path is the existing s 5B-specific model in `Section5BServiceTiming.lean`: `Section5BProviderApplicationSourceEvidence` (Form 19), `Section5BProviderOutcomeSourceEvidence` (Form 22 plus service return and conditional electronic proof), and `Section5BProviderApplicationDecisionSourceLinked` (identity, relief and actual granted/refused/cancelled outcome). Verification now exercises this integrated proposition. The duplicate generic source records in `RegulationSemantics.lean` were removed. Exact-head CI pending for `ed354dbcf3e5bd326275a011ccaa7f2dcfd3dc19`.

## Regulations 21–22 documentary evidence mapping — verification pending

| Duty / instrument | Evidence predicate | Distinction preserved |
|---|---|---|
| Regulation 21 provider list publication | `Regulation21ProviderListSourceEvidenceLinked` | List version and internal website capture are separate from distribution to the Justice DG. |
| Regulation 21 changed particulars | Conditional provider-change notice fields | Notice required only when particulars changed; source origin/authenticity explicit. |
| Regulation 21 DG distribution | Sender, recipient, channel and distribution artifact | Communications DG sends; Justice DG receives; email and hand delivery remain distinct. |
| Regulation 22 Form 28 refund order | `Regulation22RefundSourceEvidenceLinked` | Court order and underlying State payment/ledger evidence are separately identified. |
| Regulation 22 actual refund | Optional refund payment source | Order is not proof of payment; recorded payment must match amount and recipient. |

Exact-head verification and scenario fixtures pending.

Regulations 21–22 source fixture coverage: Regulation 21 has a positive list-version/publication/distribution/change-notice packet and a negative Justice DG recipient substitution. Regulation 22 has a positive Form 28/State payment/refund payment packet, a negative refund-recipient substitution, and a no-refund case with no payment record. Exact-head CI pending for `547035bbbdb1f8c1794fd9e6ac719d53015d6287`.

Regulation 21 source evidence is now tied to the `Regulation21ProviderListJoin` identity link: list/version, communications DG, justice DG, distribution mode and changed-particulars notice. This avoids an unanchored evidence packet that could name a different recipient or list version. Exact-head CI pending: [51856166602](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51856166602).

The Regulation 21–22 source model is at code head `9cf7a3cd5878cf4532e47bb60a83be41467d0072` following parser corrections. Verification status remains pending.

Additional Regulation 21 negative coverage rejects list-version, publisher, recipient, distribution-mode and conditional change-notice mismatches. Regulation 22 negative coverage rejects application/order, amount, recipient and ledger-artifact mismatches. A positive unpaid-order case records that Form 28 alone does not establish subsequent refund payment. Exact-head CI pending.

s 5B extension verification now states the actual maximum of five further ordinary court days rather than an exact five-day duration. The Form 18 source fixture, Form 19/Form 22 decision fixture and cancellation-state equivalence have explicit reductions in their proofs. Exact-head verification pending at `794f74bee7ea8337c172f8fc0b835d80d8d1574b`.

The extension duration proposition now preserves both statutory conditions: a positive further period no greater than five ordinary court days. The day-eight failure and source-linked cancellation-state proofs explicitly reduce the calendar-verified failure fixture. Exact-head CI pending.

Regulation 21 source evidence now has both conditional branches: a changed-particulars notice with source provenance, and an explicit no-notice state when no particulars changed. Publication and distribution evidence remain mandatory in either case.

s 5B extension/source verification is accepted at `5580fe5ae656b2d84d723f422286bb807b22401b` (CI [51856985549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51856985549)). The accepted proof chain includes Form 18 response timestamp/court-record evidence, the service-anchored court-day calendar, Form 19/Form 22 decision source linkage and the actual granted/refused/cancelled outcome relation.

Regulations 21–22 source provenance accepted at code head `1caef4276d7fd221c9267902a83ef0228d6c94b3` (CI [51857096614](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51857096614)). The model distinguishes internal list publication from DG distribution, and a Form 28 refund order from actual subsequent payment. Next traceability expansion: Regulations 23–24.

## Regulation 23 source provenance — implementation pending CI

| Record | Evidence predicate | Required continuity |
|---|---|---|
| Form 29/Form 30 final order | `Regulation23FinalOrderSourceEvidenceLinked` | Source document/artifact, correct form route, order identity, case, issuing court and judicial officer. |
| Original warrant | `Regulation23WarrantSourceEvidenceLinked` | Warrant court record, parent final order, complainant and service-bundle identity. |
| Respondent service return | `Regulation23RespondentServiceSourceProvenanceLinked` | Original final order, respondent identity, distinct service event and return artifact. |
| Complainant service return | `Regulation23ComplainantServiceSourceProvenanceLinked` | Certified order copy, original warrant, complainant identity, separate event and return artifact. |

The Regulation 23(3)(a) original-order wording remains separate from the complainant's certified-copy wording; the source model does not collapse them into a generic service rule. Exact-head CI pending.

Regulation 23 source mismatch coverage expanded to include Form 29 route, issuing judicial officer, respondent return artifact and complainant intended recipient. Exact-head verification pending.

The respondent service source proof retains the Regulation 23 respondent-absent hand-service actor restriction and now explicitly unfolds the authorised hand-service actor predicate. Verification pending.

Regulation 23 source provenance accepted at `fc950244cd57a68eee5dd97296712eeeae38a53a` (CI [51857869220](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51857869220)). Regulation 24 now has a party-specific Form 31/Form 32 and service-return source model; complainant and respondent service events/returns are kept distinct. Exact-head CI pending.

Regulation 24 alternative-service source mapping now distinguishes Form 40 non-service return, Form 41 request, Form 42 court authorisation and immediate requester notification. Forms 40/41 are tied to ICMS/repository capture; Form 42 is tied to the court record. Exact-head verification pending.

Regulation 24 alternative-service source predicate declaration order corrected; exact-head verification pending.

Regulation 24 alternative-service source negative coverage includes requester, Form 40 repository artifact, Form 42 court-record artifact and immediate-notification record substitutions. Exact-head verification pending.

Regulation 24 alternative-service source predicate now binds to the Regulation 24-specific notice, interim-order, party and requester identity fields. Verification pending.

Regulation 24 Form 41 and Form 42 source document identities are explicitly bound to the alternative request and court-order identities. Exact-head verification pending.

Regulation 24 Form 41/Form 42 source tests now cover both artifact/court-record identity and the underlying request/order document identity. Exact-head verification pending.

Regulation 24 source provenance accepted at `aa62a7d692d59166826c615f2501ab9d6f3a5db7` (CI [51859049698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51859049698)). This covers party-specific Form 31/Form 32 service and Form 40/41/42 alternative-service evidence. The Regulation 24(5) capture-timing textual issue remains open. Regulation 25 source evidence now maps Form 33 warrant, protection order, ICMS capture, repository upload and chosen-station police submission; exact-head CI pending.

Regulation 25 source provenance additionally checks nonzero order/case/complainant/station identities and negative Form 33/station substitutions. Exact-head verification pending.

Regulation 25 source provenance accepted at `7e7abf0235f6bdd73424add03e45fabef64d7d4d` (CI [51859439334](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51859439334)). Regulation 26 now separately models Form 34 affidavit and existing-warrant disposition, further warrant, repository-only capture, police submission and electronic complainant notification. Exact-head verification pending.

## Regulations 25–27 documentary source provenance — 26 December 2026

| Regulation | Documentary chain | Formal evidence link | Verification status |
|---|---|---|---|
| 25 | Form 33, warrant and protection order; ICMS capture; repository upload; selected police-station submission | `Regulation25WarrantSourceEvidenceLinked` | Base packet CI passed (`51859439334`); pairwise-distinct operational record refinement pending (`51859807999`, `51859830293`) |
| 26 | Form 34 affidavit/clerk record; existing warrant disposition; court-issued further warrant; repository capture; police bundle; electronic complainant notification | `Regulation26FurtherWarrantSourceEvidenceLinked` | Identity/event separation refinement pending; fixture placement corrected, runs `51860459517`, `51860490262`, `51860511513` |
| 27 | Form 35 affidavit/police receipt; protection-order and warrant bundle; case, parties, breached term, breach event and station | `Regulation27BreachSourceEvidenceLinked` | Initial positive/negative packet and expanded negative tests pending exact-head CI |

The source-evidence predicates do not establish that the alleged breach occurred, prove criminal liability, or infer authenticity from matching identifiers. Regulation 27's paper and electronic bundle branches remain distinct: the paper branch retains certified protection-order copy/original warrant requirements; the electronic branch follows the explicit electronic-copy alternative.


### Regulations 25/26 verification update — 26 December 2026

- Regulation 25 source-event identity refinement accepted by exact-head full CI `51860490262`.
- Regulation 26 source identity/event-separation refinement accepted by exact-head full CI `51860511513`.
- Fixture placement cleanup accepted by exact-head full CI `51860459517`.


### Regulation 27/28 source provenance update — 26 December 2026

| Regulation | Formal source predicate | Verification |
|---|---|---|
| 27 — Form 35 breach report | `Regulation27BreachSourceEvidenceLinked` | Accepted exact-head CI `51860583626` |
| 28 — Form 36 notice and warrant gateway | `Regulation28NoticeSourceEvidenceLinked` | Pending exact-head CI `51860764436` |


### Regulation 28/29 verification update — 26 December 2026

| Regulation | Source evidence predicate | Status |
|---|---|---|
| 28 — Form 36 notice and warrant gateway | `Regulation28NoticeSourceEvidenceLinked` | Accepted exact-head CI `51860764436` |
| 29 — Form 37 and dual-recipient service | `Regulation29NotificationSourceEvidenceLinked` | Pending exact-head rerun `51861016427`; prior run failed before validation during toolchain installation |


### Regulation 30 source provenance — 26 December 2026

`Regulation30ApplicationSourceEvidenceLinked` maps the Form 38 document/artifact to the clerk record and the forwarded copy to the other-party forwarding record, with case/application/applicant/other-party/order identity continuity. Exact-head CI pending (`51861155604`, `51861191125`).


### Regulation 29/31 verification update — 26 December 2026

- Regulation 29 `Regulation29NotificationSourceEvidenceLinked`: accepted exact-head CI `51861016427`.
- Regulation 31 `Regulation31NoticeSourceEvidenceLinked`: pending exact-head CI `51861317770` and follow-up fixture/test run.


Regulation 30 `Regulation30ApplicationSourceEvidenceLinked` accepted by exact-head full CI `51861155604` and `51861191125`.


### Regulation 31/33 verification update — 26 December 2026

- Regulation 31 `Regulation31NoticeSourceEvidenceLinked`: accepted exact-head CI `51861317770`.
- Regulation 33 `Regulation33RegisterSourceEvidenceLinked`: pending exact-head CI `51861589241` and fixture/test follow-up.


Regulation 33 conditional related-order provenance now requires document/artifact/register evidence only when the register contains a related order; absent-order cases remain absent. Three negative regressions added; exact-head CI pending (`51861747009` and follow-up).


Regulation 33 initial source packet passed exact-head CI `51861627601`; the follow-up conditional related-order completeness refinement remains pending in `51861747009`.


Regulation 33 `Regulation33RegisterSourceEvidenceLinked` accepted by exact-head full CI `51861747009`, including conditional related-order completeness and the explicit no-order route.


### Regulation 34 source provenance — 26 December 2026

`Regulation34FinancialAssistanceSourceEvidenceLinked` links the discretionary State-service-costs order, case/parties/service event, cost evidence and means-proof records. Order and supporting artifacts are conditional on an order being made; the no-order path is explicit. Exact-head CI pending (`51862045029`–`51862145834`).


Regulation 34 source evidence now binds each order/cost/means document and artifact to the corresponding substantive identity; exact-head CI pending (`51862258768`, `51862283312`).


Regulation 34 fixture/proof corrections: source suite relocated after semantic fixtures; order/cost/means identity-to-artifact values populated; no-order proof unfolds its base source fixture. Exact-head CI pending (`195fab933960ccb3587886dfdcc1c0aebf122961`, `cd74fe20e088b346e99df68b20e14a26164f98b9`).


Regulation 34 order/cost/means identities now have explicit source document, artifact and court-record correspondence, with negative mismatched court-record identity tests; exact-head CI pending.


Regulations 35–37 semantic regressions added: Regulation 35 scope omissions, Regulation 36 conditional preservation of prior acts, and Regulation 37 commencement date `2023-04-14`. Exact-head CI pending.


Regulation 34 `Regulation34FinancialAssistanceSourceEvidenceLinked` accepted by exact-head full CI `51862624419`, `51862775542` and `51862823345`.


Regulations 35–37 semantic coverage accepted by exact-head full CI `51862966106`. Remaining Regulation 21–22 source gap: provider-list publication/distribution records and Form 28/State-payment/refund records.


### Regulations 21–22 source provenance — 26 December 2026

Regulation 21 now has actual list/version, publication capture, Justice DG distribution, email/hand-delivery, conditional change notice and published-amendment evidence, integrated with the existing Act-linked provider-list join. Regulation 22 now links Form 28, State payment order and actual State payment records, with optional actual refund payment and explicit no-refund prohibition. Exact-head CI pending (`51864175572`–`51864326924`).


Regulation 22 Form 28 source provenance now represents the entire packet as optional: a made order requires complete source evidence; a no-order decision requires explicit absence. Superseded duplicate source structure and fixtures removed. Exact-head verification pending (`51865546945`, `51865611884`).


Regulation 21 source model distinguishes actual provider-particulars changes (with written notice evidence) from no-change cases (explicitly absent notice). Added positive and negative no-change route regressions; exact-head CI pending.


Regulation 21/22 source-model reconciliation baseline passed `51865815667`. Additional conditional no-change/no-refund and source-identity mismatch regressions are recorded in the active handoff and await exact-head verification.


Regulation 21 no-change route and absent-notice branch passed `51865914090`. Regulation 22 actual refund payment now requires both record and artifact identities; negative regressions added and awaiting CI.


Regulation 22 distinguishes order issuance from actual refund payment. A not-yet-paid order carries no payment transaction/receipt identities or payment provenance flags; positive and negative regressions added, CI pending.


Regulation 22 no-refund source regressions now explicitly unfold the semantic join fixture before proof reduction; CI pending.


Regulation 22 actual refund-payment provenance now includes the payment transaction identity, present only when payment occurred; absence is enforced for not-yet-paid/no-refund cases. CI pending.


Regulation 22 no-refund source regressions now use a source-specific join fixture declared before the tests, eliminating a forward reference. CI pending.


Regulation 21 website publication capture now identifies the Communications DG as the website-owning authority; substitution is rejected. CI pending.


Regulation 22 Form 28 and State-payment source provenance accepted by `51866879550` and `51866913659`, including explicit no-order/no-refund/not-yet-paid branches and transaction-level payment identity.


Regulation 21 publication evidence chain now runs from Communications DG website ownership to exact website capture and list artifact. Negative capture-website substitution regression added; CI pending.


Regulation 21 website-owner authority link passed `51867081738`; exact capture-to-website identity refinement pending `51867286177`.


Regulation 21 publication/distribution provenance accepted by `51867081738` and `51867286177`; Regulation 22 Form 28/State-payment/refund provenance accepted by `51866879550` and `51866913659`. s 5B(11)(a) Form 16/Regulation 32/Form 18 and response-time/calendar layers accepted by `51853434677` and `51854827630`; integrated Form 19/Form 22 extension source join has positive coverage. Negative application-artifact and service-return-event regressions added, pending exact-head CI.


s 5B(11)(a) Form 19/Form 22 source-link negative regressions passed `51867929774`. Added identity-level coverage for refused extension, granted cancellation and refused cancellation, with application-kind/outcome mismatch rejection; exact-head CI pending.


s 5B(11)(a) now has a source-linked Form 19/Form 22 refused-extension scenario; refusal does not activate an extended response period. Exact-head CI pending.


s 5B(11)(a) Form 19/Form 22 source-linked decision coverage now includes all four outcomes: extension granted/refused and cancellation granted/refused. CI pending for the latest scenario matrix.


s 5B(11)(a): source-linked Form 19/Form 22 scenarios now cover all four decision outcomes. Verification remains open after CI exposed outcome-join pairing and missing-reasons defects in unsuccessful Form 22 fixtures. Corrected join head `072d9bd4e8efdcd132b45f469d36bc122fb41535` (run `51870821616`); added negative unreasoned-refusal test at `fc3434f8188925e5fce1cdf4f6ae7d3f75a7ceaf`. Neither increment is accepted pending exact-head CI.


s 5B(11)(a) Form 19/Form 22 source-linked four-outcome matrix accepted by exact-head full CI `51871276907` (`76e2412b31caf4f2e5ae22130c2b435ad13198c5`), including the negative unreasoned-Form-22-refusal regression. Response-clock consequence increment is separately pending CI `51871488544`.


s 5B(11)(a) response-clock consequences accepted by exact-head full CI `51871488544` (`188fe55f5f34444937432232938e3929a5f5a2c9`): refused/ungranted extension does not defer the five-ordinary-court-day threshold; late non-furnishing after completed service, absent cancellation and granted extension, satisfies the failure predicate.


s 5B(1)(b) application/direction source-document and artifact provenance accepted by exact-head full CI `51873023892` (`8494663a16d2355225cd18d23d0ade8689e6481b`), including independent direction instrument/artifact identity and negative substitution regressions.


Regulation 26 police-station submission consumes Regulation 32(2)(b)(ii): the protection-order copy is certified when forwarded by hand; no certification is added for electronic forwarding. Regression coverage and exact-head verification are tracked at `844a4072f8bac3549d58ea457422755802c39e50` / CI `51926619719` (pending).


Regulation 25 Form 33 source evidence requires positive issued-warrant and issue-day identities; internally consistent zero-valued copies are rejected. Exact-head verification: `44876378f642fb66817bddbe563e8dde4812734e`, CI `51927184980` (running).


Regulation 26(4) police bundle: protection-order source document/artifact and further-warrant artifact are explicitly joined to court-record and police-bundle copies; source-origin/authenticity and artifact-match checks are represented. Negative substitution regressions at `f822ad14b48439c50ad2a65c3aacf636cdfadac6`; exact-head CI pending.


Regulation 26(4) source provenance for the certified further warrant and protection-order copy in the police bundle accepted by exact-head full CI `51927466113` (`f822ad14b48439c50ad2a65c3aacf636cdfadac6`).


Regulation 27(1)–(3) and Form 35 Parts A/B: field-level predicates added for party/order/breach particulars, attachments, police destination, deponent execution and oath/affirmation certification. Source note `source/regulation-27-form35-field-reconciliation-2026-12-26.md`; code head `3b544ef12c188d740c5c98cce296a3f7fa442c2e`, exact-head CI `51928035068` pending.


Regulation 28(1) Form 36: added field-level predicates for respondent home address, sex, occupation/status, identity number/date of birth and failure-to-appear warning, with negative omission regressions. Source note `source/regulation-28-form36-field-reconciliation-2026-12-26.md`; exact-head CI `51929398239` pending.


Regulation 30(1)–(2), Form 38 Parts A/B: field-level applicant/respondent identity and contact fields, underlying order/respondent, conditional variation terms, three oath questions and commissioner certification particulars; negative and conditional-availability regressions. Source note `source/regulation-30-form38-field-reconciliation-2026-12-26.md`; code head `8e529953fb9abbbc034950a8a0b7adc07a55e77b`, CI pending.


Regulation 29(1)–(3), Form 37: station-commander and National Commissioner email/fax/telephone fields, availability-conditioned recording, and clerk date. Existing 24-hour, area-selection, dual-service/return and ICMS requirements retained. Source note `source/regulation-29-form37-recipient-particulars-2026-12-26.md`; CI `51937810430` pending.


Regulation 31(1)–(2), Form 39: applicant/respondent ID-or-DOB, original protection-order issuing court, and place of court order; negative regressions. Source note `source/regulation-31-form39-party-order-reconciliation-2026-12-26.md`; exact-head CI `51938337876` pending.


## DVA s 1(2)(a) — third-party actor definition consumer (27 December 2026)

- **Statutory source:** Act 14 of 2021 s 2, GG 45824, printed pp. 16–18; DVA s 1(2)(a), effective 14 April 2023 under Proclamation R.117/2023.
- **Definition source:** s 1(1), “third-party actor”; six outsider exclusions are represented by DomesticRelationshipOutsiderEvidence and DomesticRelationshipOutsiderEstablished.
- **Lean source:** DomesticViolence/Definitions.lean: ThirdPartyActorOutsiderDefinitionLink, ThirdPartyActorOutsiderDefinitionLinked, Section1ThirdPartyHarassmentRemedyFacts, Section1ThirdPartyHarassmentRemedyAvailable.
- **Regression source:** DomesticViolence/Verification.lean: positive end-to-end remedy case; wrong actor/complainant; absent definition link; each of six omitted outsider routes; missing counterfactual DVA condition; missing PHA harassment condition.
- **Boundary:** the Protection from Harassment Act merits proposition remains an external input. This is not a general PHA formalisation.
- **Code head:** 06b49e76a5020a424dc6aa95e825957652877b54. Exact-head CI/inventory pending confirmation.
- **Status:** partial pending exact-head CI; does not close the full A5 audit or A1/A2/A3.


## DVA s 1(2)(b) — simultaneous application composition (27 December 2026)

- **Statutory source:** Act 14 of 2021 s 2, GG 45824, printed p. 18; DVA s 1(2)(b), effective 14 April 2023 under Proclamation R.117/2023.
- **Lean source:** Definitions.lean: Section1ConcurrentApplicationFacts and Section1ConcurrentApplicationRouteAvailable. The paragraph (a) subrecord is Section1ThirdPartyHarassmentRemedyFacts, and must satisfy Section1ThirdPartyHarassmentRemedyAvailable.
- **Conditions:** qualifying paragraph (a) remedy; DVA s 4 application; simultaneous filing; same complainant identity in both applications.
- **Regression source:** Verification.lean positive composed route and negatives for non-qualifying paragraph (a) application, absent s 4 application, non-simultaneous filing and complainant mismatch.
- **Boundary:** no identity equality between third-party actor and DVA respondent is imposed; the PHA merits test remains external.
- **Code head:** d70bcc009274d6ef2ee165bc6a89c6dd8c676338. Exact-head CI run 52155708593 queued.


## DVA Schedule text-only entries

| DVA source anchor | Amending provision | Lean representation | Boundary |
|---|---|---|---|
| DVA s 20 and Schedule, row 1 | Act 14 of 2021 s 27; Schedule (section 20) | `DVAScheduleEntry` — Act 51/1977, CPA s 40(1)(q) | Literal amendment instruction only; no CPA semantics |
| DVA s 20 and Schedule, row 2 | Act 14 of 2021 s 27; Schedule (section 20) | `DVAScheduleEntry` — Act 60/2000, FCA Schedule 2 item 7(e) | Literal amendment instruction only; no FCA semantics |
| DVA s 20 and Schedule, row 3 | Act 14 of 2021 s 27; Schedule (section 20) | `DVAScheduleEntry` — Act 17/2011, PHA ss 1(2), 10(5)(a) | Literal amendment instruction only; no PHA semantics |
| DVA s 20 and Schedule, row 4 | Act 14 of 2021 s 27; Schedule (section 20) | `DVAScheduleEntry` — Act 10/2013, Superior Courts Act s 47(1) | Literal amendment instruction only; no Superior Courts Act semantics |

Source audit: `source/dva-schedule-text-formalisation-2026-12-27.md`. Exact-head CI passed at `6e560c7429257e333f79e6f62c4cfe7e9960a398` in [run 52157559410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157559410).


## Amendment and commencement source traceability

| DVA target | Permitted amending text | Formalised source rule | Date status |
|---|---|---|---|
| DVA s 5(1A) | Act 55 of 2003 s 19; Act 55 s 34 | Presidential proclamation required | No date imported |
| DVA s 1, definition of court | Act 31 of 2008, Schedule 1 item 1; Act 31 s 11(1) | Presidential proclamation required | No date imported |
| DVA s 18(4)–(5) | Act 1 of 2011, Schedule 1 items 1(a)–(b); Act 1 s 37 | Presidential proclamation required | No date imported |
| DVA ss 1–20 affected by Act 14 of 2021 | Act 14 ss 2–25 and 27; Act 14 s 28(1) | Presidential proclamation required | No date imported |
| DVA s 19A | Act 14 s 26; Act 14 s 28(2) | Commences on publication | 28 January 2022, stated by Act 14 |
| DVA s 17(1)(d) | Act 15 of 2023 s 19; Act 15 s 35 | s 35(2) addresses s 9 only | Date not specified by permitted text |

The former actual dates derived from proclamations have been removed. DVA s 6A is no longer asserted to be uncommenced; it falls under Act 14 s 28(1)'s proclamation rule in this permitted-text model. See `source/dva-amendment-commencement-permitted-text-2026-12-27.md` and exact-head CI [52157956884](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157956884).


## Section 1(2)(a) respondent/actor attribution closure — 27 December 2026

The paragraph (a) remedy consumes the six-route, identity-linked third-party actor definition and a RespondentDefinitionProtectionOrderLink for the same complainant. The respondent's statutory third-party-use limb must be satisfied. A ThirdPartyAttributionOutsiderLink must then join that same respondent to that same actor and complainant, reuse the same outsider evidence, and align the statutory OR alternatives (conspired/procured/used; committed/aided) with the third-party actor assessment. The PHA harassment test and counterfactual DVA-conduct test remain separate conditions and the PHA itself is not formalised.

Positive and negative regressions cover the composed respondent/actor/complainant record, the six outsider routes, identity mismatch and absent/inconsistent attribution. Code head c7c1a4cfc8ce594af38ccd88b4673c3bc84294cd; exact-head full legacy verification run [52157767061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157767061) passed whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The current Act-only core head [023856e469b5cad89837f538abffd9e6a64388fe](https://github.com/zharia/legal-za-domestic-violence-act/commit/023856e469b5cad89837f538abffd9e6a64388fe) also passed exact-head workflow [52158046272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52158046272).


## DVA s 1 “sheriff” — service consumers (27 December 2026)

- **s 5(3)(a)(iii):** Section5InterimServiceDefinitionLink consumes DvaServiceActorDefinitionLink for the interim-order packet service event; a selected sheriff must satisfy IsDvaSheriff.
- **s 6(5)(b):** Section6FinalOrderServiceDefinitionLink has separate respondent/complainant service actor records; a selected sheriff must satisfy IsDvaSheriff.
- **s 13(1)(a):** Section13SheriffDefinitionLink retains the general service actor link.
- **Boundary:** qualification is conditional on selecting the sheriff branch; clerk and peace-officer branches retain their own statutory qualifications. Sheriffs Act appointment evidence is an external input.
- **Textual-use correction:** the inventory now records the exact subsection locators s 5(3)(a)(iii), s 6(5)(b) and s 13(1)(a).


## Latest exact-head verification

Full CI [52165245832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52165245832) passed at code head `9c53b7edbec06c5fbd31f8d7be0c8535325769ca`, including the sexual-abuse module, core import and executable inventory.


## Section 1 electronic definitions — Act-only traceability

| DVA source anchor | Amending provision | Lean representation | Boundary and verification | Source reconciliation |
|---|---|---|---|---|
| DVA s 1(1), "electronic communication" | Act 14/2021 s 2 | `DVASection1ElectronicCommunicationFacts`; `DVASection1ElectronicCommunicationQualifies` in `DVAActOnly/ElectronicCommunication.lean` | Electronic representations of information in any form; non-exhaustive named media; real/simulated/manipulated pictures; combinations/parts; disclosure by means of a DVA electronic communications service. Service definition and identity join remain open; no ECA content imported. Exact-head full CI [52177875549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52177875549) passed. | `source/dva-section1-electronic-communication-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-electronic-communication-2026-12-28.md` |
| DVA s 1(1), "electronic communications identity number" | Act 14/2021 s 2 | `DVASection1ElectronicCommunicationsIdentityNumberFacts`; `DVASection1ElectronicCommunicationsIdentityNumberQualifies` in `DVAActOnly/ElectronicIdentityNumber.lean` | Technical identification label representing origin OR destination. No telephone-number, natural-person or format assumptions. Exact-head full CI [52179850606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52179850606) passed. | `source/dva-section1-electronic-identity-number-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-electronic-identity-number-2026-12-28.md` |


| DVA source anchor | Amending provision | Lean representation | Boundary and verification | Source reconciliation |
|---|---|---|---|---|
| DVA s 1(1), "electronic communications network" | Act 14/2021 s 2 | `DVASection1ElectronicCommunicationsNetworkFacts`; `DVASection1ElectronicCommunicationsNetworkQualifies` in `DVAActOnly/ElectronicNetwork.lean` | External s 1 definition retained as opaque cross-reference; DVA's express computer-system inclusion modelled as a separate route. No ECA content imported. Exact-head full CI [52180193109](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52180193109) passed. | `source/dva-section1-electronic-network-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-electronic-network-2026-12-28.md` |


| DVA source anchor | Amending provision | Lean representation | Boundary and verification | Source reconciliation |
|---|---|---|---|---|
| DVA s 1(1), "electronic communications service" | Act 14/2021 s 2 | `DVASection1ElectronicCommunicationsServiceFacts`; `DVASection1ElectronicCommunicationsServiceQualifies` in `DVAActOnly/ElectronicService.lean` | Wholly OR mainly conveyance; by any means; of electronic communication; over an electronic communication network; excludes broadcasting services under opaque external definition. Singular network wording retained; cross-definition join remains open. Exact-head full CI [52180589278](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52180589278) passed. | `source/dva-section1-electronic-service-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-electronic-service-2026-12-28.md` |

| DVA s 1(1), "electronic communications service provider" | Act 14/2021 s 2 | `DVASection1ElectronicCommunicationsServiceProviderFacts`; `DVASection1ElectronicCommunicationsServiceProviderQualifies` in `DVAActOnly/ElectronicServiceProvider.lean` | Entity OR person; licensed OR exempted under opaque Chapter 3 route; nested typed DVA service evidence must satisfy the DVA service definition. No external licensing content imported. Exact-head full CI [52181742744](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52181742744) passed. | `source/dva-section1-electronic-service-provider-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-electronic-service-provider-2026-12-28.md` |

| DVA s 1(1), "emergency monetary relief" | Act 14/2021 s 2 (substitution of s 1) | `DVASection1EmergencyCompensationFacts`; `DVASection1EmergencyMaintenanceFacts`; `DVASection1EmergencyMonetaryReliefQualifies` in `DVAActOnly/EmergencyMonetaryRelief.lean` | Compensation: monetary loss, before OR at protection-order issue, caused by domestic violence; seven named expense categories plus open "including" category. Separate maintenance limb: child/person with disability/older person in complainant's care, respondent duty of care, pending proceedings under opaque external reference. Definition only; does not model s 7(4). Exact-head full CI [52182187910](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182187910) passed. | `source/dva-section1-emergency-monetary-relief-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-emergency-monetary-relief-2026-12-28.md` |

| DVA source anchor | Amending provision | Lean representation | Boundary and verification | Source reconciliation |
|---|---|---|---|---|
| DVA s 1(1), "emotional, verbal or psychological abuse" | Act 14/2021 s 2 | `DVASection1EmotionalAbuseFacts`; `DVASection1EmotionalAbuseQualifies`; `DVASection1EmotionalAbuseIllustrationQualifies` in `DVAActOnly/EmotionalVerbalPsychologicalAbuse.lean` | Six opening conduct descriptors; conduct towards complainant AND mental/psychological harm; eight optional, non-exhaustive examples with typed individual qualifiers. Exact-head full CI [52182373445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182373445) passed. | `source/b1-primary-source-reconciliation-section-1-emotional-verbal-psychological-abuse-2026-12-25.md`; `source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md` |


## DVA section 1 definitions — current Act-only additions

| DVA source anchor | Amending provision | Lean representation | Boundary and verification | Source reconciliation |
|---|---|---|---|---|
| DVA s 1(1), "functionary" | Act 14/2021 s 2; DVA ss 2A(1), 18B | `DVASection1FunctionaryDetailedEvidence`; `DVASection1FunctionaryDetailedQualifies` in `DVAActOnly/Functionary.lean` | Seven routes: six paragraph (a) classes plus paragraph (b) s 2A(1) designation. Health-care personnel uses nested typed evidence requiring both opaque external definition and DVA s 18B directive-designation, identity-bound to the functionary; public-health official requires official status and employment; educator reuses DVA educator model. No external enactments/directives imported. Detailed s 2A, s 2B and reporting-protection consumers use the typed evidence and bind reporter identity; exact-head full CI [52185898417](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52185898417) passed. | `source/dva-section1-functionary-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-functionary-2026-12-28.md` |


| DVA s 1(1), "health care personnel" | Act 14/2021 s 2; DVA s 18B | `DVASection1HealthCarePersonnelFacts`; `DVASection1HealthCarePersonnelQualifies` in `DVAActOnly/HealthCarePersonnel.lean` | Requires external-definition qualification AND membership of a category/class designated as a functionary under a directive contemplated in s 18B. Both are cumulative; external definition and directive designation remain opaque. Nested in functionary evidence with identity binding. Exact-head full CI [52186339431](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52186339431) passed. | `source/dva-section1-health-care-personnel-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-health-care-personnel-2026-12-28.md` |

| DVA s 1(1), "integrated electronic repository" | Act 14/2021 s 2; DVA s 6A | `DVASection1IntegratedElectronicRepositoryFacts`; `DVASection1IntegratedElectronicRepositoryQualifies` in `DVAActOnly/IntegratedElectronicRepository.lean` | Requires both establishment in terms of DVA s 6A and purpose for domestic-violence protection orders. s 6A is an internal cross-reference input pending its Act-only formalisation; no technical specification or external instrument imported. Exact-head full CI [52186657487](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52186657487) passed. | `source/dva-section1-integrated-electronic-repository-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-integrated-electronic-repository-2026-12-28.md` |

| DVA s 1(1), "medical practitioner" | Act 14/2021 s 2 | `DVASection1MedicalPractitionerFacts`; `DVASection1MedicalPractitionerQualifies` in `DVAActOnly/MedicalPractitioner.lean` | Requires registration as a medical practitioner under the expressly referenced external Act. Registration remains opaque; typed evidence is nested in functionary route and identity-bound. No external statute imported. Exact-head full CI [52187191326](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52187191326) passed. | `source/dva-section1-medical-practitioner-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-medical-practitioner-2026-12-28.md` |

| DVA s 1(1), "member of the South African Police Service" | DVA s 1(1) | `DVASection1MemberOfSAPSFact`; `DVASection1MemberOfSAPSQualifies` in `DVAActOnly/MemberOfSAPS.lean` | Requires membership under the expressly referenced external definition; no additional rank, appointment, employment or service condition inferred. External Police Service Act remains opaque. Exact-head full CI [52187568814](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52187568814) passed. | `source/dva-section1-member-of-saps-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-member-of-saps-2026-12-28.md` |


## Current accepted Act-only source-to-Lean additions — 28 December 2026

| DVA anchor | Permitted text | Lean representation | Status / source |
|---|---|---|---|
| s 1(1), "functionary"(a)(iv) and (b); s 18B | Act 14/2021 s 2; DVA s 18B | `DVASection1FunctionaryDetailedEvidence`; `DVASection1PublicHealthEstablishmentOfficialFacts`; `DVASection1PublicHealthEstablishmentOfficialQualifies` | Seven routes. Public-health official requires qualifying employment AND DG: Health category/class designation under a DVA s 18B directive; nested identity bound to functionary. External establishment classification and directive content remain opaque. Exact-head full CI [52191541882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52191541882) passed. | `source/dva-section1-functionary-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-functionary-2026-12-28.md` |


## Current accepted Act-only source-to-Lean additions — 28 December 2026

| DVA anchor | Permitted text | Lean representation | Status / source |
|---|---|---|---|
| s 1(1), "peace officer" | Act 116/1998 s 1(xxii), retained by Act 14/2021 s 2 | `DVASection1PeaceOfficerFacts`; `DVASection1PeaceOfficerQualifies` in `DVAActOnly/PeaceOfficer.lean` | One opaque CPA s 1 qualification; person identity retained; no CPA content imported. Exact-head full CI [52192143066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52192143066) passed. DVA consumer identity linkage remains a separate audit. | `source/dva-section1-peace-officer-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-peace-officer-2026-12-25.md` |


## Current accepted Act-only source-to-Lean additions — 28 December 2026

| DVA anchor | Permitted text | Lean representation | Status / source |
|---|---|---|---|
| s 1(1), "capture"(a)–(b) | Act 14/2021 s 2; DVA s 6A(3)(i) cross-reference | `DVASection1CaptureFacts`; `DVASection1CaptureQualifies` in `DVAActOnly/Capture.lean` | Conjunctive manner AND format; actual document storage in qualifying DVA integrated repository; manner/format directive inputs opaque. Does not imply s 6A commencement or directive availability. Exact-head full CI [52192542592](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52192542592) passed. | `source/dva-section1-capture-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md` |


## Current accepted Act-only source-to-Lean additions — 28 December 2026

| DVA anchor | Permitted text | Lean representation | Status / source |
|---|---|---|---|
| s 1(1), "care giver" | Act 14/2021 s 2 | `DVASection1CareGiverFacts`; `DVASection1CareGiverQualifies` in `DVAActOnly/CareGiver.lean`; nested `careGiverEvidence` in functionary | Strict age >18; DVA recipient class; same-recipient identity binding; daily-needs responsibility OR substantial contact. Older-person cross-reference opaque. Functionary and s 2A consumer use typed evidence. Exact-head full CI [52193812557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52193812557) passed. | `source/dva-section1-care-giver-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-care-giver-2026-12-24.md` |


## Current accepted Act-only source-to-Lean additions — 28 December 2026

| DVA anchor | Permitted text | Lean representation | Status / source |
|---|---|---|---|
| s 1(1), "clerk of the court" | Act 116/1998 s 1; Act 14/2021 s 2 retains current definition | `DVASection1ClerkOfCourtFacts`; `DVASection1ClerkOfCourtQualifies` in `DVAActOnly/ClerkOfCourt.lean` | Clerk OR included assistant clerk; both require appointment under referenced Magistrates' Courts Act s 13. External appointment content opaque. Exact-head full CI [52194164712](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52194164712) passed. Fresh Act-only consumer identity-link audit remains open. | `source/dva-section1-clerk-of-the-court-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-clerk-of-the-court-2026-12-25.md` |


## Current Act-only source-to-Lean additions — 28 December 2026

| DVA anchor | Permitted text | Lean representation | Status / source |
|---|---|---|---|
| DVA s 1(1), "Director-General"; s 18B(1)(b) | Act 14/2021 s 2; DVA s 18B(1)(b) | `DVASection1DirectorGeneralOffice` in `DVAActOnly/DirectorGeneral.lean`; typed s 18B consultation-office constructor in `DVAActOnly/Section18BDirectives.lean` | Defined office is Justice and Constitutional Development; s 18B(1)(b) unqualified consultation reference binds to it. Five specifically named departmental Directors-General and expressly titled Health/Communications offices remain distinct. No incumbent or appointment law imported. Commencement date unresolved under Act-only source restriction. Exact-head full CI [52198886411](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52198886411) passed at `2a69d507aa735e818b0aa9fd593095990c08b1cf`. | `source/dva-section1-director-general-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-director-general-2026-12-25.md` |
| s 1(1), "court" | Act 116/1998 s 1(iv); Act 31/2008 Sch 1 item 1; Act 14/2021 s 2 | `DVASection1CourtTextVersion`; `DVASection1CourtQualifiesForVersion`; current `DVASection1CourtQualifies` in `DVAActOnly/Court.lean` | Three distinct text states. Original: Magistrates' Courts Act court OR family court established by Act. 2008: district magistrates' court only; family alternative deleted. 2021: same substantive class, citation-only deletion. External classification opaque. Exact-head full CI [52198069379](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52198069379) passed at code head `4c2a445695fc59b69b3dcda35fc280c162ade22a`. | `source/dva-section1-court-2026-12-28.md`; `source/b1-primary-source-reconciliation-section-1-court-2026-12-28.md`; exact collation and lineage records |


| DVA anchor | Statutory content | Lean representation and consumer | Regression evidence / status |
|---|---|---|---|
| s 1(1), “electronic communications service provider”; s 17(3) | Provider means an entity or person licensed or exempted under the referenced Chapter 3 to provide a DVA electronic communications service; s 17(3) names the provider or its employee as actor | `Section17ECSPDefinedProviderLink` composes `Section17ECSPOffenceActorRouteLinked` with `DVASection1ElectronicCommunicationsServiceProviderQualifies`, binding the same provider identity for both provider and employee routes; `DomesticViolenceActCore.lean` exports the theorem | Positive provider and employee routes; negative mismatched-provider and non-qualifying-service cases. Code commits `4796159efd5b2582232ccadcca81c31d59140b9f`, `1cf87388ddaf591694b076328eeb72d590a28fc8`. Exact-head full CI [52208758638](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52208758638) passed; combined exact-head CI [52209573090](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52209573090) also passed. Chapter 3 remains opaque. |

| DVA anchor | Statutory content | Lean representation and consumer | Regression evidence / status |
|---|---|---|---|
| s 1(1), “emergency monetary relief”; s 7(4) | Compensation and maintenance are the two defined relief limbs; the court may order the respondent to pay such relief having regard to both parties' financial needs/resources; an issued order has the stated civil-judgment effect | `DVASection7EmergencyMonetaryReliefOrderMayBeMade`, `DVASection7EmergencyMonetaryReliefOrderIssued`, `DVASection7EmergencyMonetaryReliefNoOrderWithoutReliefEvidence`, and `DVASection7EmergencyMonetaryReliefOrderHasEffect` in `DVAActOnly/Section7EmergencyMonetaryRelief.lean`, imported by `DomesticViolenceActCore.lean`. Maintenance beneficiary evidence is bound to the DVA child, disability or opaque older-person class. `dva_s1_emergency_maintenance_child_beneficiary_requires_under_18` now projects the child branch to matching `.child age` evidence and `age < 18`. | Both relief limbs; all three beneficiary classes; age 18 rejection; disability/older-person and class-match boundaries; complainant/respondent identity mismatches; financial-consideration failure; discretionary no-order and no-evidence boundary; civil-judgment effect. Prior exact-head CI [52209573090](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52209573090) passed; child projection corrected at `8147b92f70e75cf57fd56e28ead60650d8365ca7`; exact-head full CI [52225648242](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52225648242) passed. External maintenance and older-person criteria remain opaque. |
| s 5B(1), s 5B(1)(b) | The direction gateway requires a s 4 application, a qualifying electronic communication used to commit domestic violence, necessity to determine whether it was disclosed by the respondent, and a qualifying provider believed able to furnish particulars | `DVASection5BDirectionGatewayFacts` and `DVASection5BDirectionGatewayQualifies`; directed particulars compose that gateway with origin/destination identity-number and assigned-person binding, including the destination number's same-complainant identity join | Positive/negative gateway and identity-number regressions; dedicated theorems expose provider and belief conditions without opaque projections; nonempty statutory particulars are checked. Exact-head full CI [52209573090](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52209573090) passed at `c00d5a1ab0c26a8c58d5933159a854148656846d`. |

| s 1(1), definition of “domestic violence”, paras (a)–(j) | Sixteen enumerated forms; paragraph (j) alone carries the concluding actual-harm/reasonable-belief condition | `DVASection1DomesticViolenceEvidence` has sixteen typed constructors; `DVASection1DomesticViolenceEvidenceForm` and `DVASection1DomesticViolenceEvidenceComplainantIdentity` derive the selected form and complainant from evidence; `DVASection1DomesticViolenceEvidenceQualifies` delegates to each existing form predicate; `DVASection1DomesticViolenceQualifies` checks form match, complainant identity and constituent qualification | Positive physical-abuse composition; negative form and complainant mismatch; negative residual without harm/reasonable belief; positive residual with reasonable belief. No paragraph (j) harm condition is imposed globally. Respondent/third-party attribution remains in the DVA respondent and form-specific models, not an invented universal umbrella gate. Code commits `b873d4b7157b47d4c9b0ea166aa39a9da2efcc0b`, `3f7be34656d5099a89d9ac07643e7645cce760e9`, and explicit form-map correction `eaec8f53011d084ed00d61ebc5f7022b3724eba2`; exact-head full CI [52210318016](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52210318016) passed. |

| s 1(1), definitions of “respondent” and “third party actor”; s 1(2)(c) | Respondent domestic-relationship and direct/third-party routes; third-party actor's no-relationship, respondent nexus and commission/assistance conditions; personal deeming only when respondent uses a third-party actor to commit the act | `DVASection1RespondentDomesticViolenceEvidenceLinkQualifies` composes `DVASection1RespondentQualifies` with `DVASection1DomesticViolenceQualifies`, same-complainant identity and form-specific actor identity where present | Direct respondent/physical-abuse positive; third-party/child-exposure positive; negative third-party actor mismatch and complainant mismatch. s 1(2)(c) remains a distinct personal-deeming predicate and is not broadened by this bridge. Code commits `93ad991656303103a77f590de48f335f379fa3e4`, `15eae873d9a4c8024d41e96f3cb141140009ac6b`, `7c521b34a87d3d046ba37188e006cb42921120aa`; exact-head CI [52210823441](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52210823441) queued; pending. |

| s 1(2)(c), read with s 1(1) “respondent”, “third party actor” and “domestic violence” | Personal deeming only where the respondent uses a third-party actor to commit the act; third-party actor facts, complainant/respondent/actor identities and typed domestic-violence evidence must remain aligned | `DVASection1ThirdPartyDeemingEvidenceLinkQualifies` composes `DVASection1ThirdPartyDeemingQualifies` with the typed umbrella predicate, same complainant and actor identity where supplied; theorem yields `DVASection1RespondentPersonallyDeemedToHaveCommitted` | Positive evidence-linked personal deeming; negative actor mismatch and no-use cases. The use-to-commit trigger is not broadened. Code commits `593dd3f10cd8df3ae8997c957f1cdb9db2ba01d0`, `992852b8b31ea7567755915e6a90f39a59f0815b`; exact-head full CI [52211120818](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52211120818) passed. |

| DVA s 1(1) “Minister” → s 2A(1) | Minister may by Gazette notice designate any other person in either statutory class/employment alternative as a functionary | `DVASection2A1MinisterDesignationLinkQualifies` composes `DVASection1MinisterQualifies`, same designating identity, s 2A(1) designation/Gazette condition, same designated-person identity and the same designated-under-s 2A(1) functionary evidence | Positive same-actor/same-functionary route; negative Minister mismatch, unqualified Minister, no Gazette notice and designated-person mismatch. Module `DVAActOnly/Section2AMinisterDesignationLink.lean`, core integration `2e336bdc167cb068ecc4207612e1f237f10c91c9`; initial run [52214555718](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52214555718) failed executable inventory because the negative fixture changed both identities; corrected code head `64272c6a1b24b022c25fd50d845419243e6cb862`, exact-head CI [52214835334](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52214835334) queued; pending. Scope-corrected A5 audit: `source/a5-act-only-definition-consumer-audit-2026-12-28.md`. |

| DVA s 1(1) “Minister” → s 5B(9) | Minister must by Gazette notice prescribe reasonable tariffs payable to DVA-defined electronic communications service providers for the three purposes in s 5B(9)(a)–(c) | `DVASection5B9MinisterTariffNoticeQualifies` requires the defined Minister, same notice issuer, Gazette publication, DVA provider qualification and a reasonable tariff for each statutory purpose; no amount or notice content imported | Positive all-purpose notice; negative issuer mismatch and unreasonable tariff for one purpose. Exact-head full CI [52215733573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215733573) passed. |
| DVA s 1(1) “Minister” → s 9(3)(b)(i) | Court's opinion that value of seized weapon is below the amount determined by Minister in the Gazette | `DVASection9MinisterWeaponValueReferenceQualifies` requires defined Minister, same determination issuer, Gazette reference, qualifying DVA weapon, same seized-weapon identity and court value opinion; amount/content opaque | Positive threshold reference; negative seized-weapon identity mismatch. Exact-head full CI [52215733573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215733573) passed. |
| DVA s 1(1) “Minister” → s 18(2), as substituted by Act 14 of 2021 s 23(a) | NDPP, in consultation with Minister and after consultation with Directors of Public Prosecutions, must determine prosecution policy and issue policy directives | `DVASection18MinisterConsultationQualifies` binds the same DVA-defined Minister consultee and preserves the opaque NDPP qualification, DPP consultation and both policy outputs | Positive complete sequence; negative omitted DPP consultation. Exact-head full CI [52215733573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215733573) passed. |
| DVA s 1(1) “Minister” → s 19(1) | The defined Minister may make regulations regarding the matters stated in s 19(1) | `DVASection19MinisterMayExerciseRegulationPower` records only the discretionary power-holder and same Minister identity; no regulations or regulation content are modelled | Positive defined Minister; negative wrong exercising identity. Exact-head full CI [52215733573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215733573) passed. |
| DVA s 1(1) “Minister” → s 19A(2), inserted by Act 14 of 2021 s 26 | 12-month submission duty; failure-and-reasons report by end of following month; later reports at Parliament-determined intervals; late-submission validity rule | `DVASection19A2SubmissionDutySatisfied` is distinct from `DVASection19A2FailureReportingDutySatisfied`; full `DVASection19A2ReportingCompliant` requires both. `DVASection19A2LateSubmissionValidityUnaffected` represents para (c). Regulations/contents remain unmodelled. | Positive timely submission; positive failure-report duty after late/absent submission; negative missing failure report; late submission does not satisfy full compliance. Exact-head full CI [52215733573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215733573) passed. |

| DVA s 1(1) “capture” → ss 4(7)(a), 4A(9)(b), 5(3)(c)(ii), 5(4)(c), 5(5)(b), 5(7)(a), 5(8)(a), 6(6)(b) | Clerk must capture the named applications, affidavits, notices, orders, warrants and service returns in the integrated electronic repository | `DVASection1CaptureQualifies` binds stored repository identity to the qualified DVA repository; `DVASection1CaptureConsumerLinked` composes the same document identity, DVA-defined clerk and capture qualification across 17 named consumer kinds | Positive s 4/s 4A/s 5/s 6 examples; negative document mismatch, clerk mismatch, unqualified clerk and repository mismatch. Directive manner/format and prescribed other information remain opaque. Exact-head full CI [52216171269](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52216171269) passed. Source note: `source/dva-section1-capture-consumer-links-2026-12-28.md`. |

| DVA s 1(1) “functionary” (care-giver route) → ss 2A(2), 4(3)(a) | Care giver is one of the DVA-defined functionary classes; functionary may report under s 2A(2) and bring an application on behalf of a complainant under s 4(3)(a) | `dva_s2a_care_giver_functionary_binds_same_reporter` and `dva_s4_3_care_giver_functionary_applicant_binds_same_applicant` bind nested DVA care-giver identity to the same functionary/reporting/applicant identity | Positive care-giver reporter and s 4(3) applicant; negative nested care-giver/functionary identity mismatch. Exact-head full CI [52217169903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217169903) passed. |
| DVA s 1(1) “child” → s 4(3)(b)(i), s 4(4) | Child complainant consent exception where court considers application in child's best interests; child or any person on behalf of child may apply without parent/guardian/other-person consent or assistance | `DVASection4ChildBestInterestsConsentException` consumes same complainant identity and `DVASection1Child`; `DVASection4ChildIndependentApplicationPermitted` consumes under-18 age and the self/on-behalf route | Positive child best-interests exception; positive child self-application and person-on-behalf; negative age 18, mismatched self-applicant, wrong child identity and no-consent/no-exception. Child A5 remains partial; s 5(1A) audit open. Exact-head full CI [52217169903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217169903) passed. |

| DVA s 1(1) “child” → s 5(1A)(a)–(b) | Court may cause a child-welfare investigation where circumstances permit: Family Advocate in court's jurisdiction, or designated social worker where court considers child in need of care/protection | `DVASection5FamilyAdvocateInvestigationQualifies` and `DVASection5DesignatedSocialWorkerInvestigationQualifies` require same child identity, DVA under-18 qualification, same court and route-specific DVA conditions; external qualifications opaque | Positive both routes; negative child/court mismatch, age 18, missing court opinion and missing external qualification. Exact-head full CI [52217572453](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217572453) passed. |
| DVA s 1(1) “child” and “related person” → s 7(5)(c), s 7(6) | Child complainant/related-person physical, home and work address non-disclosure until children's court inquiry; court may refuse or order respondent contact if satisfied of child's best interests | `DVASection7ChildAddressNonDisclosureCompliant` binds child age, complainant/related-person identity and inquiry event; `DVASection7ChildContactPowerQualifies` binds same child/respondent identity and court best-interests finding | Positive complainant/related-person privacy and both contact outcomes; negative pre-inquiry disclosure, wrong related-person/child identity, age 18 and no best-interests finding. Exact-head full CI [52217987472](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217987472) passed. |



| DVA s 1(1) “complainant” → s 1(1) “respondent” | Complainant is a person in a domestic relationship with respondent who is or has been subjected/allegedly subjected to DV, including any child in the complainant's care | `DVASection1DirectComplainantQualifies` binds same person across relationship and typed DV evidence; `DVASection1ComplainantEvidence.childInCare` includes under-18 child in care of a qualifying primary complainant; `DVASection1RespondentComplainantDefinitionLinkQualifies` composes respondent and complainant with same primary person/respondent/relationship | Positive direct and child-in-care routes; negative age 18, no care, no subjected status and identity mismatches. Exact-head full CI [52219483645](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52219483645) passed. |
| DVA s 1(1) “child” → parent/parental-responsibility domestic-relationship route → respondent | Parties are parents of a child or have/had parental responsibility for the same child, whether or not at the same time | `DVASection1ParentChildDomesticRelationshipQualifies` requires DVA child age, same child identity for both parties and each party's parent/parental-responsibility evidence; `DVASection1RespondentParentChildRelationshipLinkQualifies` binds same relationship evidence and explicit child identity to respondent facts | Positive same-child route; negative different child identity, age 18 and absent parental link. Exact-head full CI [52219483645](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52219483645) passed. |


### Section 1 “clerk of the court” — sections 4 and 4A consumer links

| DVA s 1(1) “clerk of the court” → s 4(1)(b)(i)(aa)–(bb), s 4A(2) | Applications may be lodged with the clerk or electronically; s 4(1)(b)(ii) separately permits urgent direct-to-court submission outside ordinary hours/on a non-ordinary court day, subject to any court direction | `DVASection4ApplicationLodgementQualifies` and `DVASection4AMonitoringApplicationLodgementQualifies` model the clerk/electronic alternatives; s 4 urgent direct route retains urgency, timing and compliance with any court direction | Positive clerk/electronic routes; negative urgent route without statutory timing condition. Exact-head full CI [52226456032](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226456032) passed at code head `e8b112f053eb79199923664e916e6d96ec69babc`. Source: `source/dva-section1-clerk-sections4-4a-consumers-2026-12-28.md`. |
| DVA s 1(1) “clerk of the court” → s 4(2) | If complainant or s 4(3) applicant is unrepresented, clerk informs them of DVA relief and, if respondent committed an offence, right to lay criminal complaint | `DVASection4ClerkInformationDutySatisfied` binds same qualified clerk, recipient role/identity, unrepresented trigger, conditional criminal-complaint information and opaque prescribed manner | Positive complainant notice; negative omitted criminal-complaint explanation where offence committed. Exact-head full CI [52226456032](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226456032) passed at code head `e8b112f053eb79199923664e916e6d96ec69babc`. |
| DVA s 1(1) “clerk of the court” → s 4(7)(b) | Clerk immediately submits s 4(1)(b)(i) application and supporting affidavits to court | `DVASection4ClerkSubmissionDutySatisfied` binds same qualified clerk, immediate submission and all supporting-affidavit identities | Positive complete submission; negative delayed application / omitted affidavit. Exact-head full CI [52226456032](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226456032) passed at code head `e8b112f053eb79199923664e916e6d96ec69babc`. |
| DVA s 1(1) “clerk of the court” → s 4A(4) | Clerk submits s 4A(2) monitoring application to court as soon as reasonably possible | `DVASection4AClerkSubmissionDutySatisfied` binds same qualified clerk and statutory timing standard | Positive timely submission; negative failure to submit as soon as reasonably possible. Exact-head full CI [52226456032](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226456032) passed at code head `e8b112f053eb79199923664e916e6d96ec69babc`. |
| DVA s 1(1) “clerk of the court” → s 4A(9)(a)(i)–(iii) | Clerk notifies complainant of outcome; where notice issued, notifies after service/return and forwards certified copy | `DVASection4AClerkNotificationDutiesSatisfied` binds same qualified clerk and preserves the distinct outcome, service/return and notice-copy triggers; prescribed form/manner remains opaque | Positive all triggered notifications and forwarding; negative missing outcome notification. Exact-head full CI [52226456032](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226456032) passed at code head `e8b112f053eb79199923664e916e6d96ec69babc`. |


### Section 1 “clerk of the court” — sections 5 and 6 consumer links

| DVA s 1(1) “clerk of the court” → ss 5(3)(a), 6(5) | Court-directed service of interim/final order documents by clerk, sheriff or peace officer identified by court | `DVASection5And6DirectedServiceCompliant` preserves actor alternatives; clerk route requires same DVA-defined clerk; peace-officer route requires court identification | Positive qualified clerk service; negative unidentified peace officer. Exact-head full CI [52226798134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226798134) passed. |
| DVA s 1(1) “clerk of the court” → s 5(3)(c), s 5(4)(b) | Clerk immediately notifies complainant on interim-order issue; where no interim order is issued, notifies non-issue and return date | `DVASection5ClerkInterimOrderNotificationSatisfied`, `DVASection5ClerkNoInterimOrderNotificationSatisfied` | Positive interim notice; negative omitted return date. Exact-head full CI [52226798134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226798134) passed. |
| DVA s 1(1) “clerk of the court” → s 5(4)(a), s 5(7)(b)–(c) | Clerk causes respondent service on court direction; after respondent service/return, notifies complainant and causes service of certified order and original warrant on complainant | `DVASection5ClerkCauseRespondentServiceSatisfied`, `DVASection5ClerkPostRespondentServiceSatisfied` | Positive directed service and post-service notification/service. Exact-head full CI [52226798134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226798134) passed. |
| DVA s 1(1) “clerk of the court” → s 5(8)(b) | After complainant service/return, clerk forwards certified order and warrant to police station chosen by complainant | `DVASection5ClerkForwardCopiesSatisfied` | Positive destination/timing/manner; exact-head full CI [52226798134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226798134) passed. |
| DVA s 1(1) “clerk of the court” → s 6(2A)(a), s 6(2B)(b) | Clerk notifies complainant or both parties of extended/new return date on the separate statutory non-appearance routes | `DVASection6_2AClerkReturnDateNotificationSatisfied`, `DVASection6_2BClerkNewReturnDateNotificationSatisfied` | Positive both-absent and new-date routes; negative missing complainant notice. Exact-head full CI [52226798134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226798134) passed. |
| DVA s 1(1) “clerk of the court” → s 6(6)(a) | On final-order issue, clerk immediately forwards certified order and warrant to complainant-chosen police station | `DVASection6ClerkForwardCopiesSatisfied`; capture under s 6(6)(b) remains in `DVASection1CaptureConsumerLinked` | Positive immediate forwarding; exact-head full CI [52226798134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226798134) passed. |


### Section 1 “clerk of the court” — sections 7 to 13 consumer links

| DVA s 1(1) “clerk of the court” → s 7(4A)(e) | Hearing record may be produced at enquiry if certified as true copy by clerk, or if electronically recorded by the person who transcribed it | `DVASection7_4ARecordCertificationQualifies` preserves clerk and electronic-transcriber alternatives and identity match | Positive clerk and transcriber routes; negative transcriber mismatch. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed. |
| DVA s 1(1) “clerk of the court” → s 8(3) | Clerk issues second/further warrant on complainant affidavit stating need for protection and existing warrant executed/cancelled or lost/destroyed | `DVASection8FurtherWarrantDutySatisfied` preserves prescribed-form affidavit, protection statement and disjunctive warrant status | Positive executed/cancelled route; negative qualifying lost/destroyed trigger with no further warrant. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed. |
| DVA s 1(1) “clerk of the court” → s 8(4)(d) | Member forwards duplicate original notice to clerk concerned | `DVASection8DuplicateOriginalRecipientQualifies` is a recipient/identity link only | Positive same qualified clerk recipient. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed. |
| DVA s 1(1) “clerk of the court” → s 9(2), s 9(4)(a) | Clerk referral of evidence-record copy to station commander; final-order notification to station commander and National Commissioner | `DVASection9ClerkRecordReferralSatisfied`, `DVASection9ClerkFinalOrderNotificationSatisfied`; external Firearms Control Act consideration remains opaque | Positive referral and dual-recipient notification with timing. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed. |
| DVA s 1(1) “clerk of the court” → s 10(3) | If order varied or set aside, clerk forwards prescribed notice to complainant and respondent | `DVASection10ClerkNoticeForwardingSatisfied` binds both recipients and prescribed-manner reference | Positive dual-recipient forwarding. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed. |
| DVA s 1(1) “clerk of the court” → s 13(1)(a)–(b) | Immediate service at residence/business/employment/study by clerk, sheriff or peace officer; shared-residence service of specified documents by hand on correct party personally | `DVASection13ServiceCompliant`, `DVASection13SharedResidencePersonalServiceCompliant`; clerk route binds same qualified clerk | Positive clerk service at study; negative wrong personal recipient under shared residence. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed. |


### Section 1 “close relationship” — definition consumers

| DVA s 1(1) “close relationship” → s 1(1)(f) “domestic relationship” | The court may consider the complainant/other-person relationship against five labelled criteria; this domestic-relationship limb additionally requires shared or former-shared residence | `DVASection1CloseRelationshipAssessment` records five typed criteria, evidence separately, non-empty consideration and court evaluation; `DVASection1DomesticRelationshipEstablished` binds the assessment to the same complainant/respondent and separately requires shared/former-shared residence | Single-criterion positive; empty-consideration negative; party-identity mismatch negative; shared-residence boundary. U-083 remains open. Exact-head full CI [52227809782](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227809782) passed at `80da50a78da224a1a2af8b9eab8ee598f556ef81`. |
| DVA s 1(1) “close relationship” → s 1(1) “related person” | A person in a court-assessed close relationship with the complainant is one related-person route; no shared-residence condition is added | `DVASection1RelatedPersonEstablished` binds the court assessment to the same complainant/related-person pair and keeps family/household routes independent; does not import s 1(1)(f) residence condition | Positive close-route without family/household; party-identity mismatch negative. U-083 remains open. Exact-head full CI [52227809782](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227809782) passed at `80da50a78da224a1a2af8b9eab8ee598f556ef81`. |

| DVA s 11(1)(a)–(b) | Attendance restricted to listed classes; three-support-person cap for each party; other-person court permission; interests-of-justice exclusion; preservation of other in-camera/exclusion powers | `DVASection11AttendanceCompliant` distinguishes each attendance class, the two separate caps, court permission and the conditional exclusion finding. s 11(1)(b) is preserved without importing an external test. | Positive three complainant supporters; negative four respondent supporters, unpermitted other person and exclusion without interests-of-justice satisfaction. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |
| DVA s 11(2)(a) | No publication of information which might directly or indirectly reveal a party's identity | `DVASection11IdentityPublicationCompliant` prohibits publication under either identity-risk alternative. | Negative indirect identity disclosure. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |
| DVA s 11(2)(b), substituted by Act 14 of 2021 s 17 | Court may direct non-publication of information relating to proceedings on interests-of-justice satisfaction; bona fide law-report exception only if no party names or party/witness identities are revealed | `DVASection11CourtPublicationDirectionCompliant` and `DVASection11LawReportException`; overall publication compliance keeps s 11(2)(a) independent. | Positive qualifying anonymous bona fide law report; negative witness-identity disclosure. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |

| DVA s 12(1)(a)–(c), original and substituted by Act 14 of 2021 s 18 | Original: complainant permanent/temporary residence, business, employment; respondent residence, business, employment; or cause of action. Substituted: adds study for each party and specifies respondent permanent/temporary residence. | `DVASection12CourtHasJurisdiction` requires the DVA-defined court and at least one geographic basis allowed by the applicable text version; original-only respondent-residence basis is separate from the eleven current bases. The referenced Magistrates' Courts Act qualification remains opaque. | Positive historical respondent-residence basis; negative after substitution; study rejected before and admitted from 14 April 2023; positive current complainant temporary residence. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |
| DVA s 12(2), original and substituted by Act 14 of 2021 s 18 | Original no-specific-minimum-period rule applies to paragraph (1)(a) only; substituted rule applies to both party paragraphs (a) and (b). | `DVASection12NoMinimumPeriodRuleApplies` is versioned by date and connected party; it does not extend to cause of action and does not invent a positive minimum-period requirement elsewhere. | Original complainant-only; original respondent excluded; substituted respondent included. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |
| DVA s 12(3) | A protection order is enforceable throughout the Republic | `DVASection12EnforceabilityCompliant` represents nationwide enforceability separately from the issuing court's territorial jurisdiction. | Positive DVA order enforceable throughout; negative non-enforceable order. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |

| DVA s 13(1)(c), substituted by Act 14 of 2021 s 19 | If satisfied that prescribed-manner service cannot be effected, the court may order service in the form or manner specified in the order | `DVASection13AlternativeServiceOrderCompliant` conditionally requires a DVA-defined court, its inability satisfaction and an order specifying the alternative form/manner. | Positive qualifying alternative order; negative absent inability finding and unspecified alternative method. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |

| DVA s 13(2), retained | Regulations contemplated in s 19 must provide for State financial assistance to a complainant or respondent lacking means to pay fees for any service under the Act | `DVASection13Subsection2RequirementSatisfied` models only the statutory requirement that the regulations provide for assistance when the means condition is met; actual regulations and fee schedules remain excluded. | Positive complainant/respondent routes; negative missing regulatory provision; no-means trigger inactive. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |

| DVA s 14, retained | Any party to proceedings under the Act may be represented by a legal representative | `DVASection14LegalRepresentationPermitted` is conditional on representation occurring; requires a DVA-proceedings party, opaque legal-representative qualification and same represented-party identity. | Positive party representation; negative non-party and identity mismatch. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |

## Section 11–13 current formalisation links — 28 December 2026

| Provision | Current active model | Boundary and regression evidence |
|---|---|---|
| DVA s 11(1)(a)–(b) | `DVASection11AttendanceCompliant`; party-specific support classes; court permission and interests-of-justice exclusion | Three-person cap per party; unpermitted other attendee rejected; exclusion without satisfaction rejected. Saving clause remains a preservation only. |
| DVA s 11(2)(a) | `DVASection11IdentityPublicationCompliant` | Direct and indirect party-identifying publication are independently prohibited. |
| DVA s 11(2)(b) | `DVASection11CourtPublicationDirectionCompliant`; `DVASection11PublicationDirectionApplies`; `DVASection11LawReportException` | Direction consumes DVA court definition and interests-of-justice condition; pre/post 14 April 2023 “further information” boundary; bona fide anonymous law report excluded from direction only. |
| DVA s 12(1)–(3) | `DVASection12CourtHasJurisdiction`; `DVASection12BasisAllowed`; `DVASection12NoMinimumPeriodRuleApplies`; `DVASection12EnforceabilityCompliant` | Eleven current bases; study version boundary; original respondent-residence basis; complainant-only original no-minimum rule and substituted both-party rule; nationwide enforceability separate. |
| DVA s 13(1)(a)–(c) | `DVASection13AffectedRecipientCompliant`; `DVASection13ServiceActorDefinitionLinkedQualifies`; `DVASection13AlternativeServiceOrderCompliant` | Actual recipient identity bound; peace-officer status bound to same actor; alternative service requires DVA-defined court, inability finding and specified form/manner. |
| DVA s 13(2) | `DVASection13FinancialAssistanceSchemeCompliant`; `DVASection13ServiceFeeAssistanceCompliant` | Scheme must cover complainants and respondents without means; fee-triggered service binds the beneficiary to the matching complainant/respondent identity and requires that party class to be covered. No regulations or fee schedule imported. |

Source records: `source/dva-section11-attendance-publication-2026-12-28.md`; `source/dva-section12-jurisdiction-2026-12-28.md`; `source/dva-section13-service-and-fees-2026-12-28.md`.

| DVA s 15(1), original and substituted by Act 14 of 2021 s 20 | Original: discretionary costs order only on satisfaction of frivolous/vexatious/unreasonable conduct. Substituted: removes “only” and requires regard to relevant conduct of the parties, retaining the stated satisfaction. | `DVASection15DiscretionaryCostsOrderQualifies` is versioned at 14 April 2023; current-version core theorem requires relevant-conduct consideration. | Positive original/current routes; current missing-consideration negative. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |
| DVA s 15(2), inserted by Act 14 of 2021 s 20 | From 14 April 2023, final protection order under s 6 requires costs order against respondent for four categories, notwithstanding s 15(1). | `DVASection15MandatoryCostsOrderQualifies` activates only from commencement and on s 6 final-order trigger; binds respondent identity and all four categories. s 5B(7) in para (d) preserved literally. | Positive trigger; negative missing order, wrong respondent and omitted category; pre-commencement non-application. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |

| DVA s 16, original and substituted by Act 14 of 2021 s 21 | Original: appeal/review provisions in Magistrates' Courts Act 1944 and Supreme Court Act 1959 apply to DVA proceedings. Substituted: Magistrates' Courts Act 1944 and Superior Courts Act 2013 apply. | `DVASection16ApplicableAppealReviewSources` versions only the named opaque cross-references at 14 April 2023; no external statutory contents or tests are imported. | Positive original and current pairs; negative superseded pair after commencement; no-DVA-proceedings boundary. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |

| DVA s 13(1)(a), substituted by Act 14 of 2021 s 19 | Immediate service on the person affected at residence, business, employment or study; clerk, sheriff or peace officer; prescribed manner | `DVASection13AffectedRecipientCompliant` binds the actual recipient to the affected-person identity for the same document, composes the DVA section 1 peace-officer qualification and preserves the prescribed-manner reference as opaque. | Positive same recipient and peace-officer identity; negative recipient mismatch and peace-officer mismatch. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |
| DVA s 13(1)(b), substituted by Act 14 of 2021 s 19 | Shared residence: s 5(3)(a), 5(4), 6(5)(a) documents hand-served personally on respondent; s 5(7)(c), 6(5)(b) documents hand-served personally on complainant | `DVASection13SharedResidencePersonalServiceCompliant` uses exact statutory document-group constructors and personal hand-service/recipient identity; `DVASection13SharedResidenceServiceDefinitionLinkedCompliant` composes the peace-officer definition link. | Positive respondent and complainant routes; negative wrong recipient, no hand service and wrong peace-officer identity. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed. |

| DVA s 17(1)(b) → s 11(2)(a) | Offence of contravening the direct/indirect party-identity publication prohibition | `DVASection17Subsection1OffenceCommitted` paragraph (b) requires actual publication and breach of `DVASection11IdentityPublicationCompliant`; the s 11(2)(a) rule remains independent of the law-report exception to s 11(2)(b). | Positive direct/indirect identity breach; negative publication without identity risk. Initial CI [52389193754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52389193754) caught two identity-theorem projection issues, now corrected in code head `b63520729912bd47cab48da6b2b5f234caf28e73`; exact-head full CI [52390481418](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52390481418) passed all gates, including executable model inventory. |
| DVA s 17(1)(c) → s 11(2)(b) | Offence of failing to comply with a court non-publication direction | Paragraph (c) requires a valid DVA-defined court direction, actual application of the direction (excluding a qualifying bona fide law report), and non-compliance. | Positive valid direction/non-compliance; negative qualifying law report. Exact-head full CI [52389406918](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52389406918) passed all gates, including executable model inventory. |

| DVA s 18A(1)–(2), inserted by Act 14 of 2021 s 24 | Director-General issues clerk-compliance directives; Gazette publication; Minister submits to Parliament before directives take effect | `DVASection18ADirectiveEventCompliant` composes the DVA Director-General office, directive duties/scope, Gazette publication, defined Minister, same submitting-Minister identity and pre-effect Parliamentary submission. | Positive issue/amend/withdraw; negative missing submission, post-effect submission and submitting-Minister identity mismatch. Exact-head full CI [52389757040](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52389757040) passed all gates, including executable model inventory. |
| DVA s 18A(3) → DVA s 1 “clerk of the court” | Directives must ensure adequate disciplinary steps against any clerk who fails to comply | `disciplinaryStepsAdequateForClerk` is quantified over `DVASection1ClerkOfCourtFacts` and requires coverage for every DVA-defined clerk, including assistant clerks. The external appointment qualification remains opaque. | Positive defined clerk/assistant clerk coverage; negative absent assistant-clerk coverage. Initial CI exposed an identity-equality direction error, corrected in code head `566be0b4fc9f3c4b9ff7666cbefdd85b75d95b64`; exact-head full CI [52391120854](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52391120854) passed all gates, including executable model inventory. |
| DVA s 18A(4) | A directive may be amended or withdrawn in like manner | The event action is typed as issue/amend/withdraw and all three use the same statutory event predicate. | Positive amend/withdraw; missing submission/publication conditions rejected. Core integration CI [52390909794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52390909794) exposed an untyped health-care-personnel evidence binder, corrected in code head `ab23ce623cb2e7d337cea65fc04bb59cd3ce9ac1`; exact-head full CI pending. |

## Sections 18A, 19 and 19A current formalisation links — 28 December 2026

| Provision | Active model | Statutory controls retained |
|---|---|---|
| DVA s 18A(1)–(4) | `DVASection18ADirectiveEventCompliant` | Director-General office; clerk functions under the Act; Gazette publication; Minister's prior parliamentary submission; adequate disciplinary provision for clerk non-compliance; amendment/withdrawal in like manner. |
| DVA s 19(1)–(2) | `DVASection19RegulationCompliant` | Discretionary regulation power; six subject categories; legal-aid recipient classes and conditions; prior parliamentary submission; finance consultation where expenditure may result; optional fine or imprisonment up to one year. |
| DVA s 19A(1)–(2) | `DVASection19AFailureReportCompliant`; `DVASection19ALateSubmissionValidityPreserved` | 28 Jan 2023 submission deadline; 28 Feb 2023 failure-report deadline; responsible DG/Minister authority; reasons and subsequent reporting intervals; late validity preserved for instruments subsequently issued/made. |

Sources: `source/dva-section18a-clerk-directives-2026-12-28.md`; `source/dva-section19-regulations-2026-12-28.md`; `source/dva-section19a-parliamentary-deadlines-2026-12-28.md`.

| DVA s 18(2), substituted by Act 14 of 2021 s 23(a) | NDPP must, in consultation with Minister and after consultation with DPPs, determine prosecution policy and issue policy directives for any offence arising from an incident of domestic violence. | `DVASection18CompleteConsultationQualifies` requires the DVA-defined Minister and same Minister identity, complete source-evidenced DPP identity set, consultation of every member of that set, DPP consultation before policy determination, Minister consultation in policy determination, and both statutory outputs. It imposes no relative order between Minister and DPP consultation. NDPP qualification and the DPP identity set remain opaque. | Positive complete set; negative omitted DPP; negative incomplete set evidence; negative DPP consultation after determination. Exact-head full CI [52338297511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338297511) passed at `ef98b0d44fe3f4c48301949d76dda20a63fc60cb`. |

| DVA s 4(3) → DVA s 1 “complainant” | Application on behalf of a complainant; s 4(3)(b)(i) separately uses the child class for its consent exception. | `DVASection4OnBehalfComplainantDefinitionLinked` composes the s 4(3) applicant/consent conditions with `DVASection1ComplainantQualifies` and binds the application complainant identity to the actual defined complainant. Child-in-care route binds to child identity; primary complainant qualification remains separately represented. | Positive child-in-care complainant; negative mismatched complainant identity. Exact-head full CI [52338145063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338145063) passed at `085c3c1588e3a527db8d924cd252c17978df3dd7`. |

| DVA s 4(1)(a) → DVA s 1 “complainant” | Any DVA-defined complainant may apply ex parte for a protection order in the prescribed form and manner. | `DVASection4DirectApplicationPermitted` consumes the DVA s 1 complainant predicate, binds applicant identity to actual complainant identity, and retains ex parte and prescribed-form/manner conditions; child-in-care route uses child identity. | Positive child-in-care applicant; negative identity mismatch; negative non-ex-parte application. Exact-head full CI [52338541562](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338541562) passed at `7cd57aee3f1e6f301b8707c7f9c60a1130197531`. |
| DVA s 4(2) → DVA s 1 “complainant” | Clerk must inform an unrepresented complainant or a person applying under s 4(3) of the Act's relief and, where applicable, criminal-complaint right. | `DVASection4ClerkInformationComplainantLinked` composes the existing clerk duty with s 1 complainant qualification and identity only for the complainant recipient; subsection (3) applicant remains a separate class. | Positive child-in-care complainant; negative identity mismatch; positive s 4(3) applicant without complainant status. Exact-head full CI [52339532083](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52339532083) passed at `c888b93f986b5b2cc67381bdc59b8bed49a34876`. |
| DVA s 4(5)–(6) | s 4(5): court may consider application outside ordinary hours/day on application-information-based reasonable belief of harm if not dealt with immediately. s 4(6): knowledgeable persons' supporting affidavits may accompany application. | `DVASection4OutsideHoursConsiderationAvailable` consumes DVA court and complainant identities and immediate-harm gateway. `DVASection4SupportingAffidavitApplicationLinked` binds affidavit to same application; accompaniment remains optional and requires deponent knowledge. | Positive/negative immediate-harm cases; positive/negative affidavit knowledge; no-affidavit permissive case. Exact-head full CI [52340314740](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52340314740) passed at code head `b430d82dde19be232021bf23a805cbfd4397c193`; initial projection errors were corrected. |
| DVA s 4(1)(b) → DVA s 12 and s 1 definitions | Application must be lodged with clerk or electronically to the court having jurisdiction; urgent out-of-hours/non-ordinary-day direct submission is permitted subject to court direction. | `DVASection4ApplicationLodgementDefinitionLinked` composes DVA complainant and clerk definitions, the existing three lodgement routes, and `DVASection12CourtHasJurisdiction`; binds application date, application identity and destination court across the route. | Positive clerk/electronic/urgent-direct routes; negative non-urgent direct route. Exact-head full CI [52341232704](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52341232704) passed at code head `36f2fed87957c073222eb906f280d7a6a8f29041` after correcting the fixture unfold. |
| DVA s 4(7)(b) → s 4(1)(b) | Clerk must immediately submit the referred application and supporting affidavits to the court. | `DVASection4ClerkSubmissionApplicationLinked` composes the existing qualified-clerk immediate submission duty with the s 4(1)(b) same-application, same-court and s 12 jurisdiction link; all recorded supporting affidavits must be forwarded. | Positive immediate submission/all affidavits; negative wrong application and wrong court. Exact-head full CI [52391706416](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52391706416) passed all gates, including executable model inventory. |
| DVA s 4(7)(a) → s 1 capture and s 4(1)(b)/(6) | Clerk must ensure the application, supporting affidavits and other prescribed information are captured in the integrated electronic repository. | `DVASection4CaptureLifecycleCompliant` binds the same s 4(1)(b) application, DVA-defined clerk, DVA-qualified repository, each accompanying supporting affidavit and opaque prescribed-information identity; checks inventory correspondence and cross-document identity uniqueness. | Positive complete inventory; negative duplicate identity and repository mismatch. Initial CI [52343606738](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52343606738) caught an omitted unfold of versioned court qualification in fixture simplification; corrected code head `cb2a4287f54b276dccb8727ece3065dabff87a13` passed exact-head full CI [52343860041](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52343860041), including executable model inventory. | 

| DVA s 4A(9)(b) → s 1 capture | Clerk must capture monitoring application, notice, respondent and station-commander returns of service, and other prescribed information. | `DVASection4ACaptureLifecycleCompliant` links each distinct document category to the DVA section 4A lodgement route, same clerk and same DVA-qualified repository; opaque prescribed-information inventory and cross-document identity uniqueness retained. | Positive all categories; negative wrong return category and duplicate identity. Exact-head full CI [52392132127](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52392132127) passed all gates, including executable model inventory. | 

| DVA s 4A(9)(a) → DVA s 1 complainant and s 4A(9)(b) capture | Clerk must notify the complainant of the application outcome and, where notice is issued, forward certified copy and notify on service/return. | `DVASection4AClerkNotificationComplainantLinked` binds actual DVA complainant identity, same clerk, notice identity and respondent-return trigger to the s 4A(9)(b) capture inventories. | Positive child-in-care identity; negative substituted complainant and uncaptured notice. Exact-head full CI [52401657254](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52401657254) passed all gates, including executable model inventory. | 

| DVA s 4A(4) → s 4A(9)(b) | Clerk submits the s 4A(2) monitoring application to court as soon as reasonably possible. | `DVASection4AClerkSubmissionApplicationLinked` binds the referral, same application identity, same DVA-defined clerk and statutory timing to the captured application. | Positive same-application/timely submission; negative wrong application and late submission. Exact-head full CI [52402835079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402835079) passed all gates, including executable model inventory. | 

| DVA s 5(3)(c) → s 5(2) and s 1 capture | On issue of interim protection order, clerk immediately notifies complainant and captures the order. | `DVASection5InterimOrderCaptureNotificationLinked` binds s 5(2) issuance, same complainant, same clerk, notification trigger and interim-order capture identity. | Positive issuance/notification/capture; negative complainant mismatch and wrong order kind. Exact-head full CI pending. | 

| DVA s 5(4)(b)–(c) → s 4(1)(a) and s 1 capture | If no interim order issues, clerk notifies complainant of non-issue and return date; captures return of service. | `DVASection5NoInterimOrderReturnCaptureLinked` binds DVA complainant, no-order trigger, notice/return-date duties, return identity and same clerk capture. | Positive; negative complainant mismatch. Exact-head full CI pending. | 

| DVA s 5(5)(a)–(b) → s 1 capture | Ordinary return date at least ten days after service; anticipated date requires 24-hour written notice to complainant and court and clerk capture. | `DVASection5ReturnDateNoticeCaptureCompliant` distinguishes the routes; anticipated route binds same notice document and qualified clerk to s 1 capture. | Positive anticipated and ordinary routes; negative wrong document/clerk and missing court notice. Fixture helper calls corrected to supply the clerk identity; exact-head full CI [52363748676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52363748676) passed all gates, including executable model inventory. | 

| DVA s 5(6) → s 5(2) | Interim protection order takes effect on service on respondent of notice of existence and content. | `DVASection5InterimOrderEffectQualifies` binds the same s 5(2)-issued order and respondent to service; effectiveness is equivalent to issue plus service of existence/content and effective date equals service date. | Positive same-order service; negative wrong order identity and effectiveness without service; positive unserved/non-effective. Exact-head CI [52365352290](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52365352290) passed at code head `6c26463adf4f4fe1677f8d13d11f76520dc28fef`. |
| DVA ss 5(7)(a)–(c), 5(8)(a)–(b) → s 1 capture/clerk | Respondent-service return capture, complainant notification and service of interim order/original warrant; complainant-service return capture and forwarding of certified order/warrant to chosen police station. | `DVASection5ServiceReturnLifecycleCompliant` composes the two clerk duties with distinct respondent/complainant return capture kinds; binds one clerk, one repository, order/warrant identities and chosen station. | Positive complete lifecycle; negative wrong station and wrong return category. Initial CI [52365565604](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52365565604) caught dependent-elimination failures in projections; corrected code head `33f378170d98963102c1dc8e4f5e3258acaf56b5` passed exact-head full CI [52365902561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52365902561), including executable model inventory. |
| DVA s 5(9) → s 5(6) | Interim order remains in force until set aside by a competent court. | `DVASection5InterimOrderDurationQualifies` composes same-order s 5(6) service-effect conditions with same-order competent set-aside; in-force iff effective and not set aside. | Positive continuing force; negative mismatched set-aside and force after set-aside; positive cessation. Initial CI [52366391664](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52366391664) found a reversed contradiction projection; corrected code head `c04f53c95404d3c2fdb6d36d5de616d897b3b1b5` passed exact-head full CI [52366662374](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52366662374), including executable model inventory. |
| DVA ss 6(5)–(6) → s 1 clerk/capture/repository | Serve final order and complainant's certified order/original warrant; immediately forward certified order/warrant to chosen police station; capture final order, warrant and both service returns. | `DVASection6FinalOrderCaptureLifecycleCompliant` composes service, forwarding and four capture records; binds order/warrant identities, chosen station, same DVA-defined clerk and same qualified repository. | Positive complete lifecycle; negative wrong station and wrong complainant-return capture kind. Exact-head CI [52367258023](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52367258023) passed all gates, including executable model inventory. |
| DVA s 6(7) → s 6(5)–(6) | Final order effective on service of existence/content; remains in force until set aside; appeal does not automatically suspend execution. | `DVASection6FinalOrderEffectLifecycleCompliant` binds effect/duration to same served final order, respondent and service time; strengthened duration to iff not set aside. DVA ss 5C(3)(c), 7(7)(b) remain explicit internal qualifications. | Positive same-order/service; negative substituted order and force after set-aside; appeal no-suspension condition. Exact-head CI [52367817965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52367817965) passed all gates, including executable model inventory. |
| DVA ss 6(1A)(b), 6(2)(b) → proceedings record | Further affidavits/oral evidence directed and adduced must form part of the proceedings record. | `DVASection6HearingEvidenceRecordLinked` maps s 6(1A)/s 6(2) routes, requires directed/adduced evidence to be considered and recorded, and binds both final-order and evidence respondent identities and equates evidence-record consideration with the final-order hearing consideration fact; s 6(1) remains separate. | Positive complete record; negative omission and respondent-identity substitutions; theorem derives directed/considered/recorded consequence for adduced evidence on applicable routes. Initial CI [52370593837](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52370593837) caught route-match reduction issue, corrected in `6e5138314612500eb26c1f772611acd20fd59b53`; exact-head full CI [52370854785](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52370854785) passed all gates, including executable model inventory, at code head `6e5138314612500eb26c1f772611acd20fd59b53`; further consideration-continuity refinement `bff81d33b4b6c6bf1bdac0e3d46f1ecc03d91842` CI [52372796957](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52372796957) pending. |
| DVA s 6(2)(c)(i) → adjournment | On application by complainant or respondent, the court may adjourn a disputed-fact opposed hearing to a time/date and on terms/conditions to afford that party an opportunity to adduce further evidence. | `DVASection6DisputedFactAdjournmentPermitted` binds applicant kind and identity to the DVA proceeding party; `DVASection6DisputedFactAdjournmentCompliant` preserves discretion and constrains any adjournment to the statutory date/terms/opportunity. | Positive complainant/respondent applications and discretionary non-adjournment; negative mismatched applicant, no application, no date or no evidence opportunity. Exact-head full CI [52371456278](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52371456278) passed all gates, including executable model inventory, at code head `ca235a72bf4403c6514efae3c37f5a682775ea20`. |
| DVA s 6(2)(c)(i)–(ii) → one disputed-fact hearing | Paragraph (i) permits adjournment on a party application; paragraph (ii) requires extension of the interim protection order when the extension trigger applies. | `DVASection6DisputedFactHearingLifecycleCompliant` joins separate paragraph (i)/(ii) models by same hearing, complainant, respondent, opposed-hearing and dispute identities; preserves discretionary adjournment and derives mandatory extension under its trigger. | Positive linked lifecycle; negative substituted hearing and respondent. Exact-head full CI [52371948327](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52371948327) passed all gates, including executable model inventory, at code head `372ebbed1f7c75dbfca96a7983b586dde1426086`. |
| DVA s 6(3)(b) → requesting party identity | Residual cross-examination restriction may be initiated by court, complainant or qualifying domestic-relationship witness. | `DVASection6CrossExaminationRestrictionPermitted` binds court-initiated no-requester, complainant identity, or witness identity/relationship/respondent identity; preserves opaque ss 51A/51C exclusion, interests of justice and unrepresented respondent. | Positive three initiators; negative substituted complainant/witness identity and respondent identity; ordered restriction retains questions-via-court. Exact-head full CI [52372345579](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52372345579) passed all gates, including executable model inventory, at code head `be70853bda98f28857e4b78dae985e0e0fb41ffd`. |
| DVA s 6(5) → respondent/complainant service identity | Original order served on respondent; certified copy and original warrant served on complainant. | `DVASection6FinalOrderServiceDutySatisfied` binds each service recipient to the respective DVA proceeding-party identity; the capture/effect lifecycle retains the same order and respondent. | Positive same-party service; negative substituted respondent recipient; existing order/warrant/station/capture regressions. Initial CI [52373350579](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52373350579) and [52373415213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52373415213) caught theorem projection/fixture omissions, corrected in `c2dd370c91867f61fdeb912b54b5c92a26d659d0`; exact-head full CI [52373712091](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52373712091) passed all gates, including executable model inventory, at code head `c2dd370c91867f61fdeb912b54b5c92a26d659d0`. |
| DVA s 6(5) → service actor qualification | Service may be by clerk, sheriff or peace officer identified by court. | `DVASection6FinalOrderServiceActorQualifies`: clerk uses DVA s 1 clerk definition and same actor identity; peace officer requires court identification; sheriff remains opaque. | Positive qualified clerk and court-identified peace officer; negative unqualified/missing clerk and unidentified peace officer. Initial CI [52374532504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374532504) found missing actor-predicate unfolding in lifecycle fixtures; corrected in `8dc14dcf3c46fbb6e2d049a0bc1cb5288aa70fe7`, with explicit sheriff-route regression in `951f7decce546fdf46673ccd6ea2e616ebef24be`; exact-head full CI [52374837706](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374837706) and [52374897029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374897029) passed all gates, including executable model inventory, at code heads `8dc14dcf3c46fbb6e2d049a0bc1cb5288aa70fe7` and `951f7decce546fdf46673ccd6ea2e616ebef24be`. |
| DVA s 6(2A)(a) → ss 5(2), 5(6), 5(9) | On the s 5(3) return-date track, the specified absence routes require extension of the interim order and return date; notice recipients differ by absence route. | `DVASection6Section5_3NoShowLifecycleCompliant` composes the s 6(2A) duty with the s 5(9) duration model, binding same interim order, application complainant/respondent and in-force state. | Positive both-absent route; negative substituted order and complainant identity. Exact-head full CI pending. |
| DVA s 6(2B)(a)–(b) → s 5(4) application and s 1 respondent definition | On the s 5(4) no-interim return-date track, due consideration of prior evidence precedes either a new oral-evidence date (with clerk notice to both parties) or discharge. | `DVASection6Section5_4NoShowApplicationLinked` binds no-show complainant/respondent identities to the DVA section 1 evidence/application parties while preserving the two disposition routes and conditional notice. | Positive new-date and discharge routes; negative complainant/respondent identity substitutions. Exact-head full CI pending. |
| DVA s 6(2A)(b) → s 6(2A)(a) extended order | Court may discharge the interim order if the complainant is absent on the extended date. | `DVASection6ExtendedDateDischargeLifecycleCompliant` binds the discretionary discharge to the same extended interim order and complainant identity carried by the s 5 application. | Positive same-order discharge; negative wrong order and wrong complainant. Exact-head full CI [52388783825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52388783825) passed at code head `25cf59aa59a1a1abdd75cbded9230ee87485b6ed`. |
| DVA ss 6(2A)(a), 6(2B)(b) → DVA s 1 clerk of court | The clerk notifies the parties of the extended/new date on the respective no-show tracks; s 6(2B) notice is conditional on choosing a new date. | `DVASection6Section5_3NoShowClerkLinked` and `DVASection6Section5_4NoShowClerkLinked` bind the notification actor to the DVA-defined clerk and same identity; the s 6(2B) discharge branch does not require notice. | Positive both clerk routes; negative substituted notification actors; positive discharge without notice. Exact-head full CI pending. |
| DVA ss 6(2A)(a), 6(2B)(b) → notification recipient identities | s 6(2A) notifies complainant and, if both parties absent, respondent; s 6(2B) notifies both parties only on the new-date branch. | The s 6(2A) clerk link binds each required recipient to the corresponding lifecycle party; the s 6(2B) new-date clerk link binds both recipients to the underlying application parties. | Positive route recipient joins; negative wrong respondent recipient in each route; discharge without notice preserved. Exact-head full CI pending. |
| DVA s 1 member of SAPS → s 8(4)–(6) | A SAPS member receives the warrant and breach affidavit; the same actor performs the s 8(5) harm assessment and conditional notice / s 8(6) charge-rights steps. | `DVASection8BreachResponseMemberDefinitionLinked` consumes the DVA section 1 opaque membership qualification and binds it to the s 8 member identity and existing response chain. | Positive qualified same member; negative substituted identity and unqualified member; no-handover boundary. Exact-head full CI pending. |
| DVA s 1 health care personnel/functionary → s 18B(3) | A functionary or any other person who fails to comply with an s 18B directive is subject to adequate disciplinary steps. | `DVASection18BFunctionaryFailureLinked` composes the s 18B(3) rule with the seven-route DVA functionary definition; the health-care-personnel route preserves both cumulative DVA qualifications. | Positive same-actor functionary and other-person branches; negative identity and designation failures. Exact-head full CI pending. |
| DVA s 1 Director-General → s 18A / s 19A | The defined Director-General issues/amends/withdraws s 18A directives; s 19A identifies that Director-General as reporting authority for late/absent s 18A directive submission. | `DVASection19A18ADirectorGeneralLinked` joins the s 19A failure-report authority to the s 18A event and the DVA-defined office; s 18B responsible DG offices remain distinct. | Positive late s 18A submission/report; negative wrong reporting authority. Exact-head full CI pending. |
| DVA ss 1 peace officer/member of SAPS → s 18B(2)(d) | Directive topic requires scene assistance by a member of SAPS or peace officer. | `DVASection18BSceneAssistanceActorLinked` keeps both alternatives distinct and binds the selected actor to the corresponding DVA section 1 qualification and identity. | Positive SAPS and peace-officer routes; negative wrong actor identities and unqualified peace officer. Exact-head full CI pending. |
| DVA s 1 residence → s 13(1)(a)–(b) | Section 13(1)(a) lists residence as a service location; s 13(1)(b) has a special rule when complainant and respondent share a residence. | `DVASection13ResidenceServiceDefinitionLinked` binds a qualifying s 1 residence to the residence service location; `DVASection13SharedResidenceDefinitionLinked` binds a qualifying place and same-party shared relation to the special service rule. | Positive residence and shared-residence paths; negative missing evidence and respondent identity mismatch; non-residence service location does not require residence evidence. Exact-head full CI pending. |
| DVA s 3A — private-residence entry | A qualifying SAPS member may enter without warrant after receiving a report of an alleged offence with a physical-violence element during a domestic-violence incident and reasonably suspecting an information-holder is in a private residence. | `DVASection3AEntryGatewayAvailable` composes the DVA member, domestic-violence and residence predicates with separate private-character/presence/suspicion facts; `DVASection3AEntryExecutionCompliant` models confined purpose, audible demand, notice and limited force. CPA s 26 proviso remains opaque. | Positive complete gateway/execution; negative non-private place, no physical-violence element, information-holder mismatch and unnecessary force. Exact-head full CI [52402218045](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402218045) passed. |
| DVA s 1 residence → domestic-relationship sixth route | The sixth domestic-relationship route requires a court-assessed close relationship and a shared or formerly shared residence. | `DVASection1DomesticRelationshipResidenceDefinitionLinked` binds qualifying s 1 residence evidence and the same complainant/respondent identities only for that route; the other five routes remain unaffected. | Positive close-relationship/shared-residence route; negative wrong respondent and non-residential place; positive marriage route without residence evidence. Exact-head full CI [52402274795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402274795) and [52402300853](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402300853) passed. |
| DVA s 1 residence → s 4A(1), (5)–(6) | Section 4A application requires a complainant and respondent sharing a joint residence; notice issuance requires reasonable grounds for that shared residence and a personal-safety threat. | `DVASection4AJointResidenceApplicationLinked` binds the DVA complainant, respondent, qualifying residence and same-party shared relation; `DVASection4AJointResidenceNoticeThresholdLinked` composes the conjunctive s 4A(6) evidence and reasonable-grounds tests. | Positive application/notice threshold; negative respondent mismatch, non-residential place and absent threat grounds. Exact-head full CI pending. |

## 29 December 2026 — A5 definition consumer audit continuation

| DVA s 1 definition | Identified operative consumer | Act-only traceability disposition |
|---|---|---|
| Damage to property | Section 1 domestic-violence umbrella | `DVASection1DomesticViolenceEvidenceForm`, `DVASection1DomesticViolenceEvidenceComplainantIdentity` and `DVASection1DomesticViolenceEvidenceQualifies` dispatch the typed `damageToProperty` constructor to `DVASection1DamageToPropertyQualifies`. The constituent predicate retains respondent/actor identity, same complainant/property identity, the four alternative property nexuses, and the distinction between actual wilful damage and a threat. Repository search identified no separate provision-specific downstream consumer; A5 source/version audit remains open. |
| Emotional, verbal or psychological abuse | Section 1 domestic-violence umbrella | The `emotionalVerbalPsychologicalAbuse` constructor dispatches to `DVASection1EmotionalAbuseQualifies`; umbrella form and complainant identity must match. The constituent predicate requires conduct towards the complainant and mental or psychological harm. Optional illustrations remain inclusive and non-gating. No separate provision-specific downstream consumer was identified in the searched Act-only code; A5 remains open. |


## 29 December 2026 — section 4A(1) application-window routes (verification pending)

Added `DVAActOnly/Section4AApplicationWindow.lean` and integrated it into `DomesticViolenceActCore.lean`. The former opaque application-window condition is refined into the three statutory routes: simultaneous with the s 4(1) application (same application identity); before final order/discharge where no interim order has been issued; and while an interim or final protection order is in force, subject to the prescribed form/manner condition. All routes retain the existing DVA section 1 complainant/respondent/joint-residence link.

Positive route projection theorems and negative regressions cover interim-order issuance, discharge and missing prescribed form/manner. The route inventory is exposed in the executable core inventory. No prescribed instrument or external enactment is imported.

Source: `source/dva-section4a-1-application-window-routes-2026-12-29.md`. Integration head `aa0bfad2a66fc149aec69a9ef8bb7d7ba921af00`; exact-head full CI pending. Not yet accepted.


## 29 December 2026 — section 4A(1) application-window routes accepted

Added `DVAActOnly/Section4AApplicationWindow.lean` and integrated it into `DomesticViolenceActCore.lean`. The former opaque application-window condition is refined into three routes: simultaneous with the s 4(1) application (same application identity); before final order/discharge only where no interim order has been issued; and while an interim or final protection order is in force, subject to the prescribed form/manner condition. Every route retains the DVA s 1 complainant/respondent/joint-residence link. Positive projection theorems and negative regressions cover the interim-order, discharge and prescribed-form boundaries.

Source: `source/dva-section4a-1-application-window-routes-2026-12-29.md`. Exact-head full CI [52408473640](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52408473640) passed all required stages, including executable model inventory, at `aa0bfad2a66fc149aec69a9ef8bb7d7ba921af00`. Accepted.


## 29 December 2026 — section 4A(3) supporting affidavits (verification pending)

Added `DVAActOnly/Section4ASupportingAffidavits.lean` and integrated it into `DomesticViolenceActCore.lean`. The model preserves the optional nature of supporting affidavits: an application with no affidavit is valid. Where an affidavit accompanies the application, it must identify the same application and its deponent must have knowledge of the matter. Affidavit identities are distinct within the packet. Positive empty-packet and negative no-knowledge/application-mismatch regressions are included.

Source: `source/dva-section4a-3-supporting-affidavits-2026-12-29.md`. Integration head `d79da127c14866d40e2ba072687117d77c343534`; exact-head full CI [52408613171](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52408613171) passed all required stages, including executable model inventory, at `d79da127c14866d40e2ba072687117d77c343534`. Accepted.


## 29 December 2026 — section 4A(5)–(6) consideration/issuance chain (verification pending)

Added `DVAActOnly/Section4AConsideration.lean` and `DVAActOnly/Section4AIssuanceLifecycle.lean`, integrated into `DomesticViolenceActCore.lean`. Subsection (5) now composes the same monitoring application through the qualified clerk's s 4A(4) submission and court consideration; requires consideration as soon as reasonably possible; preserves the discretionary additional-evidence power; and requires any additional evidence actually considered to form part of the proceedings record. Subsection (6) is joined to that exact considered application and the same court. If a notice is issued, the existing conjunctive oath/affirmation, additional-evidence and two reasonable-grounds threshold applies. Issuance remains discretionary.

Regressions cover optional additional evidence, the record-inclusion condition and application-identity mismatch. Sources: `source/dva-section4a-5-court-consideration-2026-12-29.md`; `source/dva-section4a-5-6-consideration-issuance-continuity-2026-12-29.md`. The first two verification attempts exposed and corrected proof-projection and mismatch-regression errors. Final integrated code head `d1a056edbafd89a62e28a5fe9fae227c67cb7c51` passed exact-head full CI [52409343741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52409343741), including executable model inventory. Accepted.


### Verification correction — section 4A(5) projection repair

The first s 4A(5) run [52408875814](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52408875814) passed whitespace, proof-hole, Lake and full Lean build but failed during executable model inventory because three nested conjunction projections selected the wrong fields; the optional-evidence theorem also carried an unused compliance argument. The proofs have been rewritten with explicit constructor decomposition, and the core inventory signature has been aligned. Corrected integration head: `098f2a6e82c43346e1ac7d33cf513a03c7e68daf`; exact-head CI run [52409140384](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52409140384) is queued. No acceptance claim until that full run passes.


### Second verification correction — section 4A(5)–(6) bridge

The corrected run [52409140384](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52409140384) compiled the s 4A(5) module but failed while building the s 4A(5)–(6) bridge: the negative regression applied an equality as though it were a function. The proof now applies the supplied inequality to the equality extracted from the lifecycle predicate. Unused regression assumptions have also been removed. Latest code correction: `d1a056edbafd89a62e28a5fe9fae227c67cb7c51`; exact-head CI pending.


## 29 December 2026 — section 4A(7) monitoring directions (verification pending)

Added `DVAActOnly/Section4A7MonitoringDirections.lean` and integrated it into `DomesticViolenceActCore.lean`. The model separates electronic contact, regular private joint-residence visits and conditional private entry. It binds each action to the same notice, complainant, respondent, joint residence and assigned member; requires the station commander to be qualified and assigned to the police station servicing the complainant's residence area; requires a DVA-qualified SAPS member under that command; and preserves the specified period/conditions. Entry is conditional on prevention from seeing the complainant; force is conditional on resistance and limited to reasonable necessity. Annexure/electronic-service details and external SAPS qualifications remain opaque. Subsection (10) execution is kept separate.

Source: `source/dva-section4a-7-monitoring-directions-2026-12-29.md`. The corrected integrated code head `0ef21d6494b0c4eef9a4e031c02360f20a34ccab` passed exact-head full CI [52410339226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410339226), including executable model inventory. Accepted.


### Section 4A(7) verification repair and section 4A(8) service increment

The first s 4A(7) run [52409707807](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52409707807) passed whitespace, proof-hole, Lake and full Lean build but failed in executable model inventory. The failures were limited to: (1) a conjunction decomposition that selected the specified-conditions field instead of the action-list predicate; and (2) two action projection theorems that attempted to use the full six-conjunct entry predicate where only a subset was required. The action-list projection now explicitly decomposes all 14 direction fields, and the entry/force projections select the exact required conjuncts. Corrected code is at `6da85e7cad0444986f89c2a19b3a5cbc7a162c84`; full CI pending.

Also added `DVAActOnly/Section4A8NoticeService.lean`, integrated into the core at `d91d5ecdf7e8f3867cf555f69bf550a2dc2388bb`. It requires service of the same notice on the station commander and respondent in the prescribed manner, distinct service events, and non-disclosure of any attached Annexure to the respondent. Electronic-contact selection requires an Annexure. Source: `source/dva-section4a-8-notice-service-2026-12-29.md`. Exact-head full CI pending.


### Section 4A(8) proof repair and section 4A(10) execution increment

Run [52409989940](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52409989940) compiled the s 4A(7) direction module successfully. The run failed at s 4A(8) because the electronic-contact projection theorem omitted the Lean proof-introducing `by` before its explicit decomposition. That syntax is corrected in `DVAActOnly/Section4A8NoticeService.lean` at `e8c63be606024c4b71a15203882f4ea08baf79b7`.

Added `DVAActOnly/Section4A10Execution.lean`, integrated into the core at `f8a562a11b598931deefcf48dfb66e3fd41368e5`. Subsection (10) is restricted to s 4A(7)(b) visits and (c) conditional entry, binds execution to the same notice and assigned member, and requires prescribed manner when execution occurs. It does not apply to paragraph (a) electronic contact. Source: `source/dva-section4a-10-execution-2026-12-29.md`. Exact-head full CI pending.


### Section 4A(10) proof projection correction

The s 4A(8) service module now compiles in the full model inventory. The subsequent run [52410190588](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410190588) reached s 4A(10) and found that the visit/entry and prescribed-manner theorems projected one conjunction level too far. The action-kind theorem now selects field 8; the conditional prescribed-manner theorem applies field 9 directly. Corrected at `0ef21d6494b0c4eef9a4e031c02360f20a34ccab`; exact-head full CI pending.


## 29 December 2026 — section 4A(11) expiry report (verification pending)

Added `DVAActOnly/Section4A11ExpiryReport.lean` and integrated it into `DomesticViolenceActCore.lean`. The report is bound to the same s 4A(7) notice and period; expiry, prescribed report information, filing with a DVA-qualified clerk, filing at expiry and prescribed manner are required. The submitter is the same station commander or that commander's delegate; the delegate route requires delegation by that commander. No written-delegation requirement or external qualification is invented.

Source: `source/dva-section4a-11-expiry-report-2026-12-29.md`. The section 4A(11) module passed exact-head full CI [52410493364](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410493364), including executable model inventory, at code head `00e9c5b99758ac55d789b1e3062e4a2cbf829795`. Accepted.


## 29 December 2026 — section 4A(12) National Instructions duty (verification pending)

Added `DVAActOnly/Section4A12NationalInstructions.lean` and integrated it into `DomesticViolenceActCore.lean`. The model binds the issuer to the National Commissioner identity and consultation to the DVA section 1-defined Director-General office. Where instructions are necessary, the Commissioner must consult the Director-General and issue instructions for giving effect to s 4A, expressly under the s 18(3) cross-reference. Any issued instruction is identity-linked to its s 18(3) issuance record. If instructions are not necessary, the conditional duty does not invent an issuance event. Instruction contents remain opaque.

Source: `source/dva-section4a-12-national-instructions-2026-12-29.md`. Integration head `21f66db9aa26bb9edf65544e6cba0ed3e8203389`; exact-head full CI [52410819727](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410819727) queued.


### Section 4A(12) integration and verification

The s 4A(12) module and core theorem are integrated at `21f66db9aa26bb9edf65544e6cba0ed3e8203389`. The first integration draft used comma-separated conjunction terms in the core theorem; this has been replaced with explicit conjunction decomposition. Exact-head full CI [52410819727](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410819727) is queued. No acceptance claim yet.


## Section 4A lifecycle milestone — 29 December 2026

**The Act-only formalisation of all twelve subsections of DVA s 4A is complete at the current statutory layer.** The complete map is recorded in `source/section-4a-exact-gazette-collation.md` and the subsection-specific source notes. It composes the existing (2), (4) and (9) filing/processing/capture/notification links with the new explicit models for (1), (3), (5)–(8), (10)–(12).

The final s 4A(12) code head `21f66db9aa26bb9edf65544e6cba0ed3e8203389` passed exact-head full CI [52410819727](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410819727): whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. This head included all preceding section 4A code modules and core integrations. The final full documentation-head workflow remains to be checked after this roll-up.

This closes only the bounded Act-only s 4A lifecycle layer. It does not close B5's broader section 4 forms/instrument audit, A5's 52-term section 1 definition-consumer audit, Act-wide source/version reconciliation or independent legal review. Next primary work target: resume A5 from the remaining section 1 typed-abuse definitions and their actual Act-only consumers; keep source/version reconciliation open.


## A5 — economic abuse non-exhaustive route and operative consumer (29 December 2026)

Found and corrected an Act-only gap: the typed economic-abuse model represented the four enumerated paragraph routes but omitted the definition's retained non-exhaustive opening word “includes”. Added `DVASection1EconomicOtherIncludedFacts` and `.otherIncluded`, with an explicit externally supported characterisation input and no invented additional test. Updated the section 1 domestic-violence umbrella to map the route to the economic-abuse form and preserve the complainant identity. Added positive/negative umbrella regressions for supported/unsupported residual conduct and identity mismatch, plus a positive s 5(2) regression proving the open route reaches the interim-order prima-facie evidence gateway through the respondent link.

Direct-symbol search found no separate economic-abuse-specific statutory consumer beyond the section 1 umbrella; the umbrella is consumed by complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence. No external law or instrument was imported. Source: `source/dva-section1-economic-abuse-open-includes-act-only-link-2026-12-29.md`; A5 audit row updated in `source/a5-act-only-definition-consumer-audit-2026-12-28.md`.

Exact-head full CI [52411522322](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52411522322) passed whitespace, proof-hole, Lake, full Lean build and executable model inventory at code head `2827de4e1a608a5c9e7653202f4793faa738f425`. Accepted. A5 remains partial: remaining definition classes, operative consumer inventory, version/effective-interval reconciliation and independent review remain open.


## A5 — physical abuse non-exhaustive route and operative consumer (29 December 2026)

Found and corrected a second Act-only inclusive-definition gap: s 1 “physical abuse” expressly says “includes—”, but the DVA-only model represented only its nine enumerated mechanisms. Added an `.otherIncluded` mechanism with an explicit externally supported characterisation input. The nine enumerated routes remain nine and retain their complainant-direction and qualifying-substance/no-consent gates; the residual route does not acquire an invented test. The section 1 umbrella preserves the same complainant identity and delegates qualification. Positive/negative umbrella regressions cover supported/unsupported residual conduct and identity mismatch. A positive s 5(2) regression proves the open route reaches the interim-order prima-facie gateway through the respondent link.

Direct-symbol search found no separate physical-abuse-specific statutory consumer beyond the typed predicate and umbrella; generic consumers are s 1 complainant/respondent qualification, s 4 application qualification and ss 5–6 order evidence. Source: `source/dva-section1-physical-abuse-open-includes-act-only-link-2026-12-29.md`.

The first inventory attempt found a stale theorem that treated all physical-abuse routes as complainant-directed. It was narrowed to the nine enumerated mechanisms, leaving the open residual route governed by its own external characterisation. Exact-head full CI [52412128373](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52412128373) passed all stages at code head `cadafc02d9bb01cc303dafb0dc8591bf861fb412`. Accepted. A5 remains partial.


## Continuation audit — sexual abuse operative consumer (29 December 2026)

The s 1 sexual-abuse definition has four alternative effects: conduct that abuses, humiliates, degrades or otherwise violates the complainant's sexual integrity. Its express independence from whether the conduct constitutes an offence under the externally referenced Sexual Offences Act is preserved: that classification is not a qualification gate in `DVASection1SexualAbuseQualifies`.

The Act-only consumer search identifies the section 1 domestic-violence umbrella as the typed predicate's direct consumer. The umbrella binds the sexual-abuse form and same complainant identity. Generic operative pathways are DVA complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence. No separate sexual-abuse-specific statutory predicate was identified; no additional consumer is invented.

Added a positive s 5(2) interim-order gateway regression using the abuse effect route, plus a negative complainant-identity mismatch regression. Source: `source/dva-section1-sexual-abuse-operative-consumer-2026-12-29.md`. Code head `7a87b41c451bd46ed56dafbe9c879ed34a9b77f6`; exact-head full CI [52413037723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413037723) is queued. Not yet accepted.


## A5 — related-person abuse and child-exposure operative consumers (29 December 2026)

**Related-person abuse:** source-first review confirms four routes preserve the threat/completed-act distinction, violence/property-damage disjunctions and common complainant-harm capability condition. The same respondent/actor, complainant and related-person identities are bound. The DVA related-person routes remain family OR household OR court-assessed close relationship; no shared-residence condition is imported. Added a positive s 5(2) regression proving the form reaches the interim-order prima-facie gateway through the section 1 umbrella and respondent link. Exact-head full CI [52412743964](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52412743964) passed at code head 0dfbed77c803eb8cd6eb881eff7c77f110069575. Accepted.

**Child exposure:** source-first review confirms three alternative modes—intentionally cause a DVA-defined child (under 18) to see or hear domestic violence, or otherwise experience its effects. The underlying event must itself qualify under the DVA and is bound to the same respondent/actor/complainant identities; exposure evidence is bound to the same child and event. Added a positive s 5(2) regression proving the form reaches the interim-order prima-facie gateway through the umbrella and respondent link. Exact-head full CI [52412887822](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52412887822) passed at code head 7309b6770bc474caa2b38193c7900db72fe64d42. Accepted.

Sources: source/dva-section1-related-person-abuse-operative-consumer-2026-12-29.md; source/dva-section1-child-exposure-operative-consumer-2026-12-29.md. A5 remains partial; remaining section 1 definitions, direct consumer inventory, source/version/effective-interval reconciliation and independent review remain open.


**Sexual abuse:** source-first audit confirms four alternative effects—abuse, humiliation, degradation or other violation of the complainant's sexual integrity. The DVA's express independence from external sexual-offence classification remains preserved. The section 1 umbrella binds the sexual-abuse form and same complainant identity; generic statutory consumers are complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence. Added positive s 5(2) gateway and negative complainant-mismatch regressions. Exact-head full CI [52413037723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413037723) is queued at code head 7a87b41c451bd46ed56dafbe9c879ed34a9b77f6. Not yet accepted.

Source: source/dva-section1-sexual-abuse-operative-consumer-2026-12-29.md.


**Spiritual abuse:** s 1(1) spiritual-abuse route audit and s 5(2) consumer regression. The three alternative routes and their conjunctive conditions are preserved; actor identity is bound to the respondent. The section 1 umbrella is the direct typed consumer. Exact-head full CI [52413345269](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413345269) passed at 73ccb963c2a05ca074384a27d3604e303f4ff181. Source: source/dva-section1-spiritual-abuse-operative-consumer-2026-12-29.md.


## A5 — sexual abuse operative consumer (29 December 2026)

Source-first audit confirms four alternative effects: abuse, humiliation, degradation or other violation of the complainant's sexual integrity. The DVA's express independence from external sexual-offence classification is preserved; the external offence field is not a qualification gate. The section 1 umbrella preserves the same complainant identity. Generic consumers are s 1 complainant/respondent qualification, s 4 application qualification and ss 5–6 order evidence. Added positive s 5(2) and negative complainant-mismatch regressions. Exact-head full CI [52413037723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413037723) passed at code head 7a87b41c451bd46ed56dafbe9c879ed34a9b77f6. Accepted. Source: source/dva-section1-sexual-abuse-operative-consumer-2026-12-29.md.


**Elder abuse:** s 1(1) elder-abuse route linked through the umbrella to s 5(2). Older Persons Act s 30(2) remains opaque; DVA domestic relationship and identity conditions remain explicit. Exact-head full CI [52413570128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413570128) passed at 6a330fa6c938d22f8aa9764a8012b4418f36ed38. Source: source/dva-section1-elder-abuse-operative-consumer-2026-12-29.md.


**Intimidation:** s 1(1) four-paragraph/eight-route audit and s 5(2) consumer regression. Exact-head full CI [52413740491](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413740491) passed at 6e9debe4bfab73cbf260a362334244ecfb314c80. Source: source/dva-section1-intimidation-operative-consumer-2026-12-29.md.


**Harassment:** s 1(1) nine-paragraph/ten-mechanism model, paragraph-specific source boundaries and s 5(2) consumer regression for non-consensual tracking. Exact-head full CI pending at code head 99f69b69e052daeaefe17af40bda1b4127d9c225. Source: source/dva-section1-harassment-operative-consumer-2026-12-29.md.


**Residual domestic-violence conduct:** s 1(1) paragraph (j), its residual scope, same complainant and disjunctive harm conditions; s 5(2) consumer regressions. Exact-head full CI [52414163268](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414163268) passed. Source: source/dva-section1-residual-conduct-operative-consumer-2026-12-29.md.


**Unauthorised entry:** s 1(1) paragraph (i) premises-specific conditions and s 5(2) consumer. Exact-head full CI [52414340253](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414340253) passed. Source: source/dva-section1-unauthorised-entry-operative-consumer-2026-12-29.md.


**Sexual harassment:** s 1(1) four-route model, paragraph (b) typed electronic-disclosure join and s 7(1)(a) prohibition consumer with same-party/actor binding. Existing integrated regressions and electronic-disclosure CI [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723). Source: source/dva-section1-sexual-harassment-operative-consumer-2026-12-29.md.


**Coercive behaviour:** s 1(1) two lawful-choice alternatives, s 5(2) consumer coverage for both, and s 6 capture consumer. No actor field is invented. Source: source/dva-section1-coercive-behaviour-operative-consumer-2026-12-29.md.


**Controlling behaviour:** s 1(1) dependence/subservience gateway and non-exhaustive illustrations; s 5(2) consumer regressions for both effects without illustrations. Source: source/dva-section1-controlling-behaviour-operative-consumer-2026-12-29.md.


## A5 consumer-verification roll-up — 29 December 2026

**New operative regressions accepted:**
- Damage to property: s 5(2) threat-to-damage route, with complainant vested-interest property nexus, same property/complainant and actor/respondent identities. CI [52414033278](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414033278) passed.
- Related-person abuse: s 5(2) route with threat/completed-act distinction, same complainant/related person and respondent/actor identities, common harm-capability condition. CI [52412743964](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52412743964) passed.
- Child exposure: s 5(2) route with DVA-defined child under 18, intentional causation, qualifying underlying event and same child/event/respondent/complainant links. CI [52412887822](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52412887822) passed.
- Emotional/verbal/psychological abuse: s 5(2) route with conduct towards complainant and resulting mental/psychological harm, without requiring one of the eight inclusive illustrations. CI [52414710271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414710271) passed.

The A5 source audit and per-definition notes record the exact statutory boundaries and the generic operative consumer paths. No actor identity is invented where the relevant DVA typed form does not supply one; respondent direct-act qualification remains separately represented.

**Acceptance-status correction:** the previously described queued/running runs for sexual abuse (52413037723), spiritual abuse (52413345269), elder abuse (52413570128), intimidation (52413740491), harassment (52413972369), residual conduct (52414163268), unauthorised entry (52414340253), and coercive/controlling behaviour (52414736266) have all completed successfully, including executable model inventory. These increments are accepted.

Sources: `source/dva-section1-damage-to-property-operative-consumer-2026-12-29.md`; `source/dva-section1-related-person-abuse-operative-consumer-2026-12-29.md`; `source/dva-section1-child-exposure-operative-consumer-2026-12-29.md`; `source/dva-section1-emotional-abuse-operative-consumer-2026-12-29.md`.


**Coercive and controlling behaviour:** s 1(1) lawful-choice and dependence/subservience routes, all exercised through s 5(2); non-exhaustive controlling illustrations preserved; coercive respondent attribution remains at the DVA evidence-link layer. Exact-head full CI [52414736266](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414736266) passed. Sources: source/dva-section1-coercive-behaviour-operative-consumer-2026-12-29.md; source/dva-section1-controlling-behaviour-operative-consumer-2026-12-29.md.


## A5 — weapon definition and direct consumers (29 December 2026)

Source-first review confirms two mutually exclusive DVA routes: six paragraph (a) categories with opaque Firearms Control Act s 1 qualification, and paragraph (b) any other object likely to inflict grievous bodily harm OR a dangerous wound if used to commit assault. Direct consumers are s 7(2) surrender term (same weapon identity as s 9 reference and respondent possession/control), s 9 seizure/custody/marking identity chain, s 18 weapon-threat aggravator (threat feature linked to a qualifying optional weapon-evidence record; no separate threat-item ID invented), and s 9(3)(b)(i) Minister value reference (same seized weapon identity, qualified Minister, Gazette determination and court value opinion). Existing positive/negative regressions cover both definition routes and consumer identity/possession conditions. No external firearms category or licensing rules imported.

Exact-head full CI [52414710271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414710271) passed. Accepted. Source: source/dva-section1-weapon-operative-consumer-2026-12-29.md.


## A5 — disability definition and direct consumers (29 December 2026)

Source-first audit confirms six DVA impairment classes (physical, sensory, communication, intellectual, mental, psychological), moderate OR severe limitation, ability to function OR perform daily activities, and causation by the impairment. The exact symbol search identifies three direct consumers: s 1 protected-person/care-giver, s 2A functionary reporting and s 7(4) emergency-maintenance beneficiary. Existing positive/negative regressions in all three preserve same-recipient identity and reject inadequate severity/impairment. The definition is self-contained; no external disability statute or clinical threshold is imported. No code change was needed for this bounded audit.

Integrated code head fdf1a52613d7ee5555e1d38602f8877c1903bf34 passed exact-head full CI [52414710271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414710271). Accepted. Source: source/dva-section1-disability-operative-consumer-2026-12-29.md.


**Disability:** s 1(1) exact definition, DVA-only predicate requiring moderate/severe limitation, functional limitation and impairment causation; consumers in care giver, s 2A, s 7(4) and s 19(1)(c). Predicate CI [52415929348](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52415929348) and s 19 identity-link CI [52416381138](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52416381138) passed. Source: source/dva-section1-disability-act-only-consumer-2026-12-29.md.


**Court:** s 1(1) three-version amendment history, current Act 14/2021 district-court definition, and bounded operative consumer closure across ss 4, 4A, 5–13 and 15. Full CI [51825814800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51825814800) passed. Current authoritative consolidation remains an A1/B1 task. Source: source/section-1-court-definition-consumer-closure-2026-12-25.md.


**Protection order:** s 1(1) context-sensitive definition linked to s 8(1) warrant authorisation and s 6(5) final-order service; same order identity and interim s 5 exclusion in s 6 context. Exact-head full CI [52417886500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52417886500) build passed, executable inventory running. Source: source/dva-section1-protection-order-act-only-consumer-2026-12-29.md.


## Protection-order consumer CI repair — 29 December 2026

The protection-order Act-only definition and its s 8(1)/s 6(5) consumers were added at code head `57ff1569e67686396c5308ec471d36a40b525157`. The full workflow [52417886500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52417886500) passed whitespace validation, proof-hole scan, Lake resolution and the full Lean build up to two model-inventory compile failures:

- `DVAActOnly/Section8WarrantLifecycle.lean`: the s 8 warrant regression did not unfold the DVA-only context-sensitive protection-order qualification predicate.
- `DVAActOnly/Section5And6ProtectionOrders.lean`: the s 6(5) service regression did not unfold the s 6 protection-order definition-link predicate and its underlying qualification predicate.

Both are proof-script omissions, not changes to the statutory predicate. The section 8 regression now unfolds `DVASection1ProtectionOrderQualifies`; the section 6(5) regression unfolds `DVASection6ProtectionOrderDefinitionLinked` and `DVASection1ProtectionOrderQualifies`. Repairs are at `5f2be74e52d2423993d48a0814c1c89f5293e450` and `cca268d672057f7bd21710f2938bc5d034c645c8` respectively. Exact-head full CI for the repaired main head is pending; do not mark this protection-order increment accepted until it passes.


### Downstream propagation repair — section 6 and section 8 consumers

The next full run [52418902471](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52418902471) compiled the repaired section 8 warrant regression and section 6(5) service regression, then exposed downstream fixture propagation gaps caused by the newly required protection-order definition link:

- `DVAActOnly/Section6CaptureLifecycle.lean` now supplies the same s 6 final-order definition link in its lifecycle service fixture, with matching order identity and s 6 context. The positive and negative lifecycle regressions now unfold both the link and its underlying context-sensitive predicate.
- `DVAActOnly/Section8BreachResponse.lean` now supplies protection-order definition facts to its s 8 warrant lifecycle fixture and unfolds the Act-only qualification predicate throughout the positive/negative breach-response regressions. Its order is modelled as a final s 6 order used in the general s 8 context; the context flag remains false because the term is not being used in s 6 there.

Changes: `9329079fa29d985884863433f791aeca564425af` and `bb1d7a0844f1e7ccbe585b4c08e4158ee7e6bab1`. The run's section 6 and section 8 errors were compile-time fixture/proof propagation failures; no statutory condition was relaxed. Exact-head full CI for the propagated fixes is pending. The protection-order increment remains unaccepted until full executable inventory passes.


### A5 — protection-order definition and operative consumers (29 December 2026) — ACCEPTED

The DVA-only context-sensitive protection-order definition is now propagated through all identified operative consumers. Section 8(1) accepts either an interim s 5 order or final s 6 order in general context and binds the definition facts to the same issued order identity. Section 6(5) requires a final s 6 order in s 6 context and binds service to that same order identity. The link is propagated through the s 6(5)–(7) service, forwarding, repository-capture and final-order-effect lifecycle.

The first full run [52417886500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52417886500) exposed missing simp unfoldings. The first repair [52418902471](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52418902471) compiled the section 8 and section 6(5) regressions but exposed downstream fixture propagation gaps in s 6 capture/effect and s 8 breach response. These were corrected without weakening the statutory predicate. Final integrated code head `bb1d7a0844f1e7ccbe585b4c08e4158ee7e6bab1` passed exact-head full CI [52419132602](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52419132602), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Source: `source/dva-section1-protection-order-act-only-consumer-2026-12-29.md`.


## A5 — electronic communications network consumer audit (29 December 2026)

The plural DVA network definition's Act-only consumers are section 1 disclosure storage/link routes, harassment electronic communication evidence, and s 5B(6)(a)/s 5B(12) host. The s 5B host route now binds the host provider identity and hosting service identity to the provider and service carried by the removal-order target; the host may remain distinct from the disclosure provider. No singular/plural network identity equivalence is inferred. Source: `source/section-1-electronic-disclosure-section-5b-infrastructure-link-2026-12-25.md`. Exact-head full CI pending.


### A5 network host identity proof repair

The first network-identity implementation run [52419599484](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52419599484) passed whitespace, proof-hole, Lake and full Lean build, but the executable inventory found one theorem proof that attempted to simplify the whole target predicate instead of first projecting its final provider-use branch. The theorem now explicitly decomposes the target conjunction, extracts the host-route predicate and then projects provider/service identity equality. Corrected code head: `b3399a12daf463154a80aa522550f023877aa292`. Exact-head full CI pending; do not accept until model inventory passes.


## A5 — electronic communications network consumer audit — ACCEPTED (29 December 2026)

The plural network definition's Act-only consumers are section 1 storage/link disclosure, harassment electronic communication evidence, and s 5B(6)(a)/s 5B(12) host. The s 5B host provider and hosting service identities are now explicitly linked to the same target provider/service. Host and disclosure providers remain distinct where the DVA allows. Exact-head full CI [52419802794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52419802794) passed. Source: `source/section-1-electronic-disclosure-section-5b-infrastructure-link-2026-12-25.md`.


## A5 — emergency monetary relief identity hardening (29 December 2026)

The s 1 maintenance beneficiary evidence now has same-beneficiary identity continuity. The s 7(4) financial-needs consideration is separately bound to the same complainant and respondent as the order. External Maintenance Act and older-person tests remain opaque. Source notes: `source/dva-section1-emergency-monetary-relief-2026-12-28.md`; `source/dva-section7-4-emergency-monetary-relief-2026-12-28.md`. Exact-head full CI pending for latest code head `7c967bd9dc0d9c77f1ecdd0a24625ea548da81f7`.


## A5 — emergency monetary relief — ACCEPTED (29 December 2026)

Maintenance beneficiary identity now matches the identity of the protected-person evidence. Section 7(4) financial-needs consideration is bound to the same complainant and respondent in the order. Exact-head full CI [52420449603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52420449603) passed. Sources: `source/dva-section1-emergency-monetary-relief-2026-12-28.md`; `source/dva-section7-4-emergency-monetary-relief-2026-12-28.md`.


## A5 — related-person definition consumer audit — ACCEPTED (29 December 2026)

Related-person evidence is identity-bound across harassment, related person abuse, sexual harassment, ss 7(5), 8(5), 9(1) and 18(1). Distinct statutory targets remain distinct; no shared-residence condition is added to the related-person definition. Exact-head full CI [52420449603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52420449603) passed. Source: `source/dva-section1-related-person-act-only-consumer-audit-2026-12-29.md`.


## A5 — respondent definition: section 4(2)(b) consumer (29 December 2026)

The s 4(2)(b) criminal-complaint information duty now binds its respondent to the DVA section 1 respondent definition and same complainant/respondent identities. Conditional offence trigger remains distinct; the recipient may be the complainant or s 4(3) applicant. Exact-head full CI pending. Source: `source/dva-section4-2-respondent-criminal-complaint-link-2026-12-29.md`.


### Section 4(2) respondent-link child-in-care refinement — 29 December 2026

Respondent domestic-relationship evidence is now tied to the primary complainant identity, not forced onto the child-in-care identity. The actual complainant remains separately identified; the section 4(2) bridge checks both against the same DVA complainant evidence. Exact-head CI pending (run 52422532397).


### Proof and fixture follow-through — 29 December 2026

The first identity-refined CI run [52422532397](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52422532397) passed the Lean build but found a missing unfolding of the primary-person identity function in the s 4(2) subsection (3) applicant regression, along with proof tuple arity/orientation issues in the new generic projection. The import, tuple decomposition and equality orientations are corrected; the applicant regression now explicitly unfolds `DVASection1ComplainantPrimaryPersonIdentity`. Corrected code head: `25a484c6c15d7ca196a03d422bffa03d28c62974`. Exact-head full CI [52423017228](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52423017228) is running; not accepted until it passes.


### Section 4(2) child-in-care applicant regression — final unfolding correction (29 December 2026)

Run [52423205294](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52423205294) passed whitespace, proof-hole scan, Lake resolution and full Lean build, then failed the executable inventory at the s 4(3)-applicant / child-in-care clerk-information regression. The remaining goals were the DVA complainant qualification and actual child identity. The regression's simp set now unfolds the complainant qualification, direct complainant qualification, complainant-person identity, primary-person identity, child constructor, physical-abuse and domestic-violence predicates, and the underlying child/primary complainant fixtures. Corrected code head: `c23e8978b1c5f0638863549e0fb909e4d23777fc`. Exact-head full CI [52425941635](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52425941635) is running; acceptance remains pending.


## Section 4(4) representative child-application correction — 29 December 2026

Source-first review found that the .personApplyingOnBehalfOfChild route accepted an arbitrary applicant without recording that the application was actually made on behalf of the child. Added `applicantActsOnBehalfOfChild` to `DVASection4ChildIndependentApplicationFacts`; the representative route now requires it. The child-personal route still requires applicant/child identity equality. A negative regression rejects the representative route when the fact is false, and a theorem plus core projection expose the condition. The s 4(4) route remains independent of s 4(3): no functionary/material-interest, written-consent, parental-consent, guardian-consent or assistance prerequisite has been introduced.

Source: `source/dva-section4-4-representative-child-application-2026-12-29.md`. Code commits: `d778587d2fc9e60e2c9e140325e199d80ba123c6`, `bfcb28f4c52be60f587f48107e37fdfecda4a0e3`. Exact-head full CI pending.


### Section 4(4) same-child identity strengthening — 29 December 2026

The initial representative-action proposition was strengthened from a Boolean to an identity-bearing field. `applicationMadeOnBehalfOfChildIdentity` must equal the `childIdentity` on the same application. A negative regression now rejects a representative application recorded against a different child; the core theorem exposes the exact identity equality. This prevents a true “acting on behalf” flag from being reused for the wrong child. Source: `source/dva-section4-4-representative-child-application-2026-12-29.md`. Code heads: `a97825ebf7517526e3ad0257f5e4fbdeb1757e86`, `5f19d35f61d7464f01b9fe6bc825e1d3ca2590e4`. Exact-head full CI pending.


### Section 4(4) fixture completeness repair — 29 December 2026

The first identity-refinement run exposed one under-18 negative fixture that still lacked the newly required optional child-reference field. Added the explicit `none` value to that personal-applicant fixture. The model itself and representative same-child identity condition are unchanged. Corrected code head: `8e1dd01b36cc850a2aaa75b251a1a27ab8a8eef6`; exact-head full CI pending.


### Section 4(4) same-child identity model — ACCEPTED

Exact-head full CI [52426396908](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52426396908) passed at code head `8e1dd01b36cc850a2aaa75b251a1a27ab8a8eef6`: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The representative route requires `applicationMadeOnBehalfOfChildIdentity = some childIdentity`; the negative regression rejects a mismatched child reference. The s 4(4) route remains independent of s 4(3)'s applicant and consent restrictions. Accepted.


## Section 4(2) representative recipient identity — 29 December 2026

The s 4(2) clerk-information recipient for a subsection 3 application is now joined to the actual qualifying s 4(3) application. `DVASection4ClerkInformationRepresentativeApplicationLinked` binds the unrepresented recipient identity to the actual s 4(3) applicant, the same complainant, and the DVA-defined primary-person identity used by the respondent relationship. Positive and identity-mismatch regressions are recorded in `DVAActOnly/Section4Applications.lean`. Source: `source/dva-section4-2-representative-recipient-identity-link-2026-12-29.md`. Exact-head CI remains pending; this is a bounded s 4(2) consumer correction, not closure of section 4 or the Act-wide traceability crosswalk.


## Section 4(3) representative application → section 4(1)(b) lodgement — 29 December 2026

Added `DVASection4RepresentativeApplicationLodgementLinked` to join the s 4(3) representative applicant and DVA-defined complainant to the s 4(1)(b) three-route lodgement gateway and s 12 jurisdiction. The route-specific court, application identity and date joins are explicit. Positive and negative regressions are in `DVAActOnly/Section4Applications.lean`. Source: `source/dva-section4-3-representative-application-lodgement-link-2026-12-29.md`. Exact-head CI pending. The representative route is not yet joined to s 4(7)(a) repository capture or s 4(7)(b) clerk submission.


## Section 4(3) representative application — repository capture and clerk submission — 29 December 2026

The s 4(3) representative route is now joined through s 4(7)(a) capture and s 4(7)(b) immediate submission in `DVASection4RepresentativeCaptureLifecycleCompliant` and `DVASection4RepresentativeClerkSubmissionApplicationLinked`. The composite binds the same application, qualified clerk, repository, supporting affidavits, prescribed-information inventory and destination court. Source: `source/dva-section4-3-representative-application-lodgement-link-2026-12-29.md`. Exact-head CI pending.


## Section 4(2) and representative application lifecycle — accepted 29 December 2026

Exact-head full CI [52430415731](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430415731) passed at `9224f32942f6d909c8437867589558ce32a0e764`. The s 4(2) subsection 3 recipient is joined to the actual s 4(3) applicant and same complainant. The representative application is joined through s 4(1)(b) lodgement/s 12 jurisdiction and s 4(7)(a)–(b) capture/submission. Sources: `source/dva-section4-2-representative-recipient-identity-link-2026-12-29.md` and `source/dva-section4-3-representative-application-lodgement-link-2026-12-29.md`.

A further affidavit-inventory equality refinement at `7f0d9cf04220413c68688e93ed6625182771618f` remains pending exact-head CI.


## Section 4 / s 12 party-identity join — 29 December 2026

The s 4 lodgement jurisdiction connection now identifies the party whose territorial connection is relied upon. Complainant-based s 12 bases bind to the DVA complainant identity; respondent-based bases bind to the primary respondent identity. Cause-of-action location remains independent. Direct and representative route composites and wrong-party regressions are recorded in `DVAActOnly/Section4Applications.lean`; representative capture carries the same selected basis into the s 4(7) lifecycle. Source: `source/dva-section4-s12-jurisdiction-party-identity-link-2026-12-29.md`. Exact-head CI pending.


### Section 4(7)(a)–(b) affidavit inventory continuity — accepted

Exact-head CI [52430573080](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430573080) passed at `7f0d9cf04220413c68688e93ed6625182771618f`. The representative submission inventory is bound to the same application's captured supporting-affidavit inventory; omission is rejected. Source: `source/dva-section4-3-representative-application-lodgement-link-2026-12-29.md`.


## Section 4(5) out-of-hours consideration identity — 29 December 2026

The s 4(5) gateway now binds the court assessment to the same application identity, qualified court identity and DVA-defined complainant identity. It retains the information-in-application, reasonable-belief, harm-if-not-immediate and outside-hours/non-ordinary-day conditions. It remains a discretionary power and is not extended to the independent s 4(4) route. Source: `source/dva-section4-5-outside-hours-consideration-identity-link-2026-12-29.md`. Exact-head CI pending.


### Section 4(5) same-lodgement join — 29 December 2026

The s 4(5) assessment is now composed with the same identity-bound s 4(1)(b) direct lodgement, preserving application, destination court and complainant identity. Positive and negative regressions are recorded in `DVAActOnly/Section4Applications.lean`. Exact-head CI pending.


### Direct-route s 4(7)(a)–(b) continuity — verification pending

The direct applicant route now has a composite joining identity-bound s 12 jurisdiction, repository capture and immediate clerk submission, including same clerk/application/court and captured/submitted affidavit inventory equality. Positive and omission regressions added. Exact-head CI pending.


## Section 4 lifecycle identity/jurisdiction chain — accepted 29 December 2026

Exact-head full CI [52431880757](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52431880757) passed at `8c27c702148b9fceb49741a0110a3f56c62a6424`. Direct and representative s 4(1)(b) routes now bind party-based s 12 jurisdiction to the same complainant/respondent identity, then carry the same application, court and clerk through s 4(7)(a) capture and s 4(7)(b) immediate submission. The submitted supporting-affidavit inventory equals the captured inventory. The s 4(5) consideration wrapper joins the same direct application, court and complainant. See the four section 4 source records referenced in `docs/COMPLETION_PROGRESS.md`. This is bounded lifecycle acceptance, not Act-wide or entire section 4 closure.


## A5 — sheriff/peace-officer service actor links (verification pending)

The s 5(3)(a), s 6(5)(a) and s 13(1)(a)–(b) Act-only service routes now consume the DVA s 1 sheriff and peace-officer definitions. s 5/s 6 preserve court identification for peace officers; s 13 does not invent it. External appointment/peace-officer qualification remains opaque. Source: `source/dva-section1-sheriff-peace-officer-service-consumers-2026-12-29.md`. Exact-head CI pending.


### A5 spiritual abuse — accepted 29 December 2026

The three statutory alternatives are source-checked and reach the section 1 umbrella and s 5(2) consumer; exact-head CI [52413345269](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413345269) passed. No external constitutional/religious test imported. Source: `source/dva-section1-spiritual-abuse-operative-consumer-2026-12-29.md`.


### A5 third-party actor — accepted bounded consumer increment

The s 1 respondent/third-party actor attribution and s 1(2)(a)–(c) consumers are now composed; s 1(2)(b) binds the same complainant and simultaneous s 4 application. Full CI passed in [51772188889](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772188889) and [52158046272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52158046272). PHA substantive qualification remains external. See the updated A5 row 50 and the two source records.


### A5 sheriff and peace-officer consumers — accepted 29 December 2026

Exact-head CI [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685) passed. The DVA sheriff and peace-officer definitions now flow into ss 5, 6 and 13 service actors with same-person identity; ss 5/6 additionally bind the peace-officer identification to the same directing court. Both sheriff appointment alternatives are represented. Source: `source/dva-section1-sheriff-peace-officer-service-consumers-2026-12-29.md`. External qualification remains opaque.


### A5 intimidation — accepted bounded consumer chain

No operative textual use outside s 1 was found. The s 1 intimidation alternatives flow through the domestic-violence umbrella into s 4, s 5(2) and s 6 respondent-evidence consumers. Electronic-route and downstream full-build verification passed in [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723) and [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685). Source: `source/dva-section1-intimidation-electronic-communication-link-2026-12-28.md`.


### A5 sexual harassment — accepted bounded consumer composition

No operative textual use outside s 1 was found. Paragraph (b) electronic disclosure links to the typed electronic-communication definition and s 5B(6)(a) host-removal infrastructure; other forms flow through the domestic-violence umbrella into s 4, s 5(2) and s 6. Exact-head CI [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723), [52419802794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52419802794) and [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685) passed. Source: `source/dva-section1-sexual-harassment-electronic-communication-link-2026-12-28.md`.


### A5 domestic-relationship six-route consumer audit — pending verification

All six s 1 relationship routes remain distinct. Added positive/negative tests for the previously under-tested cohabitation, family and engagement/dating/customary/intimate routes. Parent-child identity and close-relationship/shared-residence links remain separate. U-083 close-relationship interpretive question remains open. Source: `source/dva-section1-domestic-relationship-route-consumer-audit-2026-12-29.md`.


### A5 domestic-relationship route tests — accepted; U-083 open

Exact-head full CI [52435092410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52435092410) passed. All six statutory routes now have route-specific positive/negative coverage; the close-relationship “with regard to” interpretation remains reserved under U-083.


### A5 s 7(4) complainant/respondent identity — accepted

The s 7(4) emergency relief consumer binds beneficiary evidence identity and both parties' financial-needs identities; exact-head full CI [52420449603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52420449603) passed. The A5 complainant/respondent consumer inventory is updated; other complainant uses remain open.


### A5 s 8(3) complainant affidavit identity — pending verification

The further-warrant lifecycle now requires the s 8(3) prescribed affidavit's filer to be the same complainant who receives the further warrant; a mismatched-filer regression is included. Source: `source/dva-section8-warrant-lifecycle-2026-12-28.md`. Exact-head CI pending.


### A5 s 8(3) affidavit complainant identity — accepted

The further-warrant trigger now binds the prescribed affidavit filer to the same complainant as the protection order and further warrant. Exact-head full CI [52435855688](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52435855688) passed. Source: `source/dva-section8-warrant-lifecycle-2026-12-28.md`.
