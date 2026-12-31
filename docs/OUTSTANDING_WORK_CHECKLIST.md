> **CONTROLLING CURRENT-ACT PLAN — 30 DECEMBER 2026**  
> The consolidated report, complete section-by-section status, binding execution contract, ordered 11-stage completion plan and acceptance criteria are maintained in [WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md](WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md). That document is mandatory navigation for this checklist; it does not replace the itemised status register below.  
>  
> **Current accepted substantive code head (30 December 2026):** `8663e625f625dd9a7ed597defc2731c6fef34356`, verified by exact-head full CI [52676418166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52676418166); subsequent documentation synchronisation heads [52662671921](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52662671921) and [52662718122](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52662718122) also passed full CI. Section 12 complainant/respondent bridges separately exercise every original and substituted territorial connection. The new `DVAActOnly.ParentChildRelationshipComplainantLink` binds the s 1 parent/parental-responsibility route to the same direct-complainant relationship record, one common under-18 child and both parties' parental links. The s 18B child-topic predicate uses the DVA under-18 definition and all three child-related minimum topics. Stage 1 and full A5 remain open for nested-unit semantic/source/version and reverse-traceability acceptance. Section 15(2) now has a duplicate-free four-category list and separate omission regressions for each mandatory category. Section 12's original/substituted jurisdiction catalogues are now both proved exact and duplicate-free; the respondent bridge has explicit original-residence positive and substituted-version negative tests. Exact-head CI [52658319219](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52658319219) passed. These are bounded model increments; full nested-unit and reverse-traceability review remains open. Section 12's original/substituted jurisdiction catalogues are exact and duplicate-free (eight original and eleven substituted connections); its no-specific-minimum-period predicate is keyed to statutory version, party and actual jurisdiction basis, excluding cause-of-action paragraph (c). The section 4 dependent study-exclusion regression binds the same amended-only study basis throughout. The original Act p. 16 and substituted Act 14/2021 p. 54 Gazette images were visually checked against the versioned collation. Section 13's cumulative shared-residence service, court-ordered alternative-service execution and fee-beneficiary/document joins are included in the passing inventory. Stage 1 remains open. Section 13's cumulative shared-residence service, court-ordered alternative-service execution and fee-beneficiary/document joins are accepted. Sections 14 and 16 bind their representation/appeal-review consumers to the same party/proceeding identities. Section 15(1) binds the costs-order target to the assessed party. Section 22's date projection is gated by the statutory presidential-fixing and Gazette-publication requirements and imports no actual proclamation date. Stage 1 remains open for the rest of the nested-unit audit, complete source/version semantic disposition, per-unit proof/test coverage and reverse traceability. Independent legal review and Stages 2–11 remain outstanding.
>  
> **Execution lock:** `main` only; no branches/PRs; current operative Act only. Amendment provisions are consulted solely to establish current wording/effect; historical versions and chronology are not deliverables. No excluded instruments as substantive sources or commencement proof; no task substitution. Module existence or green CI alone never closes a provision.
>
> **Current-law path cleanup — 30 December 2026:** the historical `DVAActOnly/AmendmentChronology.lean` module has been removed from the active project; its import and chronology/amendment inventory theorems have been removed from `DomesticViolenceActCore.lean`, and historical chronology/version-count output has been removed from `Main.lean`. The legacy Markdown chronology is marked provenance-only and excluded from the completion denominator. Exact-head CI is pending at `2ce23086a21aeb5b364b5701810dd20cd92a4edd`.  
>  
> > 
> **Stage 1 audit correction (29 December 2026):** the B1 locator ledger has 720 rows; the nested register has 693 nodes; and the separate Preamble/Schedule register has 27. The three-register crosswalk now accepts all **720/720** source paths with unique canonical statutory IDs, zero unmatched rows and zero destination collisions. The canonical-ID freeze and controlled migration policy is recorded in `source/canonical-statutory-id-governance-2026-12-29.md`. The 676-row B1–B2 input membership is reconstructed row-by-row from the exact 686-row historical nested-register snapshot: 35 component headings + 589 labelled candidates + 52 definition parents, excluding ten supplemental hierarchy/source-version nodes. The seven unnumbered nodes added on 29 December are explicitly outside that historical input. The regenerated output attachment manifest reconciles all 693 current nested-register IDs to the 93 ActRule rows: 483 attached IDs, 22 multiply attached IDs, 210 unattached IDs and zero unknown IDs. The sole operative s 14 and s 16 sentences are now additionally attached to AR-071 and AR-074 respectively. Source-path and input/output inventory provenance are now reconciled; element-by-element semantic and proof/test acceptance for all 93 AR rows, B2 semantic acceptance, per-unit Lean proof/test coverage, reverse traceability, remaining A1/A2 source/version gates and independent legal review remain open. See `source/b2-active-module-alignment-audit-2026-12-29.md`. None of these counts is a legal completion denominator. Stage 1 remains open. See the whole-Act audit, canonical crosswalk, 676-row input manifest and row-level attachment manifest.
> 
---
> 
# Current amended Act — controlling scope and current execution

**Scope: the current operative text of Act 116 of 1998, as amended and updated. Historical versions are not a deliverable.**

**Binding authority:** [Current Act baseline](CURRENT_ACT_BASELINE.md), [DVA Scope Mandate](DVA_SCOPE_MANDATE.md), [AGENTS.md](../AGENTS.md), and [Active Execution Handoff](ACTIVE_EXECUTION_HANDOFF.md).

Only current operative DVA text is formalised. Amendment provenance is retained only to establish the present wording and current legal effect. Historical versions and historical chronology are excluded from the completion denominator. Regulations, prescribed forms, actual directives, National Instructions, Legal Aid rules/manuals, other statutes, case law, policies, administrative instruments and inferred obligations are excluded. A DVA cross-reference to an external source remains only an uninterpreted qualification where necessary.

## Current-Act semantic increment — section 7(1)(d) same-residence identity — 30 December 2026

`DVAActOnly.Section7ProhibitionRoutes` now requires `specifiedPartParentResidenceIdentity = sharedResidenceIdentity` for a s 7(1)(d) term. The field `sharedResidenceIdentity` was previously stored but not consumed, allowing a specified part to be linked to a different residence. The projection theorem exposes the same-residence identity; positive, existing negative, and new mismatched-parent negative regressions are present. Source: `source/dva-section7-1d-shared-residence-identity-2026-12-30.md`. Code head `96c86fa5f7f7ef16034fd86f17f337bb35b0b6a8`; exact-head CI [52683511953](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52683511953) is pending executable model inventory. This is a bounded AR-050 correction, not AR-050 closure.

## Latest accepted code increment — 28 December 2026

**Latest accepted substantive code head:** `9656bfd1ff7d0a81781c7c676070dffac26eea74`. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed the complete DVA-only gate. Sections 11–16 are accepted at this head; subsequent section 17 composition remains under verification.

### Accepted section 6(6)(b) correction

The repository-capture theorem now projects the four required captured records separately from the qualified repository. Exact-head full CI [52288656126](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52288656126) passed at its code head.

### Accepted section 9(1)–(4) weapon seizure and firearm follow-up

The complete substituted s 9 is formalised. The two s 9(1) seizure grounds are distinct and typed; the weapon identity, possession/control and court order are bound. Paragraph (a) weapons trigger SAPS retention and same-record clerk referral to the relevant station commander and National Commissioner. Paragraph (b) objects require distinctive marking, police custody and court-controlled return/forfeiture. The s 9(4) final-order notification and station-commander firearm-authorisation/fitness duties are identity-linked.

External Firearms Control Act tests and the Minister's Gazette threshold remain opaque.

Sources: `source/section-9-exact-gazette-collation.md`; `source/dva-section9-weapon-seizure-2026-12-28.md`. Exact-head full CI [52298320494](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52298320494) passed at `aa4db53af9e4726824d415ce4bf829b328dfd546`.

### Accepted section 8(1)–(6) warrant lifecycle and police response

Section 8 is now formalised end-to-end. Subsections (1)–(3) cover mandatory warrant authorisation/suspension, warrant duration and identity-complete further warrants. Subsections (4)–(6) cover warrant/affidavit handover, the s 8(5) four-factor harm assessment, immediate arrest or prescribed notice, duplicate-original forwarding and prima facie effect, and simultaneous-charge rights.

The handover path is linked to the live warrant from subsections (1)–(2). The notice's name/address/occupation particulars are bound to the same respondent. Related-person factors use the DVA section 1 definition. Prescribed forms, SAPS-member status and s 17(1)(a) remain opaque.

Sources: `source/dva-section8-warrant-lifecycle-2026-12-28.md` and `source/dva-section8-police-breach-response-2026-12-28.md`. Exact-head full CI [52297023445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52297023445) passed at `7813146e117cd4f75d47577f4252fa50c9542529`.

### Accepted section 7(1)(a), (b), (d), (e), (f), (g) and (h) prohibitions

The remaining s 7(1) routes are now formalised. Paragraph (a) consumes DVA section 1 domestic-violence evidence and distinguishes commission/attempt; paragraph (b) binds an enlisted helper as a distinct person. Paragraph (d) requires a specified part of a shared residence without importing paragraph (c)'s best-interests proviso. Paragraphs (e)–(f) distinguish complainant residence, workplace and place of studies; paragraph (g) requires ordinary residence and a specified prevention of entry/remain; paragraph (h) preserves the open residual act but requires specification in the order. Actor identity is checked only where DVA evidence supplies it.

Paragraphs (c) and (gA) remain separately formalised.

Source: `source/dva-section7-remaining-prohibition-routes-2026-12-28.md`. Exact-head full CI [52294959911](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52294959911) passed at `61e7b7b6caea34317c8c13b6e70e5fc563fdab14`.

### Accepted section 7(4A)(a)–(e) substance-abuse enquiry

The DVA-only model now links the s 6 hearing evidence and probability gateway to a specified magistrates' court, jurisdiction, place/date/time and s 35 enquiry. A warrant is conditional on failure at that exact place/date/time and a prosecutor request. The relevant-court prosecutor's report duty is modelled; s 35 contextual application and both deeming rules bind the same respondent and report.

The s 7(4A)(e) clerk/transcriber certification routes now preserve "certified or purporting to be certified" and bind the same hearing and record identities. Record production is subject to s 7(5)(a)–(c) and any paragraph (a) direction. All PTSAA content remains opaque.

Source: `source/dva-section7-substance-abuse-enquiry-2026-12-28.md`. Exact-head full CI [52293810752](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52293810752) passed at `5cfeaebf5bf08cd76bee87c49b51f93dc0dfd557`.

### Accepted section 7(7) other-remedy rules

The DVA-only model rejects refusal merely because other legal remedies are available, while retaining distinct refusal targets and allowing other lawful grounds. When the court forms both statutory opinion elements under paragraph (b), it must keep the same protection-order provision in force for the court-determined limited period and afford the same party an opportunity to seek appropriate relief under the other law. The other-law reference remains opaque.

Source: `source/dva-section7-other-remedies-2026-12-28.md`. Exact-head full CI [52291724798](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291724798) passed at `b47ccebf4ac342f482ca4c7d29acb282f317957f`.

### Accepted section 7(5)(a)–(b) address protection

The DVA-only model enumerates physical, home, study and work addresses and contact details. Inclusion requires the nature-of-the-order-terms necessity exception. The discretionary directions route binds the same order, complainant and protected person, requires a DVA-defined court, and preserves safety, health and wellbeing as distinct endangerment interests. The protected person is linked to the DVA section 1 complainant or related-person definition. The child-specific s 7(5)(c) rule remains separate.

Source: `source/dva-section7-address-protection-2026-12-28.md`. Exact-head full CI [52291286726](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291286726) passed at `686c9964c2761905bf65eae3067cbf537346f1c8`.

### Accepted section 7(2) additional conditions

The DVA-only model now preserves the general reasonable-necessity standard and typed routes for weapon seizure, peace-officer accompaniment, police-station recommendation and other conditions. The same respondent, complainant, weapon, peace-officer and protection-order identities are bound across the respective evidence. The printed "and" between s 7(2)(a)(i) and (ii) remains an explicit interpretation parameter; neither reading is silently selected. The s 9 reference is an internal DVA interface pending section 9 formalisation.

Source: `source/dva-section7-additional-conditions-2026-12-28.md`. Exact-head full CI [52290842172](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52290842172) passed at `851640722677d7bd2fccb1c83f5619f9375e9416`.

### Accepted section 7(1)(c) and 7(3) shared-residence/housing-payment powers

Added `DVAActOnly/Section7SharedResidenceHousingPayments.lean` and integrated it into the core. The s 7(1)(c) prohibition requires a s 5/s 6 protection order, same DVA court, a shared residence and the complainant's best interests. The s 7(3) rent/mortgage obligation is bound to that same order, complainant, respondent and residence; the respondent is the obligation-bearer and both parties' financial needs/resources must be considered. The no-obligation boundary remains discretionary.

Source: `source/dva-section7-shared-residence-housing-payments-2026-12-28.md`. Exact-head full CI [52290204158](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52290204158) passed at `1f42348d5e5bca91e258d388513683cce2a3fc79`.

### Accepted section 6A repository governance

Added `DVAActOnly/Section6ARepositoryGovernance.lean` and integrated it into `DomesticViolenceActCore.lean`.

- s 6A(1): Director-General development, establishment and maintenance.
- s 6A(2)(a): actual appointment/designation, fit-and-proper status and due regard to all four statutory criteria.
- s 6A(2)(b)(i)–(iv): all four administrator duties.
- s 6A(3): issuance and consultation with the same appointed administrator and an opaque Information Regulator identity.
- Same repository identity, purpose and establishment condition as the section 1 integrated-repository definition.
- Same administrator identity across appointment, duties and consultation.
- Opaque commencement status; no proclamation, external statute, actual directive, directive content, technical specification or external instrument is formalised.

Positive, negative and boundary regressions cover the operative and non-operative branches, missing repository maintenance, missing appointment, administrator identity mismatch, consultation identity mismatch and missing Information Regulator consultation.

Source: `source/dva-section6a-repository-governance-2026-12-28.md`.

**Verification history:** standalone module run [52288898052](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52288898052) passed before the repository-definition identity join. Runs [52289031357](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52289031357), [52289051651](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52289051651), [52289070002](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52289070002), [52289113477](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52289113477) and [52289240994](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52289240994) exposed proof-projection and fixture-unfolding defects. The final exact-head run [52289466526](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52289466526) passed on `fff1754da2c4aaf2377bbb310d1a2596bcf37e56`.

**Next target:** continue the A5 source-first definition-to-operative-use audit in enacted order. The 52-term matrix remains partial; no indirect import counts as consumer closure.

> **LEGACY MATERIAL BELOW — NOT CURRENT DVA SCOPE OR ACTIVE WORK.** This file retains historical repository records. Only the South African Domestic Violence Act 116 of 1998 and the provisions of amending Acts that amend Act 116 are in scope. Regulations, forms, directives, Legal Aid rules, other statutes, National Instructions, case law, manuals, policies and inferred obligations are excluded. Any older checklist item or traceability entry that concerns such material is superseded by docs/DVA_SCOPE_MANDATE.md and must not be resumed or counted as DVA progress.

---

---

## Current DVA formalisation status — 27 December 2026

Primary subject: Domestic Violence Act 116 of 1998. Legal Aid Regulations/Manual material remains a separately attributed external dependency and does not count as DVA text or DVA completion.

Recent DVA work on main: section 1(2)(a)–(b) now composes the third-party actor definition, same respondent/actor/complainant attribution, issued respondent protection-order status, same-complainant section 4 application and simultaneity. Close-relationship judicial assessments are bound to the exact parties assessed. The DVA Schedule is represented as its four literal amendment instructions only; the amendment chronology now records commencement rules stated by permitted Acts without importing proclamation dates. The Act-only core imports the whole-Act register, Schedule and chronology without external-statute models.

Verification: full legacy verification at code head c7c1a4cfc8ce594af38ccd88b4673c3bc84294cd passed workflow 52157767061. Current Act-only core head 023856e469b5cad89837f538abffd9e6a64388fe passed workflow 52158046272, including full Lean build and executable model inventory. Remaining work includes provision-version reconciliation, source/commencement evidence and the outstanding A5/A1/A2/A3/B2 ledger items. Continue on main; no branches or PRs.



## Amendment chronology corrected to permitted Act text — 27 December 2026

Rewrote `DomesticViolence/AmendmentChronology.lean` so commencement dates are recorded only where the relevant Act or amending Act states them. The prior dates for the original Act, Acts 55/2003, 31/2008, 1/2011, most of Act 14/2021, and Act 15/2023 depended on proclamations or commencement material outside the permitted corpus; those dates are now absent. The statutory proclamation requirement is retained as a rule, not converted into an external date. The former special assertion that Act 14 s 12 / DVA s 6A remains uncommenced has been removed: Act 14 s 28(1) places it under the general proclamation rule, and the Act text alone does not establish its actual status. The sole explicit effective date retained is DVA s 19A on publication under Act 14 s 28(2), 28 January 2022.

The 26-section Act 14 amendment map and 30 principal-Act target links are retained. The 17 provision-level amendment links now carry optional effective dates and explicit commencement status. The corrected chronology is imported into `DomesticViolenceActCore`.

**Verified:** exact-head workflow [52157956884](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157956884) passed at code head `0d60fcefcdcd789fbad861e305613f80a3fa4659`, including whitespace, proof-hole scan, Lake resolution, full Lean build and executable inventory. Later executable-output and documentation commits have separate workflows pending. Source audit: `source/dva-amendment-commencement-permitted-text-2026-12-27.md`.

## DVA Schedule formalisation — text-only, four entries (27 December 2026)

Replaced the prior Schedule model's CPA/Firearms Control Act/PHA legal-effect predicates with a literal inventory of the four amendment instructions in the Schedule to Act 14 of 2021. The DVA Schedule is in scope; the laws it names are not formalised. The model retains each target Act identifier, provision locator and third-column amendment instruction. It is imported into `DomesticViolenceActCore`.

**Exact-head verification:** workflow [52157559410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157559410) passed at code head `6e560c7429257e333f79e6f62c4cfe7e9960a398`, including whitespace, proof-hole scan, Lake resolution, full Lean build and executable inventory. Subsequent executable-output and documentation commits have their own workflows pending. Source audit: [DVA Schedule text-only formalisation](source/dva-schedule-text-formalisation-2026-12-27.md).

## Act-only executable/build boundary — 27 December 2026

`Main.lean` now imports only `DomesticViolenceActCore`; `make build` builds the executable dependency graph, not the legacy aggregate. The broad `DomesticViolence.lean` and broad verification suite are excluded from the executable path and retained as legacy material. The dedicated `make build-act-only` target is available. The core is partial: Schedule and amendment chronology remain to be split/corrected. No successful compilation or exact-head CI is yet recorded.

## Current Act-only work — isolated core target created (27 December 2026)

Created `DomesticViolenceActCore.lean`, a separate Lean library importing the Act preamble and whole-Act core without importing the legacy aggregate of regulations, forms, directives, National Instructions or external-statute bail modules. `make build-act-only` is now available. The target is deliberately partial: Schedule and amendment chronology modules remain excluded pending their own scope corrections. The target has **not yet been compiled or CI-verified**. See [the Act-only repository audit](source/act-only-repository-audit-2026-12-27.md).

> **ACT-ONLY EXECUTION STATUS — 27 DECEMBER 2026:** The sole deliverable is a faithful formalisation of Act 116 of 1998 and provisions of amending Acts that amend Act 116. All regulation, form, directive, Legal Aid, National Instruction, external-statute, case-law and policy work is excluded and is not DVA progress. The current task is to isolate the Act-only build/import path and quarantine mixed or external-only legacy modules before further provision work. Initial audit: [Act-only repository audit](source/act-only-repository-audit-2026-12-27.md). This is an active cleanup target, not a claim that isolation is complete.

> **BINDING SCOPE NOTICE — 27 DECEMBER 2026:** This repository formalises only the South African Domestic Violence Act 116 of 1998 and the provisions of amending Acts that amend that Act. Nothing else is in scope. Regulations, prescribed forms, directives, Legal Aid rules/manuals, National Instructions, other statutes, case law, policy, guidance, commentary, inferred duties and best practices are excluded. The [DVA Scope Mandate](docs/DVA_SCOPE_MANDATE.md) controls over every inconsistent historical entry below. Legacy external-law work is not DVA progress and must be quarantined from the Act-only completion path.  
>  
## Latest DVA statutory increment — sections 1(2)(a)–(b) — 27 December 2026

The DVA remains the primary legal subject. Legal Aid Regulations/Manual work is separately attributed external dependency work, not text of the DVA and not DVA completion progress.

**s 1(2)(a):** replaced the bare third-party actor qualification Boolean with the canonical `ThirdPartyActorOutsiderDefinitionLink`. The remedy now requires the same actor and complainant identities, the actor assessment and all six outsider-route exclusions, plus the counterfactual DVA-conduct and external PHA-harassment conditions. Added positive, identity-mismatch, absent-link and six individual missing-route regressions.

**s 1(2)(b):** replaced the bare paragraph (a) qualification and separate s 4 Boolean with a composition over the actual paragraph (a) remedy facts, the s 4 application, simultaneous filing and same-complainant identity. Added positive and negative regressions for each gateway. No unsupported same-actor/respondent condition has been introduced.

**Latest code head:** `d70bcc009274d6ef2ee165bc6a89c6dd8c676338`. Exact-head full CI [52155708593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52155708593) is queued. The previous run [52155153097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52155153097) passed the full Lean build but failed in two unrelated existing Regulation 35 Legal Aid fixtures during executable inventory. The current DVA increment remains unaccepted until its exact-head workflow completes.

# Outstanding work checklist — Domestic Violence Act formalisation

## User-directed CPA s 60(11B) disclosure interface — accepted (25 December 2026)

The narrowly scoped external CPA dependency required by the DVA section 3 bail path is now represented in `DomesticViolence/BailDisclosure.lean`. It covers s 60(11B)(a)(i)–(iv), (b), (c) and (d): prior convictions; pending charges and conditional bail status; DVA/PHA/similar protection orders and continuing force; four correctional/parole statuses; counsel-submission confirmation; trial-record exclusion/inclusion; testimony warning/admissibility; and wilful non-disclosure/false-information offence with fine-or-imprisonment alternatives and a two-year maximum. The expanded model is identity-linked to the DVA section 3 arrest and guarded for consistency with the legacy DVA-only bail record. Ten direct regression examples cover positive, negative and boundary cases. **Accepted:** exact-head full CI [51806632489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51806632489) passed for code head `4ce238c4716e03617c3e097795e844bfed23ccac`, including executable model inventory. This records only the user's specific continuation request; it does not authorise general expansion of CPA modelling or change the A5-first execution priority. Wider CPA s 60/s 68 coverage and underlying DVA order procedures remain open.


## Latest section 17(1)(c) increment — issued direction and actual non-compliance (25 December 2026)

Added negative regressions for a matching but unissued direction, and for an issued otherwise valid direction where failure to comply is absent. Existing tests retain court-identity mismatch and pre-/post-14-April-2023 statutory-scope cases. Code commit `54625623b1863d8e02b353a05b83b2cd8803423c`; core integration CI [52390909794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52390909794) exposed an untyped health-care-personnel evidence binder, corrected in code head `ab23ce623cb2e7d337cea65fc04bb59cd3ce9ac1`; exact-head full CI pending. Source note: `source/section-17-1-c-court-direction-breach-regressions-2026-12-25.md`.


## Latest section 17(1)(b) increment — actual publication event and offence-fact consistency (25 December 2026)

Added negative regressions rejecting a prohibited publication category without an actual publication event and rejecting disagreement between generic offence facts and the typed section 11 publication record. Publication identity and party identity remain correlated. Code commit `82af57a44f2a5dbcf57e84ce6fbed333b7f755d5`; **accepted:** exact-head CI [51756991973](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756991973) passed the full Lean build and executable model inventory. Source note: `source/section-17-1-b-publication-event-regressions-2026-12-25.md`.


## Latest section 17(1)(a) increment — order/breach-event identity and factual continuity (25 December 2026)

Added negative regressions rejecting an order term absent from the issued order, mismatch between generic contravention and the actual-conduct event finding, and mismatch between order-term respondent and breach-event respondent. The model requires same order, term, event and respondent identities. It does not determine credibility, admissibility, burden or standard of proof. Code commit `a39f3ab9f60f690b592b49c4ef4674d3051ec87a`; **accepted:** exact-head CI [51756903424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756903424) passed the full Lean build and executable model inventory. Source note: `source/section-17-1-a-order-breach-event-regressions-2026-12-25.md`.


## Latest section 18B(2)(h) tranche — risk-assessment route alternatives (25 December 2026)

Added explicit regressions for referral-only, direct-provision-only and both-route compliance, plus negative cases for omitted assessment manner and omitted complainant-specific scope. The statutory disjunction is preserved; no risk instrument, score, factor list, time limit or referral destination is invented. Code head `85b18755255c279fce2001ec87ab34426a3230ad`; exact-head CI [51755782170](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51755782170) was queued at documentation time. Source note: `source/section-18b-2-h-risk-assessment-route-regressions-2026-12-25.md`.


## Latest section 18B shelter-governance correction — executable regression proof (25 December 2026)

The first exact-head run after the shelter-identity increment failed in the executable verification module: Lean could not synthesise decidability for a proposition containing unreduced record projections in the literal fixture proof. The pinned Lean build itself succeeded. The fixture proof now simplifies the governance, standards and minimum-condition predicates together. The immediately preceding implementation commit also expresses the non-empty service-scope requirement as a cardinality predicate. Corrective code head: `9b11633d3fcf8487ed5befa97e6b71d9edbdd634`. **Accepted:** exact-head full CI [51755588149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51755588149) passed, including the executable model inventory. Source note: `source/section-18b-shelter-governance-regression-correction-2026-12-25.md`.


## Latest A5 tranche — disability definition consumed by sections 2A, 2B and 7(4) (25 December 2026)

VulnerableComplainantQualification now requires IsDvaDisability for the person-with-disability route used by sections 2A and 2B. EmergencyMaintenanceFacts requires the same typed evidence when the section 7(4) maintenance beneficiary is a person with a disability. Section18BDisabilityServiceClassDefinitionLink binds the aggregate s 18B(2)(a)–(b) disability-service class to the same predicate without imposing individual medical evidence. Positive/negative regressions cover the definition and consumers. Exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816) passed for code head a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f. Source notes: source/b1-b2-primary-source-reconciliation-section-1-disability-2026-12-25.md, source/section-1-disability-definition-consumer-links-sections-2a-2b-and-7-4-2026-12-25.md and source/section-1-disability-definition-section-18b-class-link-2026-12-25.md. Remaining disability consumers and s 18B operational duties remain open.

## Latest B1/B2 tranche — section 1 “disability” definition (25 December 2026)

Validated the unnumbered DVA:s1-def:L182:disability parent and formalised its cumulative semantic conditions: moderate-to-severe limitation, functional/daily-activity effect, and causation by one of six listed impairment domains. The six domains remain alternatives, not fabricated B1 children. Positive/negative regressions added. Exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816) passed for code head a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f. Initial A5 links to ss 2A, 2B, 7(4) and 18B are now integrated; remaining consumers and source/version review remain open.

## Latest B1 tranche — section 1 “Director-General” definition parent (25 December 2026)

Validated DVA:s1-def:L180:director-general as one unnumbered definition parent with no enacted children. The colon and full office title are retained. Existing exact Gazette collation is reused; no Lean code or CI claim is added. Source note: source/b1-primary-source-reconciliation-section-1-director-general-2026-12-25.md.

## Latest B1 tranche — section 1 “disclose by means of an electronic communications service” hierarchy (25 December 2026)

Validated the canonical definition parent DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service and its three enacted paragraph children. The service condition applies to all routes; the view/copy/download accessibility condition applies only to storage and link routes. Existing exact Gazette collation is reused; no Lean code or CI claim is added. Source note: source/b1-primary-source-reconciliation-section-1-electronic-disclosure-2026-12-25.md.

## Latest B1 tranche — section 1 “damage to property” parent/child validation (25 December 2026)

Validated the canonical parent DVA:s1-def:L159:damage-to-property and its two enacted paragraph children: (a) wilful damage/destruction and (b) threats to damage/destroy. The shared complainant/property nexus remains a parent-level continuation applying to both; no extra source child is invented. Existing exact Gazette collation is reused; no Lean code or CI claim is added. Source note: source/b1-primary-source-reconciliation-section-1-damage-to-property-2026-12-25.md.

## Latest B1 tranche — section 1 “clerk of the court” parent validation (25 December 2026)

Validated the canonical s 1(1) parent DVA:s1-def:L117:clerk-of-the-court against the existing original-Act and Act 14/2021 source collations. The assistant-clerk inclusion remains internal to the same unnumbered definition. Act 31/2008 Schedule 1 item 1 changes “court”, not this term. No locator count or Lean code changed. Source note: source/b1-primary-source-reconciliation-section-1-clerk-of-the-court-2026-12-25.md. This is a bounded B1 source-hierarchy increment; the wider A1 redline and A5 consumer audit remain open.

## Latest A5 implementation tranche — section 1 capture consumed by section 5(4)(c) (25 December 2026)

Section5NoInterimServiceReturnCaptureDefinitionLink now connects the defined capture qualification to the clerk's s 5(4)(c) return-of-service capture duty on the no-interim-order route. The same section 5 event, clerk and service-return document are bound to the integrated repository, prescribed manner, prescribed format and storage predicates. The interim-order route does not acquire this capture event. Positive, wrong-document, missing-format and interim-route boundary regressions are in DomesticViolence/Verification.lean.

Source note: source/section-1-capture-definition-section-5-4c-service-return-link-2026-12-25.md. Exact-head full CI [51690043788](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51690043788) passed for code head 962452d4bfc903e3f0a8393ada6aaedccd3a7261, including the full Lean build and executable model inventory. U-082 and A5 remain open for external completeness, provenance and s 6A commencement/operability.

## Previous A5 implementation tranche — section 1 capture consumed by section 5(5)(b) (25 December 2026)

Section5AnticipatedNoticeCaptureDefinitionLink now connects the defined capture qualification to the clerk's s 5(5)(b) capture duty for the respondent's written anticipated-return-date notice. The link binds the same section 5 event, responsible clerk and notice document to the integrated-repository, prescribed-manner and prescribed-format limbs. It activates only on the anticipated-date route; the ordinary ten-day route does not acquire this notice-capture event. Positive, wrong-document, wrong-actor, missing-manner and ordinary-route regressions are in DomesticViolence/Verification.lean.

Source note: source/section-1-capture-definition-section-5-5b-notice-link-2026-12-25.md. Exact-head full CI [51689929455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689929455) passed for code head 94a6f63969fa92accb71a5978c9c17bd3bb919fe, including the full Lean build and executable model inventory. This is a second bounded s 5 consumer link, not closure of U-082 or A5. Document-universe assurance, evidence provenance and s 6A commencement/operability remain open.

## Previous A5 implementation tranche — section 1 capture consumed by section 5(3)(c) (25 December 2026)

Section5InterimOrderCaptureDefinitionLink now connects the defined capture qualification to the clerk's s 5(3)(c) interim-order capture duty. The link binds the same section 5 event, responsible clerk and order document to the integrated-repository, prescribed-manner and prescribed-format limbs. It activates only when an interim order is issued; the no-interim route does not acquire this order-capture event. Positive, wrong-document, wrong-actor, missing-format and no-order regressions are in DomesticViolence/Verification.lean.

Source note: source/section-1-capture-definition-section-5-order-link-2026-12-25.md. The exact code head d3d058ed0960c9ea6f519c71dac9ca6cbfbea424 passed full CI [run 51689552942](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689552942); documentation head 16463034fd660eb2889b6d99e8d5675b7df671a1 has CI [run 51689572127](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689572127) queued. This closes only the bounded s 5 consumer link. A5 and U-082 remain partial; s 4, 4A and 6 capture consumers, s 6A commencement/operability, source completeness and independent legal review remain open.

## Latest implementation tranche — U-082/U-087 evidence continuity (25 December 2026)

Two model tasks completed and exact-head full CI passed for corrected code head `c1b62083e1c1bb651caaece514ba234387de0f83` in [run 51675417813](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675417813), including executable model inventory. U-087 is resolved for the DVA statutory lifecycle; U-082 remains open for external completeness and s 6A evidence:
- **U-087 / DVA ss 5(1), 6(1A)(b), 6(2)(b):** same-item continuity from s 5(1) additional evidence to its consideration as prior evidence at the s 6 hearing, for both no-interim and opposed routes. Further evidence newly directed at the hearing remains a distinct stage.
- **U-082 / DVA s 4(7)(a)–(b):** ordinary-route submission identity now covers the complete captured supporting-affidavit set, not merely a Boolean submission flag. The urgent direct route remains outside the s 4(7)(b) submission trigger.

Source and regression record: `source/section-4-to-6-evidence-continuity-2026-12-25.md`. Real-world inventory completeness, repository operation, source authority and independent legal review remain open under U-082 and the wider A1/A3 gates. Authentication/admissibility/weight are not added as DVA elements.

## Latest A1/B1 source increment — section 1 “care giver” definition hierarchy (24 December 2026)

The second current s 1 definition is reconciled against Act 14/2021 s 2, GG 45824, printed p. 4, reusing the existing exact-text collation. The canonical parent `DVA:s1-def:L111:care-giver` is validated as one unnumbered definition sentence; no internal B1 child units are invented. Its semantic conditions are strict age greater than 18, relation to one of the three stated protected-person classes, and either daily-needs responsibility or substantial contact. This is a defined-person/status rule, not an independent duty or remedy. The existing A5 functionary consumer linkage in ss 2A(2) and 4(3) remains separately documented. No locator row was added; the ledger remains 663 rows. No Lean code changed and no CI run was required. Source note: [section 1 “care giver” B1 reconciliation](source/b1-primary-source-reconciliation-section-1-care-giver-2026-12-24.md).


**Review date:** 24 December 2026  
**Branch:** `main`  
**Status:** OPEN — this checklist is the controlling execution register. No item may be marked complete merely because a catalogue entry exists, a source is mentioned, or Lean compiles.

## Scope and execution lock

**Primary deliverable:** formalise the Domestic Violence Act 116 of 1998 as enacted and amended. This checklist must be executed as a dependency-ordered path, not treated as permission to pursue every adjacent legal or technical topic in parallel.

**Mandatory order:** A (authoritative Act text, amendments and commencement) → B (operative DVA semantics) → C/D (only implementing delegated instruments and forms) → E (minimum external-law interfaces required by a named DVA provision) → F (verification, documentation and independent review).

For every task, the work record must name (i) its checklist ID, (ii) the exact DVA provision it advances or the cross-cutting F control, (iii) the source and acceptance criterion, and (iv) why any delegated/external material is necessary. An external statute is not a separate project: model only the exact dependency needed by the DVA and stop at that boundary. Do not start adjacent work because it is already present in the repository, technically interesting, or generally useful. Existing code is not authority for scope expansion. A blocked item may be bypassed only for a genuinely dependency-independent item in the same ordered path, with the blocker documented. Any material scope expansion requires the user's express instruction.

## Closure rules

For each item, record (1) authoritative source and version, (2) paragraph-level locator, (3) ontology/Lean implementation or a reasoned non-mechanisable disposition, (4) positive, negative and boundary tests where applicable, (5) reviewer and review date, and (6) linked CI run. Preserve unresolved legal questions as explicit assumptions or parameters. Never invent the contents of unavailable directives or reports. A missing source after a targeted search is a documented blocker, not a completed task.



## Latest A1/B1 source increment — section 1 “capture” definition hierarchy (24 December 2026)

The first current s 1 definition is reconciled against Act 14/2021 s 2, GG 45824, printed p. 4. The s 1(1) lead-in is the contextual qualifier; “capture” is the definition parent; (a) “manner” and (b) “format” are conjunctive children; the integrated-repository/directive phrase is a shared continuation. The B1 locator ledger now has 663 rows, including this new definition-parent unit. Source note: `source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md`. No Lean code changed. U-082 records that the existing `IsDvaCapture` predicate is not yet connected to the operative capture duties in ss 4, 4A, 5 and 6, and same-document identity remains open. The s 6A commencement exception remains separate under U-010/A3.

## Latest A1/B1 source increment — long title, Preamble and Arrangement (24 December 2026)

The original long title, all 15 Preamble propositions and the enacting formula are source-located to Act 116/1998, GG 19537, printed folio 2. The existing page-image checked retained-text collation is reused. The Arrangement was inserted by Act 14/2021 s 1, GG 45824, printed folios 2 and 4, and commenced 14 April 2023 under Proclamation R.117/2023. It contains 34 entries (33 numbered headings plus Schedule); the Preamble is separate in the 35-component inventory. B1 classifies the Preamble as interpretive context, the long title as a scope descriptor, the formula as formal enactment and the Arrangement as navigation metadata. Source note: `source/b1-primary-source-reconciliation-preamble-and-arrangement-2026-12-24.md`. No Lean code changed. A1/B1 remain open; the next B1 tranche is the remaining section 1 definition/source hierarchy audit.

## Latest A5 increment — section 1 “court” definition consumed by section 5B(1) (24 December 2026)

`Section5BCourtDefinitionLink` now binds the proceedings court, judicial actor and qualification record to the same defined DVA court. The link governs the distinct s 5B(1)(a) adjournment and s 5B(1)(b) provider-direction powers. The adjournment remains discretionary and activates qualification only when exercised; the direction retains its existing necessity, s 4 application and provider-belief gateway. Positive and negative regressions cover a qualified court, a non-Magistrates’ Court, identity mismatch and the no-adjournment boundary. Provider qualification remains a separate predicate. Source note: [section 5B court-definition consumer link](source/section-1-court-definition-section-5b-judicial-powers-link-2026-12-24.md). Model commit `540ed5017d711f2f2449224848260cd07b313327`; regression head `a7d277af402c1d0fd36ce38bcb2d7864cc737610`; the next exact-head run [51630188035](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51630188035) exposed one remaining no-adjournment proof-script defect after the Lean build passed. The proof-only repair is commit `e592d7247911f1e94f001aadc70c8892d8e79afc`. Exact-head full CI [51641669559](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51641669559) passed, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. No statutory predicate or model semantics changed in this repair. A5 remains partial; A1/A2/A3 and independent legal review remain open.

## Previous A5 increment — section 1 weapon definition consumed by section 7(2)(a)(i) (24 December 2026)

The s 1 “weapon” definition is now consumed by the discretionary s 7(2)(a)(i) seizure condition through `Section7WeaponDefinitionLink`. When the court imposes the condition, the model requires reasonable necessity, respondent possession/control, the same respondent and the same defined weapon identity. Both statutory definition limbs are tested: the six FCA-referenced categories and the residual-object likelihood route. The no-condition boundary remains discretionary. Actual seizure and the subsequent s 9 custody process remain separate events. Source note: `source/section-1-weapon-definition-section-7-seizure-condition-link-2026-12-24.md`. Code head `d5d58a7a91e0bcae77bdea579c082637c1328d98`; Exact-head full CI [51624614987](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51624614987) passed for code head `d5d58a7a91e0bcae77bdea579c082637c1328d98`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. A5 remains partial; A1/A2/A3 and independent legal review remain open.

## Latest A1/B1 source increment — section 10 hierarchy (24 December 2026)

The next B1 source tranche after section 9 has been completed for section 10. Act 14/2021 s 16 substitutes only s 10(1)–(2), effective 14 April 2023; s 10(3) is retained. The B1 ledger now records the parent-child hierarchy for all eight labelled units and maps them to existing Lean anchors without treating those pointers as semantic closure. Source note: `source/b1-primary-source-reconciliation-section-10-2026-12-24.md`; crosswalk updated. B2 AR-062–065 remain partial. No Lean code changed. A1 remains open.

## Latest verified increment — 23 December 2026

**Section 17(1)(d) temporal document-route refinement:** `DomesticViolence/Offences.lean` now distinguishes the Act 14/2021 affidavit-only version effective 14 April 2023 from the Act 15/2023 declaration alternative effective 3 April 2024. Material falsity and wilfulness remain required. Positive and negative boundary regressions passed exact-head full CI [51431760701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51431760701), code head `229abc06062708004832e805651aef015d8a81b0`. Source note: `source/section-17-1d-versioned-document-route-2026-12-23.md`. B2 AR-078 remains partial until the exact B1 source-unit and original historical wording are reconciled. The overall A and B gates remain open.

## Latest verified increment — section 10 source-versioned formalisation (23 December 2026)

The original 1998 text and Act 14/2021 s 16 substitution are now distinguished. The amendment substitutes s 10(1) and (2), effective 14 April 2023; s 10(3) is retained. The s 10(1)(b) notice recipient is **the court**, not the clerk. The express ten-day opposition process is not backdated. The s 10(2) model distinguishes original good-cause/complainant-voluntariness conditions from the post-14-April-2023 additional material-change and proper-service conditions. Application identity is linked to an issued final s 6 order, with applicant, other party and court recipients tied to that order.

Exact-head full CI passed in [run 51437413227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51437413227), code head `c0ea4bed8741c48aacd2fd7c77a5c356cfdd6170`. Source note: `source/section-10-versioned-formalisation-2026-12-23.md`. AR-062–065 remain partial pending complete B1/B2 subunit audit and legal review.

## Latest verified increment — section 10(3) (23 December 2026)

Added an identity-linked outcome-notice rule. If an order is varied or set aside, both notice recipients must be the complainant and respondent named as parties to that order; substituted recipients are rejected. Exact-head full Lean CI passed in [run 51432161420](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51432161420), code head `cd2baa27e043281ff80f16e034dffe37adf6cd67`. B1 candidate `DVA:s-10:L1759:3` remains provisional. B2 AR-065 remains partial pending primary-source hierarchy/version validation and the complete section 10 semantic audit. Source note: `source/section-10-3-outcome-notice-recipient-link-2026-12-23.md`.

## Latest verified increment — section 11(2) versioned publication scope (23 December 2026)

The Act 14/2021 s 17 substitution removes “further” from s 11(2)(b), broadening the court's interests-of-justice publication-direction power to any information relating to proceedings from 14 April 2023. The absolute identity-publication prohibition and bona fide non-identifying law-report exception remain distinct. The new temporal model and regressions passed exact-head full CI [51438255005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51438255005), code head `9dff84b12aa4c29073d9dd7439a949e35c9211cc`. Source note: `source/section-11-versioned-publication-formalisation-2026-12-23.md`. AR-067 remains partial pending full B1/B2 source-unit and semantic audit.

## Latest verified increment — section 13(2) fee-charged trigger (23 December 2026)

The individual State fee-bearing trigger now requires (1) a service under the Act, (2) a fee charged for that service, and (3) beneficiary lack of means. No State fee-bearing is inferred where no fee is charged. Scheme-level coverage of both complainants and respondents remains independently required. No monetary threshold or administrative means test was invented. Exact-head full CI passed in [run 51439291558](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51439291558), code head `0a2f1202d5525ac32edeace4bbde762234ceafdd`. Source note: `source/section-13-2-fee-charged-trigger-2026-12-23.md`. B2 AR-070 remains partial pending complete B1/source and semantic review.

## Latest verified increment — section 15(2) U-076 typed source map (23 December 2026)

The model now formally separates the literal enacted s 15(2)(c)–(d) references from the actual s 5B subsection operations. It proves the apparent information-provision/s 5B(6) and removal/s 5B(7) mismatches, while confirming s 15(2)(b)/s 5B(1)(b) alignment. No enacted reference was changed and no intended correction was selected. Exact-head full CI passed in [run 51440747392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51440747392), code head `61acc0186521cf6ff40fbd6fa0b7c892c19b89e6`. U-076 remains open pending independent legal interpretation. Source: `source/section-15-exact-gazette-collation.md`.

## Latest verified source-unit increment — section 14 (23 December 2026)

B1 unnumbered candidate `DVA:component:s-14` is validated against Act 116/1998, GG 19537, printed p. 18, effective from 15 Dec 1999. No s 14 amendment operation appears in the mapped A1 instrument corpus. The permissive representation entitlement and party/representative identity link are modelled; the qualification of “legal representative” remains an explicit external interface. Exact-head full CI [51440747392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51440747392) passed. Source note: `source/section-14-representation-identity-link.md`. AR-071 remains partial pending qualification-source and legal review.

## Latest verified increment — section 12 temporal jurisdiction (23 December 2026)

The versioned model distinguishes all eight original s 12(1) connections from all eleven connections in the Act 14/2021 s 18 substitution. Original s 12(2) is restricted to complainant paragraph (a) connections; substituted s 12(2) applies to complainant paragraph (a) and respondent paragraph (b) connections. The cause-of-action paragraph (c) is excluded from the no-specific-minimum-period rule. The predicate now binds version, party and connection, with positive/negative regressions. Exact-head full CI [52636550958](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52636550958) passed full Lean build and executable model inventory at code head `72d1f31d5c7694036c0e6107324cefdf6d90ed4f`. Source notes: `source/section-12-exact-gazette-collation.md` and `source/section-12-versioned-jurisdiction-formalisation-2026-12-23.md`. AR-068 remains partial pending full nested-unit semantic/source/version/reverse-traceability review.

## Latest verified increment — section 16 versioned appeal/review references (23 December 2026)

Section 16 now distinguishes the original Supreme Court Act 1959 reference from the Superior Courts Act 2013 reference substituted by Act 14/2021 s 21 from 14 April 2023. The Magistrates' Courts Act reference remains; external procedural rules are not imported. B1 candidate `DVA:component:s-16` validated against original Act p.18 and Act14/2021 s21 p.54. Exact-head full CI passed in [run 51443625486](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51443625486), code head `1661711995bbfad18b9e13a5e68b38e6a8be27cf`. Source note: `source/section-16-versioned-appeal-review-formalisation-2026-12-23.md`. AR-074 remains partial pending full source/semantic review.

## Milestone plan audit and active gate — 19 December 2026

**Audit result:** The A–F milestone structure is sound, but execution was not consistently dependency-ordered: substantial B/C/D/E work was added while A1–A3 remained open. That downstream work is retained as partial implementation; it does not satisfy or supersede the source-authority gate. The checklist remains controlling and the programme is not complete.

**Active gate: A — principal Act source authority and currency.** A2's source chronology/interval index is now complete within the bounded five-Act corpus. **********A1 section 3 exact collation (20 Dec 2026):** added `source/section-3-exact-gazette-collation.md`. The original provision and full 2021 replacement are recorded verbatim, including the omission markup, the two distinct arrest thresholds, all non-SAPS assistance duties, commencement and current transcription check. The unusual wording in subsection (2) is retained as promulgated rather than editorially corrected. Section 3 is closed for textual collation only.

**A1 further exact collation (20 Dec 2026):** added `source/section-1-damage-to-property-economic-abuse-exact-collation.md`, `source/section-2-exact-gazette-collation.md` and `source/section-3-exact-gazette-collation.md`. These close textual collation for two additional s 1 definitions and all of ss 2–3. The exact s 1 definition-level comparison count is now fourteen of 24 original identities; ten original identities remain to be collated at that level. Section 2 and s 3 are closed for textual collation only. The rest of the Act and independent legal review remain open.

A1 section 2 exact collation (20 Dec 2026):** added `source/section-2-exact-gazette-collation.md`. The full original section, retained paragraphs (a)–(b), exact 2021 substitution markup for paragraph (c), commencement interval and current transcription have been compared. No discrepancy was identified. Section 2 is closed for textual collation; this does not imply that the rest of ss 2–22 is closed.

A1 s 1 concluding text tranche (20 Dec 2026):** added `source/section-1-this-act-and-subsection-2-exact-collation.md`. This records the original/current “this Act” definition punctuation and the exact text of all three s 1(2) paragraphs introduced in the 2021 replacement. The working transcription matches this Gazette tranche. This is bounded source collation; the remaining historical definitions and Act-wide redline remain open.

A1 additional exact s 1 collation (20 Dec 2026):** added `source/section-1-residence-respondent-sexual-abuse-exact-collation.md`. The original and Act 14/2021 replacement wording for “residence”, “respondent” and “sexual abuse” is now recorded verbatim and checked against the working transcription. Together with the seven unchanged definitions and the exact three-version “court” collation, fourteen of the 24 original definition identities now have explicit definition-level text comparisons. Ten original identities and the Act-wide redline remain outstanding.

A1 exact historical definition tranche (20 Dec 2026):** added `source/section-1-court-definition-exact-gazette-collation.md`. The original 1998, Act 31/2008 and Act 14/2021 wording for the DVA s 1 “court” definition is now collated verbatim, including amendment markup, version intervals, current transcription check and discrepancy disposition. This closes one of the 24 original s 1 definition identities only. The other 23 identities and the Act-wide retained/amended text redline remain open; independent South African legal review remains outstanding.

A1 remains the active blocker; A3 and A5 remain downstream source tasks. Do not treat the completed A2 index as closure of the combined source-authority gate while A1's full retained-text redline remains open. Freeze new B–E implementation, including further National Instruction, form, regulation and external-statute expansion, until the principal Act text and amendment history are reconciled. Exception: a narrowly scoped dependency may be investigated only where it is indispensable to resolve a named DVA source provision, and the reason must be recorded before implementation.

**A1 section 3A exact collation (20 Dec 2026):** added `source/section-3a-exact-gazette-collation.md` for the new insertion made by Act 14 of 2021 s 6. The complete inserted text, operation, printed p. 22 image check, commencement and current transcription comparison are recorded; no discrepancy was identified. The Criminal Procedure Act s 26 reference is bounded to the DVA cross-reference and is not treated as authority to expand the external-statute workstream. Section 3A is closed for textual collation only; A1 remains open.

**A1 sections 2A and 2B exact collation (20 Dec 2026):** created `source/sections-2a-2b-exact-gazette-collation.md` for the new insertions made by Act 14 of 2021 s 4. The complete wording, separate statutory gateways/duties, printed pp. 18 and 20 image checks, commencement and transcription comparison are recorded. One discrepancy was corrected in the working transcription: the missing full stop at the end of s 2B(4). No other discrepancy was identified. This closes only these two textual tranches; A1 remains open.

**Next concrete tasks:**

1. A1: create a complete primary-source manifest for the original Act and every amending Act; reconcile each Act provision and Schedule item against the official instrument texts; record every discrepancy and its disposition.
2. A2: completed 20 Dec 2026 in `source/dva-provision-version-interval-register.md`; maintain it if new authoritative instruments are found.
3. A3: maintain the s 6A status as “awaiting verified commencement evidence” and update only when new authoritative evidence is found; retain the bounded-search date and sources.
4. A5: reconcile every section 1 definition and cross-reference only after its operative wording is fixed by A1/A2.

**Gate exit criteria:** no unresolved unclassified amendment to the principal Act; every operative provision has an authoritative source locator and version boundary or an explicit evidence blocker; assent/publication/commencement are distinct; transitional/savings effects are dispositioned; and the consolidated text has a discrepancy log. A1/A2 are not closed by the existing chronology index or six-link crosswalk alone.

**Downstream queue preserved, not cancelled:** B1–B10; C1–C11; D1–D6; E1–E4; F1–F9 remain in their existing order and retain their recorded partial work. Do not mark them complete or delete their evidence. Resume them only when their dependencies are met.

**A1/A2 primary-source manifest increment (20 Dec 2026):** created `source/primary-source-instrument-manifest.md`. It consolidates the original Act and all five identified amending Acts into one source-control register, with Gazette locators, affected DVA provisions, official text links, commencement proclamations and effective-date consequences. It separately lists the commencement instruments (Proclamation 97, R.13, R.41, R.3 and R.117) and classifies the 2023–2026 Regulations notices as delegated instruments rather than amendments to the principal Act. The manifest explicitly distinguishes Gazette authority from government landing-page metadata and consolidated comparison texts, and records the known completeness limits. This is an inventory and source-navigation increment. Source verification must still satisfy A1's exhaustive provision-level acceptance criterion: every operative section, subsection, paragraph, proviso, definition and Schedule item must have an authoritative source locator, amendment operation and discrepancy disposition. Existing section audits are reusable evidence, not a waiver of uncovered retained-text or Gazette-page verification. Visual inspection and redlining must cover every enacted change and every retained unit whose wording is carried into the consolidated text. A2 must map every affected provision/paragraph to its effective interval and disposition each express transition/saving; unresolved legal application questions remain explicit blockers/parameters rather than invented rules. No Lean change or CI result is claimed.

## A. Primary legislation, currency and commencement

**A1 master-control update (20 Dec 2026):** consolidated the original Act, retained-text samples, amendment-instrument audits, page-image evidence and outstanding closure conditions in `source/a1-master-collation-ledger.md`. The page-image coverage register now records all DVA-targeting pages in the identified five-amending-Act corpus, including the completed Act 14/2021 ss 9–18 pp. 28–54 sequence. The exact remaining work is historical s 1 redline; exhaustive insertion/deletion/substitution and retained-text redline; complete discrepancy disposition; and independent South African legal review. Page-image coverage is closed as a bounded subtask; A1 itself remains open.

**Section 1 historical identity tranche (20 Dec 2026):** created `source/section-1-historical-definition-identity-ledger.md`. All 24 original definitions are mapped by original ordinal identity and Gazette folio through the 2008 “court” substitution and 2021 whole-section replacement. Original Gazette pp. 2, 4 and 6, the 2008 Schedule 1 item 1 page and the full 2021 s 2 page-image sequence are recorded as inspected. This closes the historical identity/operation mapping subtask only; the character-level redline of materially revised definitions and the Act-wide retained-text redline remain open. See the linked ledger and `source/section-1-statutory-text-collation.md`.

**Section 1 retained-text increment (20 Dec 2026):** seven original definitions (clerk of the court, complainant, member of SAPS, peace officer, prescribed, protection order and sheriff) now have explicit full-definition comparisons against the original Gazette and Act 14/2021 s 2. No wording change was identified in those seven. The materially revised definitions and Act-wide retained text remain open; see `source/section-1-historical-definition-identity-ledger.md`.

- [ ] **A1 — Complete authoritative Act consolidation.** Reconcile every section, subsection, paragraph, proviso, definition, Schedule and amendment against official Gazette texts. The Justice Department consolidation identifies itself as updated to 14 April 2023 and omits the 3 April 2024 Judicial Matters Amendment Act 15 of 2023 change to s 17(1)(d). **Primary-source discovery (19 Dec 2026):** the original promulgated Act is now explicitly identified as GG 19537, 2 December 1998, with the official South African Government Gazette PDF and a Parliament-hosted copy recorded in `source/primary-act-amendment-chronology.md`. The SAFLII text updated to 3 April 2024 is reclassified as a secondary consolidated comparison text, not the original or an official Government Printer consolidation. This corrects the source hierarchy; it does not complete A1. That amendment adds a declaration relating to any Act application to the existing affidavit offence route. **Original-Gazette reconciliation increment (19 Dec 2026):** the original Act has now been indexed provision-by-provision against GG 19537, with printed-folio locators for the Preamble and ss 1–22, a distinction between DVA provisions and s 20's consequential amendment to the Criminal Procedure Act, and an explicit finding that the original instrument contains no DVA Schedule. The register records historical traps in the original s 1 definition numbering, original s 17(d), s 18 institutional names and s 21 savings clause. See `source/original-act-gazette-reconciliation.md`. This is a structural/source-locator pass. A1 still requires exhaustive Gazette-to-working-text reconciliation of all retained and amended operative units; this locator index does not waive that requirement. A typed chronology now records all five identified amending Acts and the original Act in `DomesticViolence/AmendmentChronology.lean`, with source locators in `source/primary-act-amendment-chronology.md`. The 2024 s 17(1)(d) correction is also recorded in `Offences.lean`. **New targeted increment (19 Dec 2026):** Act 15 of 2023 s 19 / DVA s 17(1)(d) is now decomposed into its two alternative document routes (s 8(4)(a) affidavit OR declaration relating to any DVA application), cumulative material falsity and wilfulness, and the 3 April 2024 commencement boundary. Independent positive/negative regressions and an updated source note/traceability row are recorded. This does not close A1: specific unresolved historical-version and temporal-selector questions remain open; existing section-level source audits are reusable evidence only; they do not replace the required complete retained-text redline or page-image reconciliation. **New primary-source crosswalk increment (19 Dec 2026):** the chronology now links Act 55/2003 s 19 to DVA s 5(1A); Act 31/2008 Schedule 1 item 1 to the DVA s 1 “court” definition; Act 1/2011 Schedule 1 items 1(a) and 1(b) separately to DVA ss 18(4)(a)–(b) and 18(5)(c)–(d); and Act 15/2023 s 19 to DVA s 17(1)(d). Exact effective dates and source locators are recorded and compile-time regression checks added. A1 remains open for the identified historical-version intervals, full retained-text redlines and specific source discrepancies. **Currency review (20 Dec 2026):** the current gov.za Act page still lists the five identified amending Acts (55/2003, 31/2008, 1/2011, 14/2021 and 15/2023). GN R.7372, GG 54519 (17 Apr 2026), was checked and classified as a regulation 1 amendment under DVA s 19(1), not a principal-Act amendment; it is recorded separately in `source/primary-act-currency-review-2026-12-20.md`. No further principal-Act amendment was identified in this bounded review; this is not proof of universal absence. A1 remains open. **Section 2–3 lineage increment (20 Dec 2026):** original DVA s 2 and s 3, printed folio 6 of GG 19537, have been reconciled against Act 14/2021 ss 3, 5 and 6. The audit distinguishes unchanged s 2(a)–(b), substituted s 2(c), the wholly replaced s 3 arrest rule, and inserted s 3A; it records the 14 Apr 2023 effective boundary and the fact that s 6A's exception does not defer these provisions. See source/sections-2-and-3-historical-text-lineage-audit.md. This is a bounded lineage increment; it does not itself meet A1's complete retained-text redline criterion.
 **Sections 4–6 lineage increment (20 Dec 2026):** original s 4, s 5 and s 6 (GG 19537, printed folios 8–10) are reconciled against Act 55/2003 s 19 and Act 14/2021 ss 7, 9–11. The record distinguishes the original consent/urgency/filer rules, the 2003 interim s 5(1A) insertion and its displacement, the new conjunctive interim-order test, and the two distinct final-order non-appearance routes. New ss 4A and 5A–5C are identified as later insertions. See source/sections-4-to-6-historical-text-lineage-audit.md. Targeted original and amendment Gazette page images have now been visually inspected; the complete paragraph redline remains open. **Sections 2–3 page-image increment (20 Dec 2026):** original GG 19537 folio 6 and Act 14/2021 GG 45824 printed pp. 18, 20 and 22 were visually inspected. The images confirm original s 2(a)–(c) and s 3, Act 14 s 3's s 2(c) substitution, s 5's whole-section s 3 substitution and s 6's insertion of s 3A. The initial visual pass found no discrepancy; a subsequent focused word-and-paragraph comparison identified two s 3 transcription defects, now corrected and recorded in `source/sections-2-and-3-historical-text-lineage-audit.md`. A1/A2 remain open for complete retained-text redlines, all amendment-page verification and full transitional/savings treatment.


**Sections 7–9 targeted Gazette transcription increment (20 Dec 2026):** visually checked Act 14/2021 GG 45824 printed pp. 46, 48 and 50–52 against the working text. Corrected s 7(1)(c)'s subsection cross-reference and two punctuation defects; restored “in the prescribed form” in s 8(4)(c); corrected the related-person coordination in s 9(1)(a) and restored “or a related person” in s 9(1)(b). Exact changes and page locators: `source/sections-7-to-9-gazette-transcription-audit.md`. This is a bounded correction pass, not a full retained-text redline of ss 7–12. A1/A2 remain open.
**Sections 10–12 focused cross-check (20 Dec 2026):** working text checked against Act 14/2021 GG 45824 printed pp. 52 and 54 for s 10(1)–(2), s 11(2), and s 12(1)–(2); retained s 11(1) and s 12(3) boundaries were also checked. No further transcription defect was identified. See `source/sections-7-to-12-historical-text-lineage-audit.md`. This is not a complete retained-text redline. A1/A2 remain open.

- [x] **A2 — Amendment chronology and provision-version intervals (source-index milestone complete, 20 Dec 2026).** The complete DVA section/subsection/affected-paragraph version index for the bounded five-Act amendment corpus is recorded in `source/dva-provision-version-interval-register.md`. It distinguishes assent, publication and commencement; assigns half-open intervals to amended units; records inserted and retained units; and dispositions the identified express transition/savings provisions. The previous 17-record Lean crosswalk remains an executable subset, not the source-of-truth inventory. s 6A remains without an operative-from date pending proclamation evidence. Case-specific legal questions (Act 31/2008 s 9(1), s 5C pending matters, Act 1/2011 s 35(6) categorisation and Act 15/2023 criminal-temporal effect) are explicitly reserved rather than converted into invented rules. This closes A2's source chronology/index task within the identified five-Act corpus; it does not close A1's full Gazette-to-consolidation redline or independent legal review.
 **Transitional/savings increment (20 Dec 2026):** `source/transitional-and-savings-effects-register.md` now distinguishes the express DVA s 21 legacy saving, the potentially relevant but non-DVA-specific Act 31/2008 s 9 court-transition provisions, the Act 1/2011 s 35(6) ICD/Secretariat institutional handover, DVA s 5C's existing-order and pending-application coordination rule, Act 14's commencement partition, and the absence of identified bespoke savings for the Act 55/2003 s 5(1A) and Act 15/2023 s 17(1)(d) version changes. The note does not decide retroactivity or code temporal selectors. Open case-specific legal questions are preserved. This entry predates the completed documentary interval register; A2's source chronology/index is now complete within the bounded five-Act corpus, as clarified in `source/transitional-and-savings-effects-register.md`.
- [ ] **A3 — Commencement audit.** The 2021 Amendment Act's s 6A exclusion under Proclamation R.117/2023 remains the controlling commencement position. The 24 December 2026 official-index refresh reopened the Justice Gazette notices index: its 2026 archive is labelled current as at 7 December 2026 and displayed entries extend through 4 December 2026 (GG 55824); no s 6A commencement proclamation appears in the displayed entries. The current gov.za DVA Act page continues to list the five identified amending Acts; the Justice consolidation remains updated only to GG 48419 (14 April 2023). This is bounded negative evidence, not proof of universal absence. **A3 model-hardening increment (24 Dec 2026):** `Section6AProclamationEvidenceComplete` now requires all five evidence locators to be non-empty before `section6AStatusFromEvidence` can return `commenced`. Negative regressions reject records missing the Gazette source or express commencement date. Non-empty fields do not authenticate the instrument; source verification remains mandatory. Corrected exact-head full CI [51612370815](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51612370815), run 4856, passed whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The first attempt [51611747521](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51611747521) failed because the proposition-valued predicate lacked a decidability instance; the second [51611943866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51611943866) exposed a stale Verification.lean reference. Both defects were repaired before the passing run. Administrator appointment, final s 6A(3) directives/consultation and any later proclamation remain open. Source record: `source/section-6a-commencement-audit-2026-12-19.md`; formalisation note: `source/section-6a-proclamation-evidence-completeness-formalisation-2026-12-24.md`.
- [x] **A4 — Effective-dated office holders and institutional responsibility — closed for the verified transfer record (19 December 2026).** Official Proclamation 199 of 2024, GG 51368 (11 October 2024), schedule p. 242, transfers administration and statutory ministerial powers/functions for the Act from the Minister of Justice and Correctional Services to the Minister of Justice and Constitutional Development, effective when the President assumed office on 19 June 2024. `DomesticViolence/Institutions.lean` records the two effective-dated portfolio intervals, exposes `ministerResponsibleOn`, and proves the day-before, transfer-date and current-date outcomes. The dated source audit records the official Gazette locator and the bounded later-transfer search. The ministerial portfolio is kept distinct from the Director-General, NDPP, SAPS National Commissioner, Civilian Secretariat and five section 18B Directors-General; Proclamation 199 does not transfer those statutory offices. This closes A4's identified transfer/model increment, not the wider Gazette-currency audit or the separate traceability work.
**Section 18A(1) Director-General issuer definition-use reconciliation (22 Dec 2026):** the section 1 “Director-General” definition is now linked to the issuer represented in R.3282's instrument-status record. `R3282IssuerDefinitionLink` requires the same office-holder to satisfy `DirectorGeneralQualification` / `IsDvaDirectorGeneral` when the status asserts that the directives were issued by the Director-General: Justice and Constitutional Development. A regression rejects a non-holder; existing Gazette/publication and prior-parliamentary-submission gates remain distinct. DVA anchors: s 1(1) “Director-General”; s 18A(1)–(2). Instrument: R.3282, GG 48419, 14 April 2023. Code commits: `294383332a72e655d5d4d624a672ddc6b3a5b694` (link); `1438832d55e781bf833d71ce5b0b2382ff78f1bc` (regressions). Exact-head Lean CI passed in [run 51040846452](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51040846452) for code commit `1438832d55e781bf833d71ce5b0b2382ff78f1bc`; whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. This does not resolve U-015: the pre-effect parliamentary-submission record remains unverified. A5 remains Partial.

**Section 18A(3) / R.3282 directive 9 clerk-use reconciliation (22 Dec 2026):** the section 1 clerk qualification is now connected to the clerk-specific branch of R.3282 directive 9's disciplinary consequence. `R3282ClerkDisciplinaryDefinitionLink` requires the qualified person to be the same clerk represented by the directive 9 actor facts; this correspondence remains explicit evidence, not an inference from a role label. The qualification applies only for `.clerkOfCourt`, not court-manager, office-manager or supervisor roles. Regressions reject an unappointed clerk, preserve an appointed assistant clerk, and demonstrate that non-clerk roles do not inherit the clerk gate. DVA anchor: s 1(1) “clerk of the court” and s 18A(3); instrument anchor: R.3282 directive 9(1)–(2), GG 48419, 14 April 2023, pp. 8–9. Code commits: `f665da5ede5bd6f5dce88c198a5a72c6e51e1f7c` (link); `f60009a1e60442c1f3d381ee99bd57646a553c0f` (regressions). Exact-head Lean CI passed in [run 51040302207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51040302207) for code commit `f60009a1e60442c1f3d381ee99bd57646a553c0f`; whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. This does not establish R.3282's legal effect: the separate s 18A(2) prior-parliamentary-submission evidence remains unresolved (U-015). A5 remains Partial.

- [ ] **A5 — Definitions and interpretive provisions.** Reconcile every defined term and cross-reference, including domestic relationship, domestic violence, complainant, functionary, child, older person, electronic communications and prescribed forms. **New partial increment (19 Dec 2026):** s 1(1) “close relationship” is now represented as a court-led multi-factor evaluation. Evidence on trust, dependence/commitment, duration, contact frequency and intimacy is kept distinct from whether the court considered each criterion and its evaluative conclusion. The s 1(1)(f) domestic-relationship route separately requires shared or former shared residence. Regressions show that the five factors are not cumulative positive proof requirements and that the residence condition cannot be omitted. See `source/section-1-close-relationship-definition-audit.md`. A further 19 Dec 2026 increment formalises the child age threshold (under 18) and care-giver threshold (strictly older than 18, with responsibility for daily needs OR substantial contact with a child, person with disability or older person). Regressions cover ages 17/18/19 and the alternative contact limb; source map: `source/section-1-child-and-caregiver-definitions.md`.  A further 19 Dec 2026 increment formalises the disability definition: six enumerated impairment categories, moderate/severe limitation of functioning or daily activities, and the causal link between impairment and limitation. Positive and negative tests and source locator are in `source/section-1-disability-definition-audit.md`.  The DVA's external “older person” definition is now traced to Older Persons Act 13 of 2006 s 1: current thresholds are male 65+, female 60+. Older Persons Amendment Act 1 of 2025 would substitute a gender-neutral 60+ threshold, but gov.za still lists it as awaiting proclamation; the model does not prematurely apply it. Threshold tests and a dated external-source audit are in `source/older-person-definition-external-statute-audit-2026-12-19.md`. A further 19 Dec 2026 increment corrects the functionary qualification routes: registered medical practitioners, social workers, educators and care givers are direct routes; health-care personnel qualify only where their National Health Act category is designated by the DG Health under s 18B; public-health-establishment officials require both employment by such an establishment and the relevant DG Health designation; and additional persons require a Ministerial Gazette designation under s 2A(1), by class/category or employment by a class/category of entities. `FunctionaryQualification` and `IsFunctionary` now encode these routes separately, with positive derivation tests that prevent the two DG Health designation gates from being silently omitted. Source map: `source/section-1-functionary-definition.md`. The National Health Act components are now separately typed: health-care personnel must meet NHA s 1 and the DG Health s 18B designation; a public-health official must be employed by an establishment meeting NHA s 1 and belong to the DG Health-designated category/class. Negative tests prove that either underlying status without designation is insufficient. This improves the exact incorporated-definition semantics but does not close C5 (directive evidence), E2 (external Act currency) or A5 as a whole. A further A5 increment now formalises the separate “related person” definition: family member, household member or court-assessed close relationship, without importing the shared-residence condition from the distinct domestic-relationship s 1(1)(f) route. Positive/negative regressions are in Verification.lean; source map: source/section-1-related-person-definition-audit.md. The role registry in Model.lean remains distinct from the statutory qualification predicate. A section 1 coverage matrix now maps all 52 defined terms in the consolidated text to a Lean declaration, type or predicate: source/section-1-definitions-coverage-matrix.md. The prior matrix omitted “capture”, although `IsDvaCapture` already existed; the matrix has now been corrected. A5 is PARTIAL rather than wholly open: term-level model coverage is complete for the working consolidated text, but incorporated external enactment versions/effective intervals and every cross-section use remain open under E2 and B1–B10. A further targeted A5 increment (19 Dec 2026) formalises the educator definition and electronic-communications terms. The educator model separates statutory educational activities from a closed list of qualifying institution classes and does not disqualify an exclusively extracurricular appointee. Electronic network/service/provider predicates preserve the ECA network incorporation, computer-system inclusion, wholly-or-mainly conveyance test, broadcasting exclusion and Chapter 3 licence-or-exemption gate; identity-number and non-electronic communication distinctions are also represented. Positive and negative regressions are in `Verification.lean`; source map: `source/section-1-educator-electronic-communications-audit.md`. External ECA/education-law currency and remaining section 1 definitions are still open. A further A5 increment formalises the DVA's imported institutional definitions (district magistrates' court, appointed clerk/assistant clerk, sheriff/acting sheriff, registered social worker, peace officer and SAPS member), the named Director-General/Minister roles, the section 19 meaning of “prescribed”, the inclusion of regulations in “this Act”, capture's s 6A(3)(i) manner-and-format requirements, repository purpose and the context-sensitive exclusion of interim orders when “protection order” is used in s 6. Positive/negative regressions and source locators are in source/section-1-institutional-repository-definitions.md. External enactment qualification and office-holder currency remain open. A further A5 increment formalises the three electronic-disclosure routes, applying the view/copy/download accessibility condition only to storage and link disclosure, and both limbs of emergency monetary relief: the seven pre-/at-issue loss heads causally resulting from domestic violence, and maintenance for a child/person with disability/older person in the complainant's care where the respondent owes a duty pending Maintenance Act proceedings. Positive and negative regressions are in Verification.lean; source map: source/section-1-electronic-disclosure-emergency-relief-audit.md. Quantum, evidential sufficiency and judicial relief discretion remain outside this definition-level predicate. A further increment makes “electronic communication” depend on an electronic payload disclosed by means of the qualifying service, keeps the non-exhaustive payload list open, models the general “communication” term as non-electronic information/ideas content, and ties “medical practitioner” to HPA registration. Regressions cover simulated/manipulated imagery, non-electronic audio recording, the electronic exclusion and registration. These are additional targeted A5 increments; the remaining statutory definitions and incorporated external enactments remain open. A further 19 Dec 2026 increment formalises the complainant child-in-care extension, the respondent's personal-commission/third-party-use alternatives, and the third-party actor's outsider, respondent-link and conduct requirements. Positive/negative regressions and paragraph locators are in `source/section-1-complainant-respondent-third-party-definitions.md`. The underlying ThirdPartyAttribution predicate was also corrected to require an actor outside the complainant's domestic relationship, a respondent-link (conspiracy/procurement/use), and either commission/alleged commission or aiding/alleged aiding; the commission/aiding routes are alternatives. A proof regression covers each route. **New s 1(2)(a)–(b) increment (20 Dec 2026):** `Section1ThirdPartyHarassmentRemedyFacts` / `Section1ThirdPartyHarassmentRemedyAvailable` now encode the preserved PHA remedy gateway as three cumulative conditions: qualifying third-party actor, conduct that would be DVA domestic violence if committed by a respondent, and conduct constituting harassment under the PHA. `Section1ConcurrentApplicationFacts` / `Section1ConcurrentApplicationRouteAvailable` encode the paragraph (a) application, DVA s 4 application and simultaneous filing route. Positive and negative regressions cover each condition. The PHA test remains an explicit external-law input; no PHA-wide model is introduced. Source: `source/section-1-third-party-remedy-and-concurrent-application.md`; traceability and ontology updated. A5 remains PARTIAL: full definition-to-use reconciliation, incorporated-enactment version intervals, historical versions and unresolved source discrepancies remain open. **Zero-literal-hit reconciliation increment (20 Dec 2026):** the 52-term textual-use discovery inventory now has a first-pass disposition for terms with no exact literal hit in `source/section-1-zero-hit-definition-use-disposition.md`. It distinguishes domestic-violence constituent forms, internal section 1 dependencies and false negatives caused by shortened/inflected wording. The pass exposed four gaps; the physical-abuse and economic-abuse predicates have since been implemented with adversarial regressions. The four initially identified category-only gaps now have typed predicates: physical abuse, economic abuse, harassment and spiritual abuse. The predicates preserve their distinct statutory alternatives and qualifiers, with positive/negative/boundary regressions; economic abuse also now has an open additional-conduct route preserving the non-exhaustive word “includes”. Exact-head CI for that latest extension is pending. A further composition model, DomesticViolenceFormEvidence / DomesticViolenceDefinitionQualifies, maps all sixteen evidence constructors to ViolenceForm and applies the paragraph (j) harm/reasonable-belief condition only to residual conduct; exact-head CI for the composition and Verification commit passed all steps in run 50562058487. Functionary-route linkage is now implemented and verified for the s 2A reporter-status consumer; complete 52-term cross-section reconciliation remains open. A final refinement makes complainant-direction explicit across all spiritual-abuse routes; exact-head CI passed in run 50562262392. The four predicate/composition gap recorded as U-057 is resolved, but broader A5 acceptance remains open. Functionary-route linkage and form-to-umbrella composition are implemented and have exact-head CI evidence; do not repeat those increments. The remaining work is paragraph-level reconciliation of the other defined-term consumers. **New 23 December 2026 consumer link:** the s 1(1) weapon definition is now connected to the two distinct s 9(2)–(3) custody regimes by `Section9WeaponDefinitionLink`, preserving the six FCA-referenced paragraph (a) categories, the residual-object paragraph (b) likelihood condition, same-item identity and the correct custody class. Positive/negative regressions and exact statutory source mapping are recorded in `source/section-1-weapon-definition-section-9-consumer-link.md`; Exact-head Lean CI passed in [run 51359391528](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51359391528) for regression commit `740fe15b37cf8b8bde154da9e3bf03579b4a4d96`, including pinned Lean 4.19.0 installation, whitespace and proof-hole checks, the full formalisation build and executable model inventory. This is a bounded A5 increment, not closure. **New 23 December 2026 consumer link:** s 7(1)(gA) now consumes the distinct s 1 “electronic communication” and general non-electronic “communication” definitions through `Section7CommunicationDefinitionLink`; the protection order must specify the item and its identity must match the linked evidence. Both branches and negative boundaries are covered in `DomesticViolence/Verification.lean`; source mapping is in `source/section-1-communication-definition-section-7-consumer-link.md`. Exact-head Lean CI passed in [run 51367606350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51367606350) for regression commit `05792992103152b655c55ac837314307dd71b885`. Pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed. The section 1 “peace officer” qualification is now also linked to s 3(1) discretionary arrest, s 3(2) mandatory arrest and s 3(3) non-SAPS assistance through `Section3ArrestDefinitionLink` / `Section3AssistanceDefinitionLink`, with separate threshold-preserving projections and negative unqualified-officer regressions; exact-head CI passed in run 51037319113 (commit `477a4bde49641df934e74ec792cfab76c4f1e171`). Source mapping: `source/section-1-institutional-repository-definitions.md` and `docs/TRACEABILITY.md`.
  **24 December 2026 consumer link — “court” → s 4(1):** `Section4CourtDefinitionLink` / `Section4CourtDefinitionLinkedPermitted` now require the application court to be a same-identity DVA-defined magistrates' court for the same district. The independent `courtHasJurisdiction` application condition is preserved; court-class qualification is not treated as proof of territorial jurisdiction. Regressions reject a non-Magistrates' Court, court-identity mismatch, district mismatch and missing jurisdiction condition. Source note: `source/section-1-court-definition-section-4-application-link-2026-12-24.md`. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Together with ss 4, 11, 12 and 13, five identified court-consumer tranches are now linked; remaining judicial consumers and all other A5 work remain open. The s 5(1)–(2) increment is recorded in `source/section-1-court-definition-section-5-interim-process-link-2026-12-24.md`; it preserves the existing three-part interim-order threshold and adds no territorial-jurisdiction condition.



**A1 primary-source acquisition increment (19 December 2026):** located the original promulgated Act as Government Gazette 19537, 2 December 1998, through the South African Government's official document attachment, with a second Parliament-hosted Gazette copy. The 3 April 2024 SAFLII consolidation is now explicitly labelled a secondary comparison text; the Justice Department consolidation updated to 14 April 2023 remains a separate official consolidation with a known 2024 amendment gap. Source hierarchy and links are recorded in `source/domestic-violence-act-116-of-1998.md` and `source/primary-act-amendment-chronology.md`. **A1 remains open under the proportionate source-verification method recorded in `source/a1-master-collation-ledger.md` (23 Dec 2026):** use the existing section-level collations, source-operation/version mapping, targeted page-image checks for ambiguity/OCR risk, and a final source-unit crosswalk. Do not treat the earlier exhaustive retained-text redline/page-by-page wording in this historical checklist entry as a requirement for blanket character-by-character comparison; that method was superseded. Remaining work is the B1 nested-unit reconciliation, any specifically uncovered operative fragment or source ambiguity, bounded official-source currency/discrepancy disposition, and independent South African legal review.

**A1 / U-053 targeted official-source refresh (24 December 2026):** repeated the bounded official-copy/corrigendum search for Act 14 of 2021 s 2 against the Justice and OCJ Gazette-hosted copies and the South African Government Act entry/index. No separate official correction notice surfaced. The enacted Gazette wording remains controlling: “stalking” remains within harassment despite deletion as a standalone definition; “education psychological services”, singular “electronic communication”, “irrespective of whether” and “a directive” are preserved. The working transcription and relevant Lean anchors were checked and remain aligned. Source record: `source/act14-section-1-official-copy-corrigendum-check.md`; U-053 remains open for formal clarification or a later promulgated correction. This is bounded negative-search evidence only; A1 remains open and no whole-Act closure is claimed.

**Clerk actor cross-reference increment (20 Dec 2026):** the s 1 “clerk of the court” qualification (appointed clerk or assistant clerk under s 13 of the Magistrates' Courts Act) is now connected to the clerk duties in DVA ss 4(2), 4(7)(a)–(b), 4A(4), 5(7)–(8), 10(3) and the clerk service alternative in s 13(1)(a). Added `Section4ClerkDefinitionLink`, `Section5ClerkDefinitionLink`, `Section10ClerkDefinitionLink` and `Section13ClerkDefinitionLink` in `WholeAct.lean`; verification rejects an unappointed person and preserves the assistant-clerk route. The s 13 wrapper constrains only the clerk option, not sheriff/peace-officer alternatives. Source audit and traceability updated. This is a bounded actor-qualification reconciliation; remaining “clerk” uses and the complete 52-term cross-section map remain open. Exact code-head CI passed in run 50563683601 for commit `7a1b76eecc2b69fb80f39c880a3a3f8d2b88d11f`. A5 remains **Partial**.


**Electronic-disclosure cross-reference increment (20 Dec 2026):** the s 1 defined disclosure routes are now explicitly consumed by the s 5B(1) provider-direction gateway through `Section5BElectronicDisclosureDefinitionLink`. The link requires `IsDvaElectronicDisclosure` and the existing s 5B gateway, preserving the distinction between sending and storage/link accessibility. Regressions reject inaccessible stored and linked content. The s 5B necessity and provider-capability inputs remain separate. Source audit and traceability updated. Exact verification-head CI passed in run 50563883891 for commit `ff9be56aa3a68c422e22368ecca80f487f4e636a`. This closes only the s 5B definition-use link; A5 remains **Partial**.

****Section 8(3) clerk-use reconciliation (22 Dec 2026):** the section 1 clerk qualification is now connected to the clerk who issues a second or further warrant under s 8(3). Section8ReplacementWarrantClerkDefinitionLink activates the identity gate only when the complainant files the prescribed affidavit stating the warrant is required for protection and the existing warrant has been executed and cancelled, or lost or destroyed. Regressions reject an unappointed issuer, preserve the appointed assistant-clerk route for the lost/destroyed alternative, and confirm no qualification gate is activated without the affidavit trigger. Source: source/section-8-exact-gazette-collation.md; s 8(3) is retained text under Act 14/2021 s 14 and the amended section commenced 14 April 2023; the underlying s 8 provision commenced with the principal Act on 15 December 1999. Code commits: beb3afd10950f3a680280db18d419c7e07426c21 (linked predicate); 3dfefb00904531092db38c6a732a2645361632c5 (regressions). Exact-head Lean CI passed in [run 51039456107](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51039456107) for code commit 3dfefb00904531092db38c6a732a2645361632c5; whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. A5 remains Partial; no external Magistrates' Courts Act formalisation is undertaken.

Section 9 clerk-use reconciliation (22 Dec 2026):** the s 1 clerk qualification is now connected to the two clerk uses in s 9. Section9CustodyClerkDefinitionLink links the s 9(2) court-directed record-referral route only for the paragraph (a) weapon class; the custody predicate now distinguishes the court's direction from the clerk's actual referral. Section9FinalOrderClerkDefinitionLink links s 9(4)(a) notification to a qualified clerk only when a final protection order has issued. The underlying s 9(4) predicate now requires both notification as soon as reasonably possible and the prescribed manner. Regressions reject an unappointed referrer, preserve the assistant-clerk route, do not impose the firearm referral route on other weapons, reject missing prescribed manner, and preserve the no-final-order boundary. Source: source/section-9-exact-gazette-collation.md (Act 14/2021 s 15, GG 45824, printed pp. 50–52; commencement 14 April 2023). Code commits: 6b45d465beaab1427b4bd4dd6c013e9bca6f6a3d, 6fc4b0dc7db7544400e8ce211c53981f680706ed, 2612a5b80dde939d50f4d8947253a5340944e7b0 and proof correction 8ede00ef3653f2b9d4fdc83c1c3578dbce841fd0. The first run [51038602339](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51038602339) passed the Lean build but failed executable inventory on a dependent-match projection proof; the proof was corrected in 8ede00ef3653f2b9d4fdc83c1c3578dbce841fd0. Exact-head CI then passed in [run 51038885052](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51038885052) on that correction commit; all configured checks passed. A5 remains Partial; the Firearms Control Act itself is not formalised.

**Section 13 sheriff and peace-officer links (22 Dec 2026):** the already-existing `IsDvaSheriff` and `IsDvaPeaceOfficer` qualifications are now connected to the s 13(1)(a) actor routes by `Section13SheriffDefinitionLink` and `Section13PeaceOfficerDefinitionLink` in `WholeAct.lean`. Verification rejects an unappointed sheriff and an unqualified peace officer, and preserves the acting-sheriff alternative. See `source/section-1-institutional-repository-definitions.md` and `docs/TRACEABILITY.md`. This closes only the s 13 actor links; it does not close the remaining cross-section use audit or E2 external-version verification. Exact-head CI is to be checked on the final increment commit.

**Section 1 Minister / s 2A(1) designation-issuer link (22 Dec 2026):** `Section2AMinisterialDesignationDefinitionLink` now connects `MinisterQualification` / `IsDvaMinister` to the s 2A(1) Gazette-designation power. It checks the effective-dated portfolio from `ministerResponsibleOn`, the 14 April 2023 commencement boundary, the two alternative designation bases (person class/category; employment by entity class/category), same-Minister and same-designated-person correspondence, the s 1(1)(b) “other person” boundary, and the requirement that the designation be published in the Gazette. Regressions cover both positive alternatives, the functionary projection, non-Minister, pre-commencement, already-enumerated person and identity mismatch. The model does not assert a real designation notice; the existing bounded official-index search has not located one. Code commit `f65b8c4600791b33176727c8120deab721062064`; exact-head Lean CI passed in [run 51043351530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51043351530) (whitespace, proof-hole scan, Lake resolution, full build and executable model inventory). A5 remains PARTIAL.


**A5 targeted consumer-link increment (23 Dec 2026):** DVA s 1(1) “related person” is now connected to the three related-person target routes in s 18(1): grievous bodily harm, dangerous wound and weapon threat. Each route carries the target and complainant identities and requires the target to satisfy `IsRelatedPersonByStatutoryDefinition` relative to the same complainant. The complainant-targeted alternatives and independent s 17(1)(a) offence class remain separate. Positive, invalid-target and wrong-complainant regressions were added. Code commits: Prosecution `f6a433dc9dcd301aba01fe99abde43a413e5f5cf`; Verification `e3d3acc8cbdcfa1f0cdcafa9a97faf8bf66c72e4`. Exact-head CI passed in [run 51349118350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51349118350) for code head `3a6fd479f63ed3a0e0b5566ed4023c9e831bbf14`, including pinned Lean, whitespace/proof-hole checks, full 74-target build and executable inventory. Dedicated positive regressions now exercise each of the three related-person target routes. This closes only the s 18(1) related-person consumer gap; the 52-term paragraph-level reconciliation, external-definition version intervals and historical definition versions remain open.


A5 targeted consumer increment (23 Dec 2026): the section 1 “complainant” and “child” definitions are now connected to DVA s 4(1)(a). ComplainantDefinitionAssessment requires the identified applicant to be the principal complainant or a child in that person's care who is under eighteen; the principal complainant's domestic-relationship and subjected/allegedly-subjected conditions remain necessary. Section4ComplainantDefinitionLinkedCompliant binds the s 4(1) applicant identity to the assessment and retains the ex parte, prescribed-form/manner and jurisdiction gates. Regressions accept the principal complainant and a 17-year-old child in care, and reject identity mismatch, age 18 and absence of the principal complainant's qualifying status. Code commits: bd9b79572f4262612f98e9956a600a2b929d57d5, d75ba56134cb7f8c09ef71dca2cb392ae1abfc7a, 790f144a3f97d1f5399df5e84689c63cb38e09e7, 632aca6093835ed957be806fba088cb052911e8d. Exact-head CI passed in [run 51354414540](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354414540) for code head `b55dd85c8074430a0b5010a9c43a9c48e9d9cfb8`, including pinned Lean 4.19.0, whitespace/proof-hole checks, full 74-target build and executable inventory. This does not close s 4(3), s 4(4) or A5's wider consumer/version reconciliation.



A5 follow-on consumer increment (23 Dec 2026): DVA s 4(4)'s “any child, or any person on behalf of a child” route now consumes the section 1 under-eighteen IsChild predicate through Section4ChildApplicationCapacityAvailable. The applicant must be the child or act on the child's behalf; no parental, guardian or other-person consent/assistance prerequisite is added. Regressions cover a 17-year-old applying personally, a representative applying on behalf of a child, age 18 and an adult not acting on behalf. Code commits: 38f854a6884b2a51da2ae7fb818891a95da7e2bb, 04df62a5ab808621a7ee9e07f18f90ce2d430a25. Exact-head CI passed in [run 51354970097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354970097) for code head `04df62a5ab808621a7ee9e07f18f90ce2d430a25`, including the full 74-target build and executable inventory. This is distinct from s 4(1)(a) complainant status and s 4(3) representative eligibility.

## B. Operative statutory semantics


  **20 Dec 2026 source-lineage correction:** the Gazette markup shows “recently” was deleted from s 1(1)(f), not inserted. The prior statement was corrected; the current `DomesticRelationshipEvidence` model does not require a “recently” gate. A targeted Lean impact audit now maps the materially changed definition clusters to existing Lean anchors and records which require further semantic comparison. This is evidence work only; A5 remains partial pending exhaustive definition-level and cross-section reconciliation. See `source/section-1-lean-impact-audit.md`.


**Cross-reference increment (20 Dec 2026):** the previously separate s 1 “functionary” qualification predicate and s 2A reporter-status proposition are now explicitly reconciled by `Section2AFunctionaryDefinitionLink` in `WholeAct.lean`. Linked compliance requires equivalence between the reporter-status assertion and `IsFunctionary` applied to the typed statutory qualification routes, as well as the full section 2A reporting compliance predicate. Verification includes a positive projection, a negative unqualified-reporter case, and the health-care personnel NHA + s 18B designation boundary. Source-to-model mapping: `docs/TRACEABILITY.md`; source audit: `source/section-1-functionary-definition.md`. This closes that identified linkage gap only. A5 remains **Partial** pending the full operative-use crosswalk, historical/included enactment version intervals, A1/A2 and A3 dependencies, and remaining definition-use reconciliation.
- [ ] **B1 — Section-by-section disposition.** For every subsection and paragraph in sections 1–22 and the Schedule, classify it as duty, power, prohibition, entitlement, immunity, condition, discretion, definition, deeming rule, offence, amendment, repeal, savings or commencement. **Section 11 source tranche (24 Dec 2026):** original s 11(1) and substituted s 11(2) hierarchy/version are reconciled in `source/b1-primary-source-reconciliation-section-11-2026-12-24.md`; the unnumbered interests-of-justice proviso attached to s 11(1)(a) is a separate B1 ledger row. AR-066–067 remain partial for B2 semantic assessment. **Section 12 source tranche (24 Dec 2026):** original/substituted intervals, three territorial alternatives, unnumbered jurisdictional conclusion, s 12(2) no-minimum-period rule and retained s 12(3) nationwide enforceability are reconciled in `source/b1-primary-source-reconciliation-section-12-2026-12-24.md`; the unnumbered conclusion is a separate B1 ledger row. AR-068 remains partial. **Section 13 source tranche (24 Dec 2026):** s 13(1) replacement and retained s 13(2) hierarchy are reconciled in `source/b1-primary-source-reconciliation-section-13-2026-12-24.md`, including nested shared-residence service branches and the conditional alternative-service power. AR-069–070 remain partial. **Section 14 source tranche (24 Dec 2026):** the sole unnumbered sentence is now a distinct B1 unit, classified as a permissive representation entitlement; no amendment is identified in the bounded five-instrument corpus. See `source/b1-primary-source-reconciliation-section-14-2026-12-24.md`. **Section 15 source tranche (24 Dec 2026):** the whole-section substitution is reconciled, distinguishing discretionary s 15(1), mandatory s 15(2) and its four cost heads; the s 5B(6)/(7) mismatch remains open under U-076. See `source/b1-primary-source-reconciliation-section-15-2026-12-24.md`. AR-072–073 remain partial. **Section 16 source tranche (24 Dec 2026):** the sole unnumbered incorporation sentence is now a distinct B1 unit; the whole-section substitution and original/substituted external statute references are reconciled, preserving the Gazette/DOJ citation variance. See `source/b1-primary-source-reconciliation-section-16-2026-12-24.md`. AR-074 remains partial. **Section 17 source tranche (24 Dec 2026):** the offence/penalty hierarchy is reconciled; two unnumbered consequence connectors are now separate B1 units. U-077 is resolved as a source-note/model error: s 17(3) correctly cites s 5B(11)(a)–(d). See `source/section-17-b1-hierarchy-validation-2026-12-23.md` and `source/section-17-s5b-cross-reference-verification-correction-2026-12-24.md`. **Section 18 source tranche (24 Dec 2026):** the Act 1/2011 and Act 14/2021 component-specific amendment hierarchy is reconciled in `source/b1-primary-source-reconciliation-section-18-2026-12-24.md`; the unnumbered s 18(1) scope and authorisation clauses are separate B1 rows. The s 18(5)(d)(iii)-only enacted text is preserved against the later display variance. **Section 18A source tranche (24 Dec 2026):** the four inserted subsections and 14 April 2023 commencement are reconciled in `source/b1-primary-source-reconciliation-section-18a-2026-12-24.md`; s 19A's earlier commencement and deadline remain distinct. **Section 18B source tranche (24 Dec 2026):** the inserted heading and all 14 labelled units are now classified by hierarchy and legal effect in `source/b1-primary-source-reconciliation-section-18b-2026-12-24.md`; the B1 locator ledger maps the snapshot candidates to the existing typed anchors. The two consultation limbs, eight mandatory non-exhaustive content items, discipline and prior Parliamentary submission remain separate. U-003 actual directives and instrument lifecycle evidence remain open. **Section 19 and 19A source tranche (24 Dec 2026):** s 19's whole-section substitution and 12 labelled units, and s 19A's insertion and eight labelled units, are reconciled by hierarchy and legal-effect class in `source/b1-primary-source-reconciliation-sections-19-and-19a-2026-12-24.md`. The 14 Apr 2023 s 19 commencement is kept separate from s 19A's 28 Jan 2022 publication commencement; the 12-month periods run from assent on 25 Jan 2022. Pre-Gazette/pre-effect submission controls, conditional finance consultation, failure reporting, late-validity savings and delegated offence-making remain distinct. Actual regulations/reports and their evidence remain open under U-004/U-014. **Section 20 and Schedule source tranche (24 Dec 2026):** current s 20's operative sentence is registered separately from original s 20's superseded CPA amendment. The Schedule's four parent enactment groups and five operative amendment units are reconciled in `source/b1-primary-source-reconciliation-section-20-and-schedule-2026-12-24.md`; the two PHA s 10(5)(a) outcomes remain nested children. Existing printed p. 66 image evidence confirms the CPA target is paragraph (q), not OCR (g). The four external Acts' complete current histories remain outside scope. **Sections 21–22 source tranche (24 Dec 2026):** s 21's five-provision partial repeal and three-class deeming/savings rule, and s 22's separate short-title and proclamation-based commencement effects, are reconciled in `source/b1-primary-source-reconciliation-sections-21-and-22-2026-12-24.md`. The actual commencement date is 15 Dec 1999 under Proclamation R.97. U-081 records that the current s 21 model adds a pending-at-commencement condition not expressly stated in s 21(2); no code change was made pending legal interpretation. Next B1 source tranche: the next current s 1 definition, “care giver”, using the existing Act 14/2021 s 2 exact-text collation. Classify its definition parent and legal-effect boundary; do not invent a child list where the enacted definition has none. Then continue in enacted sequence. Keep the separate A5 functionary/consumer identity links and B2 legal semantics open.
- [ ] **B2 — Replace descriptive-only catalogue rows.** For each of the 93 ActRule records, implement substantive typed predicates, transition relations or a documented non-mechanisable classification. A string trigger/consequence is not a semantic model. **Targeted formalisation increment (20 Dec 2026):** the s 14 catalogue actor is corrected from complainant-only to the statutory `partyToProceedings` actor. Section 13(2) now has a typed regulatory-scheme coverage predicate requiring State financial-assistance provision for both complainants and respondents who lack means to pay fees for any service under the Act, with a regression rejecting complainant-only coverage. This is a narrow semantic increment, not completion of B2.
- [ ] **B3 — Sections 2, 2A and 2B.** Model distinct actor eligibility, knowledge/reasonable suspicion thresholds, evaluation, prescribed reporting, urgency, confidentiality, immunity, exceptions and offence consequences. **Partial:** sections 2A and 2B have separate typed reporting routes and regression projections in `DomesticViolence/Reporting.lean`. Section 2 now has a typed assistance/notice assessment in `Model.lean`: the assistance duty remains unconditional, while notice handover in the chosen official language and explanation of remedies/criminal-complaint right are conditional on reasonable possibility. Positive and negative boundary regressions are in `Verification.lean`; source map: `source/section-2-assistance-and-rights-notice-audit.md`. Report-form schemas, risk-assessment methodology, information-flow details, operational SAPS instruction and the wider section 2 audit remain open.
- [ ] **B4 — Sections 3 and 3A.** Model arrest powers/duties, offence/violence thresholds, scene and private-premises entry, information-holder conditions, audible demand, purpose announcement, necessity/proportionality and evidence handling. **Partial:** `DomesticViolence/ArrestAndEntry.lean` now separates s 3(1) discretionary arrest from s 3(2) mandatory arrest, models s 3(3) non-SAPS assistance conditions and s 3A's report/physical-violence/information-holder entry threshold, audible demand, purpose notice and constrained force. Full CPA interfaces, arrest/custody, operational instruction, use-of-force and evidentiary rules remain open.
- [ ] **B5 — Sections 4 and 4A.** Model applicant eligibility, consent and exceptions, child routes, jurisdiction, ex parte/urgent applications, electronic lodgement, clerk assistance, risk evidence and safety-monitoring eligibility, terms, service and monitoring. **Partial (section 4):** `DomesticViolence/Application.lean` now formalises s 4(1)(a) ex parte prescribed applications, ordinary and urgent filing channels, s 4(2) clerk information duties, s 4(5) urgent consideration gateway, permissive s 4(6) affidavits and s 4(7) repository capture/immediate submission. Existing model covers representative and child applications. Regression examples and source note added. Section 4A now has a separate model for joint-residence eligibility and timing windows, filing, evidence, processing, sworn dual-ground issuance gateway, monitoring action selection and conditional entry/force, service/confidential annexure, separate certified-copy and post-service notification triggers, repository duties, expiry reporting and National Commissioner instructions. Residual work includes detailed statutory-form validation, complete SAPS operational instructions, external jurisdiction adjudication and a semantic/coverage audit. B5 remains partial, not closed.
- [ ] **B6 — Sections 5 and 6.** Model interim and final order routes separately, prima facie and final thresholds, notice, service, return dates, extensions, absence/non-appearance, discharge, variation and enforcement consequences. **Partial (s 5):** `DomesticViolence/InterimOrders.lean` models s 5(1) consideration, s 5(1A) Family Advocate/designated social-worker investigation gateways, s 5(2) three-part interim threshold, respondent service packet, show-cause and no-interim routes, 10-day/24-hour return-date rules, service-based effectiveness, complainant/warrant/police-station administration and continuing force. **Partial (s 6):** `DomesticViolence/FinalOrders.lean` now separates the post-interim and no-interim non-appearance routes, opposed hearings/adjournment, two distinct complainant non-appearance paths, protected questioning, balance-of-probabilities final finding, service/forwarding/repository administration, service-based effectiveness, limited-period qualifications and appeal/stay distinction. Detailed service/form/repository and external procedure interfaces remain open. B6 remains partial.
- [ ] **B7 — Sections 5A–5C.** Model subpoenas, ECSP directions, scope and particularity, provider response, evidence, extensions/cancellation, removal/disabling access, service, tariffs, costs, refunds and limits on disclosure. **Partial (s 5A):** subpoena essentiality, attendance/continued-attendance/production failure trigger are modelled in `DomesticViolence/InterimOrders.lean`; detailed failure subtypes, service and procedural exceptions remain open. **Partial (ss 5B–5C):** `DomesticViolence/ElectronicCommunications.lean` models the provider-disclosure direction, particulars, service, five-day response/extension/cancellation, court decision, evidentiary use, removal order and 14-day challenge, 48-hour respondent notice, provider list, tariffs/costs/host definition, prior-order inquiry, consolidation and urgent limited-period override. Section 5B offence branches are in `Offences.lean`. Live provider list/records, prescribed form schemas, evidentiary provenance and exhaustive scenarios remain open. B7 remains partial.
- [ ] **B8 — Sections 7–16.** Complete all order conditions, breach response, arrest/warrants, weapons, seizure/custody/forfeiture, variation/set-aside, jurisdiction, closed proceedings, publication restrictions, service, costs, legal representation, appeal/review and enforcement semantics. **Partial (ss 7–9):** `DomesticViolence/ProtectionOrders.lean` models principal section 7 prohibition/ancillary-relief and privacy rules, section 8 warrant authorisation/replacement and breach-response branches, and section 9 seizure grounds, custody distinctions, forfeiture discretion and firearm-review notification. **Partial (ss 10–16):** `DomesticViolence/ProceedingsAndCosts.lean` models variation/set-aside notice and opposition, merits gates, closed-hearing attendance with separate three-person caps for complainant and respondent support persons, preservation of other in-camera/exclusion powers under s 11(1)(b), and publication restrictions, section 13(1)(a) immediate service on the affected person in the prescribed manner through the typed clerk/sheriff/peace-officer and residence/business/employment/study routes; s 13(1)(b) personal hand service of the specified respondent/complainant document sets where the parties share a residence; s 13(1)(c) court-authorised alternative service only on the court's satisfaction that prescribed service cannot be effected and specification of the alternative form/manner; and the s 13(2) regulatory duty to provide State assistance for service fees to both complainants and respondents without means, section 14 representation entitlement for any party, section 15 discretionary costs and the separate mandatory final-order costs duty: a respondent costs order is required whenever a final order issues, while each of the four enumerated heads is included when costs under that head were incurred; and section 16 incorporation of both Magistrates’ Courts Act and Superior Courts Act appeal/review provisions for proceedings under the DVA (without modelling those external procedures); and the s 11(1)(b) non-derogation preserving other court powers to hear proceedings in camera or exclude any person. The s 13(2) model is expressly a regulatory-scheme coverage requirement, not an adjudicated individual payment entitlement. Regressions reject a scheme that covers complainants but omits respondents and reject a non-party s 14 claim. Section 12 now enumerates all eleven location-specific connecting factors (permanent/temporary residence, study, business or employment of either party, plus cause of action), preserves the no-minimum-period rule, and models Republic-wide enforceability. External procedural Acts, detailed service/form schemas, cost quantum/taxation and exhaustive scenarios remain open. B8 remains partial.
- [ ] **B9 — Sections 17–22 and Schedule.** Reconcile every offence element, fault standard, penalty band, reporting/directive/regulation duty, amendment, repeal, savings, commencement and cross-statute Schedule amendment. **Partial:** `DomesticViolence/Offences.lean` models the principal s 17(1) offence classes, s 5A/s 5B/s 2B offence interfaces, penalty ceilings, s 19(2) regulation-making constraints and s 21 savings. Section 18 duties have separate models; section 19A deadlines are represented. **New targeted increment (19 Dec 2026):** amended s 17(1)(d) now has independent regressions for both qualifying document routes and rejects unrelated declarations, non-wilfulness and non-materiality. **New s 17(1)(b)–(c) increment (20 Dec 2026):** the identity-publication predicate now separately requires identifying information and publication; the direction-breach predicate separately requires issuance of a s 11(2)(b) court direction and failure to comply. Positive/negative regressions cover each boundary. Paragraph (d)'s express wilfulness/materiality requirements are not transplanted into (b)/(c); general common-law fault and defences remain unresolved. Source audit: `source/section-17-publication-offence-elements.md`; code commits `b67d0fb3c3fe9588809c0cdf8b333765a10ffff3` and `9b2f4d6b8239d3cb1c7e50d4ea63dca4f7d3d64b`. **Also:** the prior Schedule regression batch exposed a missing `DomesticViolence.Schedule` import in Verification; the first import-only correction was insufficient because the Schedule regression block sat outside `namespace DomesticViolenceAct`. The tests are now scoped in that namespace in `37885fc58cdc908b638d1a2dafadadc491cda263`. Its exact-head Lean build passed; executable model inventory was still running at the time of this update. Full offence defences/fault analysis, paragraph (a)'s source-to-model refinement and section 22 chronology/source currency reconciliation remain open. **Section 20 Schedule regression increment (20 Dec 2026):** eight Verification examples now cover the CPA s 40(1)(q) offence condition (including a negative boundary), FCA order-against-person condition, PHA concurrent application, both PHA s 10(5)(a) alternatives, and the Superior Courts Act DVA-application exception plus independent subpoena-consent safeguard. Existing typed predicates are unchanged; external Acts are not formalised. Code commit `e461ee0926544dae89620e6df81ceec7e17d4ff9`; exact-head CI pending.
- [ ] **B10 — Open-textured standards — PARTIAL.** Model.lean now defines evidence-backed assessments for reasonableness, best interests, material interest, judicial opinion, likelihood and necessity standards. Sections 2, 3A, 4A(6), 4(3), 4(5), 8 breach response, 10(2), 5B(6), 15(1), R.3289 regs 4–5, 20(6) and 32(15), Schedule CPA s 40 and selected National Instruction/whole-Act entry paths now use actor-attributed assessments rather than bare Booleans. The model separates the substantive determination from evidence-record sufficiency so it does not invent extra statutory elements. Source map: source/open-textured-standards-audit.md. **New partial increment (19 Dec 2026):** `ReasonableGroundsAssessment` now attributes s 2A belief/suspicion to the functionary and s 2B belief/suspicion to the adult reporter; knowledge remains a separate unqualified s 2B alternative. Regressions reject the wrong actor, preserve belief/suspicion alternatives and keep evidence provenance separate. **New partial increment (19 Dec 2026):** `ArrestAndEntry.lean` now requires the attending peace officer to supply the s 3(1) reasonable-suspicion assessment and the s 3(2) reasonable-grounds belief; regressions reject reporter-attributed thresholds. **New partial increment (19 Dec 2026):** Regulations 4 and 5 now reuse the role-specific gates: regulation 4 requires the functionary's assessment; regulation 5 preserves adult knowledge as an independent trigger and otherwise requires the adult reporter's assessment. Wrong-actor and knowledge-alternative regressions are in `Verification.lean`. **New partial increment (19 Dec 2026):** Section 15(1) now uses a court-attributed `Section15ConductAssessment` with separate frivolous, vexatious and unreasonable alternatives; tests reject non-court determinations and keep evidence sufficiency separate. **Open:** complete paragraph-level source reconciliation for NationalInstructionAudit and the Schedule; run the final cross-module actor/evidence scan; resolve the separate National Instruction conflict through authoritative clarification or independent legal review.

## C. Delegated and operational instruments

- [ ] **C1 — R.3289 Regulations — all 37 regulations have typed model coverage; legal reconciliation PARTIAL.** The official Gazette and all 37 headings are registered. Regulation 1 definitions/original-document/sign rules are in `Regulations.lean`; substantive predicates for regs 2–37 are in `RegulationSemantics.lean`. Coverage includes Forms 1–42 cross-references, notices/reporting, ICMS/repository, safety monitoring, subpoenas, ECSP directions/evidence/removal, warrants, breach, common service/returns/alternative service, appeals/reviews, assistance, legal aid, repeal/savings and commencement. R.5966 (2025) and R.7372 (2026) overlays are separately represented. Source map: `source/r3289-regulations-full-formalisation.md`. **Open:** paragraph-by-paragraph legal reconciliation of every subregulation, validation of all form fields/cross-references, R.3282 parliamentary-submission evidence, the section 13(1)(b) interface, repository/section 6A status and independent legal review. Regulation 7's literal material-interest affidavit requirement versus the Act's separate functionary route remains specifically flagged. Typed predicates are not proof of complete legal interpretation.
- [x] **C2 — R.5966 (7 March 2025) — amendment source/model increment complete.** `Regulations.lean` records R.5966/GG 52228, publication/effective date, regulation 7, replacement of Form 6 Part 1 and addition of separate Form 6A; `Form6InformationHandling` requires office-use separation and prohibits Form 6A service on the respondent. The 53 Form 6A fields and repeatable groups are inventoried. Official source: `source/prescribed-forms-inventory-r3289-r5966-2026-12-19.md` and the official R.5966 Gazette PDF linked there. Full Form 6 field-level schema remains D2; Form 6A exact page/field validation remains D4.
- [x] **C3 — Amendment R.7372 (2026) — source/model increment complete; independent review still open.** The official one-page Gazette text (GG 54519, 17 April 2026) is transcribed and analysed in `source/regulation-7372-2026-signature-definition.md`. `Regulations.lean` requires affixing/appending plus either an intended initial/name or an ECTA-compliant advanced electronic signature; regressions reject detached or expressly unintended marks. This closes targeted source capture and model only; ECTA interfaces, identity/authority/authenticity evidence and independent legal review remain separate. Exact-code CI passed in run [50488387767](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50488387767).
- [ ] **C4 — Section 18A / R.3282 — operative directive model complete; legal-effect evidence open.** `source/section-18a-r3282-clerk-directives.md` captures Gazette 48419 pp. 6–9 and all nine directives paragraph by paragraph. `DomesticViolence/ClerkDirectives.lean` models issuer/publication separately from section 18A(2) prior parliamentary submission, the condition for effect; it formalises staff compliance/training, court resources, after-hours rosters, Form 1 notice, Form 6/online application assistance, the two electronic receipt routes, confidentiality, service/forwarding standards and misconduct consequences. Still open: verified parliamentary submission date/evidence, any later amendment or withdrawal, current Code of Conduct text and independent review. Do not infer an effective date from publication alone. The full Lean build and proof-hole/inventory gates passed for the module-integrated code in run [50474786012](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50474786012), including the new positive, negative and boundary regression suite.
- [ ] **C5 — Section 18B departmental directives — statutory minimum model complete; final instrument verification OPEN.** `DomesticViolence/DepartmentalDirectives.lean` supplies operational acceptance fields for vulnerable-person services/protective handling, adult services, scene assistance, public education/complaint channels, designation of accredited shelters and standards/minimum conditions for accredited-shelter services, risk assessment/referral and discipline. `DomesticViolence/Verification.lean` now projects every content cluster from the complete-content predicate. `DomesticViolence/Instruments.lean` retains the five issuing DGs, seven Cabinet portfolios, three additional consultees, Gazette and pre-effect parliamentary-submission gates, and the eight statutory subjects. Evidence audit: `source/section-18b-departmental-directives.md`. DBE Annual Report 2024/25 records approval of drafts; the DoH KnowledgeHub presentation (15 October 2025) says Health directives were developed; the 27 March 2026 parliamentary question paper asks Health and C&DT about tabling but is not an answer. Official-domain searches have not located the final Gazette instrument(s) issued by all five DGs or parliamentary submission record. Still obtain final texts, all consultations, Gazette publication, prior tabling, effective dates and amendment/withdrawal history. Do not infer operative content or effect from drafts.
- [ ] **C6 — Section 19A reporting — statutory model refined; primary report evidence OPEN.** `DomesticViolence/Sanctions.lean` identifies six separate directive-reporting offices (s 18A DG plus five s 18B DGs) and the Ministerial regulations branch; conditions failure reporting on a missed 12-month submission; models the initial failure-and-reasons report due before the end of February 2023; makes subsequent reporting conditional on intervals Parliament actually determines; and preserves the distinct late-submission validity rule. `source/section-19a-reporting-status-2026-12-19.md` records the statutory calendar and evidence search. National Assembly Question Paper 10/2026 questions 1500/1501 ask Basic Education and Higher Education about tabling and failure reports; Question Paper 11/2026 questions 1875/1876 ask the same of Health and Communications and Digital Technologies. The source audit now records all four question identifiers and their official PDFs. These are questions, not answers or proof of compliance/non-compliance. Social Development and the Justice s 18A office are not covered by those four questions. Still obtain primary reports, receipt/tabling records, Parliament's interval determinations and ministerial answers. Do not infer breach from absence of located records.
- [ ] **C7 — Section 18(2) prosecution policy/directives — tabling publicly confirmed; instrument text/record OPEN.** `DomesticViolence/Prosecution.lean` now models the NDPP's determination/issue duty and separately requires evidence of both consultation stages, complete text, official parliamentary tabling record/date and current-version review. The Minister of Justice stated in the National Assembly on 3 December 2025 that she had tabled the National Policy Directives on Domestic Violence for prosecutors during 2025. A 2001 UCT first-year implementation research report (printed p. 15) expressly describes “National Prosecution Policy Directives on Domestic Violence”; a 2003 National Assembly debate also refers to a “National Directive on Domestic Violence”, and the 1999 Justice annual report records policy/directives as a workstream under development. These sources do not prove the first s 18(5)(a) parliamentary submission by 15 June 2000, the identity/version of the historical directive or the exact 2025 tabling record. Obtain the original directive(s), NDPP issue and consultation evidence, initial submission record, current Part 28 text and exact 2025 tabling record. **Correction (19 Dec 2026):** the first submission deadline under s 18(5)(a) was 15 June 2000, six months after the principal Act commenced on 15 December 1999. The 2021 amendment did not amend this wording or reset the historical deadline. The 2025 Ministerial tabling statement does not establish whether the 2025 Part 28 instrument was the first set of directives contemplated by s 18(5)(a). See `source/section18-reporting-obligations.md`. Obtain the actual instrument and ATC/parliamentary record, exact date, NDPP issue and consultation evidence, amendments, then formalise each paragraph. Source register: `source/section-18-prosecution-policy-directives-status-2026-12-19.md`.
- [ ] **C8 — Section 18(3) National Instruction 7/1999 — complete official source audited; paragraph model PARTIAL; discrepancies OPEN.** Verified the official 57-page SAPS V04.00 PDF (Consolidation Notice 06 of 2023; effective 24 April 2023) and R.3364/GG 48517. `source/national-instruction-7-1999-v04-source-audit.md` records the 21-topic/page map and a detailed source audit. `Instruments.lean` now carries a typed 21-entry topic/page register, exact title-to-contents equality, contiguous numbering and within-57-page range proofs; topics 1–5 are now classified as front matter/definition crosswalk coverage in `NationalInstructionFrontMatter.lean`: topics 1(1)–(3) now record all nine background propositions as context and topic 2 tests the clear-direction/Act-compliance purpose relation, topic 3 models the member/reservist scope, topic 4 inventories all 15 duplicate-free regulatory-framework references, and topic 5 maps all 23 definitions to source pages and canonical semantic anchors. Compile-time regressions prove term and semantic-anchor uniqueness. Care-giver (strictly over 18 plus daily-needs responsibility or substantial-contact limb, proved equivalent to the Act predicate) and disability (reuses the six-domain Act type) and educator (eight listed institution classes, teaching/professional-service limb, and school-only therapy/educational-psychology inclusion and express extracurricular-appointment inclusion) now have dedicated executable predicates. Corrected exact-head code `4e10d5d6a7147772cc5038c42a0f621f4b603644` passed full pinned Lean CI [run 50510031110](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50510031110). Topics 9–10 have since been expanded with member scene-attendance duties, qualified solo-response recommendation, outside/inside-building scene-safety branches, SAPS 206 post-entry records, discretionary/mandatory arrest distinctions, multiple-respondent arrest and the two weapon-seizure grounds with post-seizure licence/charge controls. Topic 11 now models reasonably required assistance, docket opening/registration when a criminal charge is laid, the prohibition on diversion to counselling/conciliation instead of a docket, and optional reasonable family/friend support contact. Topics 12–13 model shelter-provider particulars, requested organisation contact and transport, police-vehicle last-resort constraints, medical-treatment enquiry/assistance, J88/SAPS 308 on a criminal charge, transport to a registered practitioner and Occurrence Book/SAPS 206/CAS/injury records. Topic 14 models the official/non-official language routes, translated Form 1, interpreter/communicator search branches, Occurrence Book/SAPS 206/CAS recording, signature/witness acknowledgement and representative route. The register marks 9–16 and 17–21 as expanded selected clusters; topic 15(1) now has expanded assignment, interaction and filing models; topic 15(2) now models court-ordered weapon seizure, station hand-in, SAPS 13 tag, retention, court-controlled disposal/return, exhibit procedures and post-final-order fitness inquiry. Its source term 'initiation firearm' is preserved as printed and tracked in U-051. Topic 15(5) now models court-ordered property-collection accompaniment, safety limits, private-dwelling demand/notice, alternative scheduling, contempt and conditional force/arrest powers; topics 15(3)–(4) now model warrant/affidavit receipt, member-attributed harm suspicion and four-factor assessment, immediate arrest, intoxication override, Form 36/docket/first-court-day and charge-advice routes, plus the shared/non-shared interim/final service matrix, 24-hour/48-hour deadlines, Form 40, complainant copy/warrant service, electronic proof, non-service and SAPS 5/Pocket/Occurrence Book records. Topic 16 now models SAPS 508(a)/(b) incident records, fresh entries despite prior records, station-commander accuracy, municipal-police transfer and red-ink/column-6/CAS steps, monthly 39/4/2/3 files, no-charge/no-arrest reasons in both books, SAPS 264 process-register entry, separate 39/4/3/1 protection-order/notice/warrant files, SAPS 5 service records, inspection and authorised disposal. Topic 19 now records all fourteen monthly incident-return categories as optional typed values (so zero differs from omission), includes s 102 inquiry count/status and seized weapons kept in SAPS 13, requires supporting documents, and models station third-working-day, district seventh-working-day and provincial tenth-working-day consolidation across all areas. Topics 9–21 are expanded selected clusters, not complete topic models; topics 6–8 are now expanded selected clusters with station support-directory, CSC/vehicle document availability, station-order, conditional multi-station radio-control distribution, training, third-party intake/dispatch, crew briefing, in-person CSC response, professional/no-turn-away treatment, Form 2/Form 3 and adult-reporter confidentiality models; exact paragraph-level reconciliation remains open. Topic 20 is now expanded with SAPS 508(c)/(d) routing and separate 48-hour clocks, member-respondent firearm/placement controls, precautionary removal of official and private firearms, support for member complainants and confidentiality. Topic 21 is expanded with Provincial Commissioner monitoring and the Divisional Commissioner's permissive SOP, monitoring and evaluation authority. A source-level correction now narrows the topic 21(1) trigger to a member's contravention of the National Instruction (not every Act contravention) and separates the Provincial Commissioner's duty to ensure the commander's disciplinary/criminal-charge action from the commander's resulting action; the criminal-charge branch is conditional on applicability. Positive/negative/boundary regressions added. Exact code commit `aa641ace7fc6308a8d39128dc8ac319af9134ef7` passed full pinned CI, including executable model inventory, in run [50516234700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50516234700). C8 remains open. Topic 16 now additionally models clerk forwarding of certified orders/warrants to the complainant's chosen CSC and separate first-level (SO G301/G256), second-level (NI 2/2015 and NI 13/2016) and provincial (SO G225) inspection controls. Topics 17–18 separately model discipline/misconduct, exemption applications and supporting documents, 30-day/14-day escalation, monthly oversight, SAPS 508(e)/(f) 48-hour reports to three offices, the third/seventh/tenth working-day monthly returns, original-serial carry-forward and seven outcome codes; regression tests reject omitted recipients and deadlines. `DomesticViolence/NationalInstruction.lean` now additionally models six-month station support-directory controls; third-party report dispatch and Form 2/Form 3 routes; shelter/transport and medical/J88/SAPS 308 assistance; service as soon as possible and no later than 24 hours, complainant whereabouts assistance if not served, 12-hour service/non-service return deadlines, and 48-hour expiry report; SAPS 508(a)/(b), register and file controls; monthly incident returns; and provincial monitoring/escalation. Positive examples are in Verification.lean. `DomesticViolence/NationalInstructionAudit.lean` captures three material conflicts: paragraph 8(5)(b) states five years for s 2B failure, whereas Act s 17(4) sets three months; paragraph 10(3)(c) uses “reasonably suspects” for mandatory arrest whereas Act s 3(2) uses reasonable-grounds belief. Paragraph 10(2)'s entry formulation is also separately flagged against s 3A. Do not encode the instruction as overriding the Act. Still formalise every numbered/lettered paragraph, all roles, deadlines, branches and exceptions; map cross-referenced instructions/forms; resolve discrepancies with authoritative SAPS/legal review; and complete scenario tests.
- [x] **C9 — R.3281 ECSP tariff — instrument/model increment complete.** Three separate R150 events (s 5B(1)(b), 5B(7), 5B(6)(a)), VAT-inclusive, published/effective 14 April 2023; complainant initially liable under s 5B(10)(a); court inquiry, State payment within available resources and refund direction modelled separately under s 5B(10)(b)–(d). Official source and bounded later-revision search recorded in `source/r3281-ecsp-tariff-source-audit.md`.
- [x] **C10 — R.3283 weapon value determination — instrument/model increment complete.** R200 determination under s 9(3), dated 31 March and published/effective 14 April 2023; strict “below” threshold preserved and separate 12-month/no-return and safety grounds retained. Dated determination metadata and bounded later-revision search recorded in `source/r3283-weapon-value-source-audit.md`. Recheck currency in future Gazette audits.
- [ ] **C11 — Other notices/designations/instructions — initial register created; exhaustive search OPEN.** `DomesticViolence/DelegatedInstrumentRegister.lean` and `source/delegated-instrument-register-2026-12-19.md` inventory 12 located/required instrument classes: P.117, R.3281–3283, R.3289, R.3364, R.5966, R.7372, s 18(2) prosecutorial directives, s 18B departmental directives, s 2A(1) functionary designation and s 6A directives/commencement. Status distinguishes Gazette texts, corrected ATC parliamentary tabling for R.7372, ministerial tabling confirmation, draft evidence, bounded not-located searches and s 6A awaiting proclamation. R.7372's corrected 12 March 2026 tabling precedes its 17 April Gazette publication; the underlying paper/receipt and the Minister's s 19A(2)(b) report remain outstanding. The 12 March ATC entry originally naming NPA directives was replaced on 21 April and is not evidence of NPA directive tabling. Still search each incorporated section and all Gazette/parliamentary indexes for other notices, prescribed designations and instruments; acquire exact texts/current versions and map every operative paragraph. No located search absence is treated as proof of non-existence.

## D. Forms, records and information flows

- [ ] **D1 — Prescribed form inventory — all titles/source versions inventoried; classification/page audit PARTIAL.** `DomesticViolence/PrescribedFormRegister.lean` enumerates Forms 1–42 with Gazette wording, sources Form 6 to R.5966, and keeps Form 6A as a distinct office-use/non-service form. Selected exact title assertions are compiled in Verification.lean. `source/prescribed-forms-inventory-r3289-r5966-2026-12-19.md` crosswalks the R.3289 Annexure's Arrangement of Forms (printed pp. 267–268; individual templates follow), R.5966 and the current Justice public forms page. The Justice page lists only a subset; omission is not treated as repeal. Still reconcile exact per-form Gazette page boundaries, confirm administrative 19/23 classification against actual office workflow, and cross-check every file/format on the live Justice page. Field-level schema work remains D2–D4.
- [ ] **D2 — Form 6.** Build a complete field-level schema for the current 7 March 2025 version, with conditions, repeated sections, attachments, signature/oath and service fields. **Partial, materially expanded:** `Form6CurrentVersion.lean` records 12 sections and more than 60 detailed field groups from R.5966 printed pp. 25–31; every field group now has a compiled section and printed-page locator. The exact code commit `95878272f4ca058680ef3b13fc28835c0571ab80` passed pinned Lean CI [run 50503871082](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50503871082). It distinguishes the four expressly conditional representative fields, eleven respondent-particular fields qualified by availability, urgency-context fields, applicant-selected relief ('mark appropriate box and complete where necessary'), repeatable incident/property groups, the fixed A–E annexure index and the oath-option deletion instruction. Unqualified fields are not presumed mandatory or optional. `FormSchemas.lean` retains a 23-item high-level content catalogue. Exact field coordinates, full required/optional/conditional semantics, actor/stage, detailed validation and full scenarios remain open.
- [ ] **D3 — Forms 1–42 — content/field inventories complete; executable schemas PARTIAL.** `FormSchemas.lean` now inventories every prescribed Annexure form 1–42, with count assertions. Source audits: `source/forms-5-15-field-schema-audit.md`, `source/forms-16-28-field-schema-audit.md` and `source/forms-29-42-field-schema-audit.md`. Forms 1–4, 6, 11, 18 and 19 were already represented; the new batches cover the remaining forms. **Open:** exact field datatypes and choice values, required/optional/conditional status, cardinality, validation, actor/recipient, stage, page coordinates, privacy classification, cross-form references and end-to-end scenarios.
- [ ] **D4 — Form 6A — field inventory and non-service invariant implemented; exact schema PARTIAL.** `Regulations.lean` now has 53 semantic fields with six groups, total data-type mapping, applicability classes, office-use-only privacy classification and fixed multiplicity (four affected-person rows; two witness rows). R.5966's prohibition on service on the respondent is enforced by `Form6HandlingCompliant`. Source audit: `source/form6a-2025-field-schema-audit.md`. **Partial, expanded:** every one of the 53 `Form6AField` constructors now has a compiled printed-page locator (R.5966 pp. 31–34), and the aggregate regression checks that every field remains office-use-only/not for respondent service. The corrected code commit `7eee9677bdae68d595924bc05ca4d15dcd038ae9` passed exact-head pinned Lean CI [run 50504123956](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50504123956). **Open:** exact PDF coordinates and complete visual reconciliation, remaining controlled-choice/consent-path details, required/optional status, conditional visibility, validation and integration of the typed no-Form-6A-fields respondent-bundle invariant with the actual service-bundle assembler and end-to-end execution proof that generated respondent bundles satisfy it. Visual inspection has corrected gender/race/marital-status, audio-visual preference and oath-answer fields to open-entry types rather than invented controlled choices. The only controlled-choice fields currently identified are the three printed consent-exception checkboxes; consent route is separate and no generic yes/no field is inferred.
- [ ] **D5 — Information-flow and privacy analysis.** Model capture, access, disclosure, transmission, service, repository, publication and retention. Verify each statutory exception and role-based access rule.
- [ ] **D6 — Electronic procedure.** Model electronic signatures, electronic service, scanned/electronic originals, online portal, audiovisual oath/affirmation sequence and system failure/alternative routes.

## E. External enactments and cross-statute interfaces

- [ ] **E1 — Dependency inventory.** **PARTIAL:** all 25 registered enactments now have typed identity, dependency-basis classification, candidate DVA anchors and explicit version status in WholeAct.lean; source map: source/external-dependency-interface-register.md. The Prevention of Family Violence Act is marked historical-only. Confirm completeness of the 25-item set and locate any missing instruments.
- [ ] **E2 — Per-statute interfaces.** For every dependency, record exact relied-on provisions, current source/version, incorporated definitions, powers, offence/penalty interfaces, precedence and effective intervals.
- [ ] **E3 — Schedule amendments.** Formalise each amendment made by the Act's Schedule, including amended text, target enactment, commencement and interaction with later amendments. **Partial:** `DomesticViolence/Schedule.lean` now models the four target enactments: CPA s 40(1)(q), Firearms Control Act Schedule 2 item 7(e), PHA ss 1(2) and 10(5)(a), and Superior Courts Act s 47(1). Full external Act currency and later amendment interactions remain open.
- [ ] **E4 — ECTA 25 of 2002.** Model only the relevant electronic-signature provisions and distinguish ordinary electronic signatures from advanced electronic signatures; do not assume that R.7372 displaces other statutory requirements.

## F. Formal verification, tests and governance

- [ ] **F1 — Source-to-Lean traceability.** Introduce stable source IDs, paragraph locators, versions and effective intervals; generate forward and reverse coverage reports. Every Lean rule must point to a source and every operative source paragraph must have a disposition.
- [ ] **F2 — Semantic-vacuity audit.** Review every definition, predicate, theorem, assumption and axiom for vacuity, circularity, unused fields, over-broad quantification and hidden assumptions. Static keyword scans alone do not close this.
- [ ] **F3 — Assumption and discretion register.** Enumerate facts supplied by users, court determinations, external system inputs and legally open-textured standards; document which conclusions depend on them.
- [ ] **F4 — Scenario suite.** Add positive, negative, boundary, exception, temporal, procedural and adversarial scenarios for every material route, including counterexamples to invalid transitions.
- [ ] **F5 — Cross-section invariants.** Verify consistency between eligibility, application, order issuance, service, effectiveness, breach, arrest, weapon and appeal/review states.
- [ ] **F6 — CI quality gates.** Run pinned Lean toolchain build and executable, deterministic inventory/traceability checks, formatting/lint and tests. Preserve logs and artifact; do not claim green without a successful run for the exact code commit. **Partial:** latest code commit `6a5b46812724fb13f68593529b45fbbc5af8dee7` passed pinned Lean toolchain, whitespace gate, proof-hole scan, full aggregate build (including all new modules/regressions) and executable inventory in run [50477803337](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50477803337). Documentation-only commits followed. Formatting/lint beyond whitespace, generated traceability checks and full semantic/scenario tests remain open.
- [ ] **F7 — Documentation reconciliation.** Align README, ontology, source corpus, formalisation guide, completion specification, progress ledger, traceability, decisions and unresolved issues.
- [ ] **F8 — Independent South African legal review.** Obtain qualified independent review of source fidelity, statutory interpretation, procedural consequences, offence elements, commencement and model limitations; record sign-off and issue resolution.
- [ ] **F9 — Release decision.** Only after all critical items are closed, publish a versioned release with scope statement, known limitations, source manifest, proof/test results and reviewer sign-off.

## Current verified partials (do not mistake for closure)

- Sections 4/4A through 17, 19 and 21 and the uncommenced s 6A governance architecture now have dedicated Lean modules/source notes for material provisions, including 5B/5C. These remain partial formalisation increments; delegated-instrument completeness, Schedule reconciliation, full commencement chronology, exhaustive traceability and legal review are still open.

- 93 Act rule catalogue rows exist, but many remain descriptive.
- Sections 2A and 2B now have a separate reporting model, primary-source record and regression projections; this is partial B3 progress, not closure. Exact-code CI run [50409059704](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50409059704) passed for commit `956a9ed97c9076770a1ef0cb9135be7f84f3d54e` (full build and executable inventory), including the distinct section 2B knowledge / reasonable-grounds belief / reasonable-grounds suspicion alternatives.
- Section 18(1) prosecutorial refusal/withdrawal safeguards have a typed Lean model and regression theorems, verified by run 50406698768 for the section 18(1) test commit. Section 18(2) consultation, policy-determination and directive-issuance duties now also have a typed model; the exact-code CI run [50409059704](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50409059704) passed with the full aggregate and regression suite. The Part 28 text and issuance records remain outstanding.
- The section 18B statutory framework is represented; the Basic Education 2024/25 Annual Report records approved drafts, but final five-department Gazette directives and prior parliamentary submission evidence remain unverified. The 2026 ATC question papers are questions, not answers; the 2025 NPA tabling statement remains separate from the corrected 12 March 2026 ATC entry for R.7372.
- Section 18(5) initial submission duties now use the principal Act commencement (15 December 1999) and 15 June 2000 deadline, with distinct NDPP/SAPS historical evidence gates and authority-specific six-monthly Secretariat/National Commissioner report content. Section 19A uses Act 14/2021 assent 25 January 2022 (distinct from publication/commencement 28 January), with a 25 January 2023 twelve-month deadline and failure-report date before end-February 2023. Actual first submissions and reports remain unverified.
- Form 6A has a 53-entry field inventory; remaining form schemas are incomplete.
- National Instruction 7/1999 V04.00 has an indexed 21-topic catalogue and selected typed operational clusters in `NationalInstruction.lean`; full paragraph-level coverage remains outstanding.
- 25 external statutory dependencies are listed but not fully interfaced.
- A static scan found no obvious proof-hole placeholders; a semantic-vacuity review remains open.
- Earlier runs passed, but their executable entry point imported only the Instruments module and did not compile the new Prosecution module or regression suite. The build graph has now been corrected: Main imports the full aggregate and Verification. Full-graph run [50407298541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50407298541) passed for code commit `837217c092b85daec5dce9853fc00fda5cf06741`. The latest full-graph run [50411152816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50411152816) also passed for commit `9a1178063ade50492759ef05c51511c7ec432564`, including the sections 3/3A module and regression suite. This closes compilation/inventory verification for that exact code state; it does not close legal completeness, semantic-vacuity, source coverage or independent-review items.

## Execution ledger

Update each checkbox in this file only when its closure evidence is committed. Add a dated entry to `docs/COMPLETION_PROGRESS.md`, update `docs/UNRESOLVED_ISSUES.md`, and link relevant source/Lean/test evidence. Do not delete closed items; retain their closure commit and evidence.


**Latest full-graph verification:** code commit `160d9115a31e709317cf3eef3d1477cf3f2f74c4` passed run [50479194076](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50479194076): pinned Lean toolchain, whitespace, proof-hole scan, aggregate build (including Verification), and executable inventory. This includes the corrected section 18(5) historical deadline (15 June 2000), detailed current Form 6 schema, exact Gazette heading registers and the primary Act amendment chronology. Later commits in this tranche are documentation/source-register updates only.


**Latest full-graph verification:** code commit `fe2b948425879463ffbde19a2bf75a76c3dc3a2b` passed [CI run 50479952092](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50479952092), including pinned Lean setup, whitespace gate, proof-hole scan, aggregate build/Verification compilation and executable inventory. This run includes the corrected s 18(5) 15 June 2000 deadline, corrected s 19A assent/publication distinction and 25 January 2023 submission deadline, historical s 18(5) evidence gate, 21-topic National Instruction page register and explicit threshold counterexamples. Later commits in this tranche are documentation/source-evidence updates only.


**Latest full-graph CI:** code commit `7efea0de4e7247f32d8ff88b7dbbda49971e493a` passed [run 50480094533](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50480094533), including pinned Lean, whitespace, proof-hole scan, aggregate build/Verification and executable inventory. This includes the latest Section 18(5) historical evidence and periodic-report model. Later commits are documentation/source updates only.


**Latest CI verification:** code commit `c09e825307924372cba3de0ed132080127b49646` passed [run 50480602742](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50480602742), including pinned Lean setup, whitespace, proof-hole scan, aggregate build/Verification and executable inventory. This includes the R.7372 corrected ATC chronology and s 19A evidence gate. Later changes are documentation/source evidence only.


**Latest full-graph CI:** code commit `da207b94857161c93f94c57fce92c5fe8cc19b70` passed [run 50481121173](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50481121173), including pinned Lean, whitespace, proof-hole scan, aggregate build/Verification and executable inventory. This includes the corrected Act chronology, section 18(5) historical deadline, s 19A assent/publication split, 21-topic National Instruction index, detailed Form 6 schema and R.7372 parliamentary evidence gates. Later commits are source/documentation updates only.


**Latest full-graph CI:** code commit `384ce06d99f16e2f241ec50196035f3d8c1081af` passed [run 50481834763](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50481834763): pinned Lean toolchain, whitespace, proof-hole scan, aggregate build and executable inventory. This includes the proclamation-evidence-gated section 6A commencement model. Subsequent commits in this tranche are source/documentation updates only.


**B2 increment (19 December 2026):** corrected the two s 6A `ActRule` rows to use a dedicated `repositoryEstablishmentAndGovernance` legal-effect constructor instead of the unrelated `referralAndRiskAssessment` category. Added a regression that checks the s 6A(1) catalogue row and both branches of the proclamation-evidence status function. This is one targeted catalogue correction, not completion of the 92-row semantic audit.


**Latest semantic-correction CI:** code commit `02b3f08cea8f40d3dc4243931d3100dd4dc68492` passed [run 50482001067](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50482001067), including pinned Lean, whitespace, proof-hole scan, aggregate build and executable inventory. This includes the corrected s 6A legal-effect classification and commencement evidence regressions.


**Latest full-graph CI:** code commit `2cca7917a6c9cd5aa97264022980e31937e42433` passed [run 50482420305](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50482420305), including pinned Lean, whitespace, proof-hole scan, aggregate build and executable inventory. This includes the section 2 unconditional-assistance / conditional-notice model and regressions. Later changes in this tranche are source/documentation updates only.


**Latest full-graph CI:** code commit `6373833edf66140332bae2423f56616879509bc9` passed [run 50482566669](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50482566669), including pinned Lean, whitespace, proof-hole scan, aggregate build and executable inventory. This includes the section 1 complainant/respondent/third-party actor definition regressions. Later commits in this tranche are source/documentation updates only.


**Latest full-graph CI:** code commit `a3bf9def555fbbe4a91852e9c4058a14acbf90e0` passed [run 50482807809](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50482807809), including pinned Lean, whitespace, proof-hole scan, aggregate build and executable inventory. This includes the corrected third-party attribution alternatives and regressions.


**Latest full-graph CI:** code commit `c7fcdff8fc43468d69169398c25f98c5e2c90930` passed [run 50483133205](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50483133205), including pinned Lean, whitespace, proof-hole scan, aggregate build and executable inventory. This includes the section 1 child/care-giver boundary regressions and all preceding increments in this tranche.


**Latest full-graph CI:** code commit `c1b4687c4b9d05edf2f1f55d2ea3f540bb15323c` passed [run 50483268226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50483268226), including pinned Lean, whitespace, proof-hole scan, aggregate build and executable inventory. This includes the disability-definition category/severity model and regressions.


**Latest full-graph CI:** code commit `9c089bbc4eb2eb21bee0b886e812652b29701d93` passed [run 50483417819](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50483417819), including pinned Lean, whitespace, proof-hole scan, aggregate build and executable inventory. This includes the older-person external-definition thresholds and unaddressed-category handling.


### C8 — targeted semantic correction (19 December 2026)

Topic 7(2)–(3) has been refined: successful acquisition of sufficient incident information is no longer treated as a precondition to dispatch. The model now requires the receiving official's endeavour, while independently requiring dispatch without unreasonable delay and all three crew-briefing particulars. Positive/negative Verification cases cover the distinction. This closes that specific semantic mismatch only; topic 7–8 full paragraph/exception reconciliation remains open.


### C8 — National Instruction topic 8(4)–(5) route refinement (19 December 2026)

Added the four typed Form 2/Form 3 submission routes (hand/electronic × social worker/police official) from V04.00 printed pp. 19–20, with regressions enumerating all four. The statutory s 2A/s 2B trigger models remain canonical and distinct from the NI form/transmission layer. The five-year NI paragraph 8(5)(b) statement remains in conflict with Act s 17(4)'s three-month maximum; no attempted harmonisation. Topic 8(6)–(8), field-level form schemas, privacy/retention controls and the full paragraph crosswalk remain open.


**Implementation correction:** the initial route refinement did not successfully attach the route field to the Form 2/Form 3 structures, and its first Verification edit contained escaped newline text. Both defects were corrected in code commits `4a7545a45814c89175ad1b20272dfea42e5232d2` and `234ac5dce86006efb2b818c821f0c57afb2368f5`. The current model records the typed route on both implementation records; the four-case inventory is checked in Verification. Exact-head Lean formalisation CI passed in [run 51149419866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51149419866) for code commit 4777ab04d424b1be31742dd87a19ec9a942c2eb9; whitespace, proof-hole scan, Lake resolution, full build and executable model inventory passed.


## Topic 8(6)–(10) — reception, dispatch and complainant-at-CSC branches

The source audit now separates topic 8(6) reception safeguards (serious treatment, no turning away, action under paragraph 8) from topic 8(7) professional treatment/reassurance and the conditional dispatch route in topics 7(2)–(3)/8(8)–(9). Topic 8(10) remains a separate branch: where the complainant personally reports at the CSC, the commander ensures paragraph 9(2)(a)–(d) steps. The detailed intake predicate retains the source's 'endeavour' standard and the 'without unreasonable delay' dispatch standard with all three crew particulars.

Removed the earlier NIComplaintDispatchCompliant summary predicate. It used 'without delay' and a generic incident-information record, which could be read as stricter than the source and did not preserve the three distinct crew-briefing particulars or correct source routing. The remaining NIComplaintReceptionCompliant predicate is now narrowly scoped to paragraph 8(6), with criminal-charge/docket duties left to topic 11. Added positive/negative reception regressions. Code commits: 669576319940e93cd0c337c63159a7a506d0c740, a44713dc5e44620b5590f76e7fd74fead8d3ab0d, 526f5c140209ec7973fb8bca4b9e8521dba467b5, f64644b3e4ff36615604db0d3fe324a3b4650ea5, 518d4275e2424e67aa98ed002aa4e570040f4336. Exact-head CI passed in run [51409803123](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51409803123).


**Verification corrections and current source state:** the first route-field regressions exposed two Lean issues: constructor notation was ambiguous in the record literals, and removal of the obsolete dispatch summary block also removed the route type declaration. Both were corrected by fully qualifying all four constructors in Verification and restoring the closed `NIReportingSubmissionRoute` declaration/list/theorem in `NationalInstruction.lean`. Current corrective code commit: `9981cc85b4feb8888e35c2e04972e464cd6251b0`; preceding Verification correction: `6c6e08af22d74544ccf27e60608f2b5233d1da98`. The restored route definition subsequently passed the full workflow, including executable inventory, in run 50511600913. Earlier intermediate failures are retained as genuine failures, not hidden.


**Route closure refinement:** exact code commit `9981cc85b4feb8888e35c2e04972e464cd6251b0` passed the full pinned Lean workflow, including executable model inventory, in [CI run 50511600913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511600913). Added constructive theorems proving that every Form 2 and Form 3 record's route belongs to the four permitted route set, with Verification projections, in commits `a25c7c25e78d09071cb47347475be94c515b1324` and `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`. The additional route-membership proofs passed the full workflow, including executable inventory, in [run 50511724762](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511724762). Latest main head `850eeb5561ac2979b2f065994215b9f19b9bb1f0` contains only documentation changes after verified code commit `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`; no workflow run is associated with that exact README head.

### C8 — Paragraph 10(2) private-residence entry refinement (19 December 2026)

Reconciled the entry power against the official V04.00 text, printed pp. 23–24. `NIParagraph10_2EntryPowerAvailable` now requires both the member's information that an offence containing an element of violence was committed against the complainant and the SAPS member's reasonable suspicion that a person who may furnish information is in the private residence. `NIPrivatePremisesEntryCompliant` separates permissive availability from actual exercise; exercise is limited to interrogation/obtaining a statement and requires audible demand plus purpose notice. Force is permitted only after an occupier does not provide admission and a SAPS-member necessity assessment determines it is necessary. Added positive exercise, permissive non-exercise, wrong-actor and unnecessary-force regressions. The separate paragraph 10(2)(c) SAPS 206 record/withdrawal model remains distinct.

This is a selected paragraph-level increment, not closure of C8. The NI 'element of violence' wording remains distinct from Act s 3A's 'element of physical violence' threshold. The exact code commit `338f572d499c451891c2cef5bf8a6c5e90ab88cf` passed the full pinned Lean workflow in [CI run 50512153108](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50512153108): whitespace, proof-hole scan, Lake resolution, aggregate build and executable model inventory all succeeded.
### C8 — Paragraph 10(3)(c) mandatory-arrest nexus refinement (19 December 2026)

Corrected NIParagraph10_3cMandatoryArrestRequired to require the defined respondent/domestic-relationship nexus and an offence against the complainant, in addition to scene presence, a violence-element offence and SAPS-member reasonable suspicion. Positive multiple-respondent examples now satisfy the complete gateway; a negative regression rejects violence unconnected to the complainant. Paragraph 10(3)(b) remains a distinct discretionary route. The Act s 3(2) reasonable-grounds-belief vs Instruction reasonable-suspicion discrepancy remains open. The exact code commit `466e6701db4cb03f81bbb3e847ce8bdd22cb9775` passed the full pinned Lean workflow in [CI run 50512295802](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50512295802). Whitespace, proof-hole scan, Lake resolution, aggregate build and executable model inventory all succeeded.
### C8 — Paragraph 10(4) search/seizure refinement (19 December 2026)

Separated warrantless search from warrantless seizure. Both require a SAPS-member reason-to-believe ground and Firearms Control Act s 102(1)(a)–(e) purpose; search alone no longer forces a seizure. Actual seizure requires an arm/ammunition seizure, and firearm seizure requires a licence check plus a docket charge where unlicensed. Added a search-only regression. Exact-code CI pending.
### C8 — Topics 11–13 assistance correction (19 December 2026)

Corrected the topic 11–13 models against official SAPS V04.00 printed pp. 26–29. The docket obligation now specifically follows a criminal charge laid by the complainant; station-order assistance is a separate mandatory branch; and National Instruction 2 of 2012 referral is conditional on the member attending to the complainant rather than unconditional. Shelter and medical assistance now explicitly require compliance with applicable station orders. Added regressions for the referral boundary, omitted station-order assistance, missing CSC CAS number and missing observed-injury record. The existing shelter/medical request conditions, J88/SAPS 308 issue, practitioner transport and police-vehicle last-resort limits remain. External NI 2/2012 content is not invented. Code commit 0fc01e8260c39958e2071b5ae614f8142844a5b3; Exact code commit `0fc01e8260c39958e2071b5ae614f8142844a5b3` passed the full pinned Lean workflow, including the executable model inventory, in [CI run 50513295319](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50513295319). C8 remains open.


### C8 — Topic 14 Form 1 conditionality and acknowledgement regressions (19 December 2026)

Added explicit positive/negative tests for the reasonable-possibility handover condition and the paragraph 14(4)(c) search-record trigger for signatures/witness certification. The existing model preserves official and non-official language routes, interpreter/communicator availability and search outcomes, correct recording location, CAS number, and representative handling. Code commit e65f0fb1e57d3ab2b787e477340d940f4c101ef8; Code commit fec49d37da130c8640e6ad282c8817298bea74ae passed full pinned Lean CI, including executable model inventory, in [run 50514405795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50514405795). C8 remains open pending full paragraph-level and form-field reconciliation.

### C8 — Topic 16 register and record-control formalisation (19 December 2026)

Expanded topic 16 from a generic incident-record predicate into separate typed triggers for SAPS 508(a), SAPS 508(b), attended complainants, protection-order receipt, contravention reporting, municipal-police transfer, no-charge/no-arrest reasons, clerk/CSC routing, SAPS 264, the 39/4/3/1 file, inspection and disposal. Added regressions for the event boundaries, red-ink/Column 6/CAS transfer requirements, missing municipal-copy retrieval, dual-book reasons and governance controls. External Standing Orders and record-classification/inspection prescripts remain dependencies, not invented procedures. Code commit 813433310eca9c15fa64d1989f334b83d246fbbd; exact-code CI pending. C8 remains open.

### C8 — Topic 16 canonical-model reconciliation and inspection trigger correction (19 December 2026)

The topic 16 regression suite was reconciled to canonical predicates already present in the repository after the first implementation pass exposed duplicate declarations. The canonical register, municipal transfer, incident file, clerk distribution and inspection models are now used. Commit 05de95063f0996efd0f9daf413a4db082e071efe passed full pinned Lean CI, including executable model inventory, in run 50513779425. A subsequent audit found that NIIncidentFileControlCompliant imposed inspection unconditionally even though the dedicated inspection model correctly triggers only when records exist. Removed that overbroad conjunct and its duplicate fixture fields; separate inspection model remains. Correction commits 74c304b5d435ec718925ffe7e03c223686bee7ee and ead6545d1115028c3242d8978eea543566cc7c38; exact-code CI pending. C8 remains open.

### C8 — Topic 16 legacy trigger removal (19 December 2026)

The conditional inspection correction passed full pinned Lean CI, including executable model inventory, in run 50513883686 for code commit ead6545d1115028c3242d8978eea543566cc7c38. Removed the unused NIIncidentRecordControls predicate because its generic incidentOccurred trigger conflated the separate SAPS 508(a), SAPS 508(b), and process/file-control duties. The event-specific models remain authoritative. Removal commit 7025460abc6e7b03681a6df0b86c5c5972cbbc53; exact-code CI pending.

### C8 — Topic 17 exemption/discipline interaction (19 December 2026)

Connected the default disciplinary-proceeding duty to the exceptional Secretariat exemption. A member's failure to comply remains misconduct requiring disciplinary proceedings unless the Civilian Secretariat has actually granted the paragraph 17 exemption; a commander's opinion or pending application is not enough. NIMisconductResolutionCompliant requires the granted exemption to follow the reasoned application and commander/district/provincial approval chain. Added positive/negative regressions for ordinary discipline, valid grant and incomplete approval chain. Code commit 8f2f3abdff495bc960daa0fa37a64140a1cafda7 passed full pinned Lean CI, including executable model inventory, in run 50514184852. C8 remains open.

### C8 — Topic 20 SAPS 508(c) notification trigger (19 December 2026)

The attending-member report to the commander is now explicitly tied to the commander-informed event that starts the separate SAPS 508(c) 48-hour clock. This prevents a record from satisfying the attending-member duty while suppressing the downstream form/reporting branch. Added a negative regression for an alleged member-respondent where the commander is not treated as informed. Code commit fec49d37da130c8640e6ad282c8817298bea74ae passed full pinned Lean CI, including executable model inventory, in [run 50514405795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50514405795). C8 remains open.


**Topic 6(7)(c) refinement:** the additional station-area treatment content (including special-needs instructions) is now conditional on the station commander deeming it necessary; the mandatory topic 6(7)(a)–(b) content remains required. Positive, negative and boundary regressions were added. Model commit `437545c602a775357cb499ec833b3ce6a6aa6dea`; verification commit `8b814d67b7e34f6d05c01a89c93b06ea5dac30ac`. CI pending.



**Topic 6(3)–(4) refinement:** per-organisation service details remain conditional on organisations being identified, but compilation of the directory, inclusion of medical resources, retention of the original and six-monthly updating are now unconditional. Added an empty-organisation positive case and missing-medical-resource negative case. Model commit `1c55c28359c1d966aa84025056c55d41036b4ef0`; verification commit `2807db3ed63a0873878eb0ef7aa597eeb2413d54`. The preceding station-order test run exposed a regression-proof tactic issue (the Lean build passed); the proof was corrected before this integrated increment. CI pending.



**Topic 8 reception/dispatch correction:** universal no-turn-away and member-facing professional treatment are now separate from the conditional dispatch duty. The latter applies only to telephone reports to the CSC/radio control unit or in-person CSC reports by someone other than the complainant; the complainant's own in-person CSC route remains the separate paragraph 8(10) / paragraph 9(2)(a)–(d) path. Generic reception no longer requires paragraph 8 dispatch for every report. Model commit `2f464511e526c67e22975dd12650effde132967c`; verification/fix commits `acdac620b0d6262ab20b8d11063f66cb6328fc6b`, `d9b40beb67ae71dc59415aa3641b5250c692e718`, `79067a46ff5c9d916193ab526ccdd4582b205d3e`. CI run 50517459505 is queued. C8 remains open.



**Topic 7(2) / 8(8) wording refinement:** renamed the intake fact from `reasonableEndeavourToObtainSufficientIncidentInformation` to `endeavourMadeToObtainSufficientIncidentInformation` to match the source's "must endeavour" language without adding an express reasonableness qualifier. The endeavour remains distinct from the success of obtaining all useful facts. Model commit `e6fda73732aa7833064eca40686eb1361d14126a`; verification commit `7b5f5e65dd5aee1893122e09219c9ecb67f2527e`. CI pending.



**Topic 8(5)(c) confidentiality refinement:** harmonised the Instruction's confidentiality direction with the Act s 2B(3)(b) exception. Reporter identity remains confidential by default, but disclosure is permitted where the interests of justice require otherwise. The standalone confidentiality predicate and Form 3 implementation now model the exception; positive, negative and boundary regressions added. Model commit `17b3964e355af75a4a429f5893f0aab80d5ba570`; verification commits `a10227166de0df481cacc2a4c1a796d17f79d48c`, `a8891512bab3ef371d69cc960064d7e2e20f4055`. CI pending.



**Topic 9(2)(a) refinement:** scene attendance now distinguishes whether assistance is reasonably required by the circumstances. The duty to render assistance is conditional on that trigger; the model no longer treats a positive assistance act as mandatory in a case where none is reasonably required. Positive, negative and boundary regressions added. Model commit `20878885e0ed7ce0599bae62e3f5ffe6032d8f5b`; verification commit `48bde599500adbb6c1619f932192e368b05263bd`. CI pending.



**Topic 11–14 model hygiene:** removed the unused aggregate assistance predicate that required shelter, medical, Form 1 and language actions unconditionally. The detailed paragraph-specific models remain and preserve their own statutory triggers and reasonable-possibility conditions. Code commit `c903b2a0ca3e360fa0f9b01a176a6fac6f10d6b0`; CI pending.



**Topic 10(2) evidence-basis refinement:** the entry-power predicate now requires a supported `ReasonableSuspicionAssessment.Valid` attributed to the SAPS member, rather than merely a member-attributed boolean suspicion conclusion. Where force is used after refusal of admission, it requires a supported `NecessityAssessment.Valid` by that member. The permissive entry power remains non-compulsory. Added non-exercise, supported positive, unsupported-suspicion negative and unsupported-force-necessity negative regressions. Model commit `562d2a0af78b6a9572f071480a81fb08b0df3251`; verification commit `f220a9c1030c8c613b7ba5b7222dacc1851dafed`. CI run 50518750549 queued at time of documentation; result to be recorded after completion. C8 remains open.

### CI issue resolution record — 19 December 2026

No proof holes or CI checks were bypassed. Intermediate failures were resolved at source:
- Topic 16 duplicate declarations were removed in favour of the repository's canonical predicates; the reconciled test commit 05de95063f0996efd0f9daf413a4db082e071efe passed run 50513779425.
- The subsequent inspection-trigger refinement passed run 50513883686. Removing the obsolete generic record predicate exposed one stale Verification fixture; that fixture was removed and the resulting code commit 8f2f3abdff495bc960daa0fa37a64140a1cafda7 passed run 50514184852.
- The topic 17 exemption relation required a conjunction correction and removal of the same stale topic 16 fixture. The final integrated code commit 8f2f3abdff495bc960daa0fa37a64140a1cafda7 passed run 50514184852.
- Topic 20 commander-notification/SAPS 508(c) trigger commits 71e72b8a622c4cb446336097627135e1a76ed958 and fec49d37da130c8640e6ad282c8817298bea74ae passed runs 50514380504 and 50514405795 respectively.

The latest code milestone is green. Documentation-only changes after it are being checked separately; no claim is made that the latest README commit has already completed CI.


**Topic 6(1) refinement:** the model no longer treats the existence of a willing/able support organisation as a required outcome. It requires the station commander's liaison with the prescribed representatives and applies paragraph 6(2) detail-gathering only if an organisation is actually identified. Directory compilation, medical-resource inclusion, retention and six-monthly updating remain mandatory. Integrated model commit `4470cb5b8d0426e59473884f28cac7b9c91a6112`; verification commit `c96709f5c9b1a73d120b4e10ad77f3c7ab67c859`. CI pending.


**Topic 8 boundary refinement:** added explicit no-turn-away coverage for a complainant's own in-person CSC report even when the third-party/telephone dispatch trigger is absent. The generic reception abstraction now contains only receipt, serious treatment and no-turn-away; the detailed intake model alone governs mode-specific dispatch. Updated older verification fixtures to the separated fields. Model commits `9e7246efc702940f46b2eaf798723a22d9088df3`, `ed54b626fc28b090e99e08c1918a80075aa7cb59`; verification/fix commits `6f10d52a7d0f52276e8003a740786e60912fd670`, `d9b40beb67ae71dc59415aa3641b5250c692e718`, `79067a46ff5c9d916193ab526ccdd4582b205d3e`, `be241e97283b91443579d06e6e699bccf7c7a0af`, `503bdc5d52dc30f12352946e11fc0adba5cd13aa`. CI pending; earlier inventory runs exposed stale projection/fixture references after removing the over-broad field, now corrected. C8 remains open.


**C8 verification closure for this increment:** integrated code commit `572ca2962a7ceed0f508a8d5b5b83d9634fe33f8` passed the complete pinned Lean workflow, including executable model inventory, in [CI run 50517950263](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50517950263). Earlier CI failures were caused by incomplete regression proof branches and stale fixture fields after model changes; all were corrected at source. No proof-hole check or CI step was bypassed. Documentation-only commits after this code commit are not claimed as exact-head CI-tested.


**Final CI confirmation:** integrated code commit `572ca2962a7ceed0f508a8d5b5b83d9634fe33f8` completed successfully in [run 50517950263](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50517950263). All steps passed, including the executable model inventory. The later changes to source audit, ontology, traceability, checklist and progress ledger are documentation-only and are not represented as exact-head CI-tested.


**CI confirmation:** code commit `48bde599500adbb6c1619f932192e368b05263bd` passed all pinned Lean workflow steps, including executable model inventory, in [run 50518176606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518176606). Later documentation-only commits are not claimed as exact-head CI-tested.


**CI confirmation:** code commit `c903b2a0ca3e360fa0f9b01a176a6fac6f10d6b0` passed all pinned Lean workflow steps, including executable model inventory, in [run 50518353768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518353768). The cleanup is verified; later documentation-only commits are not claimed as exact-head CI-tested.


**CI verification:** model commit `562d2a0af78b6a9572f071480a81fb08b0df3251` and regression commit `f220a9c1030c8c613b7ba5b7222dacc1851dafed` passed the full pinned Lean workflow in [run 50518750549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518750549). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all completed successfully. No check was bypassed. Later documentation-only commits are not claimed as exact-head CI-tested.


### C8 — National Instruction topic 10(3)–(4): statutory arrest and firearm seizure cross-references

Completed a targeted statutory reconciliation. Arrest predicates now distinguish the Instruction's suspicion formulations from amended Domestic Violence Act s 3(1) and s 3(2). In particular, the Act's mandatory s 3(2) threshold is a reasonable-grounds belief; the Instruction's “reasonably suspects” paraphrase is separately modelled and any gap is surfaced as NIParagraph10_3cInstructionStatutoryConflict. The model no longer treats the Instruction's wording as an independent statutory mandatory-arrest power. All suspected respondents remain required to be arrested once the statutory s 3(2) threshold is met.

For topic 10(4), FCA s 110(1) is now treated as incorporating CPA Chapter 2, not as a free-standing warrantless search power. The model adds CPA s 20 article grounds (including the FCA s 110(2) insertion), s 22 consent/urgency gateways, and s 27 force necessity/demand/exception controls. It constrains the s 110 route to the listed FCA article scope. FCA s 102(1)(a)–(e) purpose categories are separately enumerated. The member's reason-to-believe assessment now requires a supported evidential basis and SAPS-member attribution. Added regressions for the statutory arrest-standard divergence, section 20 article basis/scope, section 22 consent and urgency, section 27 force controls, and section 102 purpose grounds.

At the time of this historical entry, these three questions remained open. Subsequent C8 increments now constrain the NI 10(4) article scope to FCA s 110(1), keep CPA s 20(d)'s condition-caused incapacity/danger test distinct from FCA s 102(1)(c) risk factors, and partially formalise the operative FCA s 102 Registrar process. Remaining legal review is limited to SAPS clarification of “any weapon”, FCA commencement currency and the remaining Registrar interface. See the later C8 entries and `source/fca-section-102-registrar-process.md`.


**CI verification:** the complete topic 10(3)–(4) code and regression set at code commit `951b267f5cc3fa83db91336a010410c81aab96c9` passed the pinned Lean workflow in [run 50519880451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50519880451). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all passed. Earlier runs in this increment exposed stale predicate references, fixture elaboration and proof-unfolding errors; these were corrected in source and the final run passed without bypassing any check. Documentation-only commits following the verified code commit are not represented as exact-head CI-tested.


- [x] Model both alternative CPA s 25(1) warrant grounds (State-security/law-and-order meeting; offence/preparation), authorised magistrate/justice issuer, sworn information and s 25(1A) territorial exception.
- [x] Model CPA s 25(2) warrant validity through execution/cancellation status.
- [x] Model s 25(3) warrantless entry with separate supported SAPS-member reasonable-belief assessments for warrant availability and delay defeating its object.
- [x] Require supported SAPS-member reasonable suspicion that the s 20 article is at the premises.
- [x] Keep s 25(1) warrant-based entry distinct from the s 25(3) no-warrant route used for NI topic 10(4) no-warrant actions, and from CPA s 22 search and DVA s 3A.
- [x] Resolve the FCA s 110(1)/CPA Chapter 2 construction question against the statutory text: s 110(1) contains no “without warrant” wording; it incorporates Chapter 2. NI 10(4)(a) contains the no-warrant wording. A warrantless premises entry must satisfy CPA s 25(3)'s cumulative warrant-availability and delay requirements; CPA s 22 remains a distinct search route. NI 10(4)'s own triggers and s 102 purposes do not automatically prove those Chapter 2 elements. This closes the textual construction issue; fact-specific application remains subject to ordinary legal assessment.


**Verification:** the completed CPA s 25(1)–(3) model and its regression suite passed the pinned Lean workflow at `3ec449fb11ab4935deeb390d97edcfdf26eede29` in [run 50522033199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50522033199).

**C8 / FCA s 102 commencement correction (19 December 2026):** corrected the earlier model after checking the original 2001 Act, the SAPS-hosted Juta consolidation and the Act 28 of 2006 commencement record. Operative s 102(2) requires sworn information, hand-delivered notice to appear, reasonable opportunity, due consideration, Registrar satisfaction, and the original s 102(2)(e) bar on sole reliance on the same firearm-conviction facts after a court's s 103(1)/(2) not-unfit determination. The proposed 2006 evidence-specific replacement in s 102(2)(c), extension of s 102(2)(e) to muzzle-loading firearms and insertion of s 102(2A) are kept separate as uncommenced. The Protection from Harassment Act s 102(1)(aA) insertion and FCA s 102(1)(f) are also marked as awaiting proclamation in the SAPS-hosted consolidation. Source record: `source/fca-section-102-registrar-process.md`. Full proclamation/currency audit and the Registrar's other process, appeal/review and licence consequences remain open.


**C8 / FCA s 102(3)–(4) increment (19 December 2026):** formalised the appearing person's rights to legal representation, to request the Registrar to call a statement-maker, and to examine a person called under s 102(1) or on request. Added a separate s 102(4) incorporation boundary for CPA ss 183 and 181. Positive and negative regressions cover denied representation and omitted CPA s 183 application. The detailed CPA witness procedures remain external dependencies. See `source/fca-section-102-registrar-process.md`.


**CI verification for FCA s 102 increments:** the operative/uncommenced distinction and s 102(3)–(4) code/regression suite at `15a0a07aeb5ea065b3d07c0c531ece337f126b68` passed all pinned Lean workflow steps, including executable model inventory, in [run 50540337257](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50540337257). An earlier run exposed a missing fixture field for the proposed s 102(2A) amendment scenario; corrected at source before the successful run. Later documentation-only commits remain separately subject to CI.


### C8 — FCA s 102(4) CPA witness safeguards (19 December 2026)

Expanded the Registrar-inquiry interface for the two incorporated CPA provisions. Section 183 now covers both the person called under FCA s 102(2)(a) and every witness called under s 102; its adapted written-advice trigger, continuing address-updating duty, end-of-inquiry/official-release boundary and separate offence trigger are represented. The model does not assume that the literal police-official/criminal-proceedings wording transfers unchanged; the necessary-change mapping remains an explicit legal-review dependency. Section 181 now requires prepayment only where a witness requested under s 102(3)(b) is subpoenaed outside the relevant magisterial district, must travel, and demands the necessary travel/sojourn expenses; payment must occur at service. Added positive, negative and boundary regressions. Source: `source/fca-section-102-registrar-process.md`; traceability: `docs/TRACEABILITY.md`. Code commit `76733141cac57a1c03732ee5e74ee633eac3ad58`; regression commit `b396267e26eafa626bcaee72bee1729a2b120aa9`. CI run [50541851274](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50541851274) has passed the full build and is completing executable model inventory; final result to be recorded after completion. C8/U-052 remain open.



### A1/A2 — DVA s 1 whole-section lineage (19 December 2026)

**Completed source-lineage increment:** created `source/section-1-lineage-audit.md`. Verified the original s 1 baseline, Act 31 of 2008 Schedule 1 item 1 substitution of “court” (effective 9 August 2010), and Act 14 of 2021 s 2 whole-section substitution of s 1 as amended by the 2008 Act (effective 14 April 2023). Recorded representative additions, deletions and revisions visible in the 2021 Gazette markup, including the deletion of “recently” from the shared-residence limb and the treatment of stalking within harassment.

**Markup correction (20 Dec 2026):** the official Act 14 of 2021 s 2 Gazette text prints `share or [recently] shared the same residence`; square-bracketed bold text denotes omissions, so “recently” was deleted, not inserted. The current consolidated transcription is correct on this point. The previous lineage note was corrected and the model-impact audit is in `source/section-1-lean-impact-audit.md`. No Lean change is required for this item.

**Not closed:** the 2021 s 2 substitution has not yet been collated definition-by-definition against the original Gazette and 2008 text; the examples are not a full redline; Gazette typography still requires visual verification; no new Lean definition model or historical regression is claimed. A1/A2 remain open. Next task: build the full per-definition delta table from the primary texts, then reconcile each resulting operative definition with existing ontology/Lean declarations under A5.


## A1/A2/A5 — Section 1 amendment-markup and Lean-impact audit (20 December 2026)

**DVA anchor:** s 1(1)–(2); Act 31 of 2008 Schedule 1 item 1; Act 14 of 2021 s 2. **Acceptance criterion:** correct statutory reading of the official amendment typography and a traceable disposition of existing Lean definitions without premature code changes.

Rechecked Act 14 of 2021 s 2 against the official Gazette's express markup convention. Corrected the prior error concerning “recently”: it is bracketed as an omission in the shared-residence limb, not an insertion. Created `source/section-1-lean-impact-audit.md`, mapping material amendment clusters to existing Lean declarations and distinguishing (i) current predicates consistent at a high level, (ii) predicates requiring exact semantic comparison, and (iii) missing historical-version representation. Updated the lineage audit, amendment chronology and original-Gazette reconciliation note. No Lean code was changed; no A1/A2/A5 item is closed. Remaining A1/A2 work is the exhaustive s 1 delta table and full Act-wide provision/paragraph reconstruction.

## A1/A2/A5 — Section 1 defined-term identity reconciliation (20 December 2026)

**DVA anchor:** s 1(1); original Act s 1(i)–(xxiv); Act 31 of 2008 Schedule 1 item 1; Act 14 of 2021 s 2. **Acceptance criterion:** account for every original defined-term identity in the whole-section replacement and reconcile the resulting current term inventory.

Created `source/section-1-definition-identity-crosswalk.md` from the official original Gazette and Act 14 of 2021 Gazette. The original 24 definitions are accounted for: 3 deleted identities (arm, dangerous weapon, standalone stalking), 21 continuing identities (including substantively revised definitions), and 31 new identities in the 2021 replacement. The corrected 52-term count is reconciled to the coverage matrix; “capture” was already modelled by `IsDvaCapture` but absent from the former matrix. The separate 2008 court-definition substitution and its 9 August 2010 boundary are recorded. Act 31 of 2008 general transitional provisions are not treated as DVA-specific effects without evidence.

**Status:** identity-level acceptance increment complete; A1/A2/A5 remain open. Outstanding: word-for-word redline and transcription comparison; visual Gazette verification where markup/OCR is ambiguous; full paragraph-level mapping of all amendments and effective intervals; reconciliation of each definition to operative DVA uses and Lean semantics. No Lean code changed.

## A1/A2/A5 — Section 1 paragraph-level collation increment (20 December 2026)

**DVA anchor:** s 1(1)–(2); Act 14 of 2021 s 2; Act 31 of 2008 Schedule 1 item 1. **Acceptance criterion:** classify every original definition's paragraph-level statutory operation, account for the full replacement and separately identify newly enacted non-definition text.

Created `source/section-1-statutory-text-collation.md`. The register now covers the paragraph-level changes to all 21 continuing original defined-term identities, the 3 deleted identities, all 31 new defined-term identities and the separate 2008 court-definition version event. It also records new s 1(2)(a)–(c), which are not definitions: Protection from Harassment Act interface, simultaneous application and respondent attribution for third-party actor conduct.

**Material source discrepancy (U-053):** Act 14 of 2021 s 2, printed p. 12, includes “stalking” in harassment para (a)(i), while the Justice Department's 2023 consolidation rendering omits that word. The enacted amending Act controls the substitution; the working source text retains “stalking”. A bounded official-source search found no erratum, but this is not proof none exists. Other consolidation wording differences are recorded in the collation audit. Five obvious source transcription defects were corrected in `source/domestic-violence-act-116-of-1998.md`.

**Status:** paragraph-level classification increment complete; A1/A2/A5 remain open. The audit is not an independent legal review; source checks remain targeted and proportionate. Remaining: resolve the specifically identified historical-version questions and verify any source discrepancy that materially affects the operative text; reconcile s 1(2) and every definition to ontology/Lean uses. No Lean source changed.

### A5 — Section 1(2) external-remedy and concurrent-application gap (20 December 2026)

The new paragraph-level collation confirms s 1(2)(a)–(c) is part of the 2021 whole-section replacement. Paragraph (c) is partially represented by `ThirdPartyAttribution` and `RespondentDefinitionAssessment` with regressions. Paragraphs (a) and (b) are not separately formalised: the external dependency inventory's reference to the Protection from Harassment Act is not an executable model of the preserved remedy or simultaneous application. Keep this as an explicit A5 task. The implementation must be limited to the minimum DVA interface and must not expand into a general Protection from Harassment Act formalisation. Defer code changes until the A1/A2 source-reconstruction gate is complete.


### A1/A2 — Act 31 of 2008 DVA court-definition and commencement audit (20 December 2026)

**DVA anchor:** s 1 definition of “court”; Act 31 of 2008 Schedule 1 item 1; Act 31 ss 9–11; Proclamation R.41 of 2010. **Acceptance criterion:** verify the promulgated amendment wording, effective date and relevant transitional/savings disposition against primary Gazette sources.

Created `source/act31-2008-dva-court-definition-audit.md`. The official Government Gazette 31579 Schedule confirms that Act 31 Schedule 1 item 1 substitutes the DVA “court” definition and omits the former family-court alternative. Proclamation R.41 expressly fixes commencement at 9 August 2010; this historical definition therefore runs until the whole-section substitution effective 14 April 2023. The Act 31 ss 9–10 transition/savings provisions concern legacy Divorce Courts and their conversion; no DVA-specific protection-order transition or preservation of the deleted family-court alternative is expressly stated.

**New provenance issue U-054:** the official R.41 facsimile header reads 2 August 2010, while the gov.za Act landing page cites Gazette 33448 as 6 August 2010. The commencement date is unambiguous; the Gazette publication-date metadata conflict remains open pending Government Printer confirmation.

**Status:** source-verification increment complete; A1/A2 remain open. No Lean code changed. This does not close the whole Act amendment redline, all commencement audit, or transitional legal review.


### A1/A2 — Act 55 of 2003 and Act 1 of 2011 DVA amendment audit (20 December 2026)

**DVA anchors:** s 5(1A); s 18(4)(a)–(b); s 18(5)(c)–(d). **Sources:** Act 55 of 2003 s 19, GG 26206, printed folio 16; Act 1 of 2011 Schedule 1 item 1, GG 34298, printed pp. 34 and 36; Proclamations R.13 and R.3. **Acceptance criterion:** verify the exact amended paragraphs and commencement boundaries from promulgated sources, then identify precisely what the 2021 amendment later superseded.

Created `source/act55-2003-and-act1-2011-dva-amendment-audit.md`. Act 55/2003 s 19 inserts DVA s 5(1A), a conditional discretionary Family Advocate investigation route concerning an affected minor/dependent child's welfare. It commenced 31 March 2005; s 19 was not excluded from the proclamation. Act 14/2021 s 9 later substitutes the whole of s 5 from 14 April 2023.

Act 1/2011 Schedule 1 item 1 replaces s 18(4) in full and s 18(5)(c) and (d); commencement was 1 April 2012. The audit distinguishes the Secretariat notification duty from SAPS's default duty to institute disciplinary proceedings (subject to a specific contrary direction). It also records that paragraph (d) was substituted as a whole, so text not reproduced in that replacement must not be presumed to survive. Act 14/2021 s 23(b) later replaces only s 18(4)(a), leaving s 18(4)(b) and s 18(5)(c)–(d) untouched by that amendment.

**Status:** source audit increment complete; A1/A2 remain open. No Lean code changed; no external statute has been formalised beyond the existing narrow DVA interfaces.


## A1/A2 — DVA section 20 and 2021 Schedule source increment (20 December 2026)

**DVA anchor:** s 20 and Schedule, as substituted/inserted by Act 14 of 2021 s 27.  
**Primary source:** Act 14 of 2021, GG 45824, printed folios 64 and 66; Proclamation R.117/2023, GG 48419.  
**Acceptance performed:** visually inspect the enacted Schedule page, identify all four amended external provisions, record the DVA dependency and commencement boundary, and compare the Schedule transcription against the working Act text.

The source audit `source/act14-2021-s20-schedule-audit.md` records the four rows: Criminal Procedure Act s 40(1)(q), Firearms Control Act Schedule 2 item 7(e), Protection from Harassment Act ss 1(2) and 10(5)(a), and Superior Courts Act s 47(1). The Schedule's amendments commenced on 14 April 2023 under Proclamation R.117/2023; they did not commence on assent/publication and are not covered by the s 6A exception. The special 28 January 2022 commencement of DVA s 19A is separate.

The Gazette page image confirms paragraph (q) in the Criminal Procedure Act row. The OCR layer's isolated “(g)” is not enacted text; the working consolidated Schedule already correctly identifies (q). The Protection from Harassment Act row's deletion of “or stalking” does not remove stalking from DVA harassment: Act 14 s 2 retains stalking within harassment while deleting the standalone definition/list item.

**Disposition:** this closes a bounded Schedule-source inspection and transcription check only. No external Act is being formalised. A1/A2 remain open for complete Act-wide redline, all amendment/commencement intervals, transitional/savings reconciliation and independent legal review. No Lean code or tests changed.


## A1/A2 — Act 14 of 2021 sections 3–8 primary-source tranche (20 December 2026)

**DVA anchors:** ss 2(c), 2A, 2B, 3, 3A, 4 and 4A.  
**Amending source:** Act 14 of 2021 ss 3–8, GG 45824, printed folios 18–26.  
**Acceptance performed:** reconcile each amendment's target and operative delta; inspect the corresponding official Gazette page images; compare the current working transcription and preserve statutory modality, conditions and exceptions.

The source audit `source/act14-2021-sections-3-to-8-amendment-audit.md` records the seven affected DVA provisions. Particular distinctions preserved include:
- the functionary regime under s 2A and residual adult reporting regime under s 2B;
- discretionary arrest under s 3(1) versus mandatory arrest under s 3(2), with different offence thresholds;
- the tightly conditioned evidence-gathering entry power in s 3A;
- the consent, best-interests and inability-to-consent routes for representative applications under s 4; and
- the joint-residence and personal-safety thresholds, execution powers, confidentiality and reporting duties under s 4A.

The Gazette images for printed folios 18, 20, 22, 24 and 26 were inspected. The working consolidated transcription contains the corresponding provisions and amendment annotations. This closes the targeted source collation/image check for this tranche only. It is not a line-by-line redline of the whole amending Act and does not establish that existing Lean predicates fully represent these rules.

**Disposition:** A1/A2 remain open. The provision-to-model audit, full Act-wide redline, historical version intervals and independent legal review remain outstanding. No Lean code or tests changed.

## A1/A2 — Act 14 of 2021 sections 9–18 primary-source tranche (20 December 2026)

**DVA anchors:** ss 5, 5A, 5B, 5C, 6, 6A, 7, 8, 9, 10, 11 and 12.  
**Amending source:** Act 14 of 2021 ss 9–18, GG 45824, printed folios 28–54.  
**Acceptance performed:** verify the enacted replacement/inserted text, preserve statutory thresholds and procedural branches, inspect Gazette page images, record commencement and supersession, and compare the target provisions with the working consolidated transcription.

Created source/act14-2021-sections-9-to-18-amendment-audit.md. The tranche covers the complete replacement of s 5; insertion of ss 5A–5C; replacement of s 6; insertion of s 6A; amendments to ss 7–12. Distinctions recorded include the conjunctive interim-order threshold; the two child-investigation routes; witness, ECSP and reciprocal-order procedures; differentiated final-order/non-appearance paths; revised protection-order conditions and address safeguards; breach-arrest harm threshold and assessment factors; the two weapon categories and their different custody outcomes; variation/set-aside requirements; publication controls; and jurisdiction without a minimum-period requirement.

**Commencement exception:** Act 14 s 12 inserts DVA s 6A, but Act s 6A is expressly excepted from Proclamation R.117/2023's 14 April 2023 commencement. The consolidated-source annotation states “to be proclaimed”; no later official commencement proclamation was located in the bounded search. Record U-055 and do not treat DVA s 6A as operative from 14 April 2023. This does not defer repository-capture duties under other commenced DVA provisions.

**Status:** targeted source tranche complete; A1/A2 remain open. No Lean code, tests or ontology changed. Remaining acceptance work includes full Act-wide paragraph redline, effective-date/transitional reconciliation, model coverage audit, and independent legal review.


**Act 14/2021 ss 19–26 source increment (20 Dec 2026):** Added `source/act14-2021-sections-19-to-26-amendment-audit.md`. The audit maps Act ss 19–26 to DVA ss 13, 15, 16, 17, 18, 18A, 18B, 19 and 19A, distinguishes the service/costs/offence/directive/regulation rules, and records the separate commencement of s 19A (28 Jan 2022) from ss 19–25 (14 Apr 2023). Act 15/2023's later s 17(1)(d) amendment and Act 1/2011's surviving s 18(4)(b), s 18(5)(c)–(d) wording are expressly cross-referenced. This is a targeted source audit, not a full redline. Targeted English Gazette page-image verification for printed folios 54, 56, 58, 60 and 62 is now complete; the Schedule audit separately covers printed folios 64 and 66. Remaining work is provision-level historical-interval/transitional analysis, savings analysis and source-to-model reconciliation. A blanket character-by-character/token-level redline is not authorised by the user's scope instruction and is not an active acceptance criterion. A1/A2 stay open; no B–E implementation authorised by this increment.


### A1/A2 — Act 14 of 2021 sections 19–28 source tranche (20 December 2026)

**DVA anchors:** ss 13, 15–20, 18A–18B, 19A; Act commencement under s 28. **Source:** Act 14 of 2021, GG 45824, printed folios 54–66; Proclamation R.117 of 2023, GG 48419. **Acceptance increment:** targeted provision-level delta and page-image check for Act ss 19–28, including exact commencement partition.

Created `source/act14-2021-sections-19-to-28-amendment-audit.md`. The audit records:
- s 13(1) service immediacy, shared-residence personal service and court-authorised alternative service;
- s 15's distinct discretionary and mandatory costs orders; s 16 appeal/review cross-reference; s 17 offence elements and differentiated penalties;
- s 18(1)–(2) prosecution constraints/policy and the limited substitution of s 18(4)(a), preserving the 2011 text in s 18(4)(b) and s 18(5)(c)–(d);
- inserted ss 18A–18B directive regimes and their distinct issuers, consultation, publication and parliamentary-submission requirements;
- substituted s 19 regulation-making powers; inserted s 19A deadlines, failure reports and late-submission non-invalidity clauses; substituted s 20 and the s 28 commencement rule.

The date partition is explicit: s 19A commenced on publication, 28 January 2022; Act ss 19–25 and 27 and the Schedule commenced 14 April 2023; s 6A remains excluded from that proclamation and without a verified commencement date (U-055). Act 14 does not amend DVA s 14 or s 18(4)(b), s 18(5)(c)–(d).

**Status remains Partial:** this tranche does not complete the Act-wide redline, all historical intervals, transitional/savings analysis, discrepancy closure or subsection-level Lean reconciliation. No Lean code, ontology or tests changed. No external statute was formalised.


## A1/A2 — DVA section 14 version-continuity audit (20 December 2026)

**DVA anchor:** s 14, “Legal representation”. **Acceptance criterion:** establish the original operative text, commencement date, whether any identified amending Act changes it, and whether the existing Lean representation matches the statutory modality.

Created `source/section-14-version-continuity-audit.md`. The original section 14 sentence in Act 116 of 1998 provides that any party to proceedings under the Act may be represented by a legal representative. The amendment targets recorded for Acts 55/2003, 31/2008, 1/2011, 14/2021 and 15/2023 do not include s 14. The bounded version interval is therefore recorded from 15 December 1999 to the present review date, subject to the still-open Act-wide source-corpus gate.

The existing `Section14RepresentationEntitlement` in `DomesticViolence/ProceedingsAndCosts.lean` correctly expresses the party condition without imposing a duty to retain counsel; `Verification.lean` contains a positive entitlement regression. No Lean code or tests changed. The absence of a non-party negative regression is recorded rather than concealed.

**Status:** bounded section 14 source-lineage increment complete; A1/A2 remain open. This does not close the full Act redline, historical interval model, transitional/savings review, complete test suite or independent legal review.


## A1/A2 — Section 1 Gazette transcription fidelity correction (20 December 2026)

**DVA anchor:** s 1(1)–(2). **Acceptance criterion:** compare the current section 1 transcription with the original Act Gazette and the complete Act 14/2021 s 2 replacement; correct demonstrable extraction/typing defects without silently rewriting enacted wording.

Created `source/section-1-gazette-transcription-corrections.md`. Restored the enacted “Act No.” form in all 19 statutory citations within s 1; retained “judgement” as the enacted spelling (confirmed on the Gazette image); corrected “Director—General” to “Director-General” and the capture cross-reference spacing to `section 6A(3)(i)`. The amendment annotations were kept distinct from enacted statutory text. All eight official Gazette pages containing Act 14 s 2 (printed pp. 4–18) were visually checked. This confirmed the relevant amendment markup, definition text, retained stalking reference within harassment, third-party actor conjunction, punctuation and weapon-definition structure; p. 14 confirms “judgement”.

**Status:** bounded transcription correction complete. The complete 52-term word-for-word redline, historical intervals and A5 model reconciliation remain open. Page-image inspection is complete for the three original Act s 1 pages and all eight Act 14 s 2 pages; the rest of the Act and amending instruments still require their own page-level verification. No Lean code or tests changed; no build/test result is claimed.


**Sections 7–12 lineage increment (20 Dec 2026):** Original DVA ss 7–12, GG 19537, printed folios 10–16, have been reconciled at subsection level against Act 14/2021 ss 13–18 and the 14 April 2023 commencement boundary. The audit distinguishes partial amendments from whole-section substitution: s 9 alone is wholly replaced; s 7, s 8, s 10, s 11 and s 12 retain the subsections not amended. Original folios 10, 12, 14 and 16 and Act 14 folios 44, 46, 48, 50, 52 and 54 were visually inspected. Two defects in the working transcription were corrected: the replaced s 9 heading is “Seizure of weapons”, and s 7(4A)(a) reads “specified magistrate’s court”. See `source/sections-7-to-12-historical-text-lineage-audit.md`. This is a targeted source-lineage and transcription increment, not an independent legal review. A1/A2 remain open for the whole Act, identified retained-text discrepancies, full historical intervals, transitional/savings treatment and discrepancy disposition.


**Sections 13–22 original-text and amendment-lineage increment (20 Dec 2026):** Added `source/sections-13-to-22-historical-text-lineage-audit.md`. Original Act 116/1998 ss 13–22, GG 19537, printed folios 16–20, were visually inspected and mapped against the identified amendments. The lineage distinguishes the 2011 whole-s 18(4) replacement and s 18(5)(c)–(d) replacements from Act 14/2021's narrower 2023 substitutions; it also preserves the separate 2024 s 17(1)(d) change, the s 19A publication commencement, original s 20's CPA amendment versus substituted DVA s 20/Schedule, and unchanged ss 14, 21 and 22 within the bounded amendment register. Corrected a missing space in s 18(4)(a) and the editorial operation label for s 18(5)(d). A1/A2 remain open for bounded later-amendment currency checks, resolution of identified transitional/savings questions, and independent legal review.


**A1/A2 visual-source verification increment (20 Dec 2026; DVA ss 4–6):** The previously open page-image check for the ss 4–6 tranche has been advanced. Original GG 19537 folios 8 and 10; Act 55/2003 GG 26206 folio 16 (s 19); and selected Act 14/2021 GG 45824 folios 22, 24, 28, 30, 32, 40 and 42 were visually inspected. The images confirm the original procedural text, the 2003 insertion of former s 5(1A), Act 14's whole-s 5 and whole-s 6 substitutions, and the separate s 6(1)/(1A) respondent non-appearance routes. No new transcription defect was identified. Detailed scope and image coverage qualification: `source/sections-4-to-6-historical-text-lineage-audit.md`. This closes only the targeted page-image check for the cited pages; A1/A2 remain open for specific unresolved amendment/version questions and legal disposition of identified transitional/savings issues.


**A1/A2 visual-source verification increment (20 Dec 2026; DVA ss 2–3):** Original Act 116/1998 GG 19537 printed folio 6 and Act 14/2021 GG 45824 printed folios 18, 20 and 22 were visually inspected. The images confirm original s 2 assistance/notice duties and the original single discretionary arrest power; Act 14 s 3 substitutes only s 2(c), Act 14 s 5 substitutes the whole of s 3, and Act 14 s 6 inserts s 3A. The distinct 14 April 2023 commencement boundary is unchanged. See `source/sections-2-and-3-historical-text-lineage-audit.md`. No new transcription defect was identified. This is targeted page-image verification, not an independent legal review; targeted checks may be added where a substantive discrepancy arises. A1/A2 remain open.


**A1 transcription correction — DVA s 3 (20 Dec 2026):** the Act 14/2021 GG 45824 printed p. 20 page image revealed two errors in the working text: s 3(2) reads “whom they”, not “who they”; and s 3(3)(c) is a separate paragraph after s 3(3)(b)(iii), whose ending is “if applicable; and”. Both have been corrected in `source/domestic-violence-act-116-of-1998.md` and documented in `source/sections-2-and-3-historical-text-lineage-audit.md`. These corrections do not close A1/A2; full retained-text redlines and all remaining source-page checks are still required.


### A5 — 52-term textual-use discovery inventory (20 December 2026)

**DVA anchor:** s 1(1), read against all operative sections and the Schedule. **Acceptance criterion:** locate candidate uses of every current defined-term label outside the definition section as the first stage of the full term-to-provision reconciliation.

Created `source/section-1-defined-term-textual-use-inventory.md`. It records literal phrase hits for all 52 current defined terms across the 3 April 2024 comparison text, grouped by DVA provision heading with hit counts. The method explicitly treats hits as candidates, not as legally operative uses: each must still be classified, located to subsection/paragraph, mapped to its Lean consumer and checked against authoritative source versions. The register records the comparison-text limitation and preserves the open A1/A2/A3 gates, U-053 and U-054.

This is a discovery increment only. It does not close the full A5 cross-reference reconciliation, incorporated-enactment versioning, historical-definition model, or independent review. No Lean code, exhaustive transcription exercise, or adjacent-statute model was added.


### A2 commencement-map increment — 20 December 2026

**New version-link increment (20 Dec 2026):** `dvaPrimaryAmendmentLinks` now contains 17 provision-level records: the six earlier amendment links plus Act 14/2021 ss 19–27 links for DVA ss 13, 15–20, 18A–18B, with s 17(1)(d) separately bounded from 14 April 2023 to its 3 April 2024 replacement. The s 19A insertion retains its 28 January 2022 publication commencement. Lean count, target, date and supersession assertions cover these additions. Source: `source/primary-act-amendment-chronology.md`. This remains a selected crosswalk; it is not a complete historical interval model for every paragraph or a savings analysis. **DVA anchor:** cross-cutting A2; Act 14 of 2021 ss 2–27 and corresponding DVA targets. **Acceptance criterion:** each operative amending section must carry its own commencement state, with special commencement and exceptions represented explicitly rather than inherited from the Act-wide event. `DomesticViolence/AmendmentChronology.lean` now records all 26 amending sections (2–27), aligned by a Lean equality assertion with the 26-section target map. Section 12 (inserting DVA s 6A) has no commencement date and remains proclamation-gated; section 26 (inserting DVA s 19A) commenced on publication, 28 January 2022; the other 24 sections commenced on 14 April 2023. Count, alignment and exceptional-date regressions are included in the module. Source audit: `source/primary-act-amendment-chronology.md`.

**Historical status (superseded 20 Dec 2026):** at the time of this entry A2 was partial. The complete documentary provision-version index and transition/savings disposition are now recorded in `source/dva-provision-version-interval-register.md`; see the A2 completion entry below. The 17-record Lean crosswalk remains a selected executable subset.


## A5 — Section 1 electronic communications service provider → s 5B cross-reference (20 December 2026)

Added Section5BProviderDefinitionLink and Section5BProviderDefinitionLinkedDirectionPermitted to require both the statutory s 1 provider qualification (qualifying service and ECA Chapter 3 licence or exemption) and the independent s 5B direction gateway. Regressions cover a licensed provider, absence of licence and exemption, and absence of the court's separate belief that the provider can furnish particulars. Source: source/section-1-electronic-service-provider-section-5b-link.md. Code commits fd704eb9d774e297aa27dc89eea8e1aaaeb0296c and eeb4f8220ba5df634411d1d673addb78fb5f1fdd; exact-head CI run 50564565908 was queued at record time. This closes only the provider-identity linkage tranche; it does not formalise the ECA, prove provider status in fact, or close A5. The complete 52-term use reconciliation, incorporated-definition version intervals, historical definitions and A1/A2/A3 source gates remain open.


**Sections 13–22 lineage register surfaced (20 Dec 2026):** `source/sections-13-to-22-historical-text-lineage-audit.md` now has an explicit progress-ledger entry. It records original folios 16–20, the identified amendment operations and effective boundaries, the staged s 18 amendment sequence, and bounded no-amendment findings for ss 14, 21 and 22. The original Gazette folios and identified Act 14 amendment pages are recorded as visually inspected. Two transcription/editorial defects are documented as corrected. This remains a provision/subsection lineage reconciliation, not a complete retained-text paragraph redline. **A1/A2 remain open** for exhaustive collation of retained text, full discrepancy disposition, and complete transitional/savings treatment.


**U-054 closure — Proclamation R.41 publication date (20 Dec 2026):** the official Gazette facsimile header and the South African Government notices archive both date Proclamation P 41 / GG 33448 to 2 August 2010. The conflicting 6 August citation survives in the Act landing page/Juta-rendered tables and is retained as provenance metadata, not treated as the best-supported date. The proclamation expressly sets commencement at 9 August 2010. U-054 is closed on this evidence; see `source/act31-2008-dva-court-definition-audit.md` and `docs/UNRESOLVED_ISSUES.md`. This closes only the metadata discrepancy, not A1/A2.

## A1/A2 source correction — section 5B(10)(b), 20 December 2026

A pinpoint transcription defect in the comparison text was corrected against Act 14 of 2021, GG 45824, printed p. 36 (PDF p. 18): “taken int consideration” now reads “taken into consideration”. Evidence and limits are recorded in `source/section-5b-transcription-correction.md`. This is one textual correction only; it does not satisfy the retained-text redline, complete source manifest, historical interval map or transitional-effects acceptance criteria. A1/A2 remain open.

**Sections 10–14 retained-text increment (20 Dec 2026):** collated s 10(3), s 11(1), s 12(3), s 13(2) and s 14 against original Act 116 of 1998, GG 19537, printed folios 16–18, and verified the specific amendment units in Act 14/2021 ss 16–19. No discrepancy was identified in these five retained blocks. See `source/sections-10-to-14-retained-text-collation.md`. This does not complete the full retained-text redline or establish Lean coverage; A1/A2 remain open.

**Section 6A status refresh (20 Dec 2026; U-055):** checked the Department of Justice 2025/2026 Annual Report (progress as at June 2026): IER Phase 2 development was reported finalised, but the administrator still had to be hired. This is not a presidential commencement proclamation. Proclamation R.117/2023 still expressly excepts s 6A from the 14 April 2023 commencement event, and no later commencement Gazette was located in the targeted review. Retain enacted-but-not-verified-as-commenced status and no effective date. See `source/section-6a-commencement-status-update-2026-12-20.md`; U-055 remains open.


**Sections 21–22 retained-text collation (20 Dec 2026):** `source/sections-21-to-22-retained-text-collation.md` compares both provisions against original GG 19537, printed folio 20. The s 21 repeal/savings text matches; its deeming rule is limited to applications, proceedings and interdicts under the listed repealed provisions. Corrected the s 22 heading in the working transcription from “Short title” to the Gazette's “Short title and commencement”; the operative sentence was already correct. No amendment to ss 21–22 was identified in the five-Act corpus. This is a bounded retained-text increment, not closure of A1/A2 or the full redline.


**F6 — exact-head Verification correction (20 December 2026):** executable inventory run [50572557584](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50572557584) failed after the aggregate Lean build had succeeded. The failure was three invalid proofs in the recently added section 20 Schedule interface regressions: one CPA negation proof treated a conjunction component as a function, and two PHA s 10(5)(a) proofs did not construct the full conjunctive premise. Corrected these proofs in code commit `0d0d776fb7f313c0209082942af8df413f59a0f1`. Exact-head workflow evidence is pending; F6 remains open until executable inventory succeeds. This correction does not change the Schedule predicates or close B9.


**A1/A2 — s 18(5)(d) Gazette substitution correction (20 Dec 2026):** checked Act 1/2011 Schedule 1 item 1(b) against the official Gazette page images, GG 34298 printed pp. 34 and 36. The Schedule substitutes paragraphs (c) and (d) of DVA s 18(5) with the replacement text; the replacement paragraph (d) contains only subparagraph (iii), the National Commissioner's six-monthly report on steps taken following Secretariat recommendations. The prior working transcription had incorrectly retained original subparagraphs (i) and (ii). Removed those two subparagraphs from `source/domestic-violence-act-116-of-1998.md` and corrected the Act 1/2011 amendment audit and s 13–22 lineage note. Full evidence: `source/section-18-5d-gazette-substitution-correction.md`. This closes the identified transcription discrepancy only; A1/A2 remain open for the remaining paragraph-level source/version reconciliation and legal disposition questions.


**A1/A2 — Act 14 s 2 official-copy/corrigendum check (20 Dec 2026):** checked the Justice Department- and Office of the Chief Justice-hosted copies of Act 14/2021 and the South African Government Act entry for an official corrigendum or later amendment correcting the known s 1 wording differences. None was located in this bounded search. The enacted Gazette text remains controlling; the Justice consolidation remains a comparison aid. The search scope, source links and discrepancy disposition are recorded in `source/act14-section-1-official-copy-corrigendum-check.md`, and the section 1 collation now reflects that result. This closes only the targeted erratum-search step. A1/A2 remain open: the full s 1 word-for-word redline, full retained-text reconciliation across the Act, complete paragraph-level historical intervals and legal disposition of pending-case questions are not complete. No Lean or CI result is claimed.


**A2 interval-register completion (20 Dec 2026):** added `source/dva-provision-version-interval-register.md`, which supersedes the selected 17-link list as the documentary source-of-truth inventory for DVA version coverage. It enumerates original, inserted, substituted and retained provision units across ss 1–22 and the Schedule; assigns half-open effective intervals; distinguishes the 2022 publication commencement of s 19A, the 2023 general commencement and s 6A exception, and the 2024 s 17(1)(d) substitution; and records every identified transition/saving disposition with legal questions reserved. A2 is marked complete as a source chronology/interval-index deliverable within the bounded five-Act corpus. This does not certify a universal Gazette search or resolve case-specific legal interpretation. A1 remains open because exact retained-text redlines and complete Gazette-page verification have not been performed.


**A1 — complete Act 14 s 2 page-image coverage (20 Dec 2026):** inspected the complete printed pp. 4–18 sequence of GG 45824 page images (PDF indices 1–8), plus printed p. 2 for the amendment-markup legend and arrangement of sections. Compared the page images with the current s 1 transcription and the discrepancy collation. The images confirm the 52 current definition identities, the retained use of “stalking” within harassment, and s 1(2)(a)–(c); no further s 1 transcription defect was found in this pass. Detailed coverage and limits are recorded in `source/section-1-statutory-text-collation.md`. This closes the Act 14 s 2 page-image inspection task, not the full word-for-word historical definition redline (including the original and 2008 “court” versions), the A5 term-to-use audit, or Act-wide A1. A1 remains open.


**Active-gate correction (20 Dec 2026):** A2's source chronology/interval index is complete within the bounded five-Act corpus. The active source blocker is now A1: full retained-text redline and complete source-page reconciliation. A3 (s 6A commencement evidence) and A5 (definition-to-use reconciliation) remain sequenced behind the fixed statutory text. The combined A1/A2 source-authority gate is not yet exited because A1 remains open.


**Checklist status reconciliation (20 Dec 2026):** older progress entries that say “A1/A2 remain open” or “A2 remains partial” are historical snapshots and are superseded for A2 source-index scope by the completion entry above. A2's documentary chronology/interval register is complete within the five identified amending Acts. A1 remains open. The phrase “accepted source-verification basis” has been corrected: existing audits are reusable evidence but do not waive complete retained-text reconciliation.


**A1 — retained-text collation for DVA ss 2, 7 and 8 (20 Dec 2026):** created source/sections-2-8-retained-text-collation.md. Compared original GG 19537 folios 6, 12 and 14 with the current working text for s 2(a)–(b), s 7(3), (4), (6)(a)–(b), and s 8(2)–(3); checked Act 14 ss 3, 13 and 14 to confirm the amendment boundaries. No discrepancy was identified in these seven retained units. This is a bounded increment only; the other retained text and the complete redline remain outstanding. A1 remains open.


**A1/A2 — retained-text collation for DVA s 18 (20 Dec 2026):** created source/section-18-retained-text-collation.md. Compared s 18(3), s 18(5)(a) and (b) against original GG 19537 printed folio 20, and checked the limited amendment operations in Act 1/2011 Schedule 1 items 1(a)–(b) and Act 14/2021 s 23. No discrepancy was identified in these three retained units. The whole s 18 lineage, including substituted s 18(4) and s 18(5)(c)–(d), remains separately documented. This is a bounded collation; A1 remains open.


**A1 — long-title and preamble retained-text collation (20 Dec 2026):** created `source/long-title-and-preamble-retained-text-collation.md`. Inspected the original Act Gazette page image (GG 19537, printed folio 2) and compared the long title, all three preamble recitals and enacting formula against the working transcription. No discrepancy was identified. The Gazette assent statement and markup legend were separately classified as source metadata. This closes only this front-matter tranche; the Act-wide retained-text redline and complete amendment-page verification remain open.


**A1/A2 — s 18(4)(b) exact-version collation (20 Dec 2026):** created `source/section-18-4b-version-collation.md`. Checked Act 1/2011 Schedule 1 item 1(a) against the surviving current s 18(4)(b) text and Act 14/2021 s 23(b)'s limited substitution of paragraph (a). Corrected the working transcription's over-broad annotations: the 2011 operation is attributed to s 18(4)(b), and the 2021 operation to s 18(4)(a). No operative-wording discrepancy was identified in paragraph (b). This resolves a version-label ambiguity; A1 remains open for the complete Act-wide redline.


**A1 — Act 31/2008 DVA s 1 amendment page-image check (20 Dec 2026):** inspected the DVA row in Schedule 1 item 1, GG 31579 printed p. 5 (PDF index 4). The image confirms the exact substitution of the “court” definition and no other DVA s 1 definition in that row. Proclamation R.41/2010 confirms commencement on 9 Aug 2010. Evidence: `source/section-1-statutory-text-collation.md` and `source/section-1-court-definition-exact-lineage.md`. This closes the 2008 DVA-row page-image task only; the 24-definition historical word-for-word redline remains open. A1 and the combined A1/A2 gate remain open.


**A1 Gazette page-image coverage register (20 Dec 2026):** created `source/a1-gazette-page-image-coverage-register.md`, separating actual documented page-image inspection from text-layer checks and token-level redline completion. Existing records cover the original Act's printed pp. 2–20, Act 55/2003 p. 16, Act 31/2008 p. 5, Act 1/2011 pp. 36 and 38, Act 14/2021 s 2 pp. 4–18, ss 3–8 pp. 18–26, selected pages in ss 9–18 and ss 19–28, and Act 15/2023 p. 22. The Act 14/2021 ss 9–18 audit does not evidence image inspection of pp. 30, 32, 34, 36 or 38; p. 36 has a text-layer correction only. The page register also makes clear that inspected pages have not all received a complete token-level redline. A1 remains open.


**A1 ss 5A–5C collation (20 Dec 2026):** completed page-image-to-working-text comparison for Act 14/2021 printed pp. 30, 32, 34, 36 and 38, covering the end of substituted s 5 and inserted ss 5A–5C. No new discrepancy was identified; p. 36 confirms the corrected “taken into consideration” wording. Evidence: `source/section-5a-5c-gazette-page-image-collation.md`. This is a bounded collation, not A1 closure.

**A1 page-image closure correction (20 Dec 2026):** supersedes the earlier note that Act 14/2021 pp. 30, 32, 34, 36 and 38 were outstanding. Those five pages have now been visually inspected from the official Gazette PDF; the complete pp. 28–54 sequence is image-covered. See source/a1-gazette-page-image-coverage-register.md and source/act14-2021-sections-9-to-18-amendment-audit.md. The corresponding s 5 continuation and ss 5A–5C were also compared with the working text in source/section-5a-5c-gazette-page-image-collation.md; no new discrepancy was found. The page-image subtask is closed within the identified Acts and Gazette pages. A1 remains open for proportionate historical-interval reconciliation, material discrepancy disposition and independent legal review. The user has expressly ruled out blanket character-by-character/token-level redline work; that is not an active task.


**A1 — exact section 4 collation (20 Dec 2026):** created `source/section-4-exact-gazette-collation.md`. Compared the complete original DVA s 4 on GG 19537 printed p. 8 with the full replacement enacted by Act 14/2021 s 7 on GG 45824 printed pp. 22–24, preserving omission/insertion markup and checking the current working transcription. The original page image and both amendment pages were visually inspected. No discrepancy was identified in the current s 4 text. This closes only the s 4 text tranche; s 4A, remaining amendment/retained fragments, the historical s 1 redline and independent legal review remain open. No Lean or tests changed.


**A1 — exact section 4A insertion collation (20 Dec 2026):** created `source/section-4a-exact-gazette-collation.md`. Collated the full twelve-subsection insertion enacted by Act 14/2021 s 8 against the official Gazette text and printed page images 24 and 26, including the subsection (6) page continuation. The current working transcription matches; no discrepancy was identified. Section 4A did not exist in the original 1998 Act, so no prior version is asserted. This closes the s 4A source-text tranche only; Act-wide retained/amended text reconciliation, remaining historical s 1 identities, model reconciliation and independent legal review remain open. No Lean or tests changed.


**A1 — section 6 exact Gazette collation (20 Dec 2026):** created `source/section-6-exact-gazette-collation.md` for the whole-section substitution made by Act 14/2021 s 11. Compared the complete replacement and amendment operations with the working transcription and inspected the official Gazette images for printed pp. 40 and 42. The unusual repeated inner paragraph labels in s 6(3)(b) are present in the Gazette and were preserved; no discrepancy was identified. This closes only the s 6 source-text tranche. A1 and independent South African legal review remain open. No Lean code or tests changed.



**A1 — DVA s 7 exact Gazette amendment collation (20 Dec 2026):** created `source/section-7-exact-gazette-collation.md`. Collated Act 14/2021 s 13's four operations affecting DVA s 7: substitution of subsections (1) and (2), insertion of new subsection (4A), substitution of subsection (5), and substitution of subsection (7). Inspected official Gazette page images printed pp. 44, 46 and 48 and compared the amended units with the current working transcription. No correction was required. Retained subsections (3), (4) and (6) are bounded but not certified by this pass. This closes the s 7 amendment tranche only; A1 and independent South African legal review remain open. No Lean code or tests changed.



**A1 — DVA s 8 exact Gazette amendment collation (20 Dec 2026):** created `source/section-8-exact-gazette-collation.md`. Collated Act 14/2021 s 14's substitution of s 8(1), subsections (4)–(5), and subsection (6) against the official Gazette text and the existing page-image coverage record for printed pp. 48–50. Corrected two transcription discrepancies: restored the full stop at s 8(5)(d) and removed the extraneous word “criminal” from s 8(6), which reads “lay a charge”. Subsections (2)–(3) remain bounded unamended text. This closes only the s 8 amendment tranche; A1 and independent South African legal review remain open. No Lean code or tests changed.

**A1 — DVA s 9 exact Gazette collation (20 Dec 2026):** created `source/section-9-exact-gazette-collation.md` for Act 14/2021 s 15's whole-section substitution. Checked the complete operative section against the official Gazette text layer at printed pp. 50 and 52 and the current transcription. No discrepancy was found. The official PDF text layer was checked. The s 9(2) text-layer duplication “must be be kept” remains unresolved against the printed image because the screenshot endpoint was inaccessible; no fresh image inspection is claimed. The collation records the separate custody paths for the two DVA-defined weapon categories, the three forfeiture grounds, the post-final-order notification and firearm-fitness duties, and the Firearms Control Act s 102 dependency boundary. This closes only the bounded s 9 source-text tranche; A1 and independent South African legal review remain open. No Lean code or tests changed.

**A1 — DVA s 10 exact Gazette collation (20 Dec 2026):** created `source/section-10-exact-gazette-collation.md` for Act 14/2021 s 16's substitutions of subsections 10(1) and (2). Checked both substituted subsections against the official Gazette text layer at printed p. 52 and the current transcription; no discrepancy was found. Explicitly retained subsection 10(3) as outside the amendment operation. The collation records the 10-day opposition period, service trigger, notice recipients, court criteria and complainant-voluntariness proviso. The PDF screenshot endpoint was inaccessible, so no fresh page-image inspection is claimed. A1 and independent South African legal review remain open. No Lean code or tests changed.

**A1 — DVA s 11(2) exact Gazette collation (20 Dec 2026):** created `source/section-11-exact-gazette-collation.md` for Act 14/2021 s 17. Reconciled both substituted paragraphs with the working text, including the identity-publication prohibition, the court's interests-of-justice direction, deletion of “further”, the “shall” to “may” changes, and the bona fide law-report proviso. Section 11(1) remains unamended. Existing page-image coverage records printed p. 52 as inspected; no fresh image inspection is claimed. No correction was required. This is a bounded amendment-text collation, not the complete retained-text redline; A1 and independent South African legal review remain open.

**A1 — DVA s 12 exact Gazette collation (20 Dec 2026):** created `source/section-12-exact-gazette-collation.md` for Act 14/2021 s 18. Reconciled substituted subsections 12(1)–(2) against the official Gazette text and working transcription. Recorded the complainant/respondent residence, study, business and employment connections; the separate cause-of-action connection; and the express no-minimum-period rule limited to paragraphs (a) and (b). Subsection 12(3), Republic-wide enforceability, remains retained. Existing page-image coverage records printed p. 54 as inspected; no fresh image inspection is claimed. No correction was required. This is a bounded amendment collation, not full retained-text redline; A1 and independent South African legal review remain open.

**A1 — DVA s 13(1) exact Gazette collation (20 Dec 2026):** created `source/section-13-exact-gazette-collation.md` for Act 14/2021 s 19. Reconciled the full substituted subsection against the official Gazette text and current transcription. Recorded the “forthwith” to “immediately” change, removal of the former general “or as the court may direct” clause, the clerk/sheriff/peace-officer service-agent list, shared-residence personal hand-service rules, and the distinct conditional judicial alternative in paragraph (c). Subsection 13(2), State assistance with service fees, remains retained. Existing page-image coverage records printed p. 54 as inspected; no fresh image inspection is claimed. No correction was required. This is a bounded amendment collation, not full retained-text redline; A1 and independent South African legal review remain open.

**A1 — DVA s 15 exact Gazette collation (20 Dec 2026):** created `source/section-15-exact-gazette-collation.md` for Act 14/2021 s 20's whole-section substitution. Reconciled the new heading, deletion of “only” from subsection (1), retained conduct-based threshold, and mandatory subsection (2) costs order following a final protection order under s 6. Checked all four enumerated service/information/electronic-communication cost categories and their s 5B cross-references. The mandatory subsection (2) rule is distinguished from subsection (1)'s discretionary rule. Existing page-image coverage records printed p. 54 as inspected; no fresh image inspection is claimed. No correction was required. This is a bounded whole-section collation, not a full retained-text redline; A1 and independent South African legal review remain open.

**A1 — DVA s 16 exact Gazette collation (20 Dec 2026):** created `source/section-16-exact-gazette-collation.md` for Act 14/2021 s 21's whole-section substitution. Reconciled the replacement of the Supreme Court Act, 1959 reference with the Superior Courts Act, 2013. Corrected the working transcription to include “(Act 32 of 1944)” and “Act No. 10 of 2013”. Recorded that the official consolidated PDF omits the Magistrates’ Courts Act parenthetical included in the enacted amendment; the transcription follows the amending Act. Existing page-image coverage records printed p. 54 as inspected; no fresh image inspection is claimed. This is a bounded collation, not a full retained-text redline; A1 and independent South African legal review remain open.

**A1 — DVA s 17 exact Gazette collation (20 Dec 2026):** created `source/section-17-exact-gazette-collation.md` for Act 14/2021 s 22's whole-section substitution, preserving the subsequent Act 15/2023 s 19 amendment to subsection (1)(d) as a separate temporal overlay. Reconciled the four subsection (1) offence routes and penalty bands, the distinct offences and penalties in subsections (2)–(4), and the different consequences for service providers and employees under subsection (3). Confirmed the 2023 replacement of paragraph (1)(d) adds declarations relating to applications under the Act while retaining the affidavit route. Existing page-image coverage records Act 14 printed p. 56 and Act 15 printed p. 22 as inspected; no fresh image inspection is claimed. No transcription correction was required. This is a bounded collation, not a complete retained-text redline; A1 and independent South African legal review remain open.


**A1 — DVA s 18 exact Gazette collation (20 Dec 2026):** created `source/section-18-exact-gazette-collation.md` for Act 14/2021 s 23(a) and (b), affecting subsections 18(1), (2) and (4)(a), with the earlier Act 1/2011 amendment history for subsection (4) and subsection (5)(c)–(d). Reconciled the expanded prosecutorial authorisation scope, “shall” to “may”, Minister wording, Secretariat statutory basis, and “forthwith” to “immediately”. Subsection (3), subsection (4)(b) and subsection (5) are not amended by Act 14 s 23. The enacted 2011 replacement of subsection (5)(d) contains subparagraph (iii) only; a later Acts Online display containing (i)–(iii) is recorded as a publication/display variance. No correction was required in the bounded 2021 units. Existing Gazette locators are used; no fresh page-image inspection is claimed. This is a bounded amendment collation, not complete retained-text redline; A1 and independent South African legal review remain open.


**A1 — DVA ss 18A–18B insertion collation (20 Dec 2026):** created `source/sections-18a-18b-exact-gazette-collation.md` for Act 14/2021 s 24. Collated the clerk-of-court directive framework and the cross-departmental directives, including consultations, Gazette publication, eight mandatory subject areas, disciplinary safeguards and parliamentary submission. Corrected s 18B(2)(e) from “South African Police Services” to the enacted “South African Police Service”. Recorded that ss 18A–18B commenced 14 April 2023, while s 19A commenced on publication, 28 January 2022, and separately set the 12-month submission/reporting framework. Existing Gazette text locators are used; no fresh page-image inspection is claimed. This is a bounded insertion collation, not closure of A1; independent South African legal review remains outstanding.


**A1 — DVA ss 19 and 19A exact Gazette collation (20 Dec 2026):** created `source/sections-19-19a-exact-gazette-collation.md` for Act 14/2021 ss 25–26. Reconciled the full s 19 replacement and new s 19A insertion against the official Gazette text layer and current transcription. Section 19's new regulation subjects include State financial assistance for service fees and witnesses, and legal aid at State expense in appropriate cases; the parliamentary pre-publication control remains, the finance-consultation portfolio reference is updated, and the offence formulation changes from “shall”/“be liable” to “is”/“is liable”. Section 19A establishes the 12-month submission, failure-reporting and late-validity framework for directives and regulations. No transcription correction was required. The commencement split is recorded: s 19A commenced 28 January 2022 on publication; s 19 commenced 14 April 2023 under Proclamation R.117. Gazette folios 60–62 are text locators; no fresh page-image inspection is claimed. No Lean code, ontology or tests changed. This closes only the bounded s 19/s 19A source-text tranche; A1 remains open and independent South African legal review remains required.


**A1 — DVA section 20 and Schedule exact Gazette collation (20 Dec 2026):** created `source/section-20-schedule-exact-gazette-collation.md` for Act 14/2021 s 27. Collated the section 20 substitution and five Schedule amendment units across four statutes: Criminal Procedure Act s 40(1)(q); Firearms Control Act Schedule 2 Item 7(e); Protection from Harassment Act ss 1(2) and 10(5)(a); and Superior Courts Act s 47(1). The current DVA transcription matches the enacted substantive wording in all five units; no operative wording correction was required. Corrected the Schedule's malformed, truncated and duplicated column heading as a structural transcription defect. Section 27 and the Schedule commenced 14 April 2023 under Proclamation R.117. Gazette folios 64–66 are text locators; no fresh page-image inspection is claimed. Full current texts and subsequent amendment histories of the external Acts are not certified by this DVA collation. No Lean code, ontology or tests changed. A1 remains open and independent South African legal review remains required.


**A1 section 1 exact-collation increment (20 Dec 2026):** added `source/section-1-omitted-arm-dangerous-weapon-stalking-exact-collation.md` for the original “arm”, “dangerous weapon” and “stalking” definitions. The 2021 amendment's express omission markup was reconciled with the current text; the distinct new “weapon” definition and continued inclusion of stalking conduct within harassment are recorded to avoid treating either change as a mere terminology deletion. No transcription correction was required. The 24-identity historical-definition collation count is now 17 complete, seven outstanding. This is a bounded source-text tranche only; A1 and independent South African legal review remain open.


**A1 section 1 exact-collation increment (20 Dec 2026):** added `source/section-1-domestic-relationship-domestic-violence-exact-collation.md` for the original “domestic relationship” and “domestic violence” definitions. Reconciled original wording, Act 14/2021 s 2 amendment operations and the current transcription. Documented the new close-relationship qualification, removal of “recently”, expanded domestic-violence forms and entry routes, revised harm threshold, and the distinct retention of stalking conduct in harassment. No transcription correction was required. The original-definition exact-collation count is now 19/24, with five remaining: emergency monetary relief; emotional, verbal and psychological abuse; harassment; intimidation; physical abuse. A1 and independent South African legal review remain open.


**A1 section 1 exact-collation increment (20 Dec 2026):** added `source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md` for the original “emergency monetary relief” and “emotional, verbal and psychological abuse” definitions. Recorded the expanded timing and compensation categories, new maintenance limb, changed pattern/repetition requirements, express mental/psychological harm condition and added conduct examples. Current transcription matches the enacted wording; no correction was required. The original-definition exact-collation count is now 21/24, with three remaining: harassment, intimidation and physical abuse. A1 and independent South African legal review remain open.


**A1 — section 1 historical definition collation (20 Dec 2026):** **24/24 original defined-term identities collated.** Added source/section-1-harassment-intimidation-physical-abuse-exact-collation.md for the final three identities. The collation reconciles original wording, Act 14/2021 s 2 amendment markup and the current transcription; no correction was required. Original Gazette printed pp. 4 and 6 and Act 14 printed pp. 10 and 14 images were inspected; Act 14 printed p. 12 was text-layer checked, with no fresh image-inspection claim. The historical-definition subtask is closed. A1 itself remains OPEN for the Act-wide retained-text reconciliation, complete discrepancy disposition and independent South African legal review. No Lean source or tests changed.


**A1 — s 9(2) Gazette discrepancy resolved (20 Dec 2026):** inspected the official Act 14/2021 image at GG 45824 printed p. 50. The printed text has a single “be” (“must be kept”); the PDF text-layer duplication is an extraction artefact. The current transcription is correct. See source/section-9-exact-gazette-collation.md. This closes only that discrepancy; Act-wide discrepancy disposition and retained-text reconciliation remain open.


**A1 — new section 1 definitions exact-text tranche (22 Dec 2026):** completed exact Gazette-to-transcription collation for the first seven new 2021 definitions: capture, care giver, child, close relationship, coercive behaviour, communication and controlling behaviour. All match; no transcription correction was required. Added source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md. New-definition coverage: **7/31**. Historical original-definition identity collation remains **24/24**. Existing Gazette page-image register is relied upon; no fresh visual inspection claimed. Remaining new definitions, complete current s 1(2) token-level check, Act-wide retained-text redline, discrepancy disposition and independent South African legal review remain outstanding.


**A1 — further new section 1 definition collation (22 Dec 2026):** added exact-text record for five further new definitions: disclose by means of an electronic communications service, Director-General, disability, electronic communication and electronic communications identity number. All five match the enacted Gazette text in the current transcription; no correction was required. New-definition dedicated exact-text coverage is now **12/31**; historical original-definition collation remains **24/24**. Existing page-image register is relied upon; no fresh visual inspection claimed. Nineteen new definitions and remaining A1 gates remain open.


**A1 — section 1 new-definition tranche (22 Dec 2026):** added `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md`. Five further definitions inserted by Act 14/2021 s 2 were compared with the enacted Gazette wording and current transcription: educator, elder abuse, electronic communications network, electronic communications service and electronic communications service provider. All five match; no correction was required. Existing Act 14 s 2 page-image register coverage for printed pp. 4–18 is relied upon; this pass makes no fresh visual-inspection claim. Dedicated new-definition exact-text collation coverage is now **17/31**, leaving 14. Historical original-definition identity collation remains **24/24**. The remaining new definitions, current s 1(2) token-level verification, Act-wide retained-text redline, discrepancy disposition and independent South African legal review remain open. No Lean code or tests changed.


**A1 — section 1 new-definition tranche (22 Dec 2026):** added `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`. Five definitions inserted by Act 14/2021 s 2 were compared with the enacted Gazette wording and current transcription: “expose a child to domestic violence”, “functionary”, “health care personnel”, “integrated electronic repository” and “medical practitioner”. All five match; no correction was required. Existing Act 14 s 2 page-image register coverage for printed pp. 4–18 is relied upon; this pass makes no fresh visual-inspection claim. Dedicated new-definition exact-text collation coverage is now **22/31**, leaving nine. Historical original-definition identity collation remains **24/24**. The remaining new definitions, current s 1(2) token-level verification, Act-wide retained-text redline, discrepancy disposition and independent South African legal review remain open. No Lean code or tests changed.


**A1 — section 1 new-definition tranche (22 Dec 2026):** added `source/section-1-new-definitions-minister-through-sexual-harassment-exact-collation.md`. Five definitions inserted by Act 14/2021 s 2 were compared with enacted Gazette wording and current transcription: “Minister”, “official in the employ of a public health establishment”, “related person”, “related person abuse” and “sexual harassment”. All five match; no correction was required. Existing Act 14 s 2 page-image register coverage for printed pp. 4–18 is relied upon; no fresh visual-inspection claim is made. Dedicated new-definition exact-text collation coverage is now **27/31**, leaving four. Historical original-definition identity collation remains **24/24**. Current s 1(1) token-level verification, s 1(2) comparison, Act-wide retained-text redline, discrepancy disposition and independent South African legal review remain open. No Lean code or tests changed.


**A1 — section 1 new-definition collation records completed (22 Dec 2026):** added `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`. Four final definitions inserted by Act 14/2021 s 2 were compared with enacted Gazette wording and current transcription: “social worker”, “spiritual abuse”, “third party actor” and “weapon”. All four match; no correction was required. Existing page-image register coverage for Act 14 s 2 printed pp. 4–18 is relied upon; no fresh visual-inspection claim is made. Dedicated exact-text collation coverage for new defined-term identities is now **31/31**; historical original identities remain **24/24**. This closes the dedicated definition-record coverage subtask, not the full token-level verification of current s 1(1), s 1(2), the Act-wide retained-text redline, discrepancy disposition or independent South African legal review. A1 remains OPEN. No Lean code or tests changed.


## Section 1 status correction — 22 December 2026

The following source-text subtasks are complete and must not be repeated: (i) historical collation of all 24 original definition identities; (ii) dedicated exact-text collation of all 31 definitions inserted in 2021; and (iii) exact Gazette collation of s 1(2)(a)–(c), recorded in `source/section-1-this-act-and-subsection-2-exact-collation.md`. The s 1(2)(a)–(b) Protection from Harassment Act gateway and concurrent-application interface, including positive/negative regression cases, is already recorded in `source/section-1-third-party-remedy-and-concurrent-application.md`; paragraph (c) attribution is also recorded there and in the model impact audit.

The next A1 section 1 task is the integrated current s 1(1) reconciliation and its incorporation into the Act-wide retained-text redline, followed by disposition of identified source/consolidation variances. The 52-definition source-to-model semantic and cross-reference audit remains A5 work. **A1 remains OPEN**; this note closes no broader gate and does not replace independent South African legal review.


### A5 — Section 5 and section 6 service-actor consumer links (22 December 2026)

**DVA anchors:** s 1(1) definitions of “clerk of the court”, “sheriff” and “peace officer”; ss 5(3)(a) and 6(5); s 13(1)(a) general service requirements. **Acceptance criterion:** connect the actor selected for each actual service event to the incorporated section 1 qualification, preserve the peace-officer identification condition, and ensure final-order administration cannot pass without the authorised-actor condition.

Implemented DvaServiceActorDefinitionLink and the section 5 and section 6 consumer links in DomesticViolence/WholeAct.lean. Section 5 links the typed respondent-service event to the interim service packet. Section 6 represents respondent and complainant service events separately, with a qualification link for each. Both consume the common section 13 service conditions. Section6FinalOrderAdministrationCompliant now includes the previously omitted servedByClerkSheriffOrIdentifiedPeaceOfficer condition.

Regressions reject an unappointed sheriff and a peace officer not identified by the court; projection tests preserve actor qualification on the s 5/s 6 paths; a section 6 negative case proves the administration predicate fails when the authorised-actor condition is absent.

**Verification:** code commit fabf7cbbc623cb5597c67b7ace2f31667f456106; Lean CI run [51036752145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51036752145) completed successfully on the exact code commit. Build, proof-hole scan, whitespace check, Lake resolution and executable model inventory all passed.

**Boundary:** this closes only the model connection for the section 5(3)(a) and section 6(5) service events. The section 13 source rule and the section 1 incorporated external qualification rules remain bounded external evidence inputs. This does not close the full A5 use reconciliation, E2 currency, A1 source reconciliation, A3 section 6A commencement evidence or independent legal review.


### A5 — Section 3 peace-officer consumer links (22 December 2026)

**DVA anchors:** s 1(1) definition of “peace officer”; s 3(1)–(3). **Acceptance criterion:** connect the person exercising each statutory arrest/assistance route to the incorporated peace-officer qualification without conflating the discretionary and mandatory arrest thresholds or broadening the non-SAPS assistance duty.

Implemented Section3ArrestDefinitionLink and Section3AssistanceDefinitionLink in DomesticViolence/WholeAct.lean. Separate linked predicates preserve s 3(1)'s discretionary reasonable-suspicion route and s 3(2)'s mandatory reasonable-belief route. The s 3(3) link consumes the existing responding non-SAPS assistance predicate. Each link explicitly records that the qualified person is the same peace officer represented by the operative facts.

Verification adds qualification projections for both arrest routes and the assistance duty, plus negative cases rejecting an unqualified peace officer. No external Criminal Procedure Act rules are imported; its s 1 qualification remains an evidenced input.

**Code commit:** f1cbed0ae4274b75d3ecf99638adf85d371f1a98. Initial CI run 51037183834 failed at executable inventory because a duplicated documentation-comment opener caused an unterminated comment in WholeAct.lean. The duplicate was removed in commit 477a4bde49641df934e74ec792cfab76c4f1e171. Exact-head CI then passed in run [51037319113](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51037319113) on that fix commit; build, proof-hole scan, whitespace, Lake resolution and executable model inventory all passed.

**Boundary:** this closes only the section 3 peace-officer consumer links. A5 remains partial; remaining defined-term uses, external-version intervals, A1 source reconciliation, A3 commencement evidence and independent legal review remain open.
**A5 bounded consumer-link increment — DVA s 6(6)(a), 22 December 2026:** connected the s 1 appointed clerk/assistant-clerk qualification to the clerk's immediate forwarding of the certified final order and original warrant to the complainant's chosen police station. Section6ClerkForwardingDefinitionLink in WholeAct.lean requires the same qualified clerk to perform the forwarding once a final order issues; Verification.lean contains qualification/forwarding projections and an unqualified-person negative regression. This does not conflate forwarding with service on either party and does not formalise s 6(6)(b) repository capture or imply commencement of s 6A. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. A5 remains partial.


### A5 — Section 18A(2) Ministerial submission actor

Section 18A(2) now has a distinct Ministerial actor link: the section 1 Minister qualification and same-submitter correspondence are required when the R.3282 effect gate is satisfied. The effect gate separately requires that submission occurred before effect and that it was made by the Minister. Negative regressions reject a generic/non-Minister submission and an unqualified submitting office-holder.

**Still open:** obtain authoritative parliamentary tabling/submission evidence and determine the actual submission date. Separately reconcile the s 19A(1)(a) 12-month deadline and s 19A(1)(b) reporting consequence. No claim is made that R.3282 has an evidenced effective date.


### A5 — Section 19A(1)(b) Justice Director-General reporting actor

**DVA anchors:** s 1(1) “Director-General”; ss 18A and 19A(1)(b). `Section19A18AReportingDefinitionLink` in `DomesticViolence/Sanctions.lean` connects the Justice Director-General responsible for s 18A directives to the statutory s 1 office qualification, with explicit same-person correspondence. The conditional report-of-failure-and-reasons duty remains triggered only by failure to submit within 12 months. Regressions cover the source-anchored dates, the six directive-reporting offices, the s 18A office allocation, the identity projection and rejection of an unqualified actor.

The s 19A(1)(a) deadline is 25 January 2023. The statutory reporting formulation is before the end of February 2023; 28 February in the calendar model is a boundary marker, not a claim that a report delivered at any time on that date necessarily meets the literal wording. Late submission/issuance validity remains distinct from the earlier reporting obligation.

**Still open:** primary evidence of the Justice DG's timely submission or, if late, the initial failure report and reasons, plus any subsequent intervals determined by Parliament and reports due at those intervals. No breach is inferred from absence in the bounded search. C6 remains open.


### A5 — Section 19A continuing reports and parliamentary record search

Section19A18AReportingDefinitionLinkedCompliant now consumes both the initial failure-report condition and the continuing-report condition. Where Parliament has determined intervals, the linked section 18A Justice Director-General route requires reports at those intervals. Regressions reject a case in which the initial report exists but a later report is absent after an interval has been determined.

The bounded public-source search is recorded in source/section-19a-parliamentary-record-search-2026-12-22.md. It confirms the official R. 3282 publication but did not locate the primary parliamentary submission record/date, an initial failure report, or any Parliament-determined later reporting intervals. Absence from the searched/indexed material is not proof of non-existence or breach. Section 18A(2) and section 19A(1)(a) remain separate requirements. C6 remains open.






### A5 — Sections 2A and 2B defined report-recipient qualification links

**DVA anchors:** s 1(1) “social worker” and “member of the South African Police Service”; ss 2A(2)(a)(ii), 2B(1) and 2B(2)(c). Sections 2A and 2B were inserted by Act 14 of 2021 s 4, GG 45824 printed pp. 18 and 20, effective 14 April 2023. The section 1 definition sequence was substituted by Act 14 s 2.

`Section2AReportFacts` retains a single individual recipient and identity; `ReportRecipientDefinitionLink` requires the matching social-worker or SAPS-member qualification. Section 2B is explicitly two-stage: `Section2BInitialRecipient` distinguishes a social worker from the South African Police Service as an institution under s 2B(1); only the social-worker branch requires an individual DVA qualification and identity. `Section2BReportFacts` separately records the prescribed-submission recipient under s 2B(2)(c), which uses the social-worker/SAPS-member qualification link. The initial and prescribed-submission identities are not required to be the same.

Regressions cover Section 2A social-worker/SAPS-member recipients; the Section 2B initial social-worker and SAPS-institution branches; prescribed-submission social-worker/SAPS-member branches; unqualified status; wrong qualification constructor; identity mismatch and missing identity; and a combined positive case using the SAPS institution initially and a distinct identified SAPS member for prescribed submission. Exact-head Lean CI passed in [run 51331990804](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51331990804) for code head `44b9584bb5ebcec1e9c5b40e8c02f92ec238a1db`.

This closes the Section 2A individual recipient link and both Section 2B recipient stages only. Identity tokens are model-level correlation values, not real-world authentication; actual registration/membership evidence, prescribed report schemas, risk-assessment methodology and operational reporting details remain external.
### A5 — Section 5(1A)(b) designated social-worker definition-use link

**DVA anchors:** s 1(1) “social worker”; s 5(1A)(b), as substituted by Act 14 of 2021 ss 2 and 9, GG 45824, effective 14 April 2023 under Proclamation R.117/2023. The s 5(1A) amendment operation is recorded in `source/section-5-1a-exact-gazette-collation.md`; the s 1 “social worker” definition is collated in `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`.

`Section5DesignatedSocialWorkerInvestigationFacts` separately records the Children's Act s 47 designation and the selected social worker identity. `Section5DesignatedSocialWorkerDefinitionLink` connects that same person to `SocialWorkerQualification` / `IsDvaSocialWorker`, requiring registration under s 17 of the Social Service Professions Act. The two statutory gates are cumulative, not interchangeable. The investigation remains discretionary and conditional on circumstances permitting it and the child appearing to need care and protection.

Regressions cover a qualified and designated same-identity worker, unregistered worker, missing Children's Act designation, identity substitution, and the no-investigation discretionary boundary. Exact-head Lean CI passed in [run 51325640047](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51325640047) for code head `c444f05014d438bffb0cf5fb6b166ba4fb8b67f1`, including the full build and executable model inventory.

This closes the s 5(1A)(b) social-worker actor link only. The separate s 2A/s 2B social-worker recipient uses are now covered by the shared recipient-definition link recorded above. No general Children's Act or Social Service Professions Act model is introduced; actual appointment/designation and registration remain evidence inputs.

### A5 — Section 7(2)(a)(ii) peace-officer accompaniment definition-use link

**DVA anchors:** s 1(1) “peace officer”; s 7(2)(a)(ii), as substituted by Act 14 of 2021 s 13(a), GG 45824, printed pp. 44–48; effective 14 April 2023 under Proclamation R.117/2023. The exact amendment operation is recorded in `source/section-7-exact-gazette-collation.md`.

`Section7PeaceOfficerAccompanimentFacts` represents the court's discretionary order condition. It preserves the overarching reasonable-necessity threshold, specified-place requirement and personal-property-collection purpose. `Section7PeaceOfficerDefinitionLink` connects the officer named by the condition to `PeaceOfficerQualification` / `IsDvaPeaceOfficer` and requires same-identity correspondence only where the condition is imposed.

Regressions cover the qualified same-identity route, unqualified actor, identity mismatch, the no-condition discretionary boundary and an incomplete order condition. Exact-head Lean CI passed in [run 51324490475](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51324490475) for code head `952caa87528bda1cfeda626f53e53de523b2ddc5`, including the full build and executable model inventory.

This closes the section 1 actor-definition link for s 7(2)(a)(ii) only. Actual performance of an accompaniment order is not modelled by this A5 link. The separate s 18B(2)(d)–(e) references remain a directive-subject/evidence boundary; do not infer the content of unavailable directives. A5 remains partial.


### A5 — Section 8(6) warrant-recipient SAPS-member definition-use link

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 8(6), substituted by Act 14 of 2021 s 14(c), GG 45824, printed pp. 48–50; effective 14 April 2023 under Proclamation R.117/2023.

`Section8ComplainantInformationFacts` now carries an optional identity for the SAPS member to whom the warrant is handed. `Section8SAPSMemberDefinitionLink` joins that handover event to `SAPSMemberQualification` / `IsDvaSAPSMember` and requires the qualification identity to match the handover identity. The gate activates on the warrant-handover event, not on whether a simultaneous charge is applicable; the underlying information duty remains conditional on charge applicability.

Regressions cover a qualified same-identity member, an unqualified actor, identity substitution, missing identity and the no-handover boundary. Exact-head Lean CI passed in [run 51328278670](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51328278670) for code head `7bc156a96a2e4e876d9d879b903f2c2e7435893c`, including the full aggregate build and executable model inventory.

This closes the s 8(6) warrant-recipient actor link only. It does not close the separate SAPS-member roles in s 8(4)–(5), s 9 and other provisions, nor prove actual membership or identity. A5 remains partial.


### A5 — Section 9(1) SAPS-member seizure-actor definition-use link

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 9(1), whole-section substitution by Act 14 of 2021 s 15, GG 45824 printed pp. 50 and 52; effective 14 April 2023 under Proclamation R.117/2023.

`Section9SeizureGrounds` now records the identity of the SAPS member named to perform the seizure. `Section9SAPSMemberDefinitionLink` connects the ordered seizure to `SAPSMemberQualification` / `IsDvaSAPSMember` and requires the qualification identity to match the same member. The qualification gate activates only when a SAPS seizure order is made. The existing mandatory order, two alternative evidentiary grounds and override of employment-related possession requirements remain intact.

Regressions cover qualified same-identity member, unqualified person, identity mismatch, missing identity and no-order boundary. Exact-head Lean CI passed in [run 51330103939](https://github.com/zharia/legal-za-domestic-violence-act) for code head `49f5f2fe73b40e25e5ed991f8a5ae2be87cbc134`, including the full build and executable model inventory.

**Boundary:** identity is a model token, not actual membership evidence. Firearm/other-weapon custody, clerk referral and discretionary forfeiture remain separate post-seizure rules. Other SAPS-member consumers in s 3A, s 4A, s 8(4)–(5), s 18 and s 18B remain open for their own dispositions.



### A5 — Sections 8(4)–(5) SAPS-member breach-response actor definition-use link

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 8(4)–(5), as substituted by Act 14 of 2021 s 14(b), GG 45824 printed pp. 48–50; effective 14 April 2023 under Proclamation R.117/2023.

`Section8BreachAssessmentFacts` now carries the identity of the member who performs the breach assessment and response. `Section8BreachSAPSMemberDefinitionLink` connects that actor to `SAPSMemberQualification` / `IsDvaSAPSMember` and requires the same identity when the prescribed breach affidavit is presented. It retains the mutually exclusive arrest and written-notice branches and all four risk/seriousness/time/prior-harm factors.

Regressions cover the arrest branch, insufficient-grounds notice branch, unqualified actor, identity mismatch, missing identity and no-affidavit boundary. Exact-head Lean CI passed in [run 51332388061](https://github.com/zharia/legal-za-domestic-violence-act) for code head `dca0bb98630cec1df5560e2450b1f63f8914d97d`.

**Boundary:** the link does not prove actual membership or identity. The s 8(6) warrant-handover duty remains a separate actor/event link.

### A5 — Sections 4A(6)–(7) SAPS-member monitoring actor definition-use link

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 4A(6)–(7), inserted by Act 14 of 2021 s 8, GG 45824 printed pp. 38–42; effective 14 April 2023 under Proclamation R.117/2023.

`Section4AMonitoringTerms` now carries the member identity. `Section4ASAPSMemberDefinitionLink` requires a qualified SAPS member and matching identity, retaining the station-commander relationship, monitoring period/conditions, selected contact/visit/entry options and the conditional entry/force rules.

Regressions cover qualified same-identity member, unqualified person, identity mismatch and missing identity. Exact-head CI passed in [run 51332682491](https://github.com/zharia/legal-za-domestic-violence-act) for code head `784df3e0765a18219155e76bdbb58f2e0955edcd`.

**Boundary:** this closes only the s 4A monitoring-member qualification link. It does not close the wider B5 application/notice/service/monitoring or National Instruction work.

### A5 — Section 4A(10) same-member execution continuity

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 4A(10), inserted by Act 14 of 2021 s 8, GG 45824 printed pp. 38–42; effective 14 April 2023 under Proclamation R.117/2023.

`Section4AExecutionFacts` now records the identity of the member who executes a directed visit/entry. `Section4AExecutionMemberContinuityLink` joins that execution record to the existing qualified member assigned in the notice under s 4A(6)–(7). Where a visit/entry is directed, the executing member identity must equal the assigned member identity. The prescribed-manner, actual-entry, prevention and conditional-force rules are preserved.

Regressions accept same qualified member, reject a different or missing execution identity, and preserve the no-visit/no-entry boundary without inventing an execution event. Exact-head Lean CI passed in [run 51336319599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51336319599) for code head `f879d46e15c5851888a9d9949ca2783f85dc4cd9`, including the full build and executable model inventory.

**Boundary:** the identity token is a model correlation, not authentication. This closes only the assigned-member/execution continuity gap; B5 remains partial.


### A5 — Sections 3(1)–(2) peace-officer arrest actor definition-use link

**DVA anchors:** s 1(1) “peace officer”; s 3(1) discretionary and s 3(2) mandatory warrantless arrest, as amended by Act 14 of 2021 s 4, GG 45824 printed pp. 32–34; effective 14 April 2023 under Proclamation R.117/2023.

`Section3PeaceOfficerArrestDefinitionLink` connects an officer exercising either arrest route to `PeaceOfficerQualification` / `IsDvaPeaceOfficer` and requires the same identity as the officer recorded on the arrest facts. It is conditional on at least one arrest route being exercised; the discretionary suspicion and mandatory reasonable-belief thresholds remain separate.

Regressions cover qualified actor, unqualified actor, identity mismatch and no-arrest boundary. Exact-head CI passed in [run 51333904162](https://github.com/zharia/legal-za-domestic-violence-act) for code head `5affaca961b210cb5938b74fcd13d00aae0cf507`.

**Related existing s 3(3) link:** `Section3AssistanceDefinitionLink` in `WholeAct.lean` already connects the responding non-SAPS peace officer to the section 1 qualification and same identity. No duplicate model was retained.

### A5 — Section 3A(1) SAPS-member warrantless-entry actor definition-use link

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 3A(1), inserted by Act 14 of 2021 s 5, GG 45824 printed pp. 34–36; effective 14 April 2023 under Proclamation R.117/2023.

`Section3AEntryFacts` now carries the identity of the SAPS member exercising the entry power. `Section3ASAPSMemberDefinitionLink` joins that actor to `SAPSMemberQualification` / `IsDvaSAPSMember` and requires the same identity. It retains the physical-violence report gateway, reasonable suspicion, private-residence location, interrogation/statement purpose and prescribed entry procedure.

Regressions cover qualified same-identity actor, unqualified person, identity mismatch, missing identity and non-SAPS actor. Exact-head CI passed in [run 51331689330](https://github.com/zharia/legal-za-domestic-violence-act) for code head `46a7b0bd51a46b568d62afdca547587f3ff6dd00`.

**Boundary:** the identity token is not actual membership evidence. Section 3A remains a limited evidence-gathering power, not a general search authority.

### A5 — Section 18(2) Minister consultation definition-use link

**DVA anchors:** s 1(1) “Minister”; s 18(2), as substituted by Act 14 of 2021 s 23(a), GG 45824, printed pp. 56–58; effective 14 April 2023 under Proclamation R.117/2023.

`Section18PolicyDirectiveFacts` now carries an identity token on the Minister-consultation event. `Section18MinisterConsultationDefinitionLink` connects that event to `MinisterQualification` / `IsDvaMinister` and requires the qualification identity to match the identity on the consultation facts. The link retains the full s 18(2) NDPP policy/directive duty and the separate consultation with Directors of Public Prosecutions.

Positive, negative and boundary regressions cover a qualified same-identity Minister, an unqualified consultee, an identity mismatch and omitted Minister consultation. Exact-head Lean CI passed in [run 51323642304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51323642304) for code head `f7dacd90b6a3073b5f0eee60d239dd966f44a80d`, including the full aggregate build and executable inventory.

This closes only the section 1 Minister-to-s 18(2) consultation actor link. It does not establish that a particular consultation occurred or that the Part 28 directive text and official tabling record have been obtained. C7 remains open for those records; A5 remains partial.


### A5 — Section 5B(9), 9(3)(b)(i) and 19(1) Minister definition-use links

**DVA anchors:** s 1(1) “Minister”; s 5B(9); s 9(3)(b)(i); s 19(1). R.3281 and R.3283 are recorded in GG 48419, published 14 April 2023, and are dated 31 March 2023.

- `Section5BMinisterialTariffDefinitionLink` connects R.3281 to the defined Minister, same notice-issuer identity, effective-dated portfolio, Gazette publication, explicit tariff-reasonableness assessment and three-event schedule.
- `Section9MinisterWeaponValueDefinitionLink` connects R.3283's R200 determination to the defined Minister, same issuer identity, effective-dated portfolio and Gazette publication. The court's below-threshold opinion remains separate.
- `Section19MinisterRegulationDefinitionLink` qualifies the regulation-maker only where the discretionary s 19(1) power is exercised. Section 19(2) prior submission and finance consultation remain separate.

Regressions reject unqualified actors, issuer/maker identity mismatch, wrong effective-dated portfolio and missing Gazette publication; they preserve the s 19(1) no-exercise boundary. Follow-up Verification cases explicitly cover both s 9 and s 19. Exact-head Lean CI passed in [run 51329373385](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51329373385) for code head `491ac0224a8f344344ab5e854b145ae12ed5656b`, including the full build and executable inventory.

**Boundary:** identity tokens do not authenticate real-world identity. The link does not prove that a particular regulation was made or that s 19(2) was satisfied. A5 remains partial.


### A5 — Section 18(4)(a)–(b) SAPS-member misconduct-subject definition-use link

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 18(4)(a), substituted by Act 14 of 2021 s 23(b), effective 14 April 2023; s 18(4)(b), substituted by Act 1 of 2011 s 36(1), effective 1 April 2012.

`Section18SAPSMemberMisconductDefinitionLink` connects the member allegedly failing to comply with the Act or National Instructions to `SAPSMemberQualification` / `IsDvaSAPSMember` and the same identity. It distinguishes the immediate Secretariat notification triggered by a failure reported to SAPS from the disciplinary-proceedings duty triggered by an alleged failure, subject to the Secretariat's power to direct otherwise in a specific case.

Regressions cover immediate notification, disciplinary proceedings, the directed-otherwise exception, unqualified member, identity mismatch, missing identity, reported-failure-without-allegation rejection and the no-allegation boundary. Exact-head Lean CI passed in [run 51335217245](https://github.com/zharia/legal-za-domestic-violence-act) for code head `5653adaac449d1b940540340f96a3ada92a3dcf3`.

**Boundary:** the model does not infer misconduct, guilt or a disciplinary outcome from an allegation. Sections 18(3) and 18B(2)(d)–(e) remain class-level instruction/directive audience uses, not individual event actors; task-specific member links remain at the operational provisions.

### A5 — Section 19A(2) Ministerial regulation-reporting link

The s 19A(2) regulation model now represents the conditional initial failure-and-reasons report and subsequent reports at intervals Parliament determines. Section19ARegulationReportingDefinitionLink connects the responsible reporting Minister to the section 1 Minister qualification and explicit same-person correspondence. The compliance duty remains conditional on regulations being necessary or required for proper implementation and administration; it does not assume every regulation-making power must be exercised.

Regressions reject an unqualified Minister and a missing subsequent report where Parliament has determined intervals. The scope-conditioned theorem projection and reporting-alternative regression passed exact-head Lean CI in [run 51275146377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275146377) for code head `4877ee6df0cc30efff58c0c1d310169d6b2b2d77`. A later aggregate Lean run [51321763182](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51321763182) also passed on `2e76b8a09c65bf616eb10847f75788f950faef8a`; subsequent commits through current main changed only assistant-site files. C6 remains open for primary parliamentary submission/report records and any later interval determinations.


- [x] **Section 19A(2) corrected exact-head verification:** the scope-conditioned theorem projection and complete reporting-alternative regression pass the full Lean workflow and executable model inventory (run 51275146377; later aggregate Lean run 51321763182).
- [x] **Section 19A(1), s 18B responsible-office qualification:** the five departmental Directors-General are represented as distinct responsible offices and mapped to their own qualification fields. The section 1 `IsDvaDirectorGeneral` remains reserved for the Justice and Constitutional Development Director-General. Same-person correlation and conditional initial/continuing report duties are verified (runs 51274494185 and 51275146377).
- [ ] **Section 19A primary parliamentary records:** obtain primary evidence for directive/regulation submissions, failure-and-reasons reports and any Parliament-determined subsequent intervals. Non-discovery in public indexed sources is not proof of non-existence or breach.


- [x] **Section 19A exact-head CI:** corrected regulation projection and section 18B departmental-Director-General link both pass the full Lean workflow and executable model inventory (run 51275146377).
- [x] **Section 19A(1)(b) departmental actor coverage:** positive end-to-end linked-compliance fixtures exercise each of the five section 18B offices; exact-head CI passed in run 51275146377.
- [ ] **Section 19A primary parliamentary records:** obtain primary evidence for directive/regulation submissions, failure-and-reasons reports and any Parliament-determined subsequent intervals. Non-discovery in public indexed sources is not proof of non-existence or breach.


- [x] **Section 19A corrected exact-head CI:** the invalid shorthand office constructors were replaced, the all-five positive qualification regressions were added, and the full workflow including executable model inventory passed in run 51275146377.
- [x] **Section 19A linked-route coverage:** added five independent end-to-end compliance fixtures, one per departmental Director-General route, each exercising initial and continuing report duties. Exact-head CI remains the acceptance gate.


### Formalisation audit — 22 December 2026

- [x] Correct the section 2 reasonableness-assessment model so an authorised actor alone cannot satisfy the assessment gate; represent completion separately from a negative/positive reasonableness outcome. Added positive/negative regressions and updated section 2 fixtures. Code: `c80477d4e159dbf2c5828801a88d75ad6617adda`, `40443ea1742b8474acf844eeecf1ebeb5bcca09e`.
- [x] Confirm exact-head CI for the reasonableness correction, including both aggregate build and executable inventory. Exact code head `40443ea1742b8474acf844eeecf1ebeb5bcca09e` passed run [51161488058](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161488058).
- [ ] Continue semantic-vacuity review across all operative predicates and their actual consumers; prioritise compliance gates over unused declarations.
- [ ] Replace high-consequence proposition-only office-holder identity assertions with typed person/office identifiers and explicit equality evidence.
- [ ] Improve calendar-date modelling so statutory intervals are derived by calendar operations rather than only fixed constants; retain the precise “before the end of the month” boundary.
- [ ] Continue provision-level semantic disposition and bidirectional traceability; descriptive catalogue rows and list counts are not semantic closure.

Audit report: `docs/FORMALISATION_AUDIT_2026-12-22.md`. This is a first audit increment, not whole-project legal sign-off.


**F-01 final verification:** the full section 2 compliance predicate now projects completed notice and explanation assessments. Regression suite and full exact-head CI passed for `e8f63b382c061e9da5ad5598ebe7c0b48f3a324c` in [run 51161904709](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161904709). F-01 closed. F-02–F-05 remain open.


**F2 semantic-vacuity audit increment — section 3A:** corrected the one-way force condition. Any force used now requires that admission was refused, resistance against entry existed, and necessity was determined by the SAPS member. Added positive projection and negative regressions for missing refusal/resistance. Code commits `14f47c53183ebf5b0c54c39dd16e4a3b92ae510b` and `491402d6fa5972277e92c3fae289536733141289`; exact-head CI passed in [run 51166065220](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51166065220). This closes only the identified section 3A gap; F2 remains open for the other operative predicates.


**F2 semantic-vacuity audit increment — section 3A duplicate-model removal:** replaced the independent Whole-Act `EvidenceEntryAssessment` structure with an alias of `Section3AEntryFacts`; `EvidenceEntryCompliant` now composes the operative entry gateway and procedure. Made the information-holder's presence in a private residence an explicit gateway fact and added positive/negative regressions. A no-force case now verifies that no necessity assessment is required when force is not used. Code commits `29bed9fb997815970818fc2456814b8a28386ed9`, `7fae62c16079de66f2968aaa07fe0ab743be8de7`, `6569862fa92165a492b77ba02f95d3fb458620a7`, `8b99342c446b34dfe92c09639a6697a7c87b3398`; exact-head CI passed in [run 51166669733](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51166669733).


- [x] **Section 17(3) actor/penalty linkage:** actor-indexed penalty model distinguishes provider and employee consequences; positive regressions added. Exact-head CI passed in [run 51168353561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51168353561).


- [x] **F-11 implementation:** section 8(4)–(5) now uses a targeted complainant-harm assessment, attributes the suspicion and insufficient-grounds decision to a SAPS member, requires immediate notice handoff and the full prescribed notice content, and enforces exclusive arrest/notice routes. Commits: 1bf2489ddd5ce9c2d30ec59e1e3ab9c6b8c0c376, 5afa30c9a7a60ab398eda7e132bcc25a7e660a78, 5dc05ae40a23630377fca7ff01287af4acb69971, d709e0a3dce67e598ca31c31d6e906695d24dc90, 248c8c9fc6572108112fe8cc06fee0045a28fc93.
- [x] **F-11 verification:** immediate-handoff correction passed run [51169497702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169497702); the integrated final section 8 code/regression head `5b43b658e334265d928fc818ffd52daa7d6ddc89` passed [run 51170033338](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170033338).


**F-09 — section 4A(9) conditional record capture (22 Dec 2026):** predicate and regression changes are committed on `main`. The clerk model no longer requires a notice or returns that do not exist; each capture obligation is conditioned on the corresponding statutory event. Three regressions cover no notice, missing notice capture, and both service-return capture paths. Exact-head CI [run 51169466354](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169466354) passed the full Lean build and executable inventory. F-09 is closed for this scoped predicate. The next audit target remains section 8(4)–(6), particularly whether the assessment is explicitly about harm resulting from the alleged breach and whether the notice fallback encodes every prescribed element.


- [x] **F-10 implementation:** section 4A actual entry now requires the notice's section 4A(7)(c) entry direction and the member having been prevented from seeing the complainant; positive and negative regressions added. Code commits: bc6a7da31dd7bd17d95a6ad6c539aff99d7b1ff8, 8aea7510a97717cb1c4131188a12744cdf72c29c.
- [x] **F-10 verification:** exact head `8aea7510a97717cb1c4131188a12744cdf72c29c` passed full CI in [run 51169660584](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169660584).


**F-12 — section 8(4)–(5) breach response (22 Dec 2026):** the assessment now specifically concerns harm to the complainant resulting from the alleged breach and is attributed to the SAPS member. The insufficient-grounds opinion is separately SAPS-attributed. Arrest and notice execution are mutually exclusive; the notice fallback now models prescribed form, respondent particulars, court/date/time, s 17(1)(a) charge, signed certificate, immediate handoff and immediate duplicate-original forwarding. Positive/negative regressions added. Exact-head CI [run 51170033338](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170033338) passed all configured checks. F-12 is closed for these s 8(4)–(5) defects; the broader section 8 audit remains open.


**F-13 — section 4A(2) filing-channel linkage (22 Dec 2026):** the selected filing route is now part of the section 4A application facts and is enforced by the application predicate. Clerk filing requires the clerk route's corresponding filing fact; electronic filing requires submission to the court's electronic address. Positive regressions cover both routes; a negative regression rejects a route/action mismatch. Code commits: `17dee4facccb16bf53fbf7d0982d7b92e4c0fa48`, `8a231fe411c9b6449232127fad661a64cd6ed4d2`, `3878f4df6f2328449593741626e8a1c895fc08e4`. Final exact-head CI [run 51170731410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170731410) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. The initial malformed fixture layout was corrected before the final head. F-13 is closed for this filing-channel defect.


**F-14 — section 4A(4)–(5) processing order (22 Dec 2026):** the clerk-submission-before-court-consideration sequence is now an explicit necessary condition whenever an application is lodged. Promptness of each step remains separately represented; no elapsed-time or calendar calculation is claimed. Positive and negative regressions added. Code commits: `1b5c942703d83927d72aae5370dcbb13984f6b97`, `f4b081ecc8fbda5af6ae5126afcddcaafc852c59`. Exact-head CI [run 51171138856](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171138856) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. F-14 is closed for this event-order condition.


**F-15 — section 4A(6) sworn-information provenance (22 Dec 2026):** the two court findings must now reference the same information record identified as being on oath or affirmation. Positive and negative source-identity regressions added. Code commits: `239cffaed81d62bbe82a25e5924334379c8e68bf`, `e4cb8de228b8e8b8a59e28ab0daacc06c9018222`. Exact-head CI [run 51171575936](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171575936) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. F-15 is closed for the shared-source identity link. This does not close F-02's wider evidence-sufficiency and provenance issues.


**F-16 — section 4A(12) conditional national instructions (22 Dec 2026):** consultation is mandatory and attributed to the National Commissioner and Justice Director-General; issuance is conditional on instructions being necessary and must follow consultation. Regressions cover no-need, necessary issuance, and omitted necessary instructions. Code commits: `85c65da4f289aac3b90283443f197b01422c929f`, `c99789d9359e6543dcc76e95f15a713d76b8b12f`. Exact-head CI [run 51171952417](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171952417) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. F-16 is closed for this conditional-issuance defect.


**F-17 — section 4A(11) typed expiry-report submitter (22 Dec 2026):** the report submitter is now a closed role type restricted to the station commander or delegate; filing itself remains a separate required fact when the monitoring period expires. Positive regressions cover both roles; a negative regression rejects an expired period without a filed report. Code commits: `9c6fa18d1b0f1c2df5a130738e11e96e9f78d06d`, `da8b8b0df95d8c8280aab0ae4ee7ee94cffdece3`. Exact-head CI [run 51172459776](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51172459776) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. An initial adjacent-comment parse error was corrected before the final run. F-17 is closed for the typed submitter defect.


**F-18 — section 4A(7) station-command relationship (22 Dec 2026):** monitoring terms now require the directed member to be under the command of the station commander serving the complainant's area. Positive/negative regressions added and existing entry/force theorem projections updated. Code commits: `77283faa2a591096021150dafb6f51fe959fe298`, `9e0ea0c454b03973dd47e914f7e15e517d725c9b`, `316c5602bb67defccfe12f9cbfc4146e162b9c4c`. Exact-head CI [run 51172885258](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51172885258) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. F-18 is closed for this station-command condition.


**F-19 — section 4A(8) prescribed service manner (22 Dec 2026):** service now requires the prescribed manner in addition to service on both station commander and respondent; annexure non-disclosure remains mandatory. Positive and negative regressions added. Code commits: `9de4094c80418f69928245772be1b72d8c6d3b85`, `2aec1163ebec8c88b486731dbfb915968e5ed687`. Exact-head CI [run 51173410131](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51173410131) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. An initial theorem-projection error was corrected before the final run. F-19 is closed for this prescribed-service condition.


**F-20 — section 8(6) conditional charge information (22 Dec 2026):** the member's explanations of the right to lay a simultaneous criminal charge and the method of laying it are now conditional on a charge being applicable, while the warrant-handoff trigger remains mandatory. Positive/negative regressions added. Code commits: `8d957d63835e24ee885fe1e854f8324e64b87d80`, `2e62e2a593a0c584fa2d1dcf1cff7df3a7f82572`, `ba8bed9285b780a70b2793c04a07f796d74a3ad8`. Exact-head CI [run 51173836255](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51173836255) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. F-20 is closed for this conditional-information defect.


**F-21 — section 8(4)(b)–(c) single assessment outcome (23 Dec 2026):** replaced the independent reasonable-suspicion and insufficient-grounds propositions with `Section8HarmAssessmentOutcome`. One SAPS-member assessment selects mandatory immediate arrest or the insufficient-grounds notice route; all four section 8(5) factors remain mandatory inputs. Regressions cover positive arrest and notice routes, wrong actors, non-immediate notice handoff and incompatible simultaneous actions.

**F-22 — section 4A(1) applicant and timing-specific form requirement (23 Dec 2026):** `Section4AApplicationFacts` now requires the applicant to be the complainant. Prescribed form/manner applies only to the subsection (1)(b) route while an interim/final order is in force; it is not imposed on either subsection (1)(a) timing route. Positive and negative regressions cover the applicant and timing/form boundaries.

**F-23 — section 4A(7)(c)(ii) resistance prerequisite for force (23 Dec 2026):** force used to overcome entry resistance now requires actual resistance, the entry direction, prevention of access to the complainant and reasonable necessity. Regressions cover permitted force where resistance exists and rejection where it does not.

**F-24 — section 4A(6)–(11) connected notice lifecycle (23 Dec 2026):** `Section4ANoticeLifecycleFacts` and `Section4ANoticeLifecycleCompliant` connect the court's discretionary issuance gateway to optional monitoring terms/execution, mandatory prescribed service, clerk issue/service/return records and the expiry report. The model preserves the no-notice path: a court may decline to issue even where the gateway is satisfied, and no clerk notice record or service event is then permitted. The exact code head `12198e8cf1ed83f07cddd81698c6c669473f4573` passed pinned Lean CI [run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544), including whitespace, proof-hole scan, full build and executable model inventory. These findings close only the specified defects; F2 remains open, particularly the same-clerk identity link and wider predicate/consumer audit.


**F-21 — section 8(4)(b)–(c) single assessment outcome (23 Dec 2026):** replaced the independent reasonable-suspicion and insufficient-grounds propositions with `Section8HarmAssessmentOutcome`. One SAPS-member assessment selects mandatory immediate arrest or the insufficient-grounds notice route; all four section 8(5) factors remain mandatory. Positive arrest/notice, wrong-actor, immediacy and incompatible-action regressions added.

**F-22 — section 4A(1) applicant and timing-specific form requirement (23 Dec 2026):** `Section4AApplicationFacts` now requires the applicant to be the complainant. Prescribed form/manner applies only to subsection (1)(b) while an interim/final order is in force, not either subsection (1)(a) timing route. Boundary regressions added.

**F-23 — section 4A(7)(c)(ii) resistance prerequisite for force (23 Dec 2026):** force used to overcome entry resistance now requires actual resistance, the entry direction, prevention of access to the complainant and reasonable necessity. Positive force-with-resistance and negative no-resistance regressions added.

**F-24 — section 4A(6)–(11) connected notice lifecycle (23 Dec 2026):** `Section4ANoticeLifecycleFacts` and `Section4ANoticeLifecycleCompliant` connect the court's discretionary issuance gateway to optional monitoring terms/execution, mandatory prescribed service, clerk issue/service/return records and expiry reporting. The no-notice path is preserved. Exact code head `12198e8cf1ed83f07cddd81698c6c669473f4573` passed pinned Lean CI [run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544). These findings close only the specified defects; F2 remains open, particularly same-clerk identity and wider predicate/consumer review.

**Section 4A clerk identity increment (23 December 2026):** section 4A notice administration now carries a stable clerk identity and the section 1 `ClerkQualification`; lifecycle compliance requires the appointed-clerk or assistant-clerk route. `Section4ANoticeLifecycleClerkDefinitionLink` consumes the lifecycle in `WholeAct.lean` and requires equality of both the qualification evidence and clerk identity across the link boundary. The prior lifecycle-only model could establish procedural administration without establishing who the statutory clerk was. This increment closes that narrow attribution gap for the s 4A(6)–(11) lifecycle. It does **not** prove that the same clerk performed separate s 4A(4) application processing, nor does it close the remaining whole-Act/instrument clerk-use audit. Exact-head Lean CI passed in [run 51258801858](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51258801858) for `f5fe671310a60bfa837ff6c9dd5c04880339ae9e`, including the full aggregate build and executable inventory. Regressions explicitly reject an unappointed person and preserve the appointed assistant-clerk route. Intermediate proof/fixture/simplifier failures were corrected before this final pass.

**Section 4A same-clerk continuity increment (23 December 2026):** `Section4AProcessingFacts` now records the subsection (4) clerk correlation token. `Section4AClerkContinuityLink` binds the exact processing record used by `Section4ClerkDefinitionLink` to the later notice-lifecycle clerk link; it requires matching section 1 clerk qualification and matching actor token across the two stages. The theorem `section4a_continuity_requires_same_qualified_clerk` projects the continuity; `section4a_continuity_rejects_different_clerk_identity` rejects a token mismatch. Existing processing fixtures were updated. Initial CI run 51259590363 exposed a reversed equality orientation in the projection theorem; this was corrected. Exact-head CI passed for code `a72e43b9b1541e98eeb5601998d4e2abc4dee5b0` in [run 51259730831](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51259730831), including the full build and executable inventory. The token is model-level correlation only, not real-world identity/authentication proof. The broader clerk-use audit remains open.

**Section 6(2A)–(2B) clerk-notice increment (23 December 2026):** formalised the mandatory s 6(2A)(a) extension/notification route and the discretionary s 6(2B)(a) new-date-or-discharge route, preserving the conditional notification duty only for a new oral-evidence date. Added section 1 qualified-clerk links for both notice routes. Regressions cover the both-absent respondent-notification condition, prescribed form/manner, no-trigger boundary, discharge without invented notice, new-date notice to both parties and the appointed assistant-clerk route. Exact-head CI passed in [run 51260201173](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51260201173) for code head `339e459de8a9ebbe7bc213c1f0046f0ac7317a15`, including full Lean build and executable model inventory.

**Section 18A actor-catalogue correction (23 December 2026):** split the Whole-Act descriptive row into the Director-General's issuance/publication/disciplinary role under s 18A(1),(3) and the Minister's pre-effect parliamentary submission role under s 18A(2),(4). The substantive R.3282 model already uses separate issuer and Ministerial-submission links, with regressions for both office qualifications. This corrects catalogue attribution only; actual submission evidence remains outstanding. Initial run [51260603847](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51260603847) caught the expected catalogue count still set to 92; the split creates 93 rows. The count theorem was corrected in `e3cd58d873af96540adc9a0d7dc7b123277f3281`; corrected exact-head CI passed in [run 51260755832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51260755832), including full build and executable inventory.


## A5 targeted clerk-use activation-boundary corrections — 23 December 2026

Two bounded Whole-Act actor-link defects discovered during the clerk-use/semantic-vacuity audit are corrected and verified:

- **Section 10(3):** clerk qualification now activates only when the court varies or sets aside the order; the no-outcome branch requires neither clerk qualification nor notices. The triggered branch still requires both prescribed notifications and a qualified clerk.
- **Section 6(6)(a):** clerk qualification and same-clerk forwarding attribution now activate only after a final protection order issues; the no-final-order branch requires no fictional clerk evidence. The triggered branch retains the immediate-forwarding duty and statutory qualification.

Positive/negative boundary regressions and the no-trigger regressions are included. Exact-head CI [51264143412](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51264143412) passed on code head `58d281f2f2c3b2fedbd4b8b16effc9597d7a8fa8`, including whitespace, proof-hole scan, Lake resolution, full Lean build and executable inventory.

**Status:** these two activation-boundary items are complete. A5 remains open: the full 52-term definition-use reconciliation, complete clerk-use reconciliation across the Act and delegated instruments, and remaining actor identity/evidence boundaries are not closed by these increments.

**Clerk identity-correlation conversion — 23 December 2026:** implementation completed for all six bounded findings (ss 6(6)(a), 6(2A)(a), 6(2B)(b), 8(3), 9(2), 9(4)(a)). Proposition-valued same-clerk fields are now explicit `Nat` token equalities; trigger boundaries and the s 9 other-weapon exclusion remain intact; assistant-clerk fixtures and six mismatch-rejection theorems are present. Code commits: `7b598c7`, `f27e1ea`, `0d9be86`. **Completed:** action-side tokens now reside in the underlying operation/notification records, with Whole-Act equality checks and exact-head CI pass [51269416339](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51269416339). **Outstanding:** continue semantic-vacuity and delegated-instrument audits; complete A1/A5 source reconciliation, A3 commencement evidence and independent legal review. Tokens are correlation identifiers, not real-world identity proof. Detail: `source/clerk-identity-correlation-audit-2026-12-23.md`.


**F-25 — section 4(3)–(4) child-beneficiary query routing (23 Dec 2026):** the existing third-party/child route now recognises direct formulations such as “Can I apply for a protection order for my child?” and “Can I get a protection order for the child?”. This prevents those questions falling through to the generic applicant route, which would obscure the separate child application and consent provisions. Added positive unit cases, negative cases for vague/unrelated questions, and a Chromium end-to-end scenario. Code/test commits: `63c736bcc845a795112e8b0c660f44c5e1e0e78e`, `875d4a51e20200d0338e52d692dbd2b1fc065983`, `fca6b995094d57612a6c100cfd7692dbd67df0e1`. Unit, corpus, resolver, benchmark and static artifact steps have passed in exact-head Pages run [51272849051](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51272849051); Exact-head Pages workflow [51272849051](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51272849051) completed successfully, including all 19 Chromium acceptance checks, 12 accessibility states, reviewer-workbench browser acceptance, production asset provenance and GitHub Pages deployment. The retrieval benchmark reported recall@1 1.0, MRR 1.0 and zero false positives. Do not treat this as a legal determination of eligibility or consent.

## Verified targeted increments — 23 December 2026

- **Section 19A actor identity:** the Justice Director-General, five departmental Director-General and Minister reporting links now use explicit operation-record identity tokens and equality checks rather than free-standing same-person propositions. The three reporting routes retain their separate office qualifications. Exact-head Lean run [51274494185](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51274494185) passed.
- **Section 19A trigger boundaries:** the s 19A(1)(b) identity/qualification gate activates only when the twelve-month submission deadline was missed; the s 19A(2) Minister gate activates only when regulations were necessary or required. Positive, negative and no-trigger regressions are included. Exact-head Lean run [51275146377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275146377) passed.
- **Public child-beneficiary query route:** ordinary-language applications for a protection order for a child route to the section 4(3)–(4) explanation. Exact Pages run [51272849051](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51272849051) passed and deployed the site, with 19 Chromium checks and 12 accessibility states.

These are scoped increments only. F2 semantic-vacuity remains open across the wider model; F3 evidential provenance, F5 calendar arithmetic, A1 Gazette reconciliation, A3 commencement evidence, A5 definition-use/source-to-model coverage, delegated-instrument reconciliation, parliamentary records and independent legal review remain outstanding. Identity tokens are not real-world authentication. Do not treat successful CI as legal sign-off.

- **Section 3 peace-officer identity joins:** section 3(1)–(2) arrest and section 3(3) assistance now bind operation-record identity tokens to the section 1 peace-officer qualification with explicit equality. Positive projections, unqualified-person cases and deliberate mismatched-token regressions are included. Exact-head Lean run [51276120496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51276120496) passed. This closes only the two identified Section 3 identity links; real-world identity/appointment provenance and wider F-04 work remain open.


- **F-26 — respondent notice and variation query-intent coverage (23 Dec 2026):** extended the existing section 5/6 respondent route for direct interim-order service and respondent-role wording; extended the existing section 10 variation route for “remove/removed” phrasing. Added regression coverage for the route-precedence collision between “get a protection order removed” and generic application wording, while preserving prefixed application queries. No new route or FAQ was added. Exact-head Pages run [51277329365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51277329365) passed unit, deterministic build, Chromium, reviewer-workbench and deployment stages. This is an engineering routing change, not legal validation.


- **F-27 — jurisdiction, order-terms and breach query intent (23 Dec 2026):** extended existing section 12, sections 7/9 and sections 8/17 routes with ordinary-language formulations; added positive/negative unit coverage and a Chromium acceptance scenario checking the visible answer and citations. Corrected generic-application precedence for territorial questions. Exact-head Pages run [51279735593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51279735593) passed validation/build and deployment, 20 Chromium checks, 12 accessibility states and 14 cross-runtime parity requests. This closes only the identified phrase-coverage increment, not legal review or source-currentness.


## A5 — Section 6 return-date track separation (23 December 2026)

**DVA anchors:** ss 5(3)–(4), 6(2A)(a), 6(2B)(a)–(b). The existing notice predicates captured complainant non-appearance and the resulting actions, but did not encode which s 5 return-date track supplied the trigger. This allowed a structurally complete s 6(2A) notice to be paired with the s 5(4) no-interim-order track, or a s 6(2B) disposition to be paired with the s 5(3) interim-order track.

Added `Section6ReturnDateTrack` to `FinalOrders.lean`; the mandatory-extension facts/predicate now require the s 5(3) interim-order track, and the discretionary new-date/discharge facts/predicate require the s 5(4) no-interim-order track. Updated Whole-Act clerk-link projections without weakening their conditional actor/identity gates. Updated all existing fixtures and added two negative cross-track regressions. Existing appearance, extension, prior-evidence, notice, prescribed-form/manner and clerk-qualification conditions remain distinct.

**Status:** implementation and regressions committed; exact-head Lean CI passed for code head `457e6eb4e41f3109c3c6146b5af68fe3f0428e4f` in [run 51282263150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282263150). This closes only the identified track-association defect, not the wider s 6 semantic audit or A5. Source: Act 14 of 2021 s 11, GG 45824, printed pp. 40–42; commencement 14 April 2023. No inference is made about s 6A commencement.


## A1 bounded source-collation closure — section 5(1A) (23 December 2026)

The exact Gazette collation for DVA s 5(1A) is complete as a bounded A1 subtask. `source/section-5-1a-exact-gazette-collation.md` compares Act 55 of 2003 s 19 (GG 26206, printed folio 16), Act 14 of 2021 s 9 (GG 45824, printed folio 28), commencement intervals and the current working transcription. The 2021 whole-section substitution's deletion/insertion boundary is recorded; no discrepancy was found in the current subsection text. This does not close A1, the wider s 5 redline, or the semantic formalisation of the two investigation routes. No Lean code changed.


**A1 exact collation increment — s 17(1)(d), Act 15/2023 (23 December 2026):** completed a fresh image-level inspection of GG 50430 printed p. 22 and an exact comparison of Act 15 s 19 with the current DVA s 17(1)(d) transcription. The amendment is paragraph-only; the underlined declaration route is inserted, while the affidavit route and wilfulness/material-respect elements remain. The current text and terminal comma match; effective date is 3 April 2024. See `source/section-17-1d-act15-exact-gazette-collation.md`. This bounded source unit is closed. No Lean code changed; A1 remains open.


**A1 section 1 sequence increment (23 December 2026):** current DVA s 1(1) now has an integrated ordered-definition check. The working transcription contains 52 unique definition headings, no missing or duplicated heading, and the enacted Gazette sequence is preserved. The introductory lead-in and page-break continuations are included. This joins the prior 24/24 original-identity and 31/31 new-definition exact-text records; it is not a claim that every definition line has been freshly re-compared in one pass. See `source/section-1-current-definition-sequence-reconciliation.md`. A1 remains open for Act-wide retained-text reconciliation and independent legal review.


### A1 bounded source-collation closure — ss 2–3 (23 December 2026)

The older residual “full s 2–3 redline remains open” is superseded by `source/section-2-exact-gazette-collation.md` and `source/section-3-exact-gazette-collation.md`. Both provisions now have their original text, exact amendment operation, current text and transcription disposition reconciled; the relevant Gazette page images are recorded as inspected. Section 2's paragraph (c)-only operation and section 3's whole-section substitution are separately preserved. Bounded textual collation for ss 2–3 is closed. A1 remains open for other Act units and the Act-wide retained-text redline.


### A1 provision-level status refinement — sections 4–6 (23 December 2026)

The A1 ledger now distinguishes completed bounded source units from the remaining section 5 work. Exact source collation is complete for s 4, s 4A, s 5(1A), and s 6. The complete s 5 replacement outside s 5(1A), and inserted ss 5A–5C, remain open. The Act-wide retained-text/version redline remains open. This is a status refinement based on existing exact-collation records; it does not claim a new source comparison or close A1.


## A1 clarification — section 5 source evidence (23 December 2026)

Do not carry forward the overbroad status that all of ss 5A–5C lack textual collation. The current bounded status is:

- **Complete bounded comparison:** s 5(1A) across its 2003 insertion and 2021 replacement; the p. 30 continuation of substituted s 5; and the current ss 5A–5C text blocks against Act 14/2021 Gazette images, printed pp. 32–38.
- **Still outstanding:** the p. 28 portion of the 2021 s 5 replacement outside s 5(1A); consolidation of the Act 14/2021 s 10 insertion markup, commencement and version-register evidence for ss 5A–5C; and the wider Act-wide amendment/retained-text redline.
- **Acceptance caution:** the page-image comparison is a bounded source check, not A1 closure for the complete insertion/version evidence package.

Evidence: `source/section-5-1a-exact-gazette-collation.md` and `source/section-5a-5c-gazette-page-image-collation.md`. The controlling master ledger has been corrected accordingly.

### A1 update — s 5 printed folio 28 (23 December 2026)

The p. 28 portion of substituted s 5 outside s 5(1A) has now received a bounded Gazette-to-current-text comparison: s 5(1), s 5(2) and s 5(3)–(9). See `source/section-5-2021-p28-exact-gazette-collation.md`. No substantive discrepancy was identified. Two typographic normalisations are logged for editorial disposition. Remove the p. 28 text comparison from the outstanding list; retain the integrated s 5 amendment/commencement/version evidence and Act-wide retained-text redline as open A1 work.


## A1 clarification — sections 7–9 source coverage (23 December 2026)

The subsection-level source evidence for ss 7–9 has been consolidated in `source/sections-7-to-9-combined-source-status.md`. The current bounded status is that all current subsection units in ss 7 and 8 are accounted for as amended/inserted or specifically collated retained text, and s 9's complete 2021 whole-section replacement is collated. The targeted Gazette corrections and the s 9 PDF text-layer artefact disposition are included. Do not retain a generic outstanding task to collate these same subsection units. The wider Act-wide historical token redline, full source-currency/discrepancy disposition and independent legal review remain open; this does not close A1.


## A1 clarification — sections 10–14 source coverage (23 December 2026)

The combined source record `source/sections-10-to-14-combined-source-status.md` now reconciles the exact amendment collations for ss 10(1)–(2), 11(2), 12(1)–(2) and 13(1) with the retained-text collation for s 10(3), s 11(1), s 12(3), s 13(2) and s 14. This accounts for all current subsection units in ss 10–13 and all of s 14 within the identified instrument corpus. Do not carry forward a generic task to collate those same units. The wider Act-wide historical token redline, complete discrepancy/source-currency disposition and independent legal review remain open; A1 is not closed.


## A1 clarification — sections 15–17 source coverage (23 December 2026)

The combined source record `source/sections-15-to-17-combined-source-status.md` consolidates the exact Gazette collations for the 2021 whole-section substitutions of ss 15, 16 and 17, plus the 2024 paragraph-only substitution of s 17(1)(d). The bounded amendment-text collation is complete for these units within the identified instrument corpus. The 2021 page-image evidence relies on the A1 coverage register; the 2024 overlay has its own fresh p. 22 image-level check. Do not retain a generic outstanding task to collate these same replacement units. The wider Act-wide retained-text/version redline, full discrepancy/source-currency disposition and independent legal review remain open.


### A1 source-lineage consolidation — sections 18–22 (23 December 2026)

Added `source/sections-18-to-22-combined-source-status.md` and reconciled the A1 master ledger against the existing exact amendment and retained-text records. The consolidated coverage now distinguishes: the multiple 2011/2021 version layers within s 18; inserted ss 18A–18B; the whole-section s 19 replacement; the separate publication commencement and assent-based clock in s 19A; the s 20/Schedule substitution; and retained ss 21–22. The 2011 s 18 Gazette locator correction (printed pp. 34 and 36) and the Schedule OCR correction (CPA paragraph (q), not (g)) are retained as source evidence.

**Disposition:** bounded source collation for these units is reconciled within the identified instrument corpus. This does not close A1: the integrated Act-wide retained-text/amendment redline, complete discrepancy disposition and historical source-currency review remain open. Delegated-instrument compliance, external-statute histories and independent South African legal review remain separate. No Lean code changed.


## A1 source reconciliation — sections 1 and 5–5C (23 December 2026)

**Section 1:** the integrated introductory-text and ordered 52-definition check in `source/section-1-current-definition-sequence-reconciliation.md` is complete and linked in the master ledger. Together with the 24 original-identity and 31 new-definition exact-text records and the separate s 1(2)(a)–(c) collation, there is no remaining generic s 1 sequence/identity task. Act-wide retained-text and discrepancy work remains separate.

**Sections 5–5C:** added `source/sections-5-to-5c-combined-source-status.md` and linked it from the A1 master ledger and provision-version interval register. This reconciles the original s 5, 2003 s 5(1A) insertion, 2021 whole-s 5 replacement, and Act 14 s 10 insertion of ss 5A–5C, with the page-image/current-text comparisons and distinct commencement intervals. The p. 28 comparison and s 10/version linkage are no longer outstanding. Two p. 28 typographic normalisations remain disclosed; no substantive mismatch was identified.

**Remaining A1 blockers:** the integrated Act-wide retained-text/amendment redline, global discrepancy disposition and bounded source-currency review. No Lean code changed. The s 5C transitional-application question remains reserved for legal interpretation; it is not resolved by the source collation.


## A5 — Section 5A(3) witness-offence boundary refinement (23 December 2026)

Refined `Section5AWitnessDutyFacts` and `Section5AWitnessOffence` in `DomesticViolence/InterimOrders.lean`. The former generic failure flag is replaced with (i) distinct subpoena-under-s 5A(1) and warning-under-s 5A(2) gateways and (ii) the four separate s 5A(3)(a)–(d) failure alternatives. Added projection theorems and negative regressions rejecting an unbound attendee and a bound person with no enumerated failure. The source text contains no “without sufficient cause” qualification; none has been invented in the predicate.

**Status:** implementation committed; exact-head CI pending. This closes only the offence-trigger granularity defect. Prescribed subpoena manner, fuller hearing scenarios and the wider A5 semantic audit remain open.


## A5 — Section 5B(7) notification temporal-order refinement (23 December 2026)

The respondent-notification predicate previously enforced the 48-hour maximum but allowed a notification timestamp earlier than the provider's furnishing of information to the court. Updated `Section5BRespondentNotificationCompliant` to require the correct sequence (furnishing ≤ notification) as well as the 48-hour deadline and all required contents. Added a negative regression for premature notification.

**Status:** implementation committed; exact-head CI pending. The time model is a relative-hour axis and does not perform calendar/time-zone conversion or verify real-world timestamps.


## A5 — Section 5A(1) subpoena scope and prescribed manner (23 December 2026)

Refined `Section5ASubpoenaFacts` and `Section5ASubpoenaPermitted` to require that the subpoena power be exercised in proceedings under the Domestic Violence Act and in the prescribed manner, in addition to the existing essential-to-a-just-decision condition. Added projection checks and negative regressions for a non-DVA proceeding and non-prescribed issuance.

**Status:** model and Verification changes committed; exact-head CI pending. The model leaves the prescribed procedural detail as an external rule dependency rather than inventing it.


## A5 — Sections 5A–5B refinements verified (23 December 2026)

- **s 5A(3) offence branches:** combined model/Verification head `d3fff109fd6c4f169514fae2316cbb51958a31cb` passed [run 51312263080](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312263080). Explicit subpoena/warning alternatives and four failure branches are compiled; negative regressions reject unbound persons and absence of any enumerated failure.
- **s 5A(1) subpoena scope:** combined head `8d3b84fdfa37f2b1e609300347de8fed7e129a15` passed [run 51312729094](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312729094). DVA-proceeding and prescribed-manner gates are now explicit, with negative regressions.
- **s 5B(7) notification chronology:** combined head `7f81c9a7df1e08ef10574940bee6f22f16a9c067` passed [run 51312453409](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312453409). Notification must occur after furnishing and within 48 hours.

The model-only commits preceding the matching Verification commits each triggered a CI failure because Verification still referenced the prior structure/predicate shape. The subsequent combined code/Verification heads passed; these intermediate failures are retained as part of the audit trail. The broader A5 semantic and scenario audit remains open.


## A1 acceptance-method correction — proportionate source verification (23 December 2026)

The A1 master ledger now expressly rejects a blanket character-by-character redline of every statutory paragraph and a fresh image inspection of every Gazette page. The controlling method is provision-level source/version mapping, exact collation of amended and inserted operative units, targeted retained-text checks at partial-amendment boundaries, image inspection where text is ambiguous or OCR-sensitive, and explicit discrepancy/version disposition. Completed section audits are reused rather than repeated.

**Remaining:** final current-Act-to-ledger coverage crosswalk, any actual uncovered retained fragment/source ambiguity, consolidated discrepancy and bounded currency disposition, and independent South African legal review. This does not lower the accuracy standard or close A1 prematurely.


## A5 — Section 5B service completion and response-clock linkage (23 December 2026)

**DVA anchors:** ss 5B(2), 5B(3)(a)–(b), with downstream relevance to s 5B(4) and (11).  
**Source:** Act 14 of 2021 s 10, GG 45824, printed pp. 34–38; operative from 14 April 2023 under Proclamation R.117/2023. See source/sections-5b-5c-electronic-communications.md and source/sections-5-to-5c-combined-source-status.md.

**Residual acceptance criterion addressed:** the response-period model previously recorded elapsed ordinary court days “from service” without making completed lawful service a formal precondition. It also did not represent the statutory alternative-service satisfaction/order/effectuation sequence as a complete clock-start route.

**Implementation:** added DomesticViolence/Section5BServiceTiming.lean, imported by DomesticViolence.lean. Section5BDirectionServed requires issue and either (i) actual prescribed service where that route is available, or (ii) the court's satisfaction that prescribed service cannot be effected, a court order specifying the alternative form, and actual completion of that alternative service. Service-linked default, extension and cancellation predicates require completed service. The extension/cancellation wrapper also requires an application by affidavit, in the prescribed form and manner.

**Regression coverage:** direct prescribed service; issued-but-unserved direction; alternative service with all statutory gates; missing court satisfaction; incomplete alternative service; and absent prescribed-form affidavit application. The existing base predicates remain available as component abstractions; the new linked predicates are the service-aware compliance route.

**Status:** implementation and regressions committed; exact-head CI passed in [run 51314594496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51314594496) for final documented head `475431e47e4b16b054d8600e7c1d5bb00305bc2a`. This closes only the identified service-to-clock linkage defect. It does not close A5 or U-028. Remaining work includes end-to-end provider application/decision linkage, downstream use of the service-completion gate, service/offence scenario tests, s 5B(4) same-direction provider application/decision correlation, all remaining s 5B subparagraphs, s 5C scenarios, A1/A3 dependencies and independent legal review.


## A5 — Section 5B(11)(a) failure-to-furnish consumer link (23 December 2026)

**DVA anchors:** ss 5B(3)(a)–(b), 5B(4), 5B(11)(a), and s 17(3).  
**Source:** Act 14 of 2021 s 10, GG 45824, printed pp. 34–38; operative 14 April 2023. The offence consequence and actor-specific penalties remain in the existing s 17(3) model.

**Implementation:** the service-linked extension and cancellation predicates now require the relevant request/grant state rather than relying on implication-only predicates that are vacuously true when no application is made. Added Section5BFailureToFurnishAssessment and Section5BFailureToFurnishInTime. The s 5B(11)(a) condition consumes completed service, non-furnishing, a non-cancelled direction and the correct five-day / valid extended ten-day boundary. It projects to the existing Section17ECSPOffenceFacts branch for failure to provide required information in time; provider and employee actor alternatives remain distinct.

**Regressions:** day five, day six without extension, day ten with valid extension, day eleven after valid extension, invalid nominal extension, court-cancelled direction and information actually furnished.

**Status:** code committed in b6620db6d7dd026efb75788c45def36cf5605041; aggregate Lean build passed. Exact-head workflow [51315251205](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51315251205) passed for b6620db6d7dd026efb75788c45def36cf5605041, including the executable inventory. The preceding attempt [51315028626](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51315028626) failed in Verification compilation because of an incorrect cancellation tuple projection; the corrected exact-head run passed.

**Residual:** service-to-offence link does not yet correlate the cancellation decision to the exact provider application/direction record; ordinary court days remain externally supplied; the other s 5B(11)(b)–(d) offence branches need equivalent source-to-consumer scenario audits.


## A5 — Section 5B(4) prescribed-form and prescribed-manner outcome notice (23 December 2026)

**DVA anchor:** s 5B(4)(a)–(d).  
**Source:** Act 14 of 2021 s 10, GG 45824, printed p. 34.

The provider-application decision model previously required notification of the outcome in the prescribed form but omitted the separate statutory requirement that the provider be informed in the prescribed manner. Added the missing field to Section5BProviderApplicationDecision and made it mandatory in Section5BProviderApplicationDecisionCompliant when an application is received. Positive projection and negative omission regressions were added.

**Status:** code commits d7fb3068757507a46e478a603eea6ec85dd4025b and 68cacad131def7e2afe794b5484cd82f6a2ced74; exact-head CI passed in [run 51316065504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316065504) for code head 68cacad131def7e2afe794b5484cd82f6a2ced74. The subsequent documentation head passed in [run 51316208005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316208005). This closes only the omitted outcome-notification manner limb. The provider application/decision lifecycle is not yet correlated to one direction/service record; application-kind/outcome typing, additional-evidence provenance and cancellation/extension outcome correlation remain open.



### A5 — Section 1 functionary definition → section 4(3) representative applicant

**DVA anchors:** s 1(1) “functionary”; s 4(3)–(4), Act 14 of 2021 s 6, GG 45824 printed pp. 34–36; effective 14 April 2023 under Proclamation R.117/2023.

`RepresentativeApplicationFacts` now records `applicantFunctionaryIdentity`. `Section4RepresentativeFunctionaryDefinitionLink` in `WholeAct.lean` preserves `RepresentativeApplicationPermitted` and, when the applicant relies on functionary status, requires the applicant to satisfy `IsFunctionary` and match the same identity. The alternative route for another person with a material interest remains independent; the consent, child-best-interests and inability-to-consent exceptions are unchanged.

Regressions accept a qualified same-identity functionary, reject an unsupported functionary qualification and identity substitution, and preserve the material-interest route without inventing a functionary identity. Exact-head Lean CI passed in [run 51337315433](https://github.com/zharia/legal-za-domestic-violence-act) for code head `90e12c446b42f53dc9c4057398e054b08d118775`, including the full build and executable model inventory.

**Boundary:** model identity is not proof of actual registration/status or identity. This closes only the s 4(3) functionary definition-use link; B5 remains partial.


### A5 — Regulation 4(1) functionary definition-use link — 23 December 2026

The regulation 4(1) functionary who makes the reasonable-grounds assessment and Form 2 report is now linked to FunctionaryQualification / IsFunctionary through Regulation4FunctionaryDefinitionLink, with same-identity correspondence. Regressions cover qualified/unqualified reporter, identity mismatch and the no-trigger boundary. Code head 4b1cca412a0a01c772db4ef0d7fa5c764bea25da. Exact-head workflow [51338117126](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51338117126) passed pinned setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. This bounded definition-use link is verified; A5 remains partial. This is one bounded definition-use link, not A5 closure.


### A5 — Section 18B(3) functionary disciplinary subject classification — 23 December 2026

The generic Section18BSubject.adequateDisciplinarySteps constructor has been replaced with functionaryNonComplianceDisciplinarySteps, explicitly identifying the statutory class protected by the subsection (3) disciplinary safeguard. A theorem and Verification regression prove its inclusion in the nine required directive subjects. Exact-head Lean CI [51338783174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51338783174) passed all gates, including the executable inventory. This is a class-level content requirement only; actual departmental directives and their parliamentary/legal-effect evidence remain open. A5 remains partial.



### A5 — Section 1 weapon definition → section 18(1) weapon-threat aggravator

**DVA anchors:** s 1(1) “weapon”, inserted by Act 14 of 2021 s 2, GG 45824 printed pp. 16 and 18; s 18(1), amended by Act 14 of 2021 s 23(a), GG 45824 printed pp. 56–58; effective 14 April 2023 under Proclamation R.117/2023.

`WeaponDefinitionEvidence` / `IsDvaWeapon` distinguish the six categories defined in Firearms Control Act s 1 from the DVA residual-object route. The six categories require an external FCA classification input; the residual-object route requires the DVA likelihood condition. `Section18AggravatingFacts` now carries optional typed weapon-threat evidence and requires coherence between the weapon-threat fact and the evidence. The s 18(1) other-offence branch consumes this condition; the independent s 17(1)(a) offence branch is unchanged.

Regressions reject missing evidence, contradictory threat/evidence, unsupported FCA classification and a residual object lacking the statutory likelihood condition; a qualifying residual object and the independent s 17(1)(a) branch are retained. Exact-head CI passed in [run 51339565025](https://github.com/zharia/legal-za-domestic-violence-act) for the same source tree as code head `72c04995ab9bd6f21483a24272e5150078bdd0fb`.

**Boundary:** FCA classification, actual weapon identity and the underlying threat remain external evidence inputs. This does not formalise the FCA or close the separate s 18 related-person target issue.


### A5 — Medical-practitioner registration consumed by functionary routes — 23 December 2026

The DVA s 1(1) “medical practitioner” definition requires registration under the Health Professions Act 1974. The typed `MedicalPractitionerQualification` / `IsDvaMedicalPractitioner` predicate existed, but the direct medical-practitioner branch of `FunctionaryQualification` remained a bare proposition. The aggregate functionary bridges at s 2A(2) and s 4(3) therefore did not, by themselves, bind that particular branch to its imported registration condition.

Implemented `FunctionaryMedicalPractitionerRouteCoherent` and consumer wrappers `Section2AFunctionaryMedicalPractitionerDefinitionLink` and `Section4RepresentativeMedicalPractitionerDefinitionLink` in `WholeAct.lean`. Whenever the medical-practitioner branch is asserted, the typed registration qualification must hold. Other functionary routes and the s 4(3) material-interest alternative remain independent. Regressions cover the positive projection, rejection of an unsupported unregistered route, and both operative consumers. Source: `source/section-1-medical-practitioner-functionary-consumer-link.md`; enacted definition source: Act 14 of 2021 s 2, GG 45824 printed p. 14; effective 14 April 2023 under Proclamation R.117/2023.

**Status:** implementation and regressions verified. The initial run 51370672968 caught a namespace-placement error in Verification; corrected code head `4149c0e8eea8491f93d6d745e4d88a77c5005f8d` passed exact-head CI in [run 51371084253](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371084253), including the full executable model inventory. This is a bounded A5 definition-use closure only. A5 remains partial pending the complete 52-term consumer reconciliation, incorporated-enactment version intervals, historical definitions and source dependencies A1/A2/A3.


### A5 — Social-worker registration consumed by functionary routes — 23 December 2026

The s 1(1) “social worker” definition requires registration under s 17 of the Social Service Professions Act 1978. Although `SocialWorkerQualification` / `IsDvaSocialWorker` already existed and was consumed by other specific statutory routes, `FunctionaryQualification.qualifiesAsSocialWorker` remained a bare proposition. The aggregate functionary links at ss 2A(2) and 4(3) therefore did not bind this direct functionary branch to the imported registration condition.

Implemented `FunctionarySocialWorkerRouteCoherent`, `Section2AFunctionarySocialWorkerDefinitionLink` and `Section4RepresentativeSocialWorkerDefinitionLink` in `WholeAct.lean`. When the social-worker branch is asserted, the typed registration qualification must hold. The s 4(3) material-interest alternative and other functionary routes remain independent. Regressions cover positive projection, rejection of an asserted but unregistered route, and both operative consumers. Source: `source/section-1-social-worker-functionary-consumer-link.md`; exact wording: `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`.

**Status:** implementation and regressions verified. Exact-head CI passed in [run 51371759766](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371759766) for `ec2764228e05c3aea83db557c8242898647a89d1`, including the full executable model inventory. This is a bounded A5 definition-use increment only; incorporated-enactment version intervals, historical definitions, the 52-term consumer reconciliation and A1/A2/A3 dependencies remain open.


### A5 — Educator qualification consumed by functionary routes — 23 December 2026

The typed `EducatorQualification` / `IsDvaEducator` model already preserves the statutory institutional classes and educational activities, including professional therapy, educational psychological services and the non-disqualifying exclusively extracurricular appointment. However, `FunctionaryQualification.educator` remained a bare proposition, so the existing aggregate functionary bridges at ss 2A(2) and 4(3) did not bind that direct branch to the typed definition.

Implemented `FunctionaryEducatorRouteCoherent`, `Section2AFunctionaryEducatorDefinitionLink` and `Section4RepresentativeEducatorDefinitionLink` in `WholeAct.lean`. Whenever the educator functionary branch is asserted, the typed educator qualification must hold. The s 4(3) material-interest alternative and other functionary routes remain independent. Regressions cover positive projection, rejection of an unsupported educator route and both consumers. Source: `source/section-1-educator-functionary-consumer-link.md`; underlying definition: `source/section-1-educator-electronic-communications-audit.md`.

**Status:** implementation and regressions verified. Exact-head CI passed in [run 51372258609](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372258609) for `d1fad4796ff381c25c55c4a8ea4fc7699c0166c4`, including the full executable model inventory. This is a bounded A5 definition-use increment; incorporated education-statute version intervals, historical definitions, wider cross-section reconciliation and A1/A2/A3 dependencies remain open.


### A5 — Care-giver qualification consumed by functionary routes — 23 December 2026

The existing `IsCareGiver` predicate already represented the strict over-eighteen threshold and the alternative daily-needs/substantial-contact limbs. However, `FunctionaryQualification.careGiver` remained a bare proposition, so the aggregate functionary bridges at ss 2A(2) and 4(3) did not bind that direct branch to the defined qualification.

Added typed `CareGiverQualification` / `IsDvaCareGiver` in `Definitions.lean`, reusing `IsCareGiver`. Added `FunctionaryCareGiverRouteCoherent`, `Section2AFunctionaryCareGiverDefinitionLink` and `Section4RepresentativeCareGiverDefinitionLink` in `WholeAct.lean`. Whenever the care-giver branch is asserted, the typed age and care/contact qualification must hold. The s 4(3) material-interest alternative and other functionary routes remain independent. Regressions cover a qualifying adult, the age-18 boundary and both consumers. Source: `source/section-1-care-giver-functionary-consumer-link.md`.

**Status:** implementation and regressions verified. Exact-head CI passed in [run 51372834955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372834955) for `8b6c17f351b38eacceb480e3088dd51f77a3ca70`, including the full executable model inventory. This is a bounded A5 definition-use increment; wider cross-section reconciliation, historical/included enactment versions and A1/A2/A3 dependencies remain open.


### A5 — Canonical functionary direct routes enforce typed definition evidence — 23 December 2026

Adversarial review identified a bypass in the preceding route-specific wrappers: the legacy `IsFunctionary` predicate still accepted the medical-practitioner, social-worker, educator and care-giver flags as bare propositions, so callers of the original generic section 2A, section 4(3) or regulation 4 links could avoid the optional wrappers.

Corrected the canonical model. `FunctionaryQualification` now carries optional typed evidence for `MedicalPractitionerQualification`, `SocialWorkerQualification`, `EducatorQualification` and `CareGiverQualification`. `IsFunctionary` requires both the relevant route flag and a matching embedded evidence value satisfying the corresponding section 1 predicate. The existing generic s 2A, s 4(3) and regulation 4 consumers therefore inherit the requirement. Route-specific wrappers also require their supplied evidence to equal the evidence embedded in the canonical qualification. Four negative regressions prove that a bare flag for each direct route is insufficient. The health-care personnel, public-health official and Ministerial designation routes remain separate.

Source: `source/section-1-functionary-canonical-typed-route-evidence.md`.

**Status:** canonical enforcement and no-bypass regressions verified. Exact-head CI passed in [run 51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843) for code head `16c27471103dae5d06d6c647de7bb99a224b1ca3`, including the full executable model inventory. This closes the canonical direct-route bypass only; A5 remains partial pending wider definition-use reconciliation, historical/included enactment versions and A1/A2/A3 dependencies.


### A5 — Section 1 emergency monetary relief definition → section 7(4) consumer

DVA anchors: s 1(1), “emergency monetary relief”, substituted by Act 14 of 2021 s 2, GG 45824 printed folios 10–11; s 7(4), original Act 116 of 1998, GG 19537 printed folio 10. The definition substitution commenced 14 April 2023 under Proclamation R.117 of 2023. Section 7(4) was not amended by Act 14/2021 s 13.

The existing QualifiesAsEmergencyMonetaryRelief predicate distinguished compensation and maintenance, and Section7EmergencyReliefPermitted preserved the court's discretion and s 7(4)'s financial-needs/resources and civil-judgment conditions. The consumer record did not, however, require an ordered relief item to satisfy either defined category.

Added Section7EmergencyReliefDefinitionLink / Section7EmergencyReliefDefinitionLinkedCompliant in ProtectionOrders.lean. When relief is ordered, the link requires a typed compensation or maintenance category satisfying the corresponding s 1 predicate. When no relief is ordered, the evidence requirement is inactive; the model does not convert the discretionary power into a duty.

Regressions accept both branches; reject compensation without domestic-violence causation; reject maintenance without respondent duty of care; reject an order without qualifying typed evidence; and accept the no-order boundary without relief evidence. The independent s 7(4) financial-consideration and civil-judgment conditions remain conjunctive when an order is made.

Source: source/section-1-electronic-disclosure-emergency-relief-audit.md, read with the exact Gazette collation source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md and source/section-7-exact-gazette-collation.md.

Status: verified. Code head 35de430956d93198f1e84fd9e703c9bd6a352ca1; exact-head Lean CI passed in [run 51377000145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377000145), including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full 74-target build and executable inventory. The first run 51376893928 exposed an incorrect constructor in the new regression fixture; the fixture was corrected before the passing exact-head run. A5 remains partial pending the wider 52-term definition-use reconciliation, historical/included enactment versions, external dependency intervals and A1/A2/A3 source dependencies.


### A5 — Section 1 child definition → section 7(5)(c) address-protection consumer

DVA anchors: s 1(1), “child”; s 7(5)(a)–(c), as substituted by Act 14 of 2021 s 13(c), GG 45824 printed p. 48; effective 14 April 2023 under Proclamation R.117 of 2023.

The existing Section7AddressProtectionFacts recorded a child-status proposition, and Section7AddressProtectionCompliant enforced the child-address non-disclosure condition pending a children's court inquiry. The section 7 consumer did not require the child-status proposition to consume the section 1 under-eighteen threshold or correlate the age evidence to the protected address subject.

Added Section7AddressProtectionDefinitionLink / Section7AddressProtectionDefinitionLinkedCompliant in ProtectionOrders.lean. When the child route is asserted, the link requires typed age evidence satisfying IsChild and a matching subject correlation. The wrapper preserves the existing paragraph (a) necessity, paragraph (b) safety-direction and paragraph (c) inquiry/non-disclosure rules. No age evidence is required where the child route is not asserted.

Regressions: age 17 positive; age 18 negative; wrong protected-subject identity negative; missing age evidence negative; and no-child/no-age-evidence boundary positive. Source: source/section-1-child-definition-section-7-address-protection-link.md and source/section-7-exact-gazette-collation.md.

**Status:** verified. Code head 55b1ba173dda7b2d43233b5328dcc182c8ce19aa; exact-head Lean CI passed in [run 51378048701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51378048701), including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full 74-target build and executable model inventory. A5 remains partial.


### A5 — Section 1 related person definition → section 7(5) address-protection consumer — 23 December 2026

DVA anchors: s 1(1), "related person"; s 7(5)(a)–(c), substituted by Act 14 of 2021 s 13(c), GG 45824 printed p. 48; effective 14 April 2023 under Proclamation R.117 of 2023.

The section 7(5) model protected the complainant or related person but accepted the related-person status as an unqualified role assertion. Added Section7RelatedPersonAddressProtectionDefinitionLink / Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant in ProtectionOrders.lean. The link requires typed related-person evidence for the exact complainant/address-subject pair, or exact complainant identity when the protected address belongs to the complainant. It composes with the existing child-definition link and correlates the same protected subject.

Regressions cover family, household and court-assessed close-relationship alternatives; no shared-residence condition is added to the related-person close route. Negative cases reject missing evidence, wrong complainant, wrong related person and complainant/address identity mismatch. A positive related-child case confirms that the s 1 child age evidence is for the same protected subject.

Source: source/section-1-related-person-definition-section-7-address-protection-link.md and source/section-7-exact-gazette-collation.md.

**Status:** verified. Code head `c44ec080f12dcfc21c2a6bcf2ee4ea6a97c3b1f9`; exact-head CI passed in [run 51381773487](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51381773487), including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full build and executable model inventory. A5 remains partial; ss 8 and 9 related-person uses, the full 52-term reconciliation and A1/A2/A3 dependencies remain open.


### A5 — Section 1 related person definition → section 9(1) weapon-seizure grounds — 23 December 2026

DVA anchors: s 1(1), "related person"; s 9(1)(a)–(b), substituted by Act 14 of 2021 s 15, GG 45824 printed pp. 50–52; effective 14 April 2023 under Proclamation R.117 of 2023.

The s 9(1) model distinguished its two aggregate seizure grounds but did not require the related-person target alternative in either paragraph to satisfy the section 1 definition. Added Section9RelatedPersonSeizureDefinitionLink / Section9RelatedPersonSeizureDefinitionLinkedCompliant. The paragraph (a) threat-target and paragraph (b) best-interests-target branches have separate typed related-person evidence, each tied to the same proceeding complainant and included in the corresponding aggregate ground. The other target alternatives remain independent.

Regressions cover family, household and court-assessed close-relationship routes; missing evidence; mismatched complainant; a related-person assertion not reflected in the aggregate ground; and the non-related "other person" boundary. The close-relationship route adds no shared-residence requirement.

Source: source/section-1-related-person-definition-section-9-seizure-link.md and source/section-9-exact-gazette-collation.md.

**Status:** verified. Code head `1a46510fc3649ffbe533904eeb97f596ba039a4f`; exact-head CI passed in [run 51382450022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51382450022), including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full build and executable model inventory. A5 remains partial; section 8(5) related-person use, the full 52-term reconciliation and A1/A2/A3 dependencies remain open.


### A5 — Section 1 related person definition → section 8(5)(a), (d) breach assessment — 23 December 2026

DVA anchors: s 1(1), "related person"; s 8(5)(a), (d), substituted by Act 14 of 2021 s 14(c), GG 45824 printed pp. 48–50; effective 14 April 2023 under Proclamation R.117 of 2023.

The section 8(5) assessment model used generic risk/prior-harm consideration fields and did not distinguish the complainant from a related-person target. Extended the canonical Section8BreachSAPSMemberDefinitionLink with separate related-person assertion/evidence pairs for s 8(5)(a) risk and s 8(5)(d) prior harm. Each supplied target must satisfy the section 1 definition relative to the same complainant and align with the corresponding consideration field. The complainant-only route remains available without related-person evidence.

Regressions accept family-member risk and household-member prior-harm routes; reject missing evidence, wrong complainant and a target satisfying no statutory related-person route; and preserve the no-related-person boundary.

Source: source/section-1-related-person-definition-section-8-breach-assessment-link.md and source/section-8-exact-gazette-collation.md.

**Status:** verified. Code head `a83c616cb154d3ae1ca37b556475b00e094f8ef1`; exact-head CI passed in [run 51384355264](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51384355264), including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full build and executable model inventory. A5 remains partial; the full 52-term reconciliation and A1/A2/A3 dependencies remain open.


### A5 — Section 1 related-person definition → harassment and related-person abuse forms — 23 December 2026

DVA anchors: s 1(1), "harassment" and "related person abuse", substituted by Act 14 of 2021 s 2, GG 45824 printed folios 6–8; commencement 14 April 2023 under Proclamation R.117 of 2023.

The harassment model allowed a related-person target in its enum without requiring the target to satisfy the s 1 definition. RelatedPersonAbuseFacts collapsed the four enacted routes into a generic target assertion and did not identify or qualify the related person. Added typed complainant/related-person correlation to HarassmentFacts and explicit route constructors plus typed target evidence to RelatedPersonAbuseFacts. The harassment target link applies only to the following/loitering routes; other mechanisms remain complainant-only. All four related-person-abuse routes now require a qualified related-person target and preserve the complainant-harm capability condition.

Regressions cover related-person following/loitering, complainant-only harassment, missing/wrong related-person evidence, all four related-person-abuse routes, wrong complainant and a target outside the statutory definition.

Source: source/section-1-related-person-definition-harassment-abuse-link.md; source/section-1-definition-identity-crosswalk.md; source/domestic-violence-act-116-of-1998.md.

**Status:** verified. Code head `f7d7e6af14a99ac5efe661036111ffb515c9550a`; exact-head CI passed in [run 51386327020](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51386327020), including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full build and executable model inventory. A5 remains partial; full 52-term reconciliation and A1/A2/A3 dependencies remain open.


## Whole-Act formalisation gap audit — 23 December 2026

The live `main` head was reconciled and the repository-level gap audit was recorded in `source/whole-act-formalisation-gap-audit-2026-12-23.md`. The audit confirms the 35-component structural inventory, 93 registered ActRule records and 52 section 1 definition anchors, but expressly distinguishes these inventories from paragraph-level legal disposition and substantive semantic implementation. The exact-head documentation commit is `07bc756d12698eff4ebf5d740c5a4ff96ee34ab9`.

**No completion status changes:** A1 remains open; A3 and A5 remain partial; B1 remains open; B2 remains open; B3–B10 remain partial. The successful CI run `51386712122` belongs to the pre-audit head `a802344e47663f9f5e4f8bc9f045796de1d3ec71`; it is not verification of a legal-completeness claim and is not CI for the new documentation commit.

**Next mandatory tranche:** build a paragraph-level B1 ledger for the Preamble, every section and inserted section, and the Schedule; map every ActRule record to its source unit; identify unmapped source units and catalogue-only rules; then execute B2 semantic remediation in dependency order. The ledger must record source/version, legal effect, all elements and exceptions, Lean anchor or reasoned non-mechanisable disposition, positive/negative/boundary tests, unresolved assumptions, reviewer and exact-head CI. No B1/B2 item may be marked complete by counting entries or relying on compilation.

### B1/B2 — Section 20 and Schedule semantic coverage tranche — 23 December 2026

Added an explicit five-target Schedule amendment inventory in `DomesticViolence/Schedule.lean` and a source audit mapping each target to its existing semantic model. The inventory distinguishes the CPA s 40(1)(q), FCA Schedule 2 item 7(e), PHA s 1(2), PHA s 10(5)(a), and Superior Courts Act s 47(1) limbs. The first draft's tautological helper propositions were removed; the retained theorem proves only the five-entry inventory count.

Source audit: `source/section-20-schedule-formalisation-audit-2026-12-23.md`.

**Status remains partial.** This does not establish paragraph-level source fidelity, full regression coverage, or formalisation of the external Acts. Exact-head CI is pending and must be checked against the final code head. Whole-Act B1/B2 remain open.

### B2 — Sections 21–22 semantic formalisation — 23 December 2026

**Scope:** DVA ss 21(1)–(2) and 22. Primary text checked against the Department of Justice consolidated Act updated to GG 48419 (14 April 2023) and original GG 19537 (2 December 1998).

Added `DomesticViolence/TransitionAndCommencement.lean` and integrated it into the aggregate and WholeAct imports. Section 21 now has a typed five-provision repeal inventory and a three-class savings rule (applications, instituted proceedings, granted interdicts), with predecessor-Act origin as the condition for deeming. Section 22 has a typed commencement gateway requiring presidential proclamation, Gazette publication and an identified date; the short title is separately represented.

Added regressions for the repeal inventory, all three savings classes, predecessor-origin and non-origin boundaries, and the commencement gateway and missing-proclamation boundary. Source audit: `source/sections-21-22-repeal-savings-commencement-formalisation-2026-12-23.md`.

**Status:** semantic gap closed provisionally, pending exact-head CI and independent legal review. This does not close A1/A3, B1, B2 as a whole, or the Act. The predecessor Act's substantive law is intentionally outside the DVA savings interface.

### B2 — Preamble and Schedule semantic refinements — 23 December 2026

**Preamble:** Added `DomesticViolence/Preamble.lean` as a typed interpretive-context representation. It preserves six recognitions, two constitutional matters, four international matters and three statutory purposes. It does not convert recitals into independent offence elements or procedural powers. Regressions verify the separate inventories. Source: `source/preamble-interpretive-context-formalisation-2026-12-23.md`.

**Schedule / s 20:** Refined PHA s 1(2) to model non-exclusion from applying under the PHA, rather than implying an actual second application. Refined PHA s 10(5)(a) to distinguish refusal to issue a protection order from refusal to impose a condition or other order. Regressions cover both protected outcomes across both statutory alternatives. Source: `source/section-20-schedule-formalisation-audit-2026-12-23.md`.

**Verification:** CI runs for these refinements must be checked at the exact code head; earlier failures exposed duplicate imports caused by importing the new Preamble/transition modules both directly in the aggregate and transitively through WholeAct. The duplicate direct imports have been removed. Do not mark these increments verified until the latest exact-head run succeeds.



## Whole-Act audit execution update — 23 December 2026

- **B1/B2 remain OPEN — critical.** The 35-component / subsection inventory is a structural index only. It does not yet enumerate every paragraph and subparagraph with source version, legal disposition, model anchor, tests/proofs and reviewer. The 93 ActRule rows remain descriptive until individually reconciled.
- **CI defect found and corrected:** run 51391117705 passed the Lean build but failed the executable inventory due to duplicate `Section21SavingsFacts` declarations in `Offences.lean` and `TransitionAndCommencement.lean`. The new transition model now uses `Section21TransitionSavingsFacts` / `Section21TransitionSavingsRule`; regression references were updated. Commits: `521eb62d4c62d89e65f4cc994d728509782f9376`, `c4ff076a6927f970efdd420ca8fbc0203b610041`. Exact-head run 51391861428 was queued at documentation time; no pass is claimed.
- **Next work is provision reconciliation, not catalogue expansion:** build a source-backed B1 ledger, map all 93 ActRule rows to provision IDs, classify semantic maturity, and then implement uncovered rule elements with positive/negative/boundary tests.
- **A1/A3 remain open.** Official source version limits and the section 6A commencement exception remain explicit. Independent South African legal review remains a separate acceptance gate.


**Section 21 consolidation (23 December 2026):** removed the older generic savings structure/predicate from `Offences.lean` and routed its regression through the typed section 21 transition model. This eliminates the duplicate semantic definition as well as the namespace collision. Code commits: `c033adae3511ee08959b0ab7e5e4d058ef2d1524`, `d0f8884816f36e0e05b8e25ab0433ed01108f03d`. Exact-head run 51392034655 is queued; no pass is claimed. B1/B2 remain open.


## B1/B2 execution additions — 23 December 2026

- Created `source/b1-source-unit-locator-ledger-2026-12-23.md`: the original structural extraction contained 624 rows (35 whole-provision headings and 589 parenthesised-label candidates). The current ledger now has 626 rows after adding two manually identified unnumbered operative units (s 11(1)(a) exclusion proviso and s 12(1) jurisdictional conclusion). Selected rows now carry bounded primary-source dispositions; the remainder are still unassessed. This is a locator baseline and partial reconciliation, not a completeness claim.
- Created `source/b2-actrule-93-row-crosswalk-2026-12-23.md`: all 93 `wholeActRules` entries now have stable `AR-nnn` IDs and their current statutory anchors. All are explicitly catalogue descriptors pending individual mapping to substantive Lean declarations and tests.
- The next execution pass must reconstruct nested statutory locators, connect the two ledgers, and classify each rule's semantic maturity. B1 and B2 remain OPEN.
- Schedule count corrected: four enactments, five provision-level amendments. New distinctness theorem and executable regressions committed. This is a bounded consistency improvement, not Schedule completion.


## B1/B2 join and Schedule verification update — 23 December 2026

- B1 locator baseline created with 624 original rows (35 whole-provision headings and 589 parenthesised-label candidates); the current ledger has 626 rows after two unnumbered operative units were added. Selected bounded source tranches have been reconciled; the remaining hierarchy and primary-source mapping are outstanding.
- B2 crosswalk created for all 93 `wholeActRules` rows. A coarse join finds at least one section/label candidate for all 93/93; this is not a semantic match and does not close B2. Detailed mapping: `source/b2-actrule-93-row-crosswalk-2026-12-23.md`.
- Schedule refinement now tests five distinct amendment provisions across four enactments, plus negative CPA actor/subject and Superior Courts Act boundary cases. Exact-head CI passed in run 51393151162 for code head `ff2954cd57b791a18e808423f328cefe6d664e51`, including the executable model inventory.
- B1/B2 remain OPEN. Next: reconstruct nested provision IDs, validate all joins against primary Gazette/amending text, and replace catalogue-only descriptors with tested substantive models or reasoned non-mechanisable dispositions.


**Section 21(2) semantic correction (23 December 2026):** added the previously missing requirement that a predecessor-Act application, instituted proceeding or granted interdict must have been pending at the commencement of the DVA. The transition predicate now requires both predecessor-Act origin and pending-at-commencement status. Regressions cover all three matter classes and reject non-pending matters. The descriptive `ActRule` row was aligned. Code commits: `e09b5929263bc42338a653258a9dfa244431d6f9`, `f53480a5608a9522725c62cbcde7ea82b8dfedcc`, `29e239e566119cee469a9b9b0f5e1cd4fc8c0a4d`. Exact-head CI pending; do not mark s 21 closed until it passes and source review confirms all savings effects.


**Section 21 regression integration:** CI run 51394497858 and its descendant 51394550838 failed in the executable verification build because a second, older section 21 regression still passed predecessor-Act origin without pending-at-commencement. This was a stale test, not a Lean build failure. The remaining example was corrected in `453ef51d753d3fab57f4875a773ac75e8c5f2542`. Exact-head run 51394740990 is in progress; do not mark the correction verified until it passes.


**Section 21/22 verification update:** corrected exact-head run 51394740990 passed for code head `453ef51d753d3fab57f4875a773ac75e8c5f2542`. It includes the newly required pending-at-commencement condition, all three saved matter classes, negative non-pending/non-originating cases, distinct repeal/savings inventories, and s 22 short-title/commencement boundary tests. The earlier intermediate failures were stale regression references and are retained in the audit record. Section 21/22 code verification is now green; B1/B2 and A1/A3 remain open.


### A1 current-component source crosswalk — 23 December 2026

Created `source/a1-current-act-to-source-register-crosswalk-2026-12-23.md`. It maps all 35 current Act components (Preamble, s 1, sections 2–22 including inserted provisions, and Schedule) to their amendment operation, effective version/interval, and existing source collation records. The crosswalk reconciles the provision-version register and the section-level source-status records without duplicating completed textual collation. It expressly preserves the s 6A commencement exception, s 19A publication commencement, s 17(1)(d) 2024 overlay, and the original/current s 20 distinction. **This closes only the component-to-source-record navigation gap.** B1's nested paragraph hierarchy and legal disposition, A1's remaining currency/discrepancy review, B2's semantics and independent legal review remain open.


**A1 discrepancy and crosswalk increment (23 Dec 2026):** 35/35 current Act components are now mapped to source-operation/version records. A consolidated discrepancy register distinguishes corrected transcription defects, PDF/OCR artefacts, secondary-publication variances, typographic normalisations and U-053 (open). A stale s 3 quotation in the exact-collation note was corrected from “who” to the Gazette's “whom”; the earlier two s 3 corrections are now consistently recorded. The s 9 duplicated “be” is resolved as a text-layer artefact by printed-image evidence. A1 remains open for U-053, bounded currency confirmation, any specific uncovered fragment and independent legal review. No blanket character-by-character redline is required.


**A1/A3 official currency refresh (23 Dec 2026):** the current official Government DVA record still lists the same five principal-Act amending Acts. GN R.7372/2026 is classified as a delegated Regulations amendment. The DOJ consolidated Act remains updated to GG 48419 (2023), and Act 15/2023 s 19 remains separately sourced for the 2024 s 17(1)(d) text. The 2025 Justice Ministerial reply identifies s 6A as the unoperationalised section; no later commencement proclamation was located in the targeted refresh. Evidence: `source/primary-act-currency-review-2026-12-23.md`. Bounded currency refresh complete; A1/A3 are not closed.


**B1 nested source-unit extraction (23 Dec 2026):** added `source/b1-nested-source-unit-register-2026-12-23.md`. The current comparison transcription yields 35 components, 52 s 1 defined-term parents and 590 labelled candidates, excluding three compound cross-reference continuations. Provisional parent paths are supplied; ten repeated paths and the 589-to-590 delta are flagged for manual reconciliation. Preamble recital clauses and Schedule table rows remain to be added. This is structural progress only; B1/B2 remain open.


**B1 hierarchy correction (23 Dec 2026):** the first automated pass produced false duplicate paths because Roman numerals were treated as letters and two provisions contain nested repeated-letter lists. Those rules are corrected. The current nested register now has 35 components, 52 definition parents, 589 labelled candidates, four excluded cross-reference continuations and zero repeated candidate paths. It remains provisional pending primary-source validation, legal-effect classification and semantic/test links. B1 remains open.


**Original Preamble OCR artefact corrected (23 Dec 2026):** removed a stray “S” that was the marginal line number 5, confirmed against the original Gazette page image. No Preamble words were removed. The B1 line locators were regenerated after the one-line correction.


**B1 Preamble/Schedule supplement (23 Dec 2026):** explicit units are now registered for the long title, 6/2/4/3 Preamble inventories, enacting formula, Arrangement of Sections and all four Schedule parent rows/five amendment limbs. See `source/b1-preamble-and-schedule-source-units-2026-12-23.md`. Also removed a stray “S” that the original Gazette image shows to be marginal line number 5, not statutory text; B1 source locators were regenerated. Structural identification is advanced; Gazette/legal-effect validation remains open.


**B2 tranche 1 — AR-001 to AR-007 (23 Dec 2026):** the first seven ActRule entries now have declaration-level dispositions. AR-001/002/003/005 have substantive predicates or definition links; AR-004/006 remain partial because shared good-faith/confidentiality facts are not linked to the exact report/actor; AR-007 now directly reuses the full s 2B failure predicate for s 17(4), with negative regressions. Source: `source/section-2b-17-4-offence-link.md`. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. AR-008–AR-093 still require semantic reconciliation.


**B2 status (23 Dec 2026):** the 93-row catalogue was rebuilt from the exact Lean inventory. AR-001–AR-074 now have declaration/proof mappings; AR-004 and AR-006 remain partial; AR-075–AR-093 remain unassessed. The B1 exact source-unit ID join remains outstanding. The AR-048/049 ordinal correction restores s 6A(1) and s 6A(2)–(3) in the correct order. s 17(4) exact offence identity link passed CI run 51400283767. See `source/b2-actrule-93-row-crosswalk-2026-12-23.md`.


**Sections 18(3)–(5) and 18A (23 Dec 2026):** added Act-level predicates and boundary regressions for national instructions, SAPS misconduct/notice/discipline, Parliamentary submissions and six-monthly reports, plus the clerk-directive lifecycle. Both increments passed exact-head CI: 51402859086 (s18(3)–(5)) and 51403008586 (s18A). See `source/sections-18-3-to-5-formalisation-2026-12-23.md` and `source/section-18a-act-level-formalisation-2026-12-23.md`. B1 source-unit joins and independent legal review remain open.


**B2 declaration mapping (23 Dec 2026):** all 93 ActRule entries now have candidate Lean declaration/proof mappings. AR-004 and AR-006 remain partial; the other 91 are mapped to substantive or commencement-conditional models. The exact B1 source-unit ID join and per-unit legal-effect audit remain open. s 18(3)–(5) and s 18A new models passed exact-head CI runs 51402859086 and 51403008586. See `source/b2-actrule-93-row-crosswalk-2026-12-23.md`.


**Section 12 semantic implementation (23 Dec 2026):** replaced the former nonempty-label jurisdiction sketch with area-specific alternative gateways in `DomesticViolence/ProceedingsAndCosts.lean`. The model covers both parties' permanent/temporary residence, study, business and employment, the cause-of-action location, the absence of a minimum-period threshold, and nationwide enforceability as a separate consequence. Positive/negative regressions are in `Verification.lean`; source and design record: `source/section-12-jurisdiction-formalisation-2026-12-23.md`. The B2 AR-068 row now points to the operative model. Section 12 passed exact-head CI at code commit `070d2243d39b24f9ab3c3dfdc4369097337e6328` (run 51407180087). The subsequent reporter-mismatch test additions are pending their own build.

**Sections 2A(3) and 2B(3) identity linkage (23 Dec 2026):** protection records now bind to the same nonempty report ID and reporter/functionary ID as their originating statutory report. Protection-side IDs are concrete `Nat` keys; report-side optional IDs must be present and match. Positive, mismatched-ID and missing-ID regressions are in `Verification.lean`; B2 rows AR-004 and AR-006 now reflect the linked model. The base identity-link implementation passed run 51407180087; reporter-mismatch regressions also passed exact-head CI in run [51407503998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51407503998).


## Superseding B1/B2 status reconciliation — 23 December 2026

Some earlier tranche notes above say AR-004/006 are partial or AR-075–093 unassessed. Those statements describe earlier checkpoints and are superseded by the current registers:

- **B1 structure:** the corrected nested register now has 35 Act components, 52 s 1 definition parents and 589 labelled candidates; four cross-reference continuations are excluded, zero duplicate candidate paths remain after explicit contextual nesting for ss 6, 11 and 17. The Preamble and Schedule unnumbered units are separately inventoried. The section 17 penalty branches (i)/(ii) are correctly nested as siblings beneath s 17(1), with (aa)/(bb) beneath each branch. These remain provisional locators derived from the 3 April 2024 comparison transcription, not Gazette-verified canonical IDs. Exact B1 source-unit joins and legal-effect dispositions remain open.
- **B2 declaration map:** all 93 ActRule entries have declaration/proof mappings. AR-004 and AR-006 are no longer partial at the declaration/identity-link level: the same nonempty report and reporter/functionary keys are required, with positive, mismatched-report, mismatched-actor and missing-key regressions. The base implementation and mismatch regressions passed exact-head CI run [51407503998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51407503998). AR-048/049 remain commencement-conditional for s 6A.
- **B2 is not closed:** the exact B1 source-unit ID join, per-unit element/exception/version reconciliation, any missing semantic models, and independent South African legal review remain outstanding.


**A5 “residence” consumer increment (23 Dec 2026):** added `IsDvaResidence` for the s 1 definition and linked s 13(1)(a)'s residence service route to typed evidence of natural-person residential use. Tests cover missing evidence, non-residential use, the residual “other place” category and the non-residence service-place boundary. s 3A, s 4A, s 7 and the domestic-relationship shared-residence consumer links remain open. See `source/section-1-residence-definition-section-13-service-link-2026-12-23.md`. Exact-head full CI passed in [run 51766279832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51766279832), code head `ab18b68f49cbbb25f49fdea0f1d33f9542315527`.


**A5 “residence” consumer increment — s 7 (23 Dec 2026):** added `Section7ResidenceDefinitionLink` for s 7(1)(c)–(e). Shared-residence/part exclusions require a defined residence and a matching complainant/respondent relationship; complainant-residence exclusions require the complainant-use link without adding a shared-residence condition. Tests reject missing residence evidence and residence-ID mismatch. s 3A, s 4A and the s 1 domestic-relationship consumer remain open. See `source/section-1-residence-definition-section-7-protection-link-2026-12-23.md`. Exact-head full CI passed in [run 51766279832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51766279832).


**A5 “residence” consumer increment — s 4A (23 Dec 2026):** added `Section4AResidenceDefinitionLink` for the application and `Section4ANoticeResidenceDefinitionLink` for the court's notice gateway. Both require typed qualifying residence evidence and the same complainant/respondent relation; the notice link is tied to the sworn-information record. s 3A and the s 1 domestic-relationship shared/formerly-shared-residence consumer remain open. See `source/section-1-residence-definition-section-4a-monitoring-link-2026-12-23.md`. Exact-head full CI [52338297511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338297511) passed; accepted.


**A5 “residence” consumer increment — s 3A (23 Dec 2026):** the s 3A(1) private-residence gateway now requires evidence of (i) a place qualifying under s 1 “residence”, (ii) the distinct private-residence character, and (iii) the potential information-holder at that same place. A defined residence is not presumed private. Positive and negative regressions added; exact-head CI passed in run [51413162856](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51413162856). See `source/section-1-residence-definition-section-3a-private-residence-link-2026-12-23.md`. Other definition consumers and the Act-wide A5 reconciliation remain open.


**Section 4A(10) execution residence continuity (23 Dec 2026):** directed visit/entry now requires the execution record to match both the issued notice ID and the qualifying joint-residence ID already established by the notice's sworn-information assessment, in addition to same qualified SAPS member and prescribed manner. Positive, wrong-notice and wrong-residence regressions passed exact-head CI [51414443607](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51414443607). See `source/section-4a-execution-notice-residence-continuity-2026-12-23.md`.


**A5 “residence” consumer increment — s 13(1)(b) (23 Dec 2026):** added typed link from the shared-residence hand-service condition to a qualifying section 1 residence and the same complainant/respondent pair. Both statutory document branches retain their separate personal-hand-service conditions. Wrong-respondent and no-shared-residence boundary regressions passed exact-head CI [51415179515](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51415179515). See `source/section-13-shared-residence-service-definition-link-2026-12-23.md`.


**A5 term-level closure — “residence” (23 Dec 2026):** all identified s 1 residence consumers in the current comparison snapshot are now linked: s 3A, s 4A application/notice/execution, s 7, s 13(1)(a) and (b), plus the s 1 close-relationship route. Exact-head CI runs: 51413162856, 51412644023, 51414443607, 51409803123 and 51415179515. This is one term out of the 52-term definition audit; A5 remains open for the other terms, source-unit joins and version reconciliation.


**Section 13(1)(a) affected-recipient identity (23 Dec 2026):** `Section13ServiceRecipientIdentityLink` now binds the person affected by the document to the same identity recorded as served. Regressions reject mismatched and missing recipient identities. Exact-head CI passed [51416087730](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416087730). See `source/section-13-affected-recipient-identity-link-2026-12-23.md`. The identity token is not proof of physical service.


**Section 13(1)(c) judicial finding (23 Dec 2026):** alternative service now requires a supported evidence basis and a finding by the court itself when an alternative order is made. Regressions reject an applicant's purported finding and an unsupported evidence basis; no-order case remains conditional. Exact-head CI passed [51416606028](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416606028). See `source/section-13-alternative-service-judicial-assessment-2026-12-23.md`.


**Section 15(2) costs recipient identity (23 Dec 2026):** the mandatory respondent costs order is now tied to the same respondent identity named in the final protection order. Positive, wrong-respondent and missing-identity regressions passed exact-head CI [51417201081](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51417201081). See `source/section-15-mandatory-costs-respondent-identity-link-2026-12-23.md`.


**U-076 — s 15(2) to s 5B(6)/(7) cross-reference anomaly (23 Dec 2026):** the enacted s 15(2)(c) refers to information in s 5B(6), and s 15(2)(d) refers to removal/disabling under s 5B(7), but the enacted s 5B(6) is the removal order and s 5B(7) is respondent notification. The exact cross-references are preserved in the source transcription and Lean field labels; no silent correction is made. Independent South African legal interpretation is required. See U-076, source/section-15-exact-gazette-collation.md, and source/sections-5b-5c-electronic-communications.md.


**Section 10 applicant-role consistency (23 Dec 2026):** the role in the written s 10(1) application is now linked to the s 10(2) merits flag. This preserves the complainant-only free-and-voluntary proviso and prevents either evasion or over-imposition on a respondent applicant. Positive complainant/respondent cases and mismatch rejection passed exact-head CI [51418944812](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51418944812). See source/section-10-application-merits-role-link-2026-12-23.md.


**A5 “court” definition increment — s 12 (23 Dec 2026):** added district identity to the defined court qualification and linked it to s 12 territorial jurisdiction. A valid Magistrates' Court for the same district is required; wrong-district and non-Magistrates' Court cases are rejected. Exact-head CI passed [51420705037](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51420705037). This closes s 12 only; other judicial decision/power consumers remain open.


**A5 “court” definition increment — s 11(2)(b) (23 Dec 2026):** linked the discretionary additional-publication restriction to a qualified Magistrates' Court and the interests-of-justice condition. The unconditional party-identification ban remains independent. Exact-head CI passed [51421322164](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51421322164). See `source/section-1-court-definition-section-11-publication-link-2026-12-23.md`.


**A5 “court” definition increment — s 13(1)(c) (23 Dec 2026):** an alternative-service order now requires a supported finding by a Magistrates' Court satisfying the section 1 court definition. This condition activates only if the alternative order is made. Non-Magistrates' Court and no-order boundary regressions passed exact-head CI [51422529786](https://github.com/zharia/legal-za-domestic-violence-act).


## Active B2 execution record — section 15(1) discretionary costs identity

**Status:** Implemented; exact-head CI pending.  
**Provision:** DVA s 15(1).  
**Acceptance target:** The identity of the party whose conduct grounds the court's discretionary costs power must be the identity of the party against whom that costs order is made. Preserve the statutory alternative grounds (frivolous, vexatious or unreasonable conduct) and do not silently add evidential-record sufficiency as a statutory element.  
**Implementation:** `DomesticViolence/ProceedingsAndCosts.lean`, `DomesticViolence/Verification.lean`; source note `source/section-15-1-discretionary-costs-party-identity-link.md`.  
**Commits:** `a31dcb71f39e5db921862fd12171e6868bb2e582`, `b4590a82c2cf92b97e9b0baa6dbfea32345ee23d`.  
**CI:** [51422825116](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51422825116), queued when recorded.  
**Boundary:** This closes only this identity relation. It does not close B2, section 15, A1/A3 or any whole-Act completion gate.


## Active B2 execution record — section 14 representation identity

**Status:** Implemented; exact-head CI pending.  
**Provision:** DVA s 14.  
**Acceptance target:** A representation event must attach to the party to the proceedings who is being represented, and the representative must satisfy the legal-representative qualification. The entitlement remains permissive, not compulsory.  
**Implementation:** `DomesticViolence/ProceedingsAndCosts.lean`, `DomesticViolence/Verification.lean`; source note `source/section-14-representation-identity-link.md`.  
**Commits:** `6bab9b4ae72dbbb623c0a74ae69505cad47ff578`, `91bff88c3e3198e2277f63fc18793b12922ffac3`.  
**CI:** [51423202048](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51423202048), queued when recorded.  
**Boundary:** Qualification remains an explicit input pending a source-anchored definition; no general legal-profession regime is imported. This does not close B2 or s 14 as a whole.


## Continuation control — exact status reconciled 23 December 2026

Read `docs/ACTIVE_EXECUTION_HANDOFF.md` before undertaking further work. It is the authoritative operational handoff: exact mission, no-branch/main-only constraints, current verified SHA, exact-head CI, recent changes, known failures and their correction, unresolved gates, legal/source anomalies, whole-Act acceptance criteria and immediate next tasks.

**Current verified code head:** `dc0172f7a271eb1d2675cc1d71d848a068ab6273`.  
**Exact-head full Lean CI:** [51424260633](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51424260633) — success, exact SHA match.

The section 14 and section 15(1) entries above were written while CI was pending. Their code and regressions are included in the later successful exact-head run 51424260633. The section 13(2) proof failures were resolved by case analysis on `Section13FeeBeneficiary`, selecting the complainant or respondent scheme-coverage conjunct as appropriate. Treat the earlier “CI pending” statements as superseded, not current.

**Still open:** A1 source authority/version reconciliation; A3 commencement reconstruction; A5 full definition-use audit; B1 canonical source-unit/Gazette/effective-interval joins; B2 semantic assessment of all 93 ActRule entries against exact source units; B3–B10 substantive coverage; source anomalies and independent South African legal review. No whole-Act completion claim is justified.


**Section 11(1)(a) support-person count correction (23 December 2026):** the support-attendance predicate previously allowed a putative support attendee with a zero count for the party being supported. The predicate now requires the attendee to be included in a non-empty party-specific set of 1–3 persons. Separate complainant/respondent limits remain independent. Positive three-person and negative four-person regressions remain; new zero-count regressions reject both party routes. Source note: `source/section-11-support-person-count-boundary-2026-12-23.md`; B2 AR-066 crosswalk updated. Exact-head CI [51425699968](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51425699968) passed against `b5be079c43eab634a6ae69329b71a12f6f6bb96a`. B8 remains partial; no whole-Act completion is claimed.


**B1/B2 candidate ID join increment (23 Dec 2026):** all 93 ActRule entries now link to at least one B1 snapshot ID in `source/b1-b2-candidate-source-unit-id-join-2026-12-23.md` (460 distinct candidate IDs in the current output relation; 19 IDs shared across AR entries). This is an explicit source-ID navigation join only. Validate every parent/child path, Gazette locator, version interval and legal-effect class; assess semantic coverage per unit. The 52 s 1 definition parents and unnumbered Preamble/Schedule units remain separate work. B1/B2 are not closed.


## Latest verified increments — section 17 and section 18(4) (23 December 2026)

- **Section 17 offence/penalty versioning:** original and amended s 17(1) penalty bands are keyed to offence date; s 17(1)(d) affidavit/declaration routes are versioned across Act 14/2021 and Act 15/2023; provider/employee penalty profiles remain separate. Exact-head full CI [51446739659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51446739659) passed for code head `f56089f29b80a037783ecbf1b11e9d60228224a0`.
- **Section 17 B1 bounded validation:** 16 candidate source units covering s 17(1) through s 17(4), including nested penalty bands, have been checked against Act 14/2021 s 22 p. 56 and the Act 15/2023 s 19 overlay for s 17(1)(d). See `source/section-17-b1-hierarchy-validation-2026-12-23.md`. This does not close the remaining B1 register.
- **U-077:** enacted s 17(3) cites s 5B(1)(a)–(d), while the offence-creating paragraphs are s 5B(11)(a)–(d). Both are preserved in Lean; independent legal interpretation remains open. See `docs/UNRESOLVED_ISSUES.md`.
- **Section 18(4):** the actual-failure notification and alleged-failure discipline branches are distinguished; the allegation must concern an Act obligation or national instruction; same-member/same-failure identities are linked across referral and discipline. Exact-head full CI [51447120248](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51447120248) passed for code head `572dde8e10a2dd2791962c0dce7ddaf31d751269`. Source note `source/section-18-4-saps-failure-identity-link-2026-12-23.md`.



## Latest verified increment — section 18(1) authorisation identity (23 December 2026)

`Section18AuthorisationIdentityLink` now ties the prosecutor to the DPP or the senior member actually designated in writing, and ties that designation to the same DPP whose authority is invoked. Positive DPP/senior-member routes and negative substituted-senior/substituted-DPP regressions passed exact-head full CI [51447621686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51447621686), code head `99d7dcaf90b3903a93f9582ad9e8a6613ae1b7ed`. Source note: `source/section-18-1-authorisation-identity-link-2026-12-23.md`. The external NPA Act qualification/appointment interface remains open.


## Latest verified increment — section 18(2) DPP consultation coverage (23 December 2026)

`Section18DPPConsultationCoverage` and `Section18PolicyDirectiveCompleteConsultationLink` now require consultation with every identity in a nonempty, source-backed complete DPP set, while preserving the Minister definition/identity link. Positive full coverage, omitted-DPP rejection and incomplete-set-evidence rejection passed exact-head full CI [51448206935](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51448206935), code head `0af33fa5fd243317a9c0ea7da7128e75e4150898`. Source note: `source/section-18-2-dpp-consultation-coverage-2026-12-23.md`. The officeholder set remains an external evidence input; no fixed DPP count is encoded.


## Latest verified increment — section 18(3) instruction identity and member qualification (23 December 2026)

`Section18NationalInstructionIdentityLink` now binds the same National Commissioner, issued/Gazette-published/applied instruction, and qualified SAPS member. Regressions cover positive identity continuity, substituted instruction, substituted issuer, unqualified member and no-applicable-instruction boundary. Exact-head full CI [51448795951](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51448795951) passed for code head `419145be4233532564f57ada8ff14fe32dddeb9f`. Source note: `source/section-18-3-national-instruction-identity-link-2026-12-23.md`. National Instruction 7/1999 and revisions remain unformalised at instrument level.


## Latest verified increment — section 18B joint issuer identity (23 December 2026)

The five statutory departments must be represented exactly once; each issuer must qualify as Director-General for that department, match the issuing-person identity, and belong to the same joint directive set. Positive and negative coverage/identity regressions passed exact-head full CI [51450095499](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51450095499), code head `59627cf699ee6885d967c214c744ab6b6c20dadf`. Fourteen B1 units for s 18B(1)–(4) were checked against Act 14/2021 s 24, printed pp. 58–60. Source note `source/section-18b-joint-issuer-identity-2026-12-23.md`. U-003 remains open for final directives and lifecycle evidence; no single combined Gazette notice is assumed.


## Latest verified increment — section 18B integrated directive compliance (24 December 2026)

\`Section18BFullDirectiveCompliant\` now requires the same five-department joint issuer set, all seven Cabinet and three additional office consultations, the same directive-set identity and lifecycle evidence, and all mandatory content under s 18B(2)(a)–(h) and s 18B(3). Positive and negative regressions cover issuer/consultation identity, incomplete consultation, missing required service/content clusters, omitted disciplinary content and a mismatched consultation set.

\`Section18BInstrumentLifecycleEstablished\` no longer treats duplicated aggregate consultation flags or post-issuance audit review as statutory validity conditions. Explicit consultation records prove consultation; \`Section18BPostIssuanceAuditReviewed\` is separate audit evidence.

Exact-head full CI passed [51465165670](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51465165670), code head \`ef7df248eb0f92a411348cf7ba2df06e96bb16f1\`. Source note: \`source/section-18b-integrated-directive-compliance-2026-12-24.md\`. Fourteen B1 s 18B units checked against Act 14/2021 s 24, GG 45824, pp. 58–60. U-003 actual directive and lifecycle evidence remains open.


## Latest verified increment — section 19 versioned regulation power (24 December 2026)

The original s 19(1) power and Act 14/2021 s 25 substituted power are modelled separately, with the 14 April 2023 commencement boundary. The substituted subject set includes financial assistance to complainants/respondents without means for an Act service fee and to witnesses attending Act proceedings; State-funded legal aid in appropriate cases after Legal Aid South Africa consultation for the five statutory recipient classes; prescribed forms/matters; and necessary/expedient matters. The model does not treat the regulation-making power as an automatic benefit entitlement.

\`Section19FullRegulationCompliant\` binds subject scope and s 19(2) procedure to the same regulation date and Minister designation. Regressions cover version boundary, recipient/means/fee/attendance conditions, legal-aid scope, prior parliamentary submission, conditional Finance consultation, offence creation and one-year penalty ceiling.

Exact-head full CI [51466728868](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51466728868) passed, code head \`aaeb3f1a700f7d5859b254e857ddbc79c8680e10\`. Twelve s 19 B1 statutory units checked against Act 116/1998 GG 19537 p. 20 and Act 14/2021 s 25, GG 45824 pp. 60–62. Source note: \`source/section-19-versioned-regulation-power-2026-12-24.md\`.

AR-089 remains partial pending full delegated-instrument source/version/effect assessment, B1/B2 closure and independent legal review.

## Latest verified increment — Regulation 7(1A) Form 6A information-flow join (24 December 2026)

R.5966's office-use-only Form 6A handling is now joined to the same application identity across the Regulation 7 application, office-use record and respondent-service bundle. The office-use and respondent-service destinations are typed separately; the respondent-facing bundle must be empty of Form 6A fields. Positive and negative regressions cover a valid same-application flow, substituted application identity and leaked field.

Exact-head full CI [51479331611](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51479331611) passed against code head `03344c1420eef205dd5e69aebd0214f53758d00a`. Source note: `source/regulation-7-form6a-integrated-information-flow-2026-12-24.md`.

**D4 remains partial:** determine required/optional and conditional fields from the prescribed instrument, complete field-level source reconciliation, and test the actual capture/storage/service-bundle integration. Do not infer additional privacy restrictions or treat the model-level bundle as evidence of deployed enforcement.
## Latest verified increment — DVA Schedule CPA s 40(1)(q) identity join (24 December 2026)

The warrantless-arrest suspicion assessment is now tied to the same person and same alleged act as the DVA-definition and offence-under-any-law classifications. This prevents a mismatched person/incident join without turning the suspicion-based trigger into proof of actual commission. Regressions cover substituted person and act identities plus existing actor, suspicion, DVA-act and offence boundaries.

Exact-head full CI [51480026364](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480026364) passed, code head `f24dec479f1aeb55f15dcb156036f0a62090ea20`. Source unit `DVA:schedule:CPA:s40(1)(q):L2159`; source note `source/schedule-cpa-s40-person-act-identity-link-2026-12-24.md`.

**Section 20/Schedule remains partial:** complete the corresponding semantic/source-version audits for FCA Schedule 2 item 7(e), PHA s 1(2), PHA s 10(5)(a) and Superior Courts Act s 47(1), then complete B1/B2 disposition and legal review.
## Latest verified correction — FCA Schedule 2 item 7(e) offence class (24 December 2026)

Corrected a material source-classification error: DVA Schedule 2 item 7(e) does not add a protection-order ground. It includes crimes/offences under the DVA or PHA in FCA Schedule 2's list for an unfitness enquiry under s 103(2). The separate final-protection-order ground is in FCA s 102(1)(a).

The corrected Lean model requires a crime/offence in one of the two named statutory classes and binds the accused to the person subject to the enquiry. It does not impose a protection-order requirement or import item 7(a)–(d)'s express sentence qualifier. Negative tests reject no offence and substituted accused identity.

Exact-head full CI [51480728687](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480728687) passed, code head `8d4fdd5418868d7aec5fc2db9be571960d897dcc`. Source note: `source/schedule-fca-item-7e-offence-class-correction-2026-12-24.md`. The former order-based model is superseded. AR-091/Schedule remains partial pending PHA s 1(2), PHA s 10(5)(a), Superior Courts Act s 47(1), B1/B2 closure and legal review.
## Latest verified FCA item 7(e) refinement — s 103(2) conviction gateway (24 December 2026)

The FCA Schedule 2 item 7(e) model now includes the s 103(2)(a) conditions: conviction of a DVA/PHA crime or offence, exclusion where the offence is already contemplated in s 103(1), and identity continuity between the convicted person and enquiry subject. The s 103(1) overlap is explicit external-law input. Tests reject missing conviction, s 103(1)-covered offence and substituted person.

Exact-head full CI [51481440044](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51481440044) passed, code head `3351c81af65c111e1545f89c9e79a61449f2678c`. Source note: `source/schedule-fca-item-7e-offence-class-correction-2026-12-24.md`. The previous order-based model is superseded.
## Latest verified Schedule increment — PHA s 1(2) same-person link (24 December 2026)

The person who may apply for DVA harassment relief is now explicitly the same person applying under the PHA. This prevents cross-person borrowing of eligibility without compelling a second application. Regressions cover positive same-person entitlement and rejection of a substituted PHA applicant.

Exact-head full CI [51482184601](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51482184601) passed, code head `d37bf99c4039dd16233c339c1b8a297c71199bc6`. Source note: `source/schedule-pha-s1-2-same-person-link-2026-12-24.md`. Remaining Schedule limbs: PHA s 10(5)(a) and Superior Courts Act s 47(1).

## Latest verified Schedule increment — Superior Courts Act s 47(1) (24 December 2026)

The DVA Schedule's s 47(1) interface now distinguishes the DVA application exception from the independent subpoena-consent restriction. Subpoena consent is typed by the judge's capacity: head of court for an ordinary judge, Chief Justice for a head of court, and President of the Supreme Court of Appeal for the Chief Justice. The model does not treat s 47 compliance as a general grant of authority. Positive and negative regressions cover all three authority mappings, non-DVA summons/notice-of-motion process, incorrect/absent consent and the fact that a DVA application does not waive subpoena consent.

Exact-head full CI [51553349213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51553349213) passed against semantic code head `0c23db3777bcb43a0ddbd16c33298b08109b7959`. Source unit `DVA:schedule:SCA:s47(1):L2209`; source note `source/schedule-sca-s47-1-role-specific-consent-2026-12-24.md`. PHA s 10(5)(a) remains the next Schedule semantic tranche. Section 20/Schedule remains partial.


## Latest verified Schedule increment — PHA s 10(5)(a) competence and complainant continuity (24 December 2026)

The PHA s 10(5)(a) interface now preserves the statute's distinct protected outcomes. Refusal to issue a protection order is protected without an additional competence qualifier; refusal to impose a condition or make another order is protected only where the court is competent to impose or make that relief under PHA s 10. The two gateway alternatives remain disjunctive: the complainant is not in possession of a DVA harassment protection order, or is not in the process of applying for one. The causal limit remains refusal merely because other legal remedies are available to the complainant.

The model binds the same complainant across DVA-order status, the other-remedy beneficiary and both PHA refusal outcomes. Positive and negative regressions cover both gateway alternatives, no-trigger/no-other-remedy boundaries, the competence qualifier and four substituted-person mismatches. Source unit `DVA:schedule:PHA:s10(5)(a):L2191`; source note `source/schedule-pha-s10-5a-competence-and-identity-2026-12-24.md`.

Exact-head full CI [51554013413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51554013413) passed against code head `4edf9bb1b87485235fa51356fdac7fa6b21e97c8`, including the executable model inventory. PHA s 10(5)(a) is now substantively modelled at the bounded DVA Schedule interface; Schedule-wide A1/B1/B2 source-version reconciliation and independent legal review remain open.


**Next Schedule acceptance work:** reconcile all five provision-level amendment units to authoritative source/version/effective-date records and complete the B1/B2 legal-effect and semantic disposition. The bounded Lean interfaces exist for CPA s 40(1)(q), FCA Schedule 2 item 7(e), PHA ss 1(2) and 10(5)(a), and SCA s 47(1); this does not close the Schedule or section 20.


## Regulation 10 — safety-monitoring workflow, identity continuity and Form 11 (24 December 2026)

The source-to-model audit identified several material distinctions missing from the earlier typed workflow. Initial inability to serve the application or notice triggers a complainant whereabouts contact even if service later succeeds; a non-service return is required only if the respondent remains unserved despite that assistance. The model now separates these states and preserves the independent 24-hour service-attempt, 12-hour service/non-service return and 48-hour Form 11 filing periods.

The assigned member is identity-linked across the service attempt, contact on receipt, post-service/whereabouts contacts, applicable return and Form 11. The same complainant and safety-monitoring notice remain linked across the workflow. Form 11 now models contact-time/method reporting, injury/property/animal information, conditional information given where the complainant appeared hurt or threatened, one Form 11 for every complainant contact and the monitoring outcome, the 48-hour deadline after expiry of the notice period, and clerk capture on ICMS. Medical/shelter/criminal-complaint information is recorded when actually given; the model does not invent a universal referral duty.

Source note: `source/regulation-10-safety-monitoring-identity-and-report-2026-12-24.md`. Exact-head full CI [51557013821](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51557013821) passed against code head `a160c851ef381561e1a3b26c0e5e91b97da440fa`, including the Lean build and executable model inventory. The Reg 9–10 repository case-reference join and the full Regulations 1–37 source-to-predicate audit remain open.


**Next Regulation 10 integration check:** join the Reg 9 repository case number/unique reference to the Reg 10 notice and return uploads; do not treat the separate Boolean that a clerk uploaded information as proof that the correct case record was updated. Continue the remaining R.3289 regulations 1–37 source-unit and legal-effect audit after this cross-regulation join.


**Regulation 10 source refinement:** include the related-person harm/threat fact in the Form 11 report audit, and preserve the distinction between that reporting item and the complainant-only referral-information trigger in 10(7)(b)(iii). Exact-head CI [51558006071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51558006071) passed.


**Regulation 10 / Form 10:** Form 10's court-order conditions are now included in `Regulation10Compliant`. Preserve the unresolved six-hour Form 10 return versus 12-hour regulation 10(5)(b)(iv)–(v) return relationship for legal review. Extend the existing Reg 9–10 application/notice/workflow case-reference join to the respondent return, station-commander return and Form 11/ICMS capture. Verified by exact-head CI [51560401298](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51560401298).


**Form 10 expiry:** preserve the order's service/expiry date relation and station-commander/delegate report to court within 48 hours of expiry. Do not conflate it with Form 11's separate 48-hour member-to-clerk deadline. Add case-specific identity linkage for the expiry-report actor.


## Regulation 9–10 return-record integration — 24 December 2026

The repository join now covers four distinct Regulation 9 records: the safety-monitoring application, issued notice, respondent service/non-service return and station-commander service return. All four must carry the same non-empty case/unique reference and the same safety-monitoring notice identity as the Regulation 10 workflow. A service outcome must pair with a service return; a persistent inability-to-serve outcome must pair with a non-service return. Exact-head full CI [51563386198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51563386198) passed against `7620ca804fa5246aa9c776ea24a84f70838cd9a9`, including executable model inventory.

The next integration item is to join Form 11 and the clerk's ICMS capture to the same case and notice identity. The Regulations 1–37 paragraph-level source-to-predicate audit and Regulations 11–31 to Regulation 32 service/return integration remain open.


**Next executable task:** extend `Regulation9To10RepositoryJoin` with a Form 11 capture record, require the Form 11 notice/case identity to match the same workflow, and model the clerk's ICMS capture as the same record's persistence event. Then integrate Regulations 11–31 with Regulation 32.


## Form 11 / ICMS case and notice identity integration — 24 December 2026

The `Regulation10Form11RepositoryCapture` model now binds Form 11's case/unique reference, notice identity, complainant identity and reporting-member identity to the Regulation 10 workflow. It also represents Form 11 correspondence, the 48-hour filing requirement, one Form 11 for every complainant contact, recording the monitoring outcome and clerk capture on ICMS. The extended Reg 9–10 repository join requires this capture to use the same case/notice identities as the application, notice and both service-return records.

Positive service and non-service joins now include Form 11 capture. Negative regressions reject a substituted Form 11 case reference, substituted notice identity and missing ICMS capture. Exact-head full CI [51564262344](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51564262344) passed against `df7b8c2d1a1aeb11132e5fd0dad391f9e3373c52`, including executable model inventory. This remains a model-level linkage, not proof of deployed ICMS enforcement.

Next: integrate Regulations 11–31 with Regulation 32 service authority, service returns and electronic-proof semantics, beginning with Regulation 11 interim-order service.


**Next executable task:** create a Regulation 11–32 service join. Bind the intended respondent identity across the interim order, application, supporting affidavit and return; require service mode and actor to satisfy Regulation 32 authority; bind the return and electronic proof to the same service event; retain the 24-hour in-person rule and Reg 32's conditional 24-hour return requirement.


## Regulation 11–32 interim-order service integration — 24 December 2026

Regulation 11 is now joined to the shared Regulation 32 service framework. The model combines the Form 12 interim-order service, Reg 32 service authority, return, electronic proof, non-service/alternative-service and amended-document predicates. It enforces agreement between Reg 11 and Reg 32 service modes; binds the intended respondent across the interim order, application, supporting affidavit and return; and binds those records to one service-event identity. The actual recipient may differ only where the return records that the person served was not the intended recipient, with the Reg 32 relationship-recording condition retained.

Positive in-person and electronic service joins and negative respondent-identity, mode-mismatch and actual-recipient regressions pass exact-head full CI [51565390070](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51565390070) against `742dd553ff488190c1295684b52b372bf7dbff90`, including executable model inventory.

This is one provision-level integration only. Regulations 12–31 still need their service, actor, recipient, deadline and return semantics joined to Regulation 32; the full Regulations 1–37 source-to-predicate audit remains open.


**Next executable task:** add the Regulation 12 show-cause notice and Regulation 13 complainant-service joins to Regulation 32, then continue Regulations 14–31 in source order. Keep each provision's distinct service recipient, actor, timing and return obligations explicit.


## Regulation 12–13 service integration — 24 December 2026

**Completed bounded increment:** Regulations 12 and 13 now have provision-specific joins to Regulation 32. Regulation 12's Form 13, certified application/affidavit copies, respondent service, conditional three-part complainant notification, case/respondent/complainant/date continuity and service-event identity are represented. Regulation 13's certified interim-order copy and original warrant are served on the complainant in a distinct event with case/order/recipient/return continuity. Both use Regulation 32 authority, return, electronic proof, non-service/alternative-service and amended-document predicates.

Regression coverage includes positive hand/electronic service, the Reg 12 no-interim-order notification boundary, substituted respondent/complainant identities, mismatched hearing date and service-mode mismatch. Exact-head full CI [51574376115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51574376115) passed against `75de44263ed939f1d359ef82ca79a7a6a8a0530b`.

Source note: `source/regulation-12-13-regulation-32-service-join-2026-12-24.md`; source-unit ledger: `source/r3289-subregulation-unit-ledger-2026-12-24.md`.

**Next executable task:** Regulation 14 subpoena-to-Regulation-32 service join, then Regulations 15–31 in source order. Preserve distinct recipients, service modes, original/copy rules, deadlines, returns, filing and capture duties. Whole-Act completion remains open.


## Regulation 14 subpoena-to-Regulation 32 integration — 24 December 2026

**Completed bounded increment:** Regulation 14 is joined to Regulation 32 authority, return, electronic proof, non-service/alternative-service and amended-document capture. The join binds subpoena, duplicate return, ICMS/repository capture, case reference, affected person and service-event identity. It requires clerk service, retains Regulation 14's original-plus-copy hand-service rule, and composes the Reg 32 24-hour return deadline with Reg 14's ten-day-before-hearing condition. Production, objection and audio-visual branches are covered by a positive production regression.

Exact-head full CI [51575534104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51575534104) passed against `32266c356de896f2c197ac67a8e86bfa8c1fdba5`. Source note: `source/regulation-14-regulation-32-subpoena-service-join-2026-12-24.md`.

**Next executable task:** Regulations 15–22 ECSP procedures in source order, followed by Regulations 23–31. Whole-Act source-to-model reconciliation remains open.


## Regulations 15–17 ECSP source-to-model increment — 24 December 2026

**Completed bounded increment:** Regulation 15's Form 16 direction and Form 17 tariff order are separate service events, with the provider distinguished from the person liable to pay. Both are joined to Regulation 32. Regulation 16 Form 18 and Regulation 17 Form 19 are modelled as hand/electronic filings to the clerk with direction/provider/case/document/capture/court-submission continuity. Regulation 17 distinguishes extension and cancellation.

Exact-head full CI [51576652986](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51576652986) passed against `5128ae5ff085f6664908faa8e1ea3a1750c38660`. Source note: `source/regulations-15-17-ecsp-procedure-2026-12-24.md`.

**Next executable task:** Regulation 18 and 19 service/filing joins, then Regulation 20 urgent removal/challenge. Exact Form 18/Form 19 field-level reconciliation remains open.


## Regulations 18–19 — ECSP evidence and outcome closure — 24 December 2026

**Completed bounded increment:** Form 20/21 now binds the additional-evidence request to the underlying Form 19 application, including case, application, direction, provider and relief identities. Confidentiality, requested evidence, Form 20 deadline, court-identified clerk/service address, Form 21 deponent/clerk, sworn/affirmed response, filing, ICMS capture and court submission are represented. Form 22 binds the outcome to the same Form 19 application and provider; it requires one successful/unsuccessful selection and reasons for an unsuccessful result. Both Reg 18 and Reg 19 service joins consume Regulation 32 authority, return and electronic-proof conditions.

Exact-head full CI [51580676451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51580676451) passed against `b51ef47d2969a9a583e34c8e1327515e562eaba9`. Source note: `source/regulations-18-19-ecsp-evidence-outcome-2026-12-24.md`.

**Next executable task:** strengthen Regulation 20's urgent removal order, provider challenge, additional-evidence and variation/set-aside branches with explicit Regulation 32 service joins and case/provider/order/application identities. Then audit Regulations 21–22 and continue 23–31.


## Regulation 20 — ECSP removal/challenge workflow — 24 December 2026

**Completed bounded increment:** Form 23 is joined to Regulation 32 electronic service, with court-identified clerk, provider, case, order, return, capture and event identity; the one-hour maximum is numeric. Form 24 is modelled as a provider filing to the clerk, with case/provider/removal-order/challenge continuity and a numeric fourteen-day limit. Form 25/26 additional-evidence request and affidavit are linked to the same challenge, provider, request, case, clerk and filing deadline. Form 27 is joined to Regulation 32 service and activated only after a provider challenge and court-determined good cause.

Exact-head full CI [51583375303](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51583375303) passed against `87f192e323b83a4e1454a6058c0d998ea5967c27`. Source note: `source/regulation-20-removal-challenge-evidence-2026-12-24.md`.

**Next executable task:** Regulations 21–22 source-to-model audit and joins; then Regulations 23–31. Whole-Act completion remains open.


## Latest verified increment — Regulations 21–22 (24 December 2026)

Regulation 21 now composes with Act s 5B(8): required provider-list particulars, compilation/maintenance, provider change notice without undue delay and availability to all courts are part of the joined predicate. The change notice is linked to the provider and changed particulars; website and Justice DG copies share list/version and amendment identity. The Communications DG and Justice DG are distinct statutory offices and are not equated. Regulation 22's Form 28 model binds the prior State payment order, actual payment, matter/provider/payment identities, amount and the complainant/representative/respondent/no-refund alternatives. Positive and negative regressions cover the four outcomes and mismatched amount, recipient, unpaid State costs and prior payment order.

Exact-head full CI [51584964736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51584964736) passed against code head `7af61400a28f643aec2d0caf3d41c69557229291`. Source note: `source/regulations-21-22-ecsp-list-refund-2026-12-24.md`; source-unit ledger updated. An intermediate run [51584588186](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51584588186) caught a nonexistent helper identifier in a regression; corrected and reverified.

**Next executable task:** Regulation 23 Form 29/Form 30 route and Regulation 32 service joins; then Regulations 24–31 in source order. The complete R.3289 source-unit audit and whole-Act completion remain open.


## Latest verified increment — Regulation 23 (24 December 2026)

Regulation 23 now has mutually exclusive Form 29/Form 30 selection, the CPA s 60(12) clerk-treatment and criminal-record transfer conditions, and separate Regulation 32 hand-service joins for respondent original-order service and complainant certified-copy-plus-warrant service. Case/order/party/warrant/service-event/return identities are linked. The original-order/certified-copy text tension is retained for legal review. Exact-head full CI [51587755270](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51587755270) passed against `8a79f70154c47bb820dfa40a96b587d7f9feb1c7`.

Source note: `source/regulation-23-final-order-reg32-service-join-2026-12-24.md`. **Still open:** Regulation 23 non-service/alternative-service Forms 40–42 identity join; Regulation 24 Form 31/Form 32 service and returns; Regulations 25–31; full Regulations 1–37 source-unit audit.


## Latest Regulation 23 alternative-service increment — verified

The Regulation 23 respondent non-service route now consumes Regulation 32 Form 40/41/42 semantics and links the order, case, respondent, service requester, Form 41 request and Form 42 authorisation identities. The requester's positive likelihood assessment is distinct from the court's subsequent authorisation. Exact-head full CI [51588656367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51588656367) passed against `37861e4b724ae1d77779ad60ce152a335510b9ee`.

**Next executable task:** Regulation 24 Form 31/Form 32 conditional issuance and party-specific service joins; then Regulations 25–31. Preserve the special non-service branch and do not assert alternative service was successfully executed.


## Latest verified increment — Regulation 24 (24 December 2026)

Regulation 24 now has conditional Form 31/Form 32 triggers, separate successful service joins for complainant and respondent, and a non-service/alternative-service join to Forms 40/41/42. The intended party, service requester, case/order, forms and return identities are linked. The Reg 24(5) capture timing issue remains open for source/legal review. Exact-head full CI [51589815063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51589815063) passed against `fe953532e72f334aadc8212a2ce9800223d5db40`.

**Next executable task:** Regulation 25 Form 33 warrant issue, same-day ICMS/repository capture and submission to the complainant's chosen police station; then Regulations 26–31.


## Latest verified increment — Regulation 25 (24 December 2026)

Regulation 25 now has court-authorised Form 33 warrant issue, same-day ICMS/repository capture, and hand/electronic submission of the certified warrant copy plus protection-order copy to the complainant's chosen station. Warrant/order/case/station identities and same-day dates are linked. Exact-head full CI [51590502291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51590502291) passed against `acee62273c4b68c252a0ca6baa6f663d9826240c`.

**Next executable task:** Regulation 26 Form 34 affidavit, further warrant, same-day capture/delivery and electronic complainant notice; then Regulations 27–31.


## Latest verified increment — Regulation 26 (24 December 2026)

Regulation 26 now models the Form 34 affidavit, protection ground, executed-and-cancelled/lost/destroyed existing-warrant alternatives, court-issued further warrant, same-day repository capture, chosen-station delivery and electronic complainant notification. It preserves the distinction from Regulation 25 by not importing ICMS capture. Exact-head full CI [51591491206](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51591491206) passed against `650082af71a2b1f9e6d4b85f8323517e7f056e02`.

**Next executable task:** Regulation 27 cost order, ICMS/repository capture and Regulation 32 service/return join; then Regulations 28–31.


## Latest increment — Regulation 28 (24 December 2026)

Regulation 28 now has typed Form 36 content, ICMS and police-copy duties, separate failure-to-appear/remain offence conditions, conviction/sentence constraints, and a discretionary warrant gateway requiring the same duplicate notice, proof of handing, failure and court satisfaction. Exact-head CI [51602597808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51602597808) was queued at documentation time.

**Next:** Regulation 29 Form 37 notification, area-specific station commander, National Commissioner, 24-hour limit, Regulation 32 service and post-service ICMS capture.


### Regulation 28 — verified

Exact-head full CI [51603643867](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51603643867) passed against `035f053b4a4848fa124a8dec9a9eb982fd176dec`, including executable model inventory. Earlier failed proof runs were corrected; see the Active Execution Handoff verification correction record.

**Next executable task:** Regulation 29 Form 37 final-order notification and its area-specific station commander, National Commissioner, 24-hour deadline, Regulation 32 service and post-service ICMS capture.


### Regulation 29 — verified

Exact-head full CI [51605267944](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51605267944) passed against `b4a0d2a5a6dd9372f36282ea8f5e0268f6f67d51`. Regulation 29 now covers Form 37, area-specific station commander, National Commissioner, 24-hour limit, Regulation 32 service returns, post-service ICMS capture and identity continuity.

**Next executable task:** Regulations 30–31 — Form 38 application and Form 39 notice, followed by B1/B2 source-unit reconciliation for Regulations 1–37.


## Supplementary verified increment — Regulations 30–34 (24 December 2026)

Exact-head full CI [51610978458](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51610978458) passed against `5bbda98a6ccbf8960b637ba1062cea9940415a05`. Form 38/Form 39 are joined end-to-end across case, application, parties, applicant, existing order and requested relief. Regulation 33 separates register, ICMS and repository obligations. Regulation 34 models discretionary State service-cost assistance and witness assistance under the Magistrates' Courts Act.

Source note: `source/regulations-30-34-variation-appeal-assistance-2026-12-24.md`.

**Controlling next task remains A1:** resolve the remaining principal-Act source-authority/version/discrepancy items, including U-053 and any specific uncovered source fragment. This supplementary C/D increment does not authorise proceeding to Regulation 35 ahead of A1.


## A1 — U-053 operative-text disposition (24 December 2026)

**Resolved for controlling-text selection.** The signed Act 14/2021 Gazette retains “stalking” in harassment para (a)(i), while deleting the standalone stalking definition and separate domestic-violence list item. The DOJ consolidated PDF omits “stalking” from harassment; this is retained as a secondary-publication variance, not treated as a later amendment. No corrigendum was located in the bounded official-source search. The existing Lean mechanism and positive/negative regressions are aligned. Source note: `source/u-053-stalking-harassment-disposition-2026-12-24.md`.

**A1 remains OPEN. Next task:** reconcile every B1 nested source-unit locator to the 35-component source crosswalk and provision-version register, resolving unnumbered operative prose, parent-child hierarchy and any remaining unlinked retained fragment. Independent South African legal review remains outstanding.


## Latest semantic/source-unit increment — section 1 harassment paragraph (a) (24 December 2026)

The amended harassment definition's final “which inspires the belief” clause follows subparagraph (ii), loitering. Its scope may be read as applying to both paragraph (a) alternatives or only to loitering. The Lean model now exposes both readings through `HarassmentParagraphABeliefScope` and `HarassmentQualifiesUnder`; the existing common-scope reading remains the explicit default pending independent legal interpretation. Regressions cover unreasonable following without a belief condition under both readings and loitering without that condition. Candidate B1 IDs: `DVA:s-1:L363:a`, `DVA:s-1:L365:i`, `DVA:s-1:L368:ii`.

Source note: `source/section-1-harassment-belief-clause-scope-2026-12-24.md`. Definitions commit `c482b4173c37a259620d98381151dc3c438f9301`; verification commit `188887680756421441824ad640c20314404e27b5`. Exact-head full CI is pending; do not mark verified until the run for the verification head succeeds. U-078 remains open. This is a focused B1/A5 tranche, not completion of the 589-unit source reconciliation or A1.


**Verification correction:** first exact-head run [51615656314](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51615656314) failed because existing proofs unfolded `HarassmentQualifies` but not the newly parameterised `HarassmentQualifiesUnder`. The 28 affected proof sites were corrected in commit `255c40e0809781a41fe6b27958f6c0f04e711e27`; exact-head run [51615886231](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51615886231) is pending. Do not count this increment as CI-verified until that run succeeds.


## Latest A1/B1 source tranche — sections 2 to 3A (24 December 2026)

Primary-source and hierarchy reconciliation completed for 41 labelled B1 units plus five section-component headings across ss 2, 2A, 2B, 3 and 3A. Section 2(a)–(b) are retained from Act 116/1998; Act 14/2021 s 3 substitutes only paragraph (c). Act 14/2021 s 4 inserts ss 2A/2B, s 5 substitutes s 3, and s 6 inserts s 3A. The B1 register records direct parent/child relationships, amendment effects and source locators. The two distinct section 3A titles in the Arrangement and operative section heading are preserved.

Source note: `source/b1-primary-source-reconciliation-sections-2-to-3a-2026-12-24.md`. Register commit: `42c0027b8863d4e2727aedf9af96cf5f3beaa100`. A1 remains open; this is not whole-register completion.

**Next:** sections 4 and 4A, with emphasis on nested applicant routes, consent exceptions, electronic lodgement and safety-monitoring notice stages.


## Latest A1/B1 source tranche — sections 4 and 4A (24 December 2026)

Primary-source hierarchy reconciled for 49 labelled B1 units plus two section-component headings across ss 4 and 4A. The register records the s 4(1)(b)(i)(aa)/(bb) filing alternatives, the representative-applicant consent exceptions in s 4(3)(b), the independent child route in s 4(4), and the complete nested s 4A notice process. Repository capture duties in ss 4(7)(a) and 4A(9)(b) remain distinct from service and notification; no assumption is made that s 6A has commenced or is operational.

Source note: `source/b1-primary-source-reconciliation-sections-4-and-4a-2026-12-24.md`. Register commit: `9570b3b65f7a8795e2c5369a63e08c37d7619160`. A1 remains open.

**Next:** sections 5 and 5A, with version control for Act 55/2003 and Act 14/2021.


## Latest B1 source-unit increment — sections 5 and 5A (24 December 2026)

36 labelled units in s 5 and 11 in s 5A now have primary-Gazette version and parent-child hierarchy dispositions, reusing the existing targeted page-image/exact-collation records. The source note distinguishes the historical Act 55/2003 former s 5(1A) from the current Act 14/2021 whole-section replacement, and records the separate interim-order, no-order, service-return, subpoena, attendance and offence routes. See `source/b1-primary-source-reconciliation-sections-5-and-5a-2026-12-24.md`.

**Acceptance boundary:** B1 source hierarchy only. Do not mark AR-024–AR-030 semantically complete; B2/A5 must still establish actual Lean coverage and regressions. A1 remains globally open. Next source tranche: ss 5B–5C.


## Latest B1 source-unit increment — sections 5B and 5C (24 December 2026)

63 labelled units in s 5B and 9 in s 5C now have primary-Gazette version and parent-child hierarchy dispositions, reusing the existing Act 14/2021 s 10 page-image collation. The source note distinguishes all provider-information, response, order, notification, tariff/cost and offence stages, and preserves the three independent s 5C coordination mechanisms. The temporal application of s 5C to proceedings already pending on 14 April 2023 remains unresolved. See `source/b1-primary-source-reconciliation-sections-5b-and-5c-2026-12-24.md`.

**Acceptance boundary:** B1 source hierarchy only; AR-031–AR-041 still require B2 semantic assessment and Lean coverage review. A1 remains globally open. Next source tranche: s 6.


## Latest B1 source-unit increment — section 6 (24 December 2026)

42 labelled source units in s 6 now have primary-Gazette version and parent-child hierarchy dispositions. The audit distinguishes s 6(1)'s prima facie route from the balance-of-probabilities routes, preserves the s 5(3)/s 5(4) return-date tracks and non-appearance branches, and records the enacted duplicate lettering in s 6(3)(b). Service recipients, repository capture objects and the s 6(7) qualifications are separately identified. See `source/b1-primary-source-reconciliation-section-6-2026-12-24.md`.

**Acceptance boundary:** B1 source hierarchy only; B2 semantic acceptance remains open. No repository operational status is inferred from s 6(6) capture wording. Next source tranche: s 7.


## Latest B1 source-unit increment — section 7 (24 December 2026)

35 labelled units in s 7 now have primary-Gazette amendment-version and parent-child hierarchy dispositions. The tranche distinguishes Act 14/2021's four operations from retained ss 7(3), (4) and (6), and preserves the paragraph (gA), the new (4A) PTSAA sequence, s 7(5)'s necessity exception and child non-disclosure rule, and s 7(7)'s distinct safeguards. See `source/b1-primary-source-reconciliation-section-7-2026-12-24.md`.

**Acceptance boundary:** B1 hierarchy only; B2 semantic acceptance and full retained-text review remain open. No s 6A cross-reference exists in s 7. Next source tranche: s 8.


## Latest B1 source-unit increment — section 8 (24 December 2026)

21 labelled units in s 8 now have primary-Gazette amendment-version and parent-child hierarchy dispositions. The tranche separates the mandatory warrant order and suspension, retained warrant-duration and replacement rules, arrest and notice alternatives, notice contents and evidentiary effect, harm-assessment factors, and the separate complainant charge-information duty. See `source/b1-primary-source-reconciliation-section-8-2026-12-24.md`.

**Acceptance boundary:** B1 hierarchy only; B2/A5 must still verify the complete warrant lifecycle and event/actor links. No Lean source changed. Next source tranche: s 9.


## Latest source formalisation tranche — section 9 (24 December 2026)

B1 validation complete: 19 labelled source units plus the section component heading reconciled to Act 14/2021 s 15, GG 45824, printed pp. 50–52, effective 14 April 2023. The note preserves the two DVA weapon-definition branches, mandatory seizure-order gateways, distinct custody/record routing, court-controlled return and discretionary forfeiture, and the separate final-order-triggered FCA s 102 firearm-fitness process. The s 9(2) text-layer duplication is resolved against the Gazette page image. Source note: `source/b1-primary-source-reconciliation-section-9-2026-12-24.md`. B2 AR-059–061 remain open for semantic formalisation, tests and CI. A1 remains open. No Lean code changed and no CI was run for this documentation-only increment. **Next B1 tranche: section 10.**


## Section 9(3)(b) — forfeiture decision identity and grounds (24 December 2026)

**Status: IMPLEMENTED; CI PENDING.** In `DomesticViolence/Sanctions.lean`, `Section9ForfeitureDecisionFacts` binds the weapon subject to forfeiture to the weapon seized, requires the DVA definition paragraph (b) class, and makes an actual forfeiture order lawful only where at least one statutory ground is met. The low-value ground requires both the court opinion and a strict value below the currently sourced R200 determination; the twelve-month and safety grounds are alternatives. Non-exercise of discretion remains compliant. Regressions cover R199/R200 boundary, absent opinion, both independent alternatives, wrong item identity and no order.

Source note: `source/b1-primary-source-reconciliation-section-9-2026-12-24.md`. Code commits: `7fea121d374ca3fe73ff381fe683a6977af0ede6` and `2e36d71f4865bc42c9d48bace3ce5e9747338edf`. Exact-head Lean CI was queued; success is not yet established. Outstanding: retention and return condition semantics, full seized-item identity chain, FCA s 102 interface completion, and independent legal review. This does not close AR-059–061 or the Act-wide B2 gate.


### CI correction — section 9 forfeiture regressions

The first full run failed only in `Verification.lean` because `norm_num` was unavailable; all formalisation modules, including `Sanctions.lean`, built. The regression proofs now use `by decide` in commit `44408b61124fb12c096f70713ec6240f3c077f91`. Exact-head run [51620587027](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51620587027) is pending. Do not mark this item CI-accepted until the run passes. Next semantic item: same-item retention and court-ordered return conditions under s 9(3).


### Section 9(3)(a)-(b) — retention and return decision model (24 December 2026)

**Status: IMPLEMENTED; exact-head CI pending.** Added Section9ReturnDecisionFacts in DomesticViolence/ProtectionOrders.lean. The model binds disposition to the seized item; distinguishes return to the respondent from return to the owner where the respondent is not the owner; requires the court-determined retention period to elapse before custody release; requires a court order for actual return; and enforces any court-imposed conditions. The retention period remains court-determined and abstract—no fixed duration or unit is invented.

Regression coverage: valid respondent return, valid owner return, premature release, return without court order, wrong recipient, unsatisfied imposed condition, and different weapon identity. Source/semantic detail: source/b1-primary-source-reconciliation-section-9-2026-12-24.md.

Outstanding: exact-head CI acceptance; full identity/event continuity from s 9(1) seizure through marking/custody and each disposition; complete FCA s 102 interface; AR-059–061 full audit; A1; independent legal review. This increment does not close section 9.


### Section 9 — cross-stage weapon identity chain

**Status: IMPLEMENTED; exact-head CI pending.** Section9WeaponIdentityChain links the weapon specified in the s 9(1) order through seizure, marking, custody and disposition, requiring identity continuity at each transition. Regression coverage includes a valid chain and mismatches at marking and disposition. This does not yet formalise actor/event/timestamp continuity or the separate s 9(2) paragraph (a) record-referral route. See the section 9 semantic note.


**CI proof correction:** the initial classical decide tactic failed to reduce proposition-valued fields; a broad simp list then referenced later declarations. The latest verification proofs use local simp sets and declaration-order-safe references. Latest code head: 76965bcb3271251de4c16f8cc2152ef1470c10f6. Exact-head run 51622538370: formalisation build passed; model inventory still running. Full CI acceptance remains open.


Latest proof correction: wrong-owner regression now unfolds its intermediate owner-return base record. Code head 5eeb7e09bf4fb0f87362da65d3505ebe55ee89ec; exact-head CI run 51622924166 has passed formalisation build and is still executing model inventory. Full CI acceptance remains pending.


**CI acceptance:** PASS at exact code head 5eeb7e09bf4fb0f87362da65d3505ebe55ee89ec; [run 51622924166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51622924166) passed all steps including model inventory. Accepted scope: section 9 forfeiture, retention/return and cross-stage weapon identity regressions. Outstanding: paragraph (a) SAPS/FCA record-referral event chain, s 9(4) FCA s 102 interface, AR-059–061 full audit, A1 and legal review.


## A5 — Section 1 “court” definition → section 5A witness powers (24 December 2026)

**DVA anchors:** s 1(1), definition of “court”; s 5A(1), s 5A(2)(b), read with s 5A(3). **Source:** Act 14 of 2021 s 10, GG 45824 printed p. 32; effective 14 April 2023 under Proclamation R.117/2023. The inserted text and paragraph structure were checked in the existing Gazette page-image collation `source/section-5a-5c-gazette-page-image-collation.md`.

**Implementation:** `Section5ACourtDefinitionLink` now connects the proceedings court, subpoena/warning decision-maker and qualification record to `IsDvaCourt`. It is consumed by the s 5A(1) subpoena gateway and the separate s 5A(2)(b) warning-to-remain route. The existing s 5A(1) conditions (proceedings under the Act, prescribed manner, material evidence and essentiality to a just decision) are preserved. The warning route requires a person present at DVA proceedings, not subpoenaed as a witness, and warned by the qualified court.

**Regressions:** positive subpoena and warning; negative non-Magistrates’ Court, identity mismatch, non-district court, court outside the Magistrates’ Courts Act framework, absent attendee and already-subpoenaed attendee; no-subpoena and no-warning boundaries. Source note: `source/section-1-court-definition-section-5a-witness-powers-link-2026-12-24.md`.

**Verification:** initial regression head `344e1fbb98b1b86b5fc2a26c9a7895ccfd5d92d2` exposed a proof error in the no-subpoena boundary; corrected in `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`. Exact-head full CI [51628222792](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51628222792) passed for corrected regression head `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. This closes only the s 5A(1)–(2)(b) court-definition consumer link. This closes only the s 5A(1)–(2)(b) court-definition consumer link. The s 5A(3) warning-to-offence person-identity join, remaining court consumers, A1/A2 source dependencies, A3 s 6A commencement evidence and independent legal review remain open. A5 remains partial.


## Section 1 “child” definition — B1 parent validation (24 December 2026)

**Status: BOUNDED SOURCE TRANCHE COMPLETE.** The existing exact Act 14/2021 s 2 collation confirms that the s 1(1) “child” definition reads “a person under the age of 18 years” and matches the current transcription. Canonical parent DVA:s1-def:L115:child is validated; no enacted paragraph children exist. The age boundary is strict: under 18 qualifies, exactly 18 does not. Existing IsChild and s 4(1)(a), s 4(4), and s 7 consumer links are recorded separately. Source note: source/b1-primary-source-reconciliation-section-1-child-2026-12-24.md.

No Lean source or tests changed and no CI was run for this documentation-only increment. This does not close A1, B1, B2, A5 or independent legal review. **Next B1 task:** reconcile the “close relationship” definition parent and its five evaluative criteria, preserving the enacted “or” structure and the court's evaluative role.

## Section 1 “close relationship” — B1 hierarchy and provisional B2 correction (24 December 2026)

**B1 parent/child tranche: COMPLETE.** Parent `DVA:s1-def:L120:close-relationship` and five paragraph children (a)–(e) validated against Act 14/2021 s 2, GG 45824, printed folio 4. Existing five locator rows retained; ledger count unchanged. The enacted terminal “or” and unusual judicial-evaluation wording are preserved. See `source/b1-primary-source-reconciliation-section-1-close-relationship-2026-12-24.md`.

**B2 model correction: IMPLEMENTED; exact-head CI pending.** The former all-five-considered conjunction was an unsupported cumulative gateway. `CloseRelationshipJudicialAssessment.Valid` now requires a non-empty selection of considered criteria and the court's evaluative conclusion. Positive/negative regressions cover one criterion considered and none considered. The precise statutory scope of consideration remains open under U-083; this provisional predicate is not accepted as final legal interpretation until review. Shared/former-shared residence remains a separate s 1(1)(f) condition; the related-person route has no such condition.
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

## Latest implementation tranche — section 5B(6) and section 17(3) identity joins (24 December 2026)

Two Act-only tasks are implemented on main:

1. **s 5B(6) provider-chain composition:** Section5BRemovalChallengeContinuityLink composes the hosting/disclosing-provider-to-removal-order link with the removal-order-to-challenge link. The applicant must be the same provider whose service hosted/disclosed the communication and received the order. The actual-challenge trigger remains conditional. Positive and wrong-provider regressions were added.
2. **s 17(3) employee identity separation:** the employee branch now requires the actor identity to match a distinct employee identity and the employer identity to match the relevant service provider. Section17ECSPOffenceActorRouteLink binds the offence actor class to the identity/penalty actor class. A mismatched actor-class regression was added.

Source/implementation record: source/section-5b-provider-chain-and-section-17-actor-identity-2026-12-24.md. The preceding baseline 2c089476abfb868cd177e0cfe78b7ce732e0bde2 passed exact-head CI run [51673705126](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51673705126). The current combined code head is newer and is NOT yet CI-accepted; run exact-head whitespace, proof-hole, Lake, full Lean build and executable inventory before acceptance. A further s 5B(6)(c) refinement makes same-affidavit record identity conditional on both an actual provider challenge and receipt of further affidavit evidence; a dormant challenge with unrelated evidence tokens is covered by a positive boundary regression. Latest code head: c0b70b9c3bf4ec370339ee71091ae2eccd91e25b. Exact-head workflow [51674380051](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51674380051) for code head c0b70b9c3bf4ec370339ee71091ae2eccd91e25b completed successfully: whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. This code tranche is accepted. These increments do not close U-087, the full s 5B audit, A1/A3 or independent legal review.



**Exact-head CI correction — 25 December 2026:** first run 51675242674 failed during executable inventory; two malformed proof blocks were repaired in code head `c1b62083e1c1bb651caaece514ba234387de0f83`. Corrected exact-head full CI [51675417813](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675417813) is pending. Acceptance remains withheld.

## Section 2A–2B reporter qualification — 25 December 2026

- [x] Bind the s 2A functionary reporter identity to an evidence-backed section 1 `IsFunctionary` qualification.
- [x] Bind the s 2B adult reporter identity to explicit age evidence and the inclusive 18-year threshold.
- [x] Add wrong-identity and under-age regressions.
- [ ] Accept exact-head CI including executable inventory for `30fded1e769aeda2891b754697da4a678d790a5c`; workflow [51675816001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675816001) is queued.
- [ ] Continue section 2A/2B source and consumer reconciliation; do not close the wider reporting audit or A1/A3 gates.

**CI correction:** run 51675816001 failed during executable inventory because `WholeAct.lean` used the former section 2A reporter-link fields. Reconciled in `272e3a629ec7d96fae31029032149c3d313d5aa1`. Corrected exact-head CI [51676005079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676005079) is queued; keep acceptance unchecked until all stages pass.

## Section 2A–2B identity continuity follow-up — 25 December 2026

- [x] Reconcile stale section 2A verification fixtures to the canonical reporter-link fields and preserve route-specific occupational qualification checks.
- [x] Bind section 2B good-faith protection/confidentiality to the same adult reporter identity and an age witness of at least 18.
- [x] Bind the section 2B(4) failure-offence conditions to the same identified adult reporter and age witness.
- [x] Add positive, wrong-identity and under-age regressions for protection and offence paths.
- [ ] Accept exact-head CI including executable model inventory for code head 0150674cf111d196c227ce48c0dd235c0a9bc3c2; workflow [51676394246](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676394246) is queued.

The previous exact-head run 51676005079 failed in Verification.lean because fixtures and occupational consumer tests still used the old s 2A link fields. Those verification consumers are now reconciled. Do not mark the tranche accepted until the new exact-head workflow passes every stage.


**Verification correction — 25 December 2026:** run 51676394246 failed after the full build because four section 4 representative verification tests were incorrectly rewritten to use the section 2A reporterQualification field. Restored their section 4-specific qualification field in commit 114504e8da4090e66c227ce48c0dd235c0a9bc3c2. Corrected exact-head run [51676576954](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676576954) is running; acceptance remains unchecked.


## Section 2A–2B follow-up — 25 December 2026

- [x] Bind section 2A(2)(c) further-services/referral records to the same report and functionary identities as the originating compliant report.
- [x] Add positive and wrong-report regressions for the further-services identity link.
- [x] Add a full section 2B recipient-stage example with a social worker receiving the initial report and a separately qualified SAPS member receiving prescribed submission.
- [x] Reject a mismatched initial social-worker identity while preserving the later recipient qualification.
- [ ] Accept exact-head CI for `eb637f98db3bf00e6b8baeefcf1f1f68947945d1`; do not mark accepted until executable inventory succeeds.

The previous section 2A/2B identity-and-consequence increment is accepted at exact-head workflow 51676576954. This new code increment is separate and remains pending CI.


**Exact-head CI checkpoint:** workflow [51677340679](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677340679) for code head `eb637f98db3bf00e6b8baeefcf1f1f68947945d1` has passed whitespace validation, proof-hole scan, Lake workspace resolution and full Lean build. The executable model inventory is still running; the tranche is not yet accepted.


## Section 1–2 reporting-definition linkage — 25 December 2026

- [x] Add incident and complainant identity keys to s 2A and s 2B report facts.
- [x] Link compliant s 2A reports to qualifying section 1 definition evidence using exact incident and complainant identity.
- [x] Link compliant s 2B reports to qualifying section 1 definition evidence using exact incident and complainant identity.
- [x] Reject wrong incident, wrong complainant, and s 2A definition evidence lacking the separate harm/reasonable-belief threshold.
- [ ] Accept exact-head CI for code head `eca78df44f301f3a8576472fadd4e2729b358fa0`; no workflow run has yet been returned.

The preceding s 2A(2)(c)/s 2B recipient-stage increment passed all stages, including executable inventory, in workflow 51677340679. Do not infer acceptance of the new report-definition links from that earlier run.


**Exact-head CI:** workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) is queued for the updated `main` head. The current section 1–2 report-definition increment remains unaccepted pending all checks, including executable model inventory.


**CI correction:** initial workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) built the base module but failed while compiling `Reporting.lean`: the new s 2B link had been placed before `Section2BReportFacts` and `Section2BCompliant` were declared. Moved the s 2B link block after those declarations in commit `495179ae33f1151852664bff8f64c28653869e06`. A subsequent exact-head workflow [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) has passed the full Lean build; executable inventory is running. Acceptance remains withheld pending its success.


**CI status correction:** run [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) also checked out the pre-relocation source and failed in executable inventory with the same declaration-order error (`Section2BCompliant` referenced before declaration). The source relocation is in commit `495179ae33f1151852664bff8f64c28653869e06`. Corrected-head workflow [51678117508](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678117508), triggered after that correction, is queued. Acceptance remains withheld pending this run's full success.


## Protected complainant eligibility and report binding — 25 December 2026

- [x] Add evidence-bearing child, disability and older-person qualification routes.
- [x] Preserve under-18 child threshold; reject age 18.
- [x] Require moderate-to-severe limitation for disability status.
- [x] Delegate older-person status to the imported Older Persons Act qualification; do not invent an age threshold.
- [x] Bind s 2A protected class and complainant identity to the section 1 target.
- [x] Bind s 2B protected class and complainant identity to the section 1 target.
- [x] Add positive and negative regressions for eligibility and report linkage.
- [ ] Exact-head CI for `1c9f61f235b2405c5514d305edefffa885b99163`.

The previous s 1 definition-to-report increment passed full workflow 51678117508, including executable model inventory. The current increment is not accepted until its own build and inventory pass.


**CI correction record:** workflow [51678589072](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678589072) passed the Lean build but failed executable inventory because the new s 2B protected-complainant predicate preceded the s 2B report-definition predicate it consumes. Relocated that block after the s 2B report-definition declaration in commit `cb4c79ef1918a09642326dcbf2b3a19309a16f52`. Exact-head CI for the corrected source is pending; do not treat the earlier build as acceptance.


**Second CI correction record:** corrected-head workflow [51678734363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678734363) built the project but executable inventory found an orphaned section 2B documentation comment left at the old insertion point after relocating the declaration. Removed that orphan in commit `36b7edf12e7955b3ba4d1ea71804c22e04ddb21e`. The actual s 2B protected-person predicate is now after its s 2B report-definition dependency. Exact-head CI for this cleanup is pending; acceptance remains withheld.


## A5 — Section 1 “court” definition → section 5C existing/reciprocal-order powers — 25 December 2026

`Section5CCourtDefinitionLink` now binds each activated s 5C court function (prior-order inquiry, same-party pending-application directions, and existing-order recording/non-contradiction or urgent override) to the same application court and a `CourtQualification` satisfying `IsDvaCourt`. Regressions cover a positive qualified court, a non-Magistrates' Court, a different court for the pending-application direction, and the no-trigger boundary. Source note: `source/section-1-court-definition-section-5c-existing-orders-link-2026-12-25.md`. Code head `ebb057e9126471f9ee3b3cf6640a58ae83a175c8`; exact-head CI pending. This closes only the s 5C court-definition consumer, not all judicial-power consumers or A5.


## A5 — Section 1 “court” definition → section 6 final-order decisions — 25 December 2026

`Section6FinalOrderCourtDefinitionLink` now joins the proceeding court, final-order decision-maker and section 1 qualification record for the three mandatory final-order routes in s 6(1), (1A) and (4). The distinct prima facie and balance-of-probabilities thresholds remain unchanged. Regressions cover all three positive routes, a non-Magistrates' Court and decision-court identity mismatch. Source note: `source/section-1-court-definition-section-6-final-order-link-2026-12-25.md`. Code head `e180623560b7bc69c45290f1b7667b7beb94ca0c`; exact-head CI pending. Other s 6 court powers and A5 remain open.

## B2 — Section 6(2A)(b) discretionary discharge polarity correction — 25 December 2026

Corrected `Section6InterimDischargePermitted`: an exercised discharge must follow the complainant's absence on the extended date, but that absence does not compel discharge. Added positive exercise, valid non-exercise and invalid-trigger regressions. The mandatory extension/notice duties in s 6(2A)(a) are unchanged. Source note: `source/section-6-2a-discretionary-discharge-correction-2026-12-25.md`. Code head `ff9a069d452e0662719f09d903d166453e60bc0c`; its exact-head CI must be superseded by the later combined code-head CI before acceptance.


**Section 6 court-definition extension — 25 December 2026:** the same A5 link now covers s 6(2) opposed hearing, s 6(2A) interim non-appearance extension/discharge, s 6(2B) no-interim new-date/discharge and s 6(3)(b) protected questioning. Each route is event-conditional; the no-trigger s 6(2A) boundary is tested. Administrative duties under s 6(5)–(6) remain distinct. Expanded code head `eb55176700a621422919bcd640ecc62f3cdfb0b0`; exact-head CI pending.


## A5 — Section 1 “court” definition → section 7 order powers — 25 December 2026

`Section7CourtDefinitionLink` now binds s 7(1) prohibition terms and the activated s 7(2) additional-condition, weapon-seizure and peace-officer-accompaniment routes to the same proceeding court and `IsDvaCourt`. Discretionary conditions remain conditional on exercise; the underlying statutory necessity, possession, identity, actor and purpose gates are unchanged. Positive/negative court and no-exercise regressions added. Source note: `source/section-1-court-definition-section-7-order-powers-link-2026-12-25.md`. Code head `0763c8b5c4ca4ec6a96f2896965df8c8259a5149`; exact-head CI pending. Other s 7 court powers and A5 remain open.


## A5 — Section 1 “court” definition → section 8(1) warrant authorisation — 25 December 2026

`Section8WarrantCourtDefinitionLink` binds the s 5(2)/s 6 protection-order court, the s 8(1) warrant-authorisation court and the qualification record to one `IsDvaCourt) identity. The link is conditional on an underlying protection order having issued. Positive, non-Magistrates' Court, wrong-court and no-order regressions added. Source note: `source/section-1-court-definition-section-8-warrant-link-2026-12-25.md`. Code head `18a29631d45da9b3635c15695227812640f092cb`; exact-head CI pending. Other court uses and A5 remain open.


## A5 — Section 1 “court” definition → section 9 seizure/custody/return — 25 December 2026

`Section9CourtDefinitionLink` now binds the proceeding court, decision court and qualification record to one `IsDvaCourt) identity for s 9(1) seizure, the other-weapon court-determined custody period and court-ordered return. Existing evidence grounds, weapon class, identity, retention and return conditions remain unchanged. Regressions cover qualified court, non-Magistrates' Court, wrong-court attribution and no-seizure boundary. Source note: `source/section-1-court-definition-section-9-seizure-return-link-2026-12-25.md`. Code head `fdb3d62d27d9795148f1541ac836620563b8da0c`; exact-head CI pending. Forfeiture and other s 9 judicial routes remain open.


## Combined exact-head acceptance — 25 December 2026

Code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed full exact-head CI [51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876), including executable model inventory. Accepted bounded increments in this combined head: section 3A supported-evidence gates and constructive National Instruction divergence tests; section 5C court-definition link; section 6 court-definition links and s 6(2A)(b) discretionary-discharge correction; section 7 court-definition links; section 8(1) warrant court-definition link; section 9 seizure/custody/return court-definition link. This is not completion of the full Act, A5, A1/B1/B2, A3 or external legal review.


## A5 — Section 1 “court” definition → section 10(1)(a) application — 25 December 2026

`Section10CourtDefinitionLink` composes with the existing final-order/application identity model. The court on the final s 6 order and the court receiving written notice must match the qualification record satisfying `IsDvaCourt`. Existing applicant, other-party recipient and final-order checks remain. Regressions cover positive qualification, non-Magistrates' Court and identity mismatch. Source note: `source/section-1-court-definition-section-10-application-link-2026-12-25.md`. Code head `d60f8d202eb93dc7b07eb5c04fd47b5ce7ceb818`; exact-head CI queued.


## A5 — Section 1 “court” definition → section 11(1)(a) attendance decisions — 25 December 2026

`Section11AttendanceCourtDefinitionLink` binds discretionary permission for otherwise unlisted attendees and interests-of-justice exclusion to `IsDvaCourt). Enumerated statutory attendees remain independent of discretionary court permission; s 11(1)(b) remains a preservation clause. Regressions cover qualified/non-Magistrates' Court and the no-discretion boundary. Source note: `source/section-1-court-definition-section-11-attendance-link-2026-12-25.md`. Code head `29790f84a120e7b3559e5b6e865f0d195e92a121`; exact-head CI pending.


**Section 10(1)(a) court-definition CI acceptance:** exact-head full CI [51684261580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684261580) passed for `d60f8d202eb93dc7b07eb5c04fd47b5ce7ceb818`, including the executable model inventory. This accepts the s 10(1)(a) link only; remaining s 10 semantic/source work remains partial.


**Section 11(1)(a) court-definition link accepted:** exact-head full CI [51684514577](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684514577) passed for code head `29790f84a120e7b3559e5b6e865f0d195e92a121`, including the executable model inventory. This accepts only the bounded discretionary attendance permission/exclusion link; s 11 and A5 remain partial.


## A5 — Section 1 “respondent” definition → issued protection-order identity — 25 December 2026

`RespondentDefinitionProtectionOrderLink` composes the evidence-backed respondent relationship assessment with an issued interim or final protection order and requires the same complainant/respondent identities. A pre-order application or allegation does not activate the defined respondent status. Regressions cover valid interim order, wrong respondent, unissued order and wrong complainant. Source note: `source/section-1-respondent-definition-issued-order-link-2026-12-25.md`. Code head `510e145c5233b70ca944efa858fe4474f8d3b2c4`; exact-head CI pending. Wider respondent consumer audit remains open.


**Respondent issued-order link acceptance:** exact-head full CI [51685214684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51685214684) passed for code head `510e145c5233b70ca944efa858fe4474f8d3b2c4`, including executable model inventory. The issued-order respondent definition link is accepted for its bounded scope; broader A5 respondent consumer review remains open.


## A5 — Section 1 “court” definition → date-versioned section 12 jurisdiction — 25 December 2026

Added `Section12VersionedCourtDefinitionLink`: the date-sensitive original/amended territorial gateway now requires a qualified DVA Magistrates' Court for the same district. Tests cover amended study connection, wrong district, non-Magistrates' Court and pre-commencement study exclusion. Existing alternative cause-of-action gateway is preserved. Source note: `source/section-1-court-definition-section-12-versioned-jurisdiction-link-2026-12-25.md`. Code head `8ab59e23a948434ebb5e68cfc4175fe6624cf9c4`; exact-head CI pending. Wider A5 remains open.


## A5 — Section 1 “court” definition → section 15 costs powers — 25 December 2026

Added `Section15DiscretionaryCostsCourtLink` for exercised s 15(1) costs orders and `Section15MandatoryCostsCourtLink` for the s 15(2) final-order/costs-order court identity. Both require the section 1 DVA-court qualification only when their statutory triggers occur. Positive, non-Magistrates' Court, mismatched-court and no-trigger regressions added. Source note: `source/section-1-court-definition-section-15-costs-link-2026-12-25.md`. Code head `4f6b1c5c31a83abd60cb1d693bfda8caed1c2391`; exact-head CI pending. U-076 cross-reference discrepancy and wider A5 remain open.


**Section 12 versioned court-definition link accepted:** exact-head full CI [51685868291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51685868291) passed for code head `8ab59e23a948434ebb5e68cfc4175fe6624cf9c4`, including executable model inventory. Bounded A5 increment accepted; wider A5 remains open.


**Section 15 costs court-definition links accepted:** exact-head full CI [51686104347](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686104347) passed for code head `4f6b1c5c31a83abd60cb1d693bfda8caed1c2391`, including executable model inventory. This accepts the two bounded court-definition links; U-076 and wider A5 remain open.


## Section 17(1)(a) — issued s 7 order-term breach continuity — 25 December 2026

Added `Section17Section7OrderBreachLink` / `Section17Section7OrderBreachLinkedOffenceCommitted`. The offence now links to an issued protection order, a term included in that order, the same order and term identities, and the respondent named in the s 7 order. Regressions reject unissued order, wrong order, wrong term, wrong respondent and wrong offence constructor. Source: `source/section-17-1-a-issued-order-term-breach-link-2026-12-25.md`. Code head `046e69a6b1ffe06f2b80e4a6b2f92bbb541e97ac`; exact-head CI pending. Full s 7 term semantics and criminal proof remain open.


## Section 17(1)(b)–(c) — section 11 publication/direction integration — 25 December 2026

Added `Section17IdentityPublicationLink` for same-publication/same-party continuity under s 11(2)(a), and `Section17CourtDirectionBreachLink` for same issued s 11(2)(b) direction and qualified court. The original and substituted direction scope is preserved across 14 April 2023. Regressions cover publication/party mismatch, direction/court mismatch and pre-commencement “further information” boundary. Source: `source/section-17-1-b-c-section-11-publication-direction-links-2026-12-25.md`. Code head `dae4359c62dbbdf4de920ed420eaade3045c6ebb`; exact-head full CI [51687464001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687464001) passed, including executable model inventory. Criminal proof/fault and independent review remain open.


## Section 17(1)(d) — section 8(4)(a) affidavit continuity — 25 December 2026

Added `Section17Section8AffidavitFalseStatementLink`: the s 17(1)(d) affidavit alternative now joins to the same affidavit presented with the warrant under s 8(4) and to the complainant who made it. Material falsity and wilfulness remain cumulative; declaration and historical-version routes remain distinct. Positive, wrong-affidavit, wrong-maker and non-presentation regressions added. Source: `source/section-17-1-d-section-8-affidavit-identity-link-2026-12-25.md`. Code head `314e56d903f939761ea23a91aead63d1b1746935`; exact-head CI queued. Declaration document/application identity remains open.


**Section 17(1)(d) declaration companion link:** `Section17ApplicationDeclarationFalseStatementLink` now joins the post-3-April-2024 declaration alternative to the same DVA application and declarant. Tests reject mismatched declaration, application and declarant identities, an application outside the Act, and pre-commencement conduct. Source: `source/section-17-1-d-declaration-application-identity-link-2026-12-25.md`. Combined code head `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`; exact-head CI pending.

## A5 — Section 18B disability service class linked to section 1 (25 December 2026)

Section18BDisabilityServiceClassDefinitionLink binds the aggregate s 18B(2)(a)–(b) service category to IsDvaDisability by pointwise equivalence. It preserves the class-level nature of the departmental directive duty; it does not require individual medical evidence to define the class. Positive and negative class-membership regressions added. Exact-head CI pending. Concrete service catalogues, actors, consultation, publication and operational directives remain open. Source: source/section-1-disability-definition-section-18b-class-link-2026-12-25.md.

## Disability predicate and consumer regression correction — 25 December 2026

The first disability increment's Lean build exposed an incomplete simplification and malformed nested record separators in the new protected-person regression cases. The proof list now unfolds IsDvaDisability, and the nested DisabilityStatus records use explicit field separators. The next exact-head CI is the acceptance gate; no pass is claimed until the executable model inventory succeeds.

## Disability regression fixture refinement — 25 December 2026

The remaining executable-inventory failure came from nested DisabilityStatus literals inside Option-valued test records. Those fixtures are now named top-level DisabilityStatus values and passed by identity, removing parser ambiguity while retaining the same positive/negative conditions. Exact-head CI pending.

## Disability evidence unfolding correction — 25 December 2026

The latest executable inventory found two remaining positive-proof goals where the named section1DisabilityEvidence fixture needed to be unfolded explicitly. Both the s 7(4) maintenance and s 2A/s 2B protected-person examples now unfold that fixture. No legal predicate or acceptance condition was weakened. Exact-head CI pending.

## Disability evidence proof correction — 25 December 2026

The latest inventory showed that a structure-valued definition was incorrectly passed directly as a simp argument. A dedicated proposition theorem now proves the named status satisfies IsDvaDisability by reducing its three True fields, and the s 7(4) and s 2A/s 2B positive examples rewrite through that theorem. Exact-head CI pending.

## Disability evidence declaration-order correction — 25 December 2026

The previous run showed that the shared qualifying disability fixture was declared below its first use in the s 7(4) example. The fixture and its proof have been moved before the maintenance and protected-person consumers; no predicate or test condition was changed. Exact-head CI pending.

## Disability positive-proof rewrite ordering — 25 December 2026

The latest run showed that unfolding IsDvaDisability before rewriting with section1DisabilityEvidenceQualifies prevented the named proof from matching. The two positive consumer examples now retain the predicate as an opaque proposition long enough for the explicit qualification theorem to rewrite it. Negative cases continue to unfold IsDvaDisability. Exact-head CI pending.

## Section 18B(2)(e) — complaint-institution route coverage (25 December 2026)

Added typed subject classes for complaints against functionaries, SAPS members and peace officers. Each class must map to an identified institution at which the relevant complaint may be lodged. Exact subject permutation prevents omissions and duplicate substitution; institution identities may repeat across classes. Positive/negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. This is statutory-content formalisation only; actual institution identities/powers and final directive evidence remain external gates. Source: `source/section-18b-2-e-complaint-institution-coverage-2026-12-25.md`.

## Executable-inventory correction — 25 December 2026

The first exact-head attempt compiled the formalisation module but the executable inventory exposed one stale Verification.lean projection that still named the three superseded Boolean fields. It also identified the need to unfold the new typed route-coverage predicate and fixture in the operational-content and integrated-directive simplification sets. The projection now returns the typed coverage proposition, and the relevant simplification sets include the coverage predicate, required subject list and positive fixture. No statutory requirement was added or removed. Corrected and accepted in exact-head full CI [51758904115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51758904115).

## Executable proof correction — finite route validity (25 December 2026)

The first executable inventory found that the complaint-route coverage predicate used list membership over a structure containing proposition-valued fields. That formulation did not provide a computable decision procedure for the positive fixture. The per-route validity condition now uses List.Forall over the route list, while exact List.Perm coverage remains over the finite subject enumeration. This preserves the same legal conditions and makes the finite regression executable without requiring decidable equality for the entire evidence record. The projection example now exposes the typed route-coverage proposition. Corrected exact-head CI pending.

## Executable data refinement — 25 December 2026

The next CI run showed that List.Forall over proposition-valued route fields still lacked a decidable instance for the executable inventory. The two route-evidence fields are now Bool values, and the acceptance predicate requires each to equal true. This keeps the route inventory finite and executable while distinguishing the presence of documentary evidence from a proof of the real-world fact. No new substantive statutory criterion has been introduced. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Executable predicate correction — 25 December 2026

The pinned Lean toolchain does not expose List.Forall in the imported core environment. The route-validity conjunct now uses the executable List.all Boolean fold over the two Bool evidence fields, with an explicit equality to true. This retains the intended all-routes condition and is compatible with the repository's core Lean dependency set. Exact-head CI pending.

## Executable coverage correction — 25 December 2026

The pinned core Lean environment does not provide a decidable procedure for the List.Perm proposition used in the initial exact-subject formulation. Coverage now uses a computable equivalent for this fixed three-member enumeration: route-list length must equal the required-subject count, every required subject must occur in the route list, and every route must have both evidence flags true. With exactly three enumerated subjects, these conditions reject both omissions and duplicate-subject substitution while allowing any route order. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B — operational-content directive-set continuity (25 December 2026)

Section18BOperationalContent now carries the directive-set identity, and Section18BFullDirectiveCompliant requires equality with the five issuers' joint directive-set identity. This prevents content from a different directive set being paired with issuer/consultation evidence. Positive and mismatched-set regression added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-operational-content-directive-set-identity-2026-12-25.md`.

## Proof elaboration correction — 25 December 2026

The executable inventory now reduces the positive route-coverage fixture by explicit simplification rather than asking Lean to synthesize a generic Decidable instance for the full proposition. The fixed finite subject list and Boolean evidence fold are unfolded directly. The previous run had already passed the remaining route coverage regressions and operational-content simplifications; this was the sole reported failure. Exact-head CI pending.

## Section 18B(2)(d) — typed scene-assistance coverage (25 December 2026)

Replaced four independent Boolean fields with a typed inventory of the four statutory combinations: SAPS member/peace officer × complainant/affected child. Exact finite coverage rejects omissions and duplicate substitutions; every route must specify assistance. Positive/negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-d-scene-assistance-coverage-2026-12-25.md`.

## Executable simplification-set completion — 25 December 2026

The scene-assistance route model introduces a named finite four-pair requirement list. The operational-content and integrated-directive regression simplification sets now unfold that list wherever Section18BSceneAssistanceComplete is reduced. This ensures the positive fixture and all surrounding content tests evaluate the four combinations rather than leaving the required-list constant opaque. Exact-head CI pending.

## Scene-assistance positive-proof correction — 25 December 2026

The first scene-assistance inventory run compiled the model but left the positive four-route fixture's required-pair membership proposition opaque inside the generic List.all simplification. Added a named proof for the concrete four-route fixture that unfolds the required route list before decision, and exposed that proof to the broader operational-content regressions. The negative missing/duplicate/unspecified route cases remain independently tested. Exact-head CI pending.

## Section 18B(2)(h) — risk-assessment service/referral alternative (25 December 2026)

Replaced the opaque provision/referral Boolean with distinct direct-provision and referral propositions. Completeness requires the assessment method, complainant focus and at least one statutory further-service route; both are permitted. Positive/negative tests cover each alternative and neither. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. No clinical instrument or service level is inferred. Source: `source/section-18b-2-h-risk-assessment-service-alternative-2026-12-25.md`.

## Section 18B(2)(a) — child and older-person class links (25 December 2026)

Added class-level equivalence for the child-service category to IsChild and the older-person category to the imported Older Persons Act status. The existing disability class link remains unchanged. Positive/negative regressions cover adult exclusion and non-qualifying older-person status. No older-person age threshold is invented. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-a-protected-class-definition-links-2026-12-25.md`.

## Section 18B(2)(a)–(b) — class-specific vulnerable-person protection (25 December 2026)

The vulnerable-person service content now separately covers services and protective handling for children, complainants with disabilities and older complainants. One common policy may cover multiple classes; no distinct procedure is required. Negative tests reject omission of protective handling for each class. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-a-b-vulnerable-protection-coverage-2026-12-25.md`.

## Operational-content fixture migration — 25 December 2026

The class-specific protective-handling refinement was applied to the earlier disability-class fixture first; the main integrated operational-content fixture still contained the former aggregate protectiveMannerForThoseComplainantsSpecified field. That remaining fixture now supplies the three class-specific protective-handling propositions. The legal predicate is unchanged from the preceding increment; this is a verification-fixture migration. Exact-head CI pending.

## Verification fixture declaration-order correction — 25 December 2026

The first child/older-person class-link inventory attempt found that both new link fixtures referenced section18bTestOperationalContent before its declaration. Each class-link fixture now supplies its own explicit vulnerable-service record, avoiding a forward reference while retaining the same six positive class/service conditions. Exact-head CI pending.

## Section 18B(2)(c) — adult service-class boundary (25 December 2026)

Added an explicit adult-class link derived as the complement of the DVA under-18 child class. The Act does not separately define "adult" in this subsection; the derivation is marked for legal review. Regressions establish age 18 inclusion and age 17 exclusion. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-c-adult-service-class-definition-2026-12-25.md`.

## Adult-class exclusion proof correction — 25 December 2026

The first adult-class CI run caught an argument-order error in the theorem excluding a child from the derived adult class. The equivalence yields a proof of not-IsChild from an adult-class assumption; that negation must be applied to the child proof. The theorem now applies the two propositions in the correct order. Exact-head CI pending.

## Section 18B(2)(e) — complaint-subject definition links (25 December 2026)

The three complaint-subject labels are now linked by exact equivalence to IsFunctionary, IsDvaSAPSMember and IsDvaPeaceOfficer. The model does not assert mutual exclusivity. Positive/negative regressions cover each class. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-complaint-subject-definition-links-2026-12-25.md`.

## Section 18B(2)(d) — affected-child recipient boundary (25 December 2026)

Scene assistance now links its affected-child recipient class to the DVA under-18 predicate plus a separate factual affectedness input. No closed definition of affectedness is invented. Positive/negative regressions cover age and affectedness. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-d-affected-child-recipient-definition-2026-12-25.md`.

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

## Section 18B(2)(e) — registered functionary-obligation coverage (25 December 2026)

Public education now includes the current Whole-Act register's functionary-duty anchors (currently s 2A(2)); exact coverage prevents omission/substitution. This is explicitly register-relative, not an assertion that the Whole-Act catalogue is exhaustive. The broader statutory functionary-obligation explanation and A5/Whole-Act completeness audit remain open. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-functionary-obligation-coverage-2026-12-25.md`.

## Section 18B(2)(e) — section 2A(2) functionary-duty components (25 December 2026)

The registered s 2A(2) functionary duty is decomposed into nine mandatory education topics mapped to Section2AReportFacts. A theorem links s 2A compliance to all nine. The discretionary further-services limb remains outside the mandatory list. Positive/negative coverage regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. The broader Act-wide functionary-obligation catalogue remains open. Source: `source/section-18b-2-e-functionary-duty-components-2026-12-25.md`.

## Section 18B(2)(e) functionary-duty proof correction — 25 December 2026

The first exact-head build of the new Section18BFunctionaryDuty-to-Section2AReport link succeeded, but the executable model inventory exposed a theorem proof that did not project the nine conjuncts of Section2ACompliant into the duty-specific goals. The proof now destructures the established statutory conjunction once and discharges each constructor case from its corresponding fact. No duty has been added or removed; the optional further-services limb remains outside the mandatory list. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(f)–(g) — accredited-shelter service-scope coverage (25 December 2026)

Replaced the opaque shelter-governance propositions with typed service-scope, service-standard and minimum-condition records. Every identified service scope requires at least one specified standard and one specified minimum condition, with no orphan records. Designation remains independent. No substantive service criteria or accreditation thresholds are invented. Positive and negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-f-g-shelter-service-scope-coverage-2026-12-25.md`.

## Section 18B shelter/duty inventory regression repair — 25 December 2026

The first shelter-scope CI attempt exposed two verification-fixture issues, not a defect in the shelter predicates: the newly expanded positive shelter test retained the tail of the replaced aggregate test's old proof script, and the functionary-duty fixture theorem used `rfl` where list coverage required unfolding the inventory definition. The orphaned proof tail is removed and the duty-coverage theorem now unfolds the exact required list. The substantive model and regression cases are unchanged. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter proof projection refinement — 25 December 2026

The next executable-inventory run isolated the remaining shelter proof issue: the service-scope predicates were not being reduced by the broad integrated `simp` calls. A named, independently proved shelter-governance theorem now discharges the concrete service-scope fixture by computation and is registered as a simplification theorem for the integrated directive tests. The direct shelter negative tests continue to unfold the predicates and test missing/orphaned requirements. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter literal-fixture simp correction — 25 December 2026

The inventory expands the operational-content fixture to a literal shelter-governance record before simplification, so a simp theorem stated only for the fixture projection did not match the residual goal. The regression now proves and registers the exact literal record as a simp theorem, then derives the projection theorem from it. This preserves the model and makes the integrated proof's reduction path explicit. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(e) — registered SAPS duty coverage (25 December 2026)

Public education now requires exact coverage of the six SAPS-member duty anchors currently registered in WholeAct: ss 2(a)–(c), 3A(2), 4A(7)/(10), 8(4), 8(5)–(6), and 9(2)–(3). Positive, omission and duplication regressions added. This is register-relative, not a claim of exhaustive SAPS-duty semantics. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-saps-obligation-coverage-2026-12-25.md`.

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

The model now requires any actual amendment or withdrawal event to follow the original s 18A issuance route: Director-General issuance, Gazette publication, Ministerial submission to Parliament, and submission before taking effect. Officeholder identity may change; the procedural sequence is compared. A no-change path is explicit. Positive/negative regressions cover pre-effect submission and missing change evidence. Exact-head full CI [52331266365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52331266365) passed; accepted. The construction of "in like manner" remains subject to independent legal review. Source: `source/section-18a-4-amendment-withdrawal-like-manner-2026-12-25.md`.

## Section 18A(4) change-kind refinement (25 December 2026)

The change-event model now distinguishes the two statutory alternatives with a dedicated `Section18AChangeKind` inductive type (`amendment` or `withdrawal`) rather than an uninformative Boolean. Both routes have positive examples and share the same like-manner procedure checks. Exact-head full CI [52332553136](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52332553136) passed; accepted.

## Section 18A(3) — R.3282 disciplinary implementation link (25 December 2026)

The Act-level clerk disciplinary safeguard is linked to the R.3282 directive 9 clerk route, including the DVA-defined clerk qualification, misconduct consequence, Public Service Regulations/Resolution 2 framework and same-instrument identity. An explicit adequacy assessment remains required; misconduct classification alone is not assumed adequate. Positive/negative regressions cover instrument mismatch and missing adequacy assessment. Exact-head full CI [52334439444](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52334439444) passed; accepted. Source: `source/section-18a-3-r3282-clerk-discipline-link-2026-12-25.md`.

## Section 18B(2)(e) — public communication about the Act (25 December 2026)

The public-education model now requires both explanation of the Act's provisions and public communication about the Act as distinct mandatory content. No channel, frequency, language or campaign format is invented. Positive/negative regression and projection added. Exact-head full CI pending. Source: `source/section-18b-2-e-public-communication-2026-12-25.md`.


## Section 18A(3) R.3282 disciplinary proof projection correction (25 December 2026)

The first integrated R.3282 implementation build found a projection mismatch: the consequence theorem returns both the misconduct finding and the disciplinary-framework application, while the regression asked only for the misconduct component. The verification now explicitly projects the first conjunct. The model's consequence predicate and statutory content are unchanged. Exact-head full CI pending.

## Section 18A(3)–(4) acceptance — R.3282 discipline and change procedure (25 December 2026)

The R.3282 directive 9 clerk disciplinary route is linked to the Act-level s 18A(3) safeguard, the DVA-defined clerk class, the misconduct consequence and the Public Service Regulations/Resolution 2 framework. Same-instrument identity and an explicit adequacy assessment are required. Section 18A(4) amendment and withdrawal events are distinguished by a typed change-kind and must follow the original Director-General/Gazette/Ministerial parliamentary-submission sequence. Exact-head full CI [run 51749402272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51749402272) passed for code head `667c7574a745f8b5d450c9fb2b09c4bacc14264b`. Independent legal review of the "in like manner" construction and adequacy of directive 9 remains open.

## Section 18B(2)(e) public communication acceptance (25 December 2026)

Public education now requires explanation of the Act's provisions and public communication about the Act as distinct mandatory content. Exact-head full CI [run 51749484781](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51749484781) passed for code head `71a57a7eda3cecdcbf4ba45c6a8c252c8a5c04b4`. Communication channels, frequency and campaign formats remain unspecified unless supplied by authoritative directives.

## Section 18B(2)(f)–(g) — designated shelter identity linkage (25 December 2026)

Service scopes now carry a shelter identity and must belong to the directive's designated-accredited-shelter class. Standards and minimum conditions are keyed to the same shelter/scope pair; cross-shelter substitution is rejected. Accreditation criteria remain an external qualification input, and no real-world accreditation or adequacy is inferred. Positive/negative regressions added. Exact-head full CI pending. Source: `source/section-18b-2-f-g-shelter-designated-identity-link-2026-12-25.md`.


## Section 18B shelter identity proof projection correction (25 December 2026)

The new shelter governance predicate adds a designated-class membership conjunct between designation and the standards/minimum-condition predicates. The positive literal fixture proof now explicitly discharges that membership proposition before the two service-record predicates. This is a proof-shape correction; the service/shelter identity requirements are unchanged. Exact-head full CI pending.

## Section 18B shelter coverage predicate refinement (25 December 2026)

The first identity-linked implementation used proposition-level list membership inside Boolean list folds; Lean could not synthesize the required decidability for the record expressions. The coverage predicates now use explicit Boolean pairwise identity comparisons using Nat equality with List.any/List.all. The substantive contract is unchanged: every standard and minimum-condition record must correspond to a declared shelter/scope pair, and every declared pair must have at least one record of each kind. Additional regressions reject cross-shelter substitution and orphan standards, alongside the existing missing-record, mismatched-scope, unspecified-content and non-designated-shelter cases. Exact-head full CI pending.

## Section 17(1)(a) — typed s 7 order-term and breach-event continuity (25 December 2026)

The s 17(1)(a) offence route now uses a typed `Section7OrderTermRecord` and separately identified `Section7OrderBreachEvent`. The term-source enum distinguishes s 7(1), (2), (3), (4), (4A), (5), (6) and (7)(b); s 7(7)(a) is correctly excluded as a no-refusal rule. The issued order, included term, respondent, alleged breach-event identity and actual conduct-to-term finding must correlate. Positive regressions include both a s 7(1) prohibition and a s 7(2) additional-condition/recommendation term. Negative cases reject missing issuance/inclusion and mismatched order, term, respondent, event identity or contravention finding. Underlying term validity remains governed by the separate s 7 rules; common-law fault, evidential admissibility, proof standards and defences remain open. **Accepted:** exact-head full CI [51756903424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756903424) passed for code head `a39f3ab9f60f690b592b49c4ef4674d3051ec87a`, including the full Lean build and executable model inventory. Source: `source/section-17-1-a-typed-order-term-breach-event-link-2026-12-25.md`.


## Section 17(1)(d) — declaration occurrence evidence (25 December 2026)

The Act 15 declaration route now distinguishes an actual declaration from a bare declaration identifier plus application/declarant metadata. The linked offence requires an explicit declaration-made proposition; positive and negative regressions cover the event boundary. The commencement, DVA-application relation, material-falsity and wilfulness requirements remain separate. Source: `source/section-17-1-d-declaration-occurrence-evidence-2026-12-25.md`. **Accepted:** exact-head full CI [51757616235](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51757616235) passed for code head `e7530775724862d1da27ff1392d2f85b02c4ea58`, including the full Lean build and executable model inventory.

## Section 17(2) — witness offence commencement overlay (25 December 2026)

The s 17(2) offence/penalty wrapper now requires both the complete s 5A(3) witness-offence predicate and conduct on or after 14 April 2023. Added positive commencement-day and pre-commencement rejection regressions. Superseded by the combined s 17(2)–(4) commencement overlay; accepted in exact-head full CI [51759408652](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759408652). Source: `source/section-17-2-witness-offence-commencement-2026-12-25.md`.

## Section 17(2)–(4) — inserted offence commencement overlays (25 December 2026)

Added versioned offence/penalty wrappers for s 17(2), (3) and (4), each requiring conduct on or after 14 April 2023 and preserving its complete incorporated offence predicate. Positive and pre-commencement negative regressions added. Superseded by the corrected combined s 17(2)–(4) commencement overlay; accepted in exact-head full CI [51759408652](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759408652). Source: `source/section-17-2-to-4-commencement-overlays-2026-12-25.md`.

## Section 17(1)(b)–(c) — identified publication and court-direction breach events (25 December 2026)

The s 17(1)(b) model now uses `Section17IdentityPublicationEvent`, binding the alleged event, publication identity and affected party to the versioned s 11 publication facts. It also requires the generic offence facts to agree with the event on identity-revealing capacity and actual occurrence. The s 17(1)(c) model now uses `Section17CourtDirectionBreachEvent`, binding the alleged breach event to the same issued direction and court, and correlating actual non-compliance with the offence facts. The pre-/post-14-April-2023 direction-scope boundary and DVA court qualification remain intact. Positive and negative regressions cover event, publication, party, direction and court mismatches, non-occurrence, unissued directions and absent non-compliance. **Accepted:** exact-head full CI [51757811280](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51757811280) passed for code head `b37b158c61ca6e03894da110fb2c7706f62826b2`, including the full Lean build and executable model inventory. Common-law fault, evidential admissibility, proof standards and defences remain open. Source: `source/section-17-1-b-c-identified-publication-and-direction-events-2026-12-25.md`.

The initial s 17(2)–(4) wrapper build found a declaration-order issue (shared commencement helper below its consumers). The helper has been moved before all three wrappers without changing their predicates. Corrected exact-head CI pending.

The date structure/comparison definitions have now been moved ahead of the shared commencement gate and all s 17(2)–(4) wrappers. Earlier runs failed on this declaration-order dependency; exact-head verification pending.

The first regression run compiled the offence model but failed in Verification because the new tests were outside the `DomesticViolenceAct` namespace. Corrected the namespace boundary; exact-head CI pending.

Added projection theorems proving that the s 17(3) and s 17(4) commencement wrappers preserve their complete incorporated s 5B(11) and s 2B(4) offence predicates. Accepted in exact-head full CI [51759408652](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759408652).

Added an identity-complete versioned s 17(3) interface joining commencement, the s 5B(11) offence and the provider/employee identity record. Regressions cover provider success and employee/provider identity substitution. Accepted in exact-head full CI [51759408652](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759408652).

The s 17(3) actor-complete wrapper has been moved after its actor-route dependency following a Lean declaration-order failure. Accepted in exact-head full CI [51759408652](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759408652).

The s 17(3) actor-complete route now proves actor-specific penalty selection follows the identity-linked actor class in the offence facts. Accepted in exact-head full CI [51759408652](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759408652).

Added a positive s 17(3) employee-identity regression: distinct employee/provider identities are linked through employment, and the employee penalty profile is selected. Accepted in exact-head full CI [51759596207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759596207).


## Verification milestone — identity-complete s 17(3) core accepted

Exact-head full CI [51759408652](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759408652) passed for code head `7821e75b064ca48914f3d93ada2e5b76f09f0988`, including the full Lean build and executable model inventory. This accepts the shared s 17(2)–(4) commencement wrappers, the s 17(3) actor-route composition, and the theorem that penalty selection follows the offence actor class. A further positive employee-profile regression was added afterwards; its exact-head run remains pending and will be recorded separately.


## Employee-branch verification — accepted

Exact-head full CI [51759596207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759596207) passed for code head `f2ef9dd14a2a6bd9cce93fd20c7c110369daa4ce`, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. The accepted s 17(3) actor-complete tranche now covers a positive provider route, a positive employee route with distinct employee/provider identities and the employee penalty profile, and a negative employee/provider identity substitution.
Section 17(1) now has an explicit offence-class/conviction-history penalty selector and regression coverage for each of paragraphs (a)–(d) across first and repeat convictions. Accepted in exact-head full CI [51760269322](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760269322).

The first build of the section 17(1) penalty selector found a Lean doc-comment delimiter collision. Reworded the comment without changing code semantics; corrected exact-head CI pending.

The penalty regression documentation had a second Lean block-comment delimiter collision. Descriptive wording corrected; test propositions and expected values unchanged. Corrected exact-head CI pending.


## Section 17(1) penalty selector verification — accepted

Exact-head full CI [51760269322](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760269322) passed for code head `c31b3652fbdf104b4840f074db2ee3d48b0398a2`, including the full Lean build and executable model inventory. This accepts the offence-class/conviction-history penalty selector and regressions for all four s 17(1) offence classes across first and repeat convictions.


## B2 AR-004 / AR-006 — reporting-protection identity composition (25 December 2026)

Composed s 2A(3) protection with the same report and section 1-qualified functionary used for s 2A(2); composed s 2B(3) protection with the same report and qualified adult reporter used by the s 2B(4) offence route. This removes the two declaration-level partial mappings in B2; all 93 ActRule rows now have a substantive or conditional declaration-level mapping. Accepted in exact-head full CI [51760592626](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760592626). Source: `source/section-2a-2b-reporting-protection-identity-composition-2026-12-25.md`.


## Reporting-protection composition verification — accepted

Exact-head full CI [51760592626](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760592626) passed for code head `2a9fec9c27912fafb7c5f54d5f00bbf0ff124c61`, including the full Lean build and executable model inventory. This accepts the s 2A functionary/report/protection composition and the s 2B same-report/adult-reporter/protection/offence composition, with regressions rejecting reporter-identity mismatches.

Added an identity-complete s 17(4) wrapper joining commencement, the full s 2B(4) failure predicate and the same qualified adult reporter. Tests reject identity mismatch and an under-18 reporter. Exact-head CI pending.

Added an identity-complete s 17(2) route joining the charged witness, subpoena/warning subject and failure-event subject. Positive and identity-mismatch regressions added. Exact-head CI pending.


## Section 17(4) adult-reporter identity route — accepted

Exact-head full CI [51761330427](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761330427) passed for code head `7d89cb1a07a09a66721bf9ee3197328ee0c40d85`, including the full Lean build and executable model inventory. The s 17(4) identity-complete route therefore has accepted positive same-identity, identity-mismatch and under-18 reporter regressions.

Added actor-identity continuity to s 17(1)(b) publication and s 17(1)(c) direction-breach event links. Tests reject a charged publisher or non-complying actor different from the person recorded in the event. Exact-head CI pending.


## Section 17(2) witness identity route — accepted

Exact-head full CI [51761518876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761518876) passed for code head `cccfb8338ac0920bd2a8c186005cf6baecf1c1e8`, including the full Lean build and executable model inventory. The identity-complete s 17(2) wrapper now has accepted positive same-witness and negative compulsion-subject/failure-event identity regressions.


## Section 17(1)(b)-(c) charged actor identity — accepted

Exact-head full CI [51761851311](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761851311) passed for code head `7a169f81bf902f1ff8ecf8a5fb9935787b62fdc3`, including the full Lean build and executable model inventory. The publication offence now binds the charged publisher to the publication event; the direction-breach offence binds the charged actor to the person recorded in the actual non-compliance event. Both identity-substitution regressions passed.


## Section 17 consolidated formalisation — 25 December 2026

Section 17(1)(a)–(d) now has event/identity-linked offence routes and offence-specific penalty-band selection. Section 17(2)–(4) now has versioned, incorporated-offence and identity-complete routes, with accepted exact-head CI for witness, provider/employee and adult-reporter identity continuity. See the consolidated matrix in `source/section-17-exact-gazette-collation.md`. Criminal fault/defences/proof, A1/B1 source closure and independent legal review remain outstanding.

Added an integrated s 17(1) offence-date/penalty predicate, with regression coverage for the original and amended paragraph (a) bands and rejection of cross-class penalty substitution. Exact-head CI pending.

The first integrated s 17(1) penalty regression build found two stale fixture field names. Removed the obsolete names; no model predicate changed. Corrected exact-head CI pending.

The integrated section 17(1)(d) offence/penalty route now enforces the Act 15 declaration commencement boundary: declaration-only cases fail on 2 April 2024 and pass on 3 April 2024. Exact-head CI pending.

The first build found the integrated s 17(1) offence predicate preceded its versioned false-statement dependency. Moved the integrated block below the dependency without changing legal conditions. Corrected exact-head CI pending.

The executable inventory found two integrated penalty examples still needed the version-aware offence dispatcher unfolded. Updated their simp sets without changing the offence predicate. Corrected exact-head CI pending.


## Integrated section 17(1) offence and penalty route — accepted

Exact-head full CI [51763297068](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51763297068) passed for code head `01bd409e43f30aa8099a8da0eb563850dc54098b`, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. The integrated predicate now joins offence class, offence date, conviction history and penalty profile. It also preserves the paragraph (d) temporal boundary: original affidavit-only before 14 April 2023, Act 14 affidavit-only from 14 April 2023, and the Act 15 declaration alternative from 3 April 2024. Regressions cover the original/amended paragraph (a) penalty distinction, reject cross-class penalty substitution, and reject/accept declaration-only cases on 2/3 April 2024.

Added a focused original Act 116/1998 s 17 Gazette collation: original unnumbered section structure, paragraphs (a)–(d), original penalty classes and affidavit-only paragraph (d). The original “referred to section” wording is distinguished from the later Act 14 replacement's “referred to in” wording. See `source/section-17-original-act-gazette-collation-2026-12-25.md`.


## Latest repository-head verification — 25 December 2026

The current `main` head `04123e190eef5c64dd6118975e78ad769daa2f70` passed full CI [51763821950](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51763821950), including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. This run includes the consolidated section 17 source note, the original 1998 Gazette collation and the corrected B2 AR-004/AR-006 status summary.


## B1 source and semantic correction tranche — 25 December 2026

Section 2's unnumbered opening trigger is now registered as a distinct source unit; the original Gazette locator is printed p. 6. The B1 nested register records the opening trigger and paragraphs (a)–(c), including the version boundary. Section 1's domestic-relationship definition has its parent and six sibling paragraphs individually reconciled. The domestic-violence definition now has its sixteen top-level paragraph children and paragraph (i)'s two nested subparagraphs validated. The residual paragraph (j) harm/reasonable-belief phrase is not treated as a global threshold. See the dated B1 notes under `source/b1-primary-source-reconciliation-section-1-*` and `source/section-2-primary-source-unit-reconciliation-2026-12-25.md`. B1 locator ledger: 664 rows; original 589 labelled candidates unchanged.

**Semantic correction:** `DomesticViolenceDefinitionQualifies` no longer imposes paragraph (j)'s threshold on forms (a)–(i). `Section5InterimDomesticViolenceEvidenceLink` now ties s 5(2)(a) to complete constituent-form prima facie evidence; s 5(2)(b) complainant-harm and immediate-necessity remain separate. Exact-head CI pending.


## B1 economic-abuse definition tranche — 25 December 2026

Validated the s 1 economic-abuse definition parent, four top-level paragraphs and two nested paragraph (d) subparagraphs against the existing exact Gazette collation. The five specified routes retain their own disjunction/conjunction structure. Because the Act says “includes”, `EconomicAbuseMechanism` now also admits an externally supported additional-economic-abuse classification; it does not invent a further statutory test. Positive/negative regressions added. Source: `source/b1-primary-source-reconciliation-section-1-economic-abuse-2026-12-25.md`. Exact-head CI pending.


## B1 elder-abuse incorporated definition — 25 December 2026

The s 1 “elder abuse” definition is now reconciled as one unnumbered parent incorporating Older Persons Act s 30(2), with a separate DVA domestic-relationship condition. The model explicitly represents conduct/omission, expected-trust relationship, harm/distress OR likely harm/distress, operative older-person age status, and the DVA domestic-relationship condition. The older person is bound to the incident target. The 2025 Older Persons Amendment Act changes to s 1 and s 30(3) remain uncommenced and are not applied. Positive/negative regressions added; exact-head CI pending. Source: `source/b1-primary-source-reconciliation-section-1-elder-abuse-2026-12-25.md`.


## B1 educator and electronic-communication definitions — 25 December 2026

The educator definition is validated as one unnumbered parent with no paragraph children. The model preserves the teaching/educating/training OR professional-educational-services activity routes, the statutory institution classes and the express extracurricular inclusion. The electronic-communication definition is likewise one unnumbered parent; its “in any form” and “includes without limitation” payload list is now open in the model through an externally characterised additional-representation route. Positive/negative regressions added. The electronic disclosure-by-service condition remains a separate proposition; service-instance/provider identity linkage across all consumers remains open. Source notes: `source/b1-primary-source-reconciliation-section-1-educator-2026-12-25.md` and `source/b1-primary-source-reconciliation-section-1-electronic-communication-2026-12-25.md`. Exact-head CI pending.


## B1 section 1 definition tranches — 25 December 2026

Completed source-hierarchy and semantic increments now recorded:
- Economic abuse: four top-level paragraphs, two nested paragraph (d) alternatives, and an open additional-conduct route preserving “includes”; [CI passed in run 51766279832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51766279832).
- Elder abuse: Older Persons Act s 30(2) decomposed into conduct/omission, expected trust, and harm/distress OR likely harm; separate DVA domestic relationship, current older-person threshold and same-target link.
- Educator: activity OR, institution classes and extracurricular inclusion.
- Electronic communication: open payload route preserving “in any form” / “includes without limitation”; service-instance join remains open.
- Electronic identity number/network/service/provider: four separate unnumbered parents and ECA dependencies recorded; E2 licensing/version audit remains open.
- Emergency monetary relief: compensation and maintenance limbs separated; open additional-loss route; child/disability/older-person beneficiary status gates now explicit.
- Exposing a child: under-18 threshold, intentionality, see OR hear OR experience-effects, same-target link.
- Harassment: nine top-level paragraphs and nested units; paragraph (f) joint-residence/other-property alternatives and paragraph (g) vested-interest alternative made explicit; U-078 remains open.
- Sexual harassment: four routes, explicit/implicit conduct, complainant/related-person content, conditional reward/reprisal and actor/target identity links.
- Spiritual abuse: three routes, typed constitutional-freedom interests, actor/target identity links.
- Emotional/verbal/psychological abuse: source hierarchy validated; example-specific mapping for (a)–(h) remains open and must not make the “including” list exhaustive.
- Functionary: paragraph (a) occupational/designation routes and paragraph (b) s 2A(1) Gazette route reconciled.

**Current exact code head:** `31970306031d3bcffc6f8839b4a9d4382f65623f`. Full Lean build and executable inventory are pending in [run 51770442140](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51770442140). Do not treat the later unverified code as accepted until both jobs pass.


## Verification and register integrity — 25 December 2026

The combined formalisation code head `67a95ffc0d7e9756c59c4a2662b14e9f371fbbaf` passed the full Lean build and executable model inventory in [CI run 51771861073](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771861073). The B1 nested source-unit register has been reconciled from 735 rows to **678 unique source-unit IDs** by removing 57 earlier provisional duplicates and retaining the later reconciled rows. The B1 locator ledger currently contains 663 rows. This is register integrity, not Act-wide legal acceptance.


## A5 — Section 1 disability definition → section 19(1)(c) legal-aid recipient (25 December 2026)

The remaining direct operative statutory use of “person with a disability” in s 19(1)(c) is now linked to the section 1 DVA definition. The disability recipient route in `Section19LegalAidWithinPower` requires same-person `DisabilityStatus` evidence satisfying `IsDvaDisability`; complainant, respondent, older-person and child recipient routes remain independent. The existing conditions—appropriate case, State expense, Legal Aid South Africa consultation and protection-order-application purpose—are preserved. This is a regulation-making subject, not an automatic legal-aid entitlement. Positive/negative regressions cover qualified evidence, missing evidence, mismatched identity and insufficient severity. Source: `source/section-1-disability-definition-section-19-legal-aid-link-2026-12-25.md`. Code head `b5df6059a762de79606ae1fd4e9563fd20de772f`; exact-head CI [51807113028](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807113028) running. U-094 remains open until exact-head full CI passes.


## A5 — Care-giver protected-person referent (25 December 2026)

The s 1 care-giver definition's protected-person referent is now typed as child, person with a disability or older person. The disability branch consumes `IsDvaDisability`; the child branch consumes the DVA under-eighteen definition; the older-person branch consumes the imported Older Persons Act status. The existing strict over-18 threshold and alternative daily-needs/substantial-contact requirements are unchanged. Existing s 2A(2) and s 4(3) functionary consumers inherit the new qualification through `IsDvaCareGiver`. Positive/negative regressions cover all three referent classes. Source: `source/section-1-care-giver-protected-person-class-link-2026-12-25.md`. **Accepted:** code head `75af0b6af3c78cdd52046173d1e257def5ad6596` passed exact-head full CI [51807729837](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807729837), including executable model inventory.


## U-094 — Disability definition consumer reconciliation: accepted (25 December 2026)

The known direct DVA consumers of the section 1 disability definition are now linked: ss 2A(2)/2B(1), s 7(4) emergency-maintenance beneficiary, s 18B(2)(a)–(b) aggregate service class, s 19(1)(c) legal-aid recipient, and the s 1 care-giver definition's protected-person referent. The care-giver referent now has separate child, DVA-disability and Older Persons Act routes. Exact-head full CI passed for s 19 [51807355881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807355881), care-giver [51807729837](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807729837), and the earlier s 2A/s 2B/s 7(4)/s 18B consumer set [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816). U-094 is closed for this identified consumer set only; the wider A5 audit, source/version review, factual evidence and independent legal review remain open.


## B1 — Section 1 “medical practitioner” parent locator (25 December 2026)

Validated the single unnumbered s 1(1) definition parent at working-text lines 442–443. It has no child units. Act 14/2021 s 2, GG 45824 printed p. 14, inserts the definition; existing exact Gazette collation and page-image coverage apply. The Health Professions Act registration condition remains an external qualification input. Updated `source/b1-nested-source-unit-register-2026-12-23.md` and `source/b1-source-unit-locator-ledger-2026-12-23.md`; no Lean code changed. Source: `source/b1-primary-source-reconciliation-section-1-medical-practitioner-2026-12-25.md`. Next unvalidated definition parent: “member of the South African Police Service”.


## B1 — Section 1 “member of the South African Police Service” parent locator (25 December 2026)

Validated the retained s 1(xvii) definition against the original Act 116/1998 Gazette page image, GG 19537 printed p. 6, and the current working text at lines 445–446. Act 14/2021 s 2 does not substantively amend it. The definition has one parent sentence and no child units; the SAPS Act s 1 qualification remains an external dependency. Updated the nested register, locator ledger and identity crosswalk. Source: `source/b1-primary-source-reconciliation-section-1-member-saps-2026-12-25.md`. Next unvalidated definition parent: “Minister”.


## B1 — Section 1 “Minister” parent locator (25 December 2026)

Validated the inserted s 1(1) definition at current working-text line 448 as one unnumbered parent sentence with no child units. Act 14/2021 s 2, GG 45824 printed p. 14; exact-text collation and page-image coverage apply. The definition identifies the Cabinet member responsible for administration of justice but does not formalise portfolio assignment. Updated the nested register and locator ledger. Source: `source/b1-primary-source-reconciliation-section-1-minister-2026-12-25.md`. Next unvalidated definition parent: “official in the employ of a public health establishment”.


## B1 — Section 1 “official in the employ of a public health establishment” parent hierarchy (25 December 2026)

Validated the inserted s 1(1) definition parent at line 450 and its two cumulative child limbs: (a) National Health Act public-health-establishment employment; (b) D-G:Health designation under a DVA s 18B directive. The source conjunction is preserved; these are not alternatives. Act 14/2021 s 2, GG 45824 printed p. 14. Updated the nested register and locator ledger. Source: `source/b1-primary-source-reconciliation-section-1-public-health-official-2026-12-25.md`. Next unvalidated definition parent: “peace officer”.


## B1 — Section 1 “peace officer” parent locator (25 December 2026)

Validated the retained s 1 definition at current working-text line 458 as one unnumbered parent with no child units. Original Act 116/1998, GG 19537 printed p. 6, s 1(xxii), confirmed against the Gazette page image; retained in Act 14/2021 s 2. The CPA s 1 qualification remains external. Updated the nested register, locator ledger and identity crosswalk. Source: `source/b1-primary-source-reconciliation-section-1-peace-officer-2026-12-25.md`. Next unvalidated definition parent: “prescribed”.


## B1 — Section 1 “prescribed” parent locator (25 December 2026)

Validated the retained s 1(xxi) definition at current working-text line 482 as one unnumbered parent with no child units. Original Act 116/1998, GG 19537 printed p. 6; retained in Act 14/2021 s 2. The internal s 19 cross-reference does not itself prescribe a regulation. Updated the nested register and locator ledger. Source: `source/b1-primary-source-reconciliation-section-1-prescribed-2026-12-25.md`. Next unvalidated definition parent: “protection order”.


## B1 — Section 1 “protection order” parent and s 6 exclusion (25 December 2026)

Validated the retained s 1(iv) definition at current working-text line 484 as one parent with a trailing contextual qualifier. Original Act 116/1998, GG 19537 printed p. 6; retained in Act 14/2021 s 2. The s 6 exclusion is contextual: s 5 interim orders remain within the definition; an interim order is excluded when the term is used in s 6. Added the qualifier as a nested source unit, updated the locator ledger and corrected the identity crosswalk. Source: `source/b1-primary-source-reconciliation-section-1-protection-order-2026-12-25.md`. Next unvalidated definition parent: “residence”.


## B1 — Section 1 “residence” parent and qualifying-use units (25 December 2026)

Validated the materially revised s 1 definition at current working-text line 506 as one parent with a non-exhaustive examples list and a final natural-person-use condition. Original Act 116/1998 s 1(xxiv), GG 19537 p. 6, was replaced by Act 14/2021 s 2, GG 45824 p. 16. Retain the enacted phrase “irrespective of whether” rather than the Justice consolidation variant; U-053 remains open. Updated the nested register, locator ledger and identity crosswalk. Source: `source/b1-primary-source-reconciliation-section-1-residence-2026-12-25.md`. Next unvalidated definition parent: “respondent”.


## B1 — Section 1 “respondent” definition parent and common object (25 December 2026)

Validated the retained respondent definition parent and its full grammatical hierarchy. The shared domestic-relationship gateway governs two sibling alternatives: (a) direct commission/alleged commission and (b) use/alleged use of a third-party actor. The unnumbered closing object at working-text line 516 (“an act of domestic violence against the complainant”) applies to both routes; it is not a third route or a child of paragraph (b) alone. The third-party actor remains a separate defined actor, and its statutory attribution to the respondent is governed separately by s 1(2)(c). Updated the B1 nested register, locator ledger and exact collation. No Lean code changed. Source: `source/section-1-residence-respondent-sexual-abuse-exact-collation.md`. Next unvalidated definition parent: “sexual abuse”.


## B1 — Section 1 “sexual abuse” parent and non-limitation qualifier (25 December 2026)

Validated the s 1 definition at current working-text line 518 as one parent with a trailing qualifier that DVA sexual abuse is included irrespective of whether the conduct constitutes a Sexual Offences Act offence. Original Act 116/1998 s 1(xix), GG 19537 p. 6; express clarification added by Act 14/2021 s 2, GG 45824 p. 16. Added the qualifier as a nested source unit and updated the locator ledger and identity crosswalk. Source: `source/b1-primary-source-reconciliation-section-1-sexual-abuse-2026-12-25.md`. Next unvalidated definition parent: “sheriff”.


## B1 — Section 1 “sexual abuse” definition parent (25 December 2026)

Validated the retained definition as one unnumbered parent with no labelled child units. The 2021 replacement retains the original conduct descriptors and adds a concluding clarification that the conduct need not constitute a sexual offence under the named Sexual Offences Act. The clarification is not a separate route and must not be misread as requiring a sexual offence; the complainant's sexual-integrity nexus remains part of the definition. Updated the nested register, locator ledger, exact collation and identity crosswalk. No Lean code changed. Source: `source/section-1-residence-respondent-sexual-abuse-exact-collation.md`. Next unvalidated definition parent: “sheriff”.


## B1 — Section 1 “social worker” definition parent (25 December 2026)

Validated the inserted definition as one unnumbered parent with no child units. It requires registration as a social worker under section 17 of the Social Service Professions Act, 1978. The incorporated registration test remains an external qualification/evidence input; the DVA definition does not reproduce that Act's full regime or prove an individual's current registration. The existing Gazette collation and page-image register are reused (Act 14/2021 s 2, GG 45824 printed p. 16). Updated the B1 nested register, locator ledger and exact collation. No Lean code changed. Source: `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`. Next unvalidated definition parent: “third party actor”.


## B1 — Section 1 “third party actor” definition parent (25 December 2026)

Validated the unnumbered parent and nested source hierarchy. Paragraphs (a), (b) and (c) are cumulative: outsider status relative to the complainant; the respondent connection (conspired with, procured by or used by); and qualifying actor conduct. Paragraph (c) contains two alternative subparagraphs: commission/alleged commission or aiding/alleged aiding. The three alternatives within paragraph (b) remain alternatives, while paragraphs (a)–(c) remain cumulative. Updated the B1 nested register and exact Gazette collation; the locator ledger already contained the validated parent row. No Lean code changed. Source: `source/b1-primary-source-reconciliation-section-1-third-party-actor-2026-12-25.md`. Next unvalidated definition parent: “this Act”.


## B1 — Section 1 “third party actor” parent and nested alternatives (25 December 2026)

Validated the inserted definition at current working-text lines 563–576: (a), (b) and (c) are cumulative; the three respondent-link verbs in (b) are alternatives; the commission and aiding routes in (c)(i)/(ii) are alternatives. Updated the nested register and locator ledger. The respondent/third-party identity composition is a separate accepted semantic increment. Source: `source/b1-primary-source-reconciliation-section-1-third-party-actor-2026-12-25.md`. Next unvalidated definition parent: “this Act”.


## B1 — Section 1 “this Act” definition parent (25 December 2026)

Validated the retained definition as one unnumbered parent with no labelled children. Its substantive meaning remains that “this Act” includes the regulations. The original terminal full stop is omitted in the 2021 replacement, a semicolon is supplied, and “and” operates as the definition-list connective before the newly inserted “weapon” definition; none of this is an additional substantive condition. The separate s 1(2)(a)–(c) rules are not children of this definition. Updated the nested register, locator ledger and exact collation. No Lean code changed. Source: `source/section-1-this-act-and-subsection-2-exact-collation.md`. Next unvalidated definition parent: “weapon”.


## B1 — Section 1 “this Act” parent locator (25 December 2026)

Validated the retained definition at current working-text line 578 as one unnumbered parent that includes regulations. The terminal “and” is a syntactic list connector. The definition does not itself create or validate regulations; s 19 remains the distinct regulation-making power. Updated the nested register, locator ledger and identity crosswalk. Source: `source/b1-primary-source-reconciliation-section-1-this-act-2026-12-25.md`. Next and final unvalidated section 1 definition parent: “weapon”.


## B1 — Section 1 “weapon” definition parent (25 December 2026)

Validated the unnumbered parent and its two sibling alternatives. Paragraph (a) incorporates six Firearms Control Act s 1 classes; paragraph (b) covers residual objects other than those in (a), requiring likelihood of grievous bodily harm or a dangerous wound if used to commit an assault. The six classes are internal incorporated categories, not six DVA child paragraphs. The Firearms Control Act classification remains external evidence; the typed `WeaponDefinitionEvidence`/`IsDvaWeapon` interface already exists and is consumed by the section 18 weapon-threat model. Updated the nested register and locator ledger; the dedicated B1 source note already records the hierarchy. No Lean code changed. Source: `source/b1-primary-source-reconciliation-section-1-weapon-2026-12-25.md`.


## B1 — Section 1 “weapon” parent and alternative classes (25 December 2026)

Validated the inserted s 1 definition at current working-text lines 580–586 as one parent with two alternative child paragraphs: (a) six Firearms Control Act s 1 classes; (b) residual objects, excluding (a), likely to inflict grievous bodily harm or a dangerous wound if used to commit an assault. The FCA taxonomy remains external. Updated the nested register and locator ledger. Source: `source/b1-primary-source-reconciliation-section-1-weapon-2026-12-25.md`.

**B1 section 1 parent tranche complete:** all 52 current section 1 definition parents have a bounded hierarchy disposition; zero provisional parent candidates remain. Eight rows still carry exact-head CI-pending notes for separate semantic/model increments. This does not close the full B1 ledger or A1/A2/A3/A5 gates.


## A5 — Section 1 “weapon” definition → section 18(1)(b)(ii) proof extraction (25 December 2026)

Added `section18_weapon_threat_requires_dva_weapon` and `section18_no_weapon_threat_no_dva_weapon_evidence` in `DomesticViolence/Prosecution.lean`. The first proves typed weapon evidence is present and satisfies `IsDvaWeapon` whenever a complainant or related person is threatened; the second prevents orphan weapon evidence without a threat. The s 17(1)(a) branch remains independent. Code head `e124cbb3c6034c8afae814348cb30833c21dcb88`; exact-head full CI [51812517268](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51812517268) pending.


### A5 weapon proof — CI correction (25 December 2026)

Run [51812517268](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51812517268) failed in the new `Prosecution.lean` theorem due to an equality mismatch after dependent case analysis. Replaced the post-case-split equality with `rfl`. Corrected code head `19542e43d4d850dee8db5c26b50de66e604c3c23`; exact-head full CI [51812779913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51812779913) queued. Do not mark accepted until the executable inventory passes.


## A5 — Child definition consumers in ss 4(4) and 5(1A) accepted (25 December 2026)

The s 4(4) child-to-application/record subject link and the separate Family Advocate/designated social-worker s 5(1A) same-child links are accepted. Age, identity and no-investigation-order boundaries are covered by positive/negative regressions. Exact-head full CI [51657087659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51657087659) passed at code head `1438c95f6ed2ba375e90d43af35790d68cc96413`. U-088 remains open only for E2 Children’s Act definition/version verification and any further source-grounded consumer discovery; the DVA-side A5 link is complete.


### A5 weapon proof — second CI correction (25 December 2026)

Run [51812779913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51812779913) failed because the proof used the wrong equality in the dependent qualification predicate. The existential field now uses `rfl`; `WeaponThreatEvidenceQualified` receives the original case equation `hEvidence`. Corrected head `2d5009819e66618f71ee7932f74bc9a210fa2633`; exact-head full CI [51813216723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51813216723) in progress.


### A5 weapon proof — accepted (25 December 2026)

Exact-head full CI [51813216723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51813216723) passed at code head `2d5009819e66618f71ee7932f74bc9a210fa2633`, including the executable model inventory. `section18_weapon_threat_requires_dva_weapon` and `section18_no_weapon_threat_no_dva_weapon_evidence` are accepted. U-096 remains an independent legal interpretation question.


## A5 — Section 19(1)(c) child legal-aid recipient definition link (25 December 2026)

The substituted s 19(1)(c) names a child as one of five alternative recipient classes for a permissive regulation-making subject. The child route previously passed without consuming the DVA s 1 under-18 definition. `Section19LegalAidScopeFacts` now carries optional age evidence paired with an identity; the child route requires the same recipient identity and `IsChild`. The other four recipient alternatives do not activate the child-age gate. The existing disability-recipient link and the appropriate-case, State-expense, Legal Aid South Africa consultation and protection-order-application purpose conditions remain unchanged. Positive/negative regressions cover age 17, missing evidence, identity mismatch, age 18, non-child routes and wrapper propagation. Source: `source/section-1-child-definition-section-19-legal-aid-link-2026-12-25.md`; DVA s 1(1), s 19(1)(c) as substituted by Act 14/2021 s 25, effective 14 April 2023. **Accepted:** corrected code head `9bb934e6743c2323e5b37623b76e5885ec0ca644` passed exact-head full CI [51814247743](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51814247743), including executable model inventory. U-097 is closed for the child recipient link; older-person qualification and wider recipient-class A5 reconciliation remain separate.


## A5 — Section 19(1)(c) complainant/respondent recipient definition links (25 December 2026)

The `.complainant` recipient route now requires a same-identity `ComplainantDefinitionAssessment` satisfying `Qualifies`; the `.respondent` route analogously requires a same-identity `RespondentDefinitionAssessment`. The statutory complainant child-in-care alternative and respondent direct-act OR third-party-use alternative are preserved. Positive/negative regressions cover absent evidence, identity mismatch, missing principal allegation and neither respondent act nor third-party use. The positive respondent case uses the third-party-use alternative. **Accepted:** exact-head full CI [51817055464](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51817055464) passed for code head `3c4473ce3b28fa73443d74a7ee018a98561b7600`, including executable model inventory. U-098 closed; older-person qualification remains external.


## A5 — Section 19(1)(c) older-person recipient definition link (25 December 2026)

The `.olderPerson` recipient route now requires an `OlderPersonStatus` with `qualifiesUnderOlderPersonsAct` and evidence identity equal to `recipientIdentity`. No numeric age threshold is invented. Regressions cover same-recipient positive status, missing evidence, identity mismatch and failed external qualification. **Accepted:** exact-head full CI [51818130657](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51818130657) passed for code head `dad668ae702cd64e23065947212df25ee9a6f354`, including executable model inventory. U-099 closed; external Older Persons Act qualification remains a bounded external interface.


## A5 — Section 1 “court” definition → section 6 judicial decisions (25 December 2026)

`Section6FinalOrderCourtDefinitionLink` now binds the proceeding court, decision court and qualification record for s 6(1), (1A), (2), (2A), (2B), (3)(b) and (4), conditionally on each relevant judicial event. Administrative clerk/service/capture duties in s 6(5)–(6) remain distinct. **Accepted:** exact-head full CI [51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876) passed for combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c`, including executable model inventory. The identified s 6 court-definition consumer set is closed; broader A5 remains open.

## A5 — Section 3A supported evidence and assessment sufficiency (25 December 2026)

`Section3AMayEnter` requires a determined, SAPS-member-attributed reasonable-suspicion assessment with identified source, contemporaneously available facts and relevant-factor consideration. If force is used, refusal, resistance, a determined supported necessity assessment and SAPS-member attribution are additionally required; no-force entry does not acquire a necessity gate. Positive supported-force, no-force boundary and unsupported-basis negative regressions passed exact-head full CI [51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876). U-090 is resolved for this bounded model; National Instruction source/version and legal-hierarchy review remain open.


## A5 — Section 5A(2)(b) warning → section 5A(3) offence identity continuity (25 December 2026)

`Section5AWarningOffenceIdentityLinked` joins the court-qualified warning-to-remain event to the warned-person offence route. It requires the same person identity and same present warning-event token, and rejects the warning route if the offence record instead claims the subpoena branch. Regressions cover positive continuity, wrong warned person, wrong offence subject, warning-event mismatch, missing event identity and subpoena substitution. **Accepted:** exact-head full CI [51819298604](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51819298604) passed for code head `1d69f51e3d9c295ba725cd54c264af2b9fbdcf48`, including executable model inventory. U-100 closed.


## A5 — Section 5A(1) subpoena → section 5A(3) offence identity continuity (25 December 2026)

`Section5ASubpoenaOffenceIdentityLinked` composes the prescribed-manner, evidence-essentiality and court-qualified subpoena route with the s 5A(3) offence predicate. It requires the same subpoenaed-person/offence-subject identity and same present subpoena-event token, and rejects warning-branch substitution. Regressions cover positive continuity, person mismatch, offence-subject mismatch, event mismatch, missing event token and warning-branch substitution. **Accepted:** exact-head full CI [51819827563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51819827563) passed for code head `8609c8a0600ca95616e1af0a1f5f33859af78e60`, including executable model inventory. U-101 closed.


## A5 — Section 5A(3)(d) specified-material identity continuity (25 December 2026)

`Section5ASubpoenaMaterialOffenceIdentityLinked` now composes the court-qualified, same-person/same-subpoena-event route with the actual non-production limb and equality of subpoenaed-material/offence-material identities. A dedicated regression fixture ensures the positive case exercises s 5A(3)(d), not an attendance failure. Negative cases cover mismatched subpoena material, mismatched offence material and missing subpoena material identity. **Accepted:** exact-head full CI [51823679810](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51823679810) passed for corrected code head `68ecbf2b254a55b2c08f264119125cc4c5540c70`, including executable model inventory. U-102 closed; service, control, legal duty to produce and culpability remain distinct evidential questions.


## A5 — Section 1 clerk definition → R.3282 directive 2(2) training participant (25 December 2026)

`R3282ClerkTrainingParticipantLink` binds an individual annual-training register entry to the same DVA-defined clerk identity. It preserves both the appointed-clerk and appointed-assistant-clerk routes and requires the aggregate directive clerk-compliance/annual-training conditions plus an individual attendance record. Regressions reject identity mismatch, no qualifying appointment and missing attendance evidence. **Accepted:** exact-head full CI [51824841247](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51824841247) passed at code head `fd17c9a9f0f42aecfba18b4fc21f063a64341cbe`, including executable model inventory. U-103 resolved. R.3282 effectiveness and training adequacy remain external/evidential questions.


## A5 — Section 1 court definition → section 4A application and notice decision (25 December 2026)

`Section4ACourtDefinitionLink` requires the application court to match a `CourtQualification` satisfying `IsDvaCourt`; if a safety-monitoring notice is issued, its decision court must match the same application court. A no-notice outcome does not invent a decision event, and territorial jurisdiction remains a separate predicate. Positive/negative regressions cover same court, non-DVA court, identity mismatch, decision-court substitution and no-notice boundary. **Accepted:** exact-head full CI [51825814800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51825814800) passed for code head `b06285fda89566095714b88adfee802f5e5e7518`, including executable model inventory. U-104 closed.


## U-028 — Section 5B provider application/decision identity continuity (25 December 2026)

`Section5BProviderApplicationDecisionIdentityLink` now correlates direction, completed service, provider application and court decision using shared direction/provider/application identity tokens. Typed application-kind/outcome constructors prevent extension/cancellation cross-labeling. Positive extension and negative identity/kind regressions added. **Accepted:** exact-head full CI [51832027718](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51832027718) passed for code head `fa49054684cae21a4a85f2ac005398b3fdeb98e4`, including executable model inventory. Extension/cancellation grants and cancellation refusal plus identity/kind/manner negatives are covered. Remaining: ordinary-court-day arithmetic, provenance and complete subsection/form/provider-list/service/costs scenario audit. Source: `source/section-5b-provider-application-decision-identity-link-2026-12-25.md`.


## U-028 — Section 5B ordinary-court-day calendar evidence (25 December 2026)

`Section5BCourtDayCalendarEvidence` and `Section5BOrdinaryCourtDaysElapsed` derive the ordinary-court-day count after service, excluding weekends, public holidays and supported court-closure dates. `Section5BCalendarVerifiedFailureToFurnish` binds the computed count to the response clock and the same direction/service event; calendar-verified s 17(3) projection added. Regressions cover 5/6/10/11 days, holiday and closure exclusions, unsupported weekday anchor, five/six-day boundary and service-event mismatch. **Accepted:** exact-head full CI [51833766013](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51833766013) passed at code head `55b0ee3ee3ddfd0ab0fb3706e3bac44d22d2e9b6`, including executable model inventory. The s 17(3) offence projection now requires the calendar-verified failure assessment. Source: `source/section-5b-ordinary-court-day-calendar-evidence-2026-12-25.md`.


## U-028 — Section 5B(11)(b) specified affidavit routes (25 December 2026)

Expanded `Section5BFalseAffidavitRoute` to all four cross-referenced affidavits: ss 5B(1)(b), 5B(3)(b), 5B(6)(b) and 5B(6)(c). The s 5B(6)(c) additional-evidence affidavit is distinct from the s 5B(6)(b) application affidavit. Positive route regressions and a material-falsity negative regression added. **Accepted:** exact-head full CI [51834564323](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51834564323) passed for code head `4c2f7f93f39f227ee3382df8330fa62e16968b72`, including executable model inventory. Source: `source/section-5b-11b-specified-affidavit-routes-2026-12-25.md`.


## U-028 — Section 5B(11)(d) respondent-notification identity continuity (25 December 2026)

`Section5BNotificationFailureIdentityLink` joins the notification duty to the same directed/furnishing provider, provider/employee actor, intended respondent, information item and direction. Actual identity mismatches are preserved as failure grounds; absent notification remains a separate branch. The s 17(3) projection now consumes the identity-linked predicate. Regressions cover no notice, wrong notifying provider, compliant matching notice and missing event record. **Accepted:** exact-head full CI [51835608772](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51835608772) passed for code head `60ccd04c398c6b0aea623f2e74b88e27475c331f`, including executable model inventory. Source: `source/section-5b-11d-respondent-notification-identity-link-2026-12-25.md`.


## U-028 — Section 5B(11)(c) removal-command and variation identity (25 December 2026)

Added `Section5BRemovalCommandComplianceAssessment` and `Section5BRemovalCommandIdentityLinked`, distinguishing original s 5B(6)(a) orders from s 5B(6)(d) variation orders. The offence projection requires an operative removal command, the hosting/disclosure provider nexus, provider/recipient identity continuity and a qualified provider/employee actor. A set-aside is not treated as an operative command. Regressions cover original/variation routes, set-aside, immediate compliance, wrong recipient and actor qualification. Exact-head CI pending. Source: `source/section-5b-11c-removal-command-identity-and-variation-2026-12-25.md`.


**Section 5B(11)(c) first increment accepted:** exact-head full CI [51836758265](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51836758265) passed for code head `ed24c44729152beafbced7a0c4779810c0b72ed1`, including executable model inventory. Explicit order-issuance/hosting-provider event join, exact variation-term evidence and complete scenario/provenance audit remain open. Source: `source/section-5b-11c-removal-command-identity-and-variation-2026-12-25.md`.


## U-028 — Section 5B(11)(a) provider and actor identity (25 December 2026)

Added `Section5BFailureToFurnishIdentityLink`: the directed provider, served provider, assessed provider and actor/provider relationship must be continuous around the calendar-verified failure. New identity-bound s 17(3) projection; provider and employee positive cases plus wrong-provider and unlinked-employee negatives. Lean build passed; executable model inventory still running in [run 51837372543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51837372543). Not accepted until all stages pass. Source: `source/section-5b-11a-served-provider-actor-identity-2026-12-25.md`.


**Section 5B(11)(a) first identity increment accepted:** exact-head full CI [51837372543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51837372543) passed for code head `90576f354a81a73c82ec4e1c08abcea491e249f2`, including executable model inventory. Documentary provenance and full scenario assurance remain open. Source: `source/section-5b-11a-served-provider-actor-identity-2026-12-25.md`.


## U-028 — Section 5B(11)(c) order/communication/provider event join (25 December 2026)

Added `Section5BRemovalCommandEventIdentityLink` and an event-linked s 17(3) projection. Requires the assessment's operative order, communication, provider and recipient to continue the original order-issuance provider record; variation route requires a matching original-order parent and excludes set-aside. Regressions cover original/variation, wrong communication, wrong provider and wrong variation parent. Exact-head CI pending. The underlying issuance record still needs first-class typed order and communication identifiers and documentary provenance. Source: `source/section-5b-11c-removal-command-event-identity-2026-12-25.md`.


**Section 5B(11)(c) event-identity join accepted:** exact-head full CI [51838332549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51838332549) passed for code head `bcb00805c296823c70444a4cd5343ff8d6046e7b`, including executable model inventory. First-class typed issuance event, operative variation terms and evidence provenance remain open. Source: `source/section-5b-11c-removal-command-event-identity-2026-12-25.md`.


## U-028 — First-class s 5B(6)(a) issuance event

Added `Section5BRemovalOrderIssuanceEvent` to bind the order-duty facts to order, communication, hosting-provider and recipient identities. `Section5BRemovalCommandEventIdentityLink` now consumes this event and links the s 17(3) failure assessment to it. Exact-head CI pending. Variation terms, source-document provenance and service evidence remain open. Source: `source/section-5b-6a-typed-removal-order-issuance-event-2026-12-25.md`.


**First-class s 5B(6)(a) issuance event accepted:** exact-head full CI [51838970977](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51838970977) passed for code head `46784a94c713f00da97eb073632e4b7d9b88e7c4`, including executable model inventory. Explicit variation terms and evidence provenance remain open. Source: `source/section-5b-6a-typed-removal-order-issuance-event-2026-12-25.md`.


**U-028 — variation instrument terms:** typed `Section5BRemovalOrderVariationEvent` added with parent, instrument and operative terms identities. Assessment must use the variation's operative terms; set-aside excluded. Positive and negative regressions added. Exact-head CI pending.


## 25 December 2026 — s 5B(11)(c) variation terms and verification state

Typed variation-instrument continuity is implemented in `DomesticViolence/ElectronicCommunications.lean`: original order, variation parent, variation instrument identity, original terms and operative variation terms are distinct. The event-linked offence predicate consumes the operative term identity. Positive and negative regressions cover valid variation, wrong parent, wrong instrument, missing variation event, set-aside, mismatched operative terms and original-order term substitution.

Exact-head CI [51839335377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51839335377) initially failed at executable model inventory after the Lean build passed; the positive variation fixture omitted unfolding of the typed variation predicate. The correction was propagated across the variation regressions. **Accepted:** exact-head full CI [51839615210](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51839615210) passed for code head `41ec0ee0c8d368acbaf9efc708a50b7f1db3e3b2`, including full Lean build and executable model inventory. U-028 remains open for the Regulation 20 cross-module service/challenge/variation join, documentary provenance and the complete scenario audit.

Next: introduce and consume typed service-event identity across original issuance and variation/challenge, grounded in Regulation 20 and Forms 23–27. Preserve actual service, method, timing, non-service and return evidence as separate facts; do not infer service from order issuance.


**Section 5B(6)(d) typed variation terms accepted:** exact-head full CI [51839615210](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51839615210) passed for code head `41ec0ee0c8d368acbaf9efc708a50b7f1db3e3b2`, including executable model inventory. Provider application, good-cause decision and outcome-notification event continuity remain open.


## 25 December 2026 — s 5B(11)(c) Act/Regulation 20 event join

Source audit completed in `source/section-5b-11c-regulation20-event-continuity-audit-2026-12-25.md`. Regulation 20 already models Form 23 electronic service and Regulation 32 return/proof identity, Form 24 challenge filing and the fourteen-day limit, and Form 27 variation-order service. The remaining gap is a composite link from those records to the Act-side typed issuance/variation events and s 17(3) assessment. The exact Form 23 service-event identity must flow into the Form 24 clock; Form 27's variation identity and operative terms must match the variation assessed in the offence route. This is not yet implemented.

The typed variation-term code has an initial CI failure at executable inventory; the subsequent proof correction and expanded regressions have no verified exact-head full-CI result yet. Keep U-028 open. Next implementation must consume existing Regulation 20/32 records, not duplicate them, and must include wrong-order/provider/service-event/challenge/variation/term negatives.


**U-028 — challenge-to-variation continuity:** variation event now consumes the provider-specific challenge link and requires the application/time/affidavit, court consideration, good-cause and outcome-notification predicates. Added late-application and no-good-cause negative regressions. Exact-head CI pending; actual service evidence and source provenance remain open.


## 25 December 2026 — U-028 Act/Regulation 20 composite event link implemented

`Section5BRemovalOrderRegulation20LifecycleLink` now composes the Act-side s 5B(6)(a) issuance and s 5B(6)(d) variation events with the Regulation 20/Form 23 service, Form 24 challenge and Form 27 variation-service joins. Form 24 now carries the exact Form 23 service-event identity for the fourteen-day clock. Form 23 and Form 27 now carry communication identity fields that must match the Act issuance event; Form 27 operative removal terms must match the Act variation and offence assessment. The composite has a dedicated s 17(3) projection and preserves the original-order route separately.

Regression examples cover a valid variation lifecycle, wrong Form 24 service event, wrong Form 23 communication and wrong Form 27 operative terms. Exact-head full CI [51840697489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51840697489) is queued for code head `40d2175a33fdaa858d9f2e401a8b7264c1d982d1`; acceptance remains pending. Keep U-028 open for exact-head verification, documentary provenance/authenticity and the complete source/form/provider-list/service/costs scenario audit.


**CI correction:** [51840697489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51840697489) failed in Verification because base Form 23/Form 27 fixtures lacked the newly required communication identity fields; the new model modules compiled. The fixtures were corrected in `bf20b8322cd467cdea5e68bc119b90901797b568`. Exact-head full CI [51840975661](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51840975661) is running for the corrected head. Keep the cross-module tranche pending until it passes.


**Core Act/Regulation 20 composite link accepted:** exact-head full CI [51840975661](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51840975661) passed for `bf20b8322cd467cdea5e68bc119b90901797b568`, including executable inventory. A follow-on test increment adds the original-order/no-challenge route, prevents omission of Form 24 when the provider challenge exists, and rejects Form 27 communication substitution. Exact-head CI [51841201875](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841201875) is queued for `9ad0021a9b3561f4bfb8e6e98d785c7d9e96a602`; pending acceptance.


**Follow-on CI correction:** [51841201875](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841201875) reached Verification but the original-order/no-challenge positive proof omitted inherited Regulation 32 service-fixture unfoldings. Corrected in `02d9a13c563aec3635d0392ae488ce5719dd985a`. Exact-head full CI [51841431638](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841431638) is running; acceptance pending.


**Follow-on s 5B(11)(c) regression extension accepted:** exact-head full CI [51841431638](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841431638) passed for `02d9a13c563aec3635d0392ae488ce5719dd985a`, including the original-order/no-challenge route, omitted-Form24 rejection when a provider challenge exists, and Form27 communication-identity substitution rejection. Cross-module Act/Regulation20 lifecycle continuity is accepted. Next: bind Form23's removal/disable-access terms identity to the Act-side original removal-term identity, then continue documentary provenance/authenticity and the complete scenario matrix.


**Form 23 original-term identity added:** Form 23 now carries a removal-terms identity, and the Act/Regulation 20 composite requires it to match the original Act-side order terms. Negative regression rejects a substituted Form 23 instruction despite matching order, communication and provider. Exact-head full CI [51841783359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841783359) is queued for `38aa984a68e7cffc2530a03fe4bc15b63fada6fe`; acceptance pending.


**Form 23 original-term identity accepted:** exact-head full CI [51841783359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841783359) passed for `38aa984a68e7cffc2530a03fe4bc15b63fada6fe`. The Form 23 order's communication and removal instruction now match the Act issuance event; Form 27's variation terms match the Act variation. Next: documentary provenance/authenticity across all four s 5B(11) routes and complete the remaining source/form/service/provider-list/costs matrix.


**s 5B(11)(b) affidavit provenance model added:** all four statutory affidavit contexts are now typed with route-specific identifiers; affidavit identity is bound across court record and context, deponent to actor, actor to provider/employee, and prescribed-form/oath provenance. The s 5B(6)(c) route additionally requires record inclusion. The s 17(3) projection consumes this link. Exact-head CI [51842452736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51842452736) is queued for `d96542d304e06dbb33669396c04636cbe2984a15`; acceptance pending.


**s 5B(11)(b) affidavit provenance accepted:** exact-head full CI [51842452736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51842452736) passed for `d96542d304e06dbb33669396c04636cbe2984a15`. The offence projection now requires typed affidavit identity, route context, court-record identity, deponent/actor/provider attribution, prescribed form and oath provenance; s 5B(6)(c) requires record inclusion. Outstanding: direct joins from the context sum to the s 5B(3)(b) provider-application record, Form 24 challenge filing, Form 25/Form 26 additional-evidence record, and s 5B(1)(b) direction/application source. Authenticity/factual falsity are not proven by identity equality.


## s 5B(11)(b) direct source joins — 25 December 2026

- [ ] Replace duplicated route-context identity copies with source-record joins.
- [ ] First: bind the s 5B(6)(c) affidavit to Form 25 request and Form 26 affidavit/capture/court-submission identities, including deponent identity and same provider/order/challenge.
- [ ] Add a distinct Form 24 affidavit artifact and deponent identity; do not equate challenge identity with affidavit identity.
- [ ] Bind s 5B(3)(b) affidavit to the provider application/decision identity link and same service event.
- [ ] Create a first-class s 5B(1)(b) application/direction source identity link.
- [ ] Add positive route tests and negative same-order/different-challenge, same-challenge/different-request, wrong-deponent, wrong-provider and cross-route substitution regressions.
- [ ] Preserve the separation between record identity, provenance, authenticity, admissibility and factual falsity.

Audit: `source/section-5b-11b-direct-source-record-join-audit-2026-12-25.md`. This is an audit, not a completed Lean increment.


## 25 December 2026 progress — s 5B(11)(b) direct source joins

- [x] Add distinct Form 26 provider-affidavit deponent identity across source, capture and court-submission records.
- [x] Carry the Form 25/26 Regulation 32 service-event identity into the s 5B(11)(b) route context.
- [x] Join s 5B additional-evidence affidavit/deponent identity to the Regulation 20 Form 25/26 source record.
- [x] Add positive and negative cross-model regressions for the affidavit artifact and deponent identity.
- [ ] Confirm exact-head Lean CI and executable model inventory; implementation is pending verification.
- [ ] Add the distinct Form 24 affidavit artifact and deponent identities and join them to the Regulation 20 challenge-filing source record.
- [ ] Join the s 5B(3)(b) affidavit route to its application/decision source record.
- [ ] Join the s 5B(1)(b) affidavit route to its direction/application source record.


### 25 December 2026 — additional Form 24 progress

- [x] Add a distinct Form 24 affidavit artefact identity and deponent identity across affidavit and court-file records.
- [x] Require Form 24 case reference, provider, challenge, affidavit artefact and deponent continuity in the Regulation 20 source join.
- [x] Join the s 5B(11)(b) (6)(b) affidavit/deponent to the Form 24 source record and originating Form 23 service event.
- [x] Add positive and negative Form 24 cross-model regressions.
- [ ] Verify the combined Form 24 and Form 25/26 increment with exact-head Lean CI.


### 25 December 2026 — s 5B(11)(b) route coverage

- [x] Join the s 5B(1)(b) direction-information affidavit to the disclosure-infrastructure gateway, prescribed direction/service, section 4 application and provider.
- [x] Join the s 5B(3)(b) extension/cancellation application affidavit to the application/decision source record, including direction, service event, provider, artifact and deponent.
- [x] Join the s 5B(6)(b) Form 24 affidavit to the Regulation 20 challenge filing and originating Form 23 service event.
- [x] Join the s 5B(6)(c) Form 26 affidavit to the Regulation 20 Form 25 request and Regulation 32 service event.
- [x] Add positive and negative cross-model identity regressions for all four routes.
- [ ] Verify the combined implementation with exact-head Lean CI and executable model inventory.
- [ ] Audit cross-route substitution and complete outstanding s 5B(11)(d) electronic-message provenance.


- [x] Align the s 5B(1)(b) route-context, affidavit and court-record copies with the source application/direction/service/provider identities.
- [x] Extend the s 5B(3)(b) source record with application-affidavit artefact/deponent and service-event identity continuity.


## 25 December 2026 — verified s 5B(11)(b) milestone

- [x] Implement all four s 5B(11)(b) route-specific source joins.
- [x] Add positive and negative cross-model regressions for affidavit artefact and deponent substitution.
- [x] Pass exact-head Lean build, proof-hole scan and executable model inventory — run [51846819425](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51846819425), head `39f123a8ab7a9b679d8f874cf5195d9a59ce6d5`.
- [ ] Complete s 5B(11)(d) electronic-message provenance and distinguish transmission, delivery, receipt and proof.
- [ ] Continue U-028 and remaining open formalisation work.


## 25 December 2026 — s 5B(11)(d) source provenance verified

- [x] Add a first-class provider transmission-record model for electronic respondent notification.
- [x] Join message artifact/content, transmission-record identity, provider, direction, destination/recipient, information item and transmission time.
- [x] Preserve a distinct no-notification absence branch; do not infer delivery/read receipts.
- [x] Add positive and negative provenance regressions for substituted artifact, wrong destination/provider, missing record and mismatched destination event.
- [x] Pass exact-head full Lean CI and executable model inventory — run [51847705441](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51847705441), head `5223b05daebfdd682d8c8d68bfd35f4f9f1a95b3`.
- [ ] Continue U-028 and the s 5B(11)(c) varied-order source/provenance refinement.


## 25 December 2026 — s 5B(11)(d) furnishing-to-notice provenance increment (verification pending)

Implementation on `main` now gives the information furnished to court its own source record, distinct from the later respondent-notification event. `Section5BInformationFurnishingRecord` records the furnishing event, provider, direction, information-item identity, court-record identity, and event time. `Section5BNotificationFailureIdentityLink` now joins that record to the actor/provider, direction and furnished-information identities and checks the corresponding court-file references.

The existing electronic-notice provenance model remains a separate second leg: `Section5BProviderTransmissionRecord` joins message artifact/content, sender, destination and destination owner, information item, direction and transmission time. The source-provenance predicate now requires both the court-furnishing source record and, when a notification occurred, the electronic-message/transmission source record. The explicit no-notification branch remains an explicit absence and does not fabricate a message.

Added negative regressions for a wrong furnishing-record court reference, wrong court-file information-item identity, and wrong furnishing provider. Existing positive and negative notification-message provenance regressions remain. The statutory offence projection remains based on the statutory failure/identity predicate, not on the existence of evidence artifacts; source provenance is an evidential continuity layer and does not alter the substantive offence elements. No delivery/read receipt is inferred.

**Verification status:** Lean build and model inventory were running for commit `16311d718b5ffc4aa4cac633a023904a98b36957` when the additional negative regression commit `015c681e1252e70e1a0faa8fd464bfe587de51a3` was added. Exact-head verification of the latter remains pending. Do not mark this increment complete until its exact-head CI passes.

- [ ] Verify exact-head CI for the s 5B(11)(d) furnishing-to-notice source-record increment.
- [ ] Continue remaining s 5B(11)(d) evidential/context work and U-028.


## 25 December 2026 — Form 23/Form 27 copy continuity verified

- [x] Bind Form 23 order-artifact, communication and removal-term identities across order, return and capture.
- [x] Bind Form 27 variation-artifact, communication and operative-term identities across variation instrument, return and capture.
- [x] Add negative regressions for substituted Form 23 terms/artifact and Form 27 operative terms/artifact in capture.
- [x] Pass exact-head full CI and executable model inventory — [51848656534](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51848656534), head `965ea3f066253bb3b0b670c77be68a4f7625d181`.
- [ ] Add typed source provenance for weekday anchor, public-holiday schedule and court-closure schedule to U-028 calendar evidence.
- [ ] Complete proportionate source/form/provider-list/service/costs scenario assurance; do not use character-by-character source comparison.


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


### F — s 5B(11)(c) order-instrument provenance: executable-inventory proof correction (25 December 2026)

The source-provenance implementation and aggregate Lean build compile, but exact-head run [51850758100](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51850758100) failed in executable model inventory on two Verification proofs. The residual goals retained the issuance-event and command-event identity predicates. Added explicit unfolding of those predicates and the underlying removal-order duty in seven source-provenance regression simp sets; correction commit `fcb5f7658c2a6c7df6bca2a5d6d1da30ed81d8bc`. **Accepted:** exact-head full CI [51851454762](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851454762) passed for `fcb5f7658c2a6c7df6bca2a5d6d1da30ed81d8bc`, including the executable model inventory. The remaining U-028 work is substantive/source reconciliation and the s 5B(11)(a) documentary service packet; this bounded s 5B(11)(c) source-provenance increment is verified.


## 25 December 2026 — calendar-source provenance model verified

- [x] Add typed weekday-anchor, public-holiday schedule and court-closure schedule source records.
- [x] Bind source identities, date-list copies and coverage periods to court-day calendar evidence.
- [x] Require source-linked calendar evidence for the calendar validity predicate.
- [x] Add negative regressions for missing public-holiday source, changed holiday list, substituted court identity and weekday-anchor mismatch.
- [x] Pass exact-head full CI and executable model inventory — [51851318774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851318774), head `0305e0c4b25c62791d70e0ea10dc5078adc0de66`.
- [ ] Reconcile the synthetic calendar source identities with actual authoritative public-holiday and court-closure source documents.
- [ ] Complete the proportionate source/form/provider-list/service/tariff/refund scenario audit for U-028.


### F — s 5B(11)(a) direction/service/response documentary provenance (25 December 2026)

Added a composite source packet joining the Regulation 15/Form 16 direction, Regulation 32 service return, conditional electronic transmission proof and optional Regulation 16/Form 18 response filing to the calendar-verified, provider/actor-bound failure assessment. Positive and negative regression coverage is committed in `f081eb50c3a19a1e5459ab6174fdc8d612db3fc7`. **Status: verification pending.** The model's origin/authenticity propositions are evidence inputs; identity equality is not authentication. A missing response artifact is not itself proof of non-response. Do not accept before exact-head full CI and executable model inventory pass.


### F — s 5B(11)(a) verification correction (25 December 2026)

Initial exact-head CI [51851901863](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851901863) passed the full module build but failed executable inventory. Root causes: regression fixtures were placed before shared Regulation 15/16 fixture declarations, and their direction/service IDs did not match the existing calendar fixture. Corrected placement and aligned IDs (direction 700, service event 800, provider 11) in commits `633dca8ccb6d84a611fba87b2bd9a2f22ed1cd22`, `5d3b0ed46347768aa5a42292599f69350363fe8e`, `22a8eb4334f6c93e69eeeee7c79c87ef2778a444`. Corrected exact-head CI [51852228329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852228329) queued; status pending.


### F — s 5B(11)(a) second proof correction (25 December 2026)

Run [51852228329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852228329) passed module build but failed executable inventory on fixture unfolding and the optional Form 18 source-pair negative proof. Updated explicit simp unfolding and direct option-pair elimination; correction commit `039f29b1ef1be4686ec427c9ab85d15acf1e93a0`. Exact-head CI pending.


### F — s 5B(11)(a) Form 19/Form 22 application-decision source join

The current documentary packet covers Form 16 direction, Regulation 32 service return/electronic proof and optional Form 18 response provenance. Remaining: directly join any relied-upon Form 19/Regulation 17 application and Form 22/Regulation 19 outcome/service record to the same direction, service event, provider and application identities, including source artifact and capture/return references. The existing `Section5BProviderApplicationDecisionIdentityLink` is substantive identity continuity, not yet a source-artifact join. Do not treat a bare application as a granted extension or allowed cancellation.


### F — s 5B(11)(a) third proof correction (25 December 2026)

Run [51852488500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852488500) passed the module build but failed inventory on in-person mode unfolding, a brittle event-mismatch proof, and the missing introduction in the optional response-pair negative proof. Corrected in `75bba3a3be2cd5d3f5a3aa3fded302cbffb12208`; exact-head CI [51852766212](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852766212) running.


### F — s 5B(11)(a) fourth proof correction (25 December 2026)

Run [51852766212](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852766212) passed module build but failed executable inventory on three proof discharges. Replaced broad simplification with direct predicate unfolding, extraction of the source-artifact equality, and explicit elimination of the unpaired optional response branch. Correction commit `ac9f2d6f2df9128146943003a8652e1755f89f44`; exact-head CI pending.


### F — s 5B(11)(a) fifth proof correction (25 December 2026)

Run [51852993777](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852993777) passed the full Lean build but failed executable inventory on an unavailable tactic and one missing base source fixture unfolding. Corrected in `8a81628232df998c3e002f520cb24abf66597759`; exact-head CI pending.


### F — s 5B(11)(a) sixth proof correction (25 December 2026)

Run [51853243808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853243808) passed the full Lean build but left one negative service-event identity goal. Replaced simplification with direct equality elimination in `ee507d83e57cae7016539be821d5690eba963cc1`; exact-head CI pending.


### U-028 — Regulations 21–22 operational source provenance

After the s 5B(11)(a) Form 19/Form 22 extension-decision and response-time joins, add documentary source packets for (i) the Regulation 21 provider-list version, publication/website capture, change notice where applicable, and Director-General email/hand-delivery distribution record; and (ii) the Regulation 22 Form 28 refund order, underlying State-payment evidence, amount, recipient and payment/receipt record where available. Existing semantic joins do not, by themselves, prove that the actual list was published/distributed or that a refund was paid. Do not infer those real-world events from a compliance boolean or order alone.


### F — s 5B(11)(a) Form 16/service/Regulation 32/Form 18 provenance

<badge>Accepted</badge> Exact-head full CI [51853434677](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853434677) passed for `ee507d83e57cae7016539be821d5690eba963cc1`, including executable inventory. The bounded source packet covers Form 16, service return, conditional electronic proof and optional Form 18 source record. Remaining s 5B(11)(a) work: Form 19/Form 22 application-decision source join and response timestamp/calendar semantics. This does not close U-028.


### F — s 5B(11)(a) response-time semantics and Form 18 timestamp (25 December 2026)

Renamed the proposition to `requiredInformationFurnishedWithinApplicablePeriod`; added Form 18 filing date/time, court-record copies and response-date calendar evidence. New `Section5BProviderResponseTimelinessLinked` binds the response calendar to the service-date anchor and checks the default five-day or valid extension ten-day period. A late Form 18 is represented without curing the failure. Commit `d63705ff870be9b90a29b24f76b47a70d51559f0`; exact-head CI pending.


### F — response-time proof correction (25 December 2026)

Run [51853926174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853926174) passed the module build but failed executable inventory on calendar fixture validity and proof reuse. Added named Form 18 source-link/timeliness theorems and unfolded the calendar fixture in the validity hypothesis. Correction commit `e69e14d71308d9f15261b72b50210091485a06ee`; exact-head CI [51854233211](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854233211) queued.


### F — response-time calendar proof correction (25 December 2026)

Run [51854233211](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854233211) passed the full build but left one court-day count/timeliness proof open because the count hypothesis did not share the unfolded fixture expression. Corrected in `fbe6cda4969a142d3af96dc2aaafa83858905714`; exact-head CI pending.


### F — response-time proof correction — wrapper fixture (25 December 2026)

Run [51854539506](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854539506) passed module build but left the calendar-timeliness proof open because the calendar-verified failure wrapper remained opaque. Corrected in `f30df15165eef57571391293fdfb5fcd9396ee74`; exact-head CI pending.


### F — Form 18 response timestamp and court-day calendar

<badge>Accepted</badge> Exact-head full CI [51854827630](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854827630) passed for `f30df15165eef57571391293fdfb5fcd9396ee74`. The renamed timely-furnishing proposition, response timestamp/court-record copies, same-service-date calendar anchor and five/valid-extension-ten-day calculation are verified. The Form 19/Form 22 source types compile but still require scenario fixtures and regression proofs.


### F — Form 19/Form 22 documentary source join (verification pending)

- [x] Define Form 19 application source evidence with court artifact, ICMS/court submission, direction/provider/case/application identity and explicit origin/authenticity inputs.
- [x] Define Form 22 outcome/service source evidence with court artifact, application/outcome/direction/provider/case and service-event/return identities.
- [x] Compose both with the existing Regulation 19-to-32 service join; preserve requested-relief identity.
- [x] Add positive packet fixture and wrong Form 22 artifact negative regression.
- [ ] Obtain exact-head CI for `e050f59d5a99223ac1a90ff1f1433d9f1c28b9ab`; full Lean build and executable inventory must pass.
- [ ] Add negative regressions for wrong application, direction/provider, service event and relief mismatch.
- [ ] Extend the s 5B(11)(a) documentary packet to carry this source join and the operative extension decision into the deadline assessment.


### F — Form 19/Form 22 source mismatch regression expansion (26 December 2026)

- [x] Wrong Form 22 source-artifact/court-record identity rejected.
- [x] Wrong Form 19 application identity in court submission rejected.
- [x] Wrong Form 22 service-return event identity rejected.
- [x] Form 22 requested-relief mismatch rejected.
- [ ] Exact-head CI for `e25ccebc8caf35d57144d4f3a5a0ec5cf4abb1a8` and executable inventory.
- [ ] Add explicit wrong direction/provider and wrong outcome/application identity regressions if not already covered by the composite source-link negative suite.

### F — Form 19/Form 22 extension-decision source provenance

Added source evidence for the Form 19 application/affidavit and Form 22 outcome/service return, plus an eleven-day post-extension scenario tied to the same direction, provider, application and service event. The extended wrapper correlates the Form 22 outcome with the failure assessment; the base projection no longer accepts an unproven extension/cancellation route. Commit `dbb3119ad7e7b57155c688afb6fa84cc1547b4d9`; exact-head CI [51855406413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51855406413) queued.


### F — s 5B-specific Form 19/Form 22 source integration (verification pending)

- [x] Confirm and reuse the existing `Section5BProviderApplicationSourceEvidence` and `Section5BProviderOutcomeSourceEvidence` rather than maintaining duplicate generic types.
- [x] Add a positive `Section5BProviderApplicationDecisionSourceLinked` fixture joining the Form 19 application, Form 22 outcome/service return, and s 5B decision identities.
- [x] Add a negative regression for a substituted Form 22 service-return event.
- [ ] Exact-head CI for `ed354dbcf3e5bd326275a011ccaa7f2dcfd3dc19`.
- [ ] Add negative tests for source artifact, application, direction/provider, outcome, and relief mismatch at the s 5B composite level.
- [ ] Bind the source-linked decision wrapper into the s 5B(11)(a) documentary failure packet wherever extension/cancellation changes the response deadline.

### F — Form 19/Form 22 scenario proof correction (25 December 2026)

Run [51855406413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51855406413) passed module build but failed Verification on fixture unfolding, an invalid record field, the outcome match and a duplicate theorem name. Corrected in `f9b941f2b97dd67858f9ca8c2347ea0a83cb4693`; Form 22 artifact identity is now explicitly tied to its ICMS capture. Exact-head CI [51855727227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51855727227) running.


### G — Regulations 21–22 source provenance (implementation pending verification)

- [x] Regulation 21 source record distinguishes list version, internal website capture and separate DG distribution artifact.
- [x] Preserve Communications DG as publisher/sender and Justice DG as recipient.
- [x] Require provider-change notice evidence only when particulars changed.
- [x] Regulation 22 source record ties Form 28, court record and underlying State-payment ledger.
- [x] Keep actual refund payment/receipt optional; order alone is not proof of payment.
- [ ] Exact-head build and model inventory for `333a800a7579a509500c6708f975252151543dfd`.
- [ ] Add positive and negative fixtures for list publication/distribution and refund/payment evidence.


### G — Regulations 21–22 source provenance fixtures

- [x] Positive Regulation 21 source fixture and wrong Justice DG recipient regression.
- [x] Positive Regulation 22 Form 28/State payment/refund-payment fixture.
- [x] Wrong refund payment recipient regression.
- [x] No-refund-to-State case with no subsequent refund payment record.
- [ ] Exact-head CI for `547035bbbdb1f8c1794fd9e6ac719d53015d6287`.
- [ ] Add wrong list-version/publisher and missing change-notice regressions.
- [ ] Add wrong State-payment order/application/provider/amount and false payment-artifact regressions.

### F — s 5B(3) actual extension duration

Changed the extension rule from exactly five further days to a positive further period no greater than five. The offence and response timestamp predicates now use `5 + actualFurtherDays`; the whole-act projection is aligned. Regression coverage: two-day extension expires after day seven; day eight is late; zero and six days are rejected. Commit `2416bdbb5a62af9ae8c2499682e8c75824f4f2f0`; exact-head CI [51856098495](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51856098495) queued.


Regulation 21 predicate correction: [x] Reuse existing distribution-mode enum and tie list/version, sender/recipient, distribution channel and change-notice identity to `Regulation21ProviderListJoin`. Regulation 22 parse correction: [x] close refund evidence predicate. Exact-head CI queued: `0b256baabaa7614c16f5cafafee221d8e4bbca90` / run `51856166602`.

### F — Regulation 22 source predicate build correction (25 December 2026)

Added the missing closing delimiter in `Regulation22RefundSourceEvidenceLinked` after CI identified the unmatched predicate parenthesis. No logic changed. Commit `f3b25a7195122a3fa5b27d9d2f0bc6cf2c9df578`; exact-head CI pending.


Regulations 21–22 parser correction: [x] remove redundant documentation comment and close nested Form 28/refund source predicate. Exact-head CI for `9cf7a3cd5878cf4532e47bb60a83be41467d0072` pending.

Regulations 21–22 regression coverage expansion:
- [x] Wrong list version, absent change notice, wrong DG recipient, wrong distribution mode and wrong publisher rejected.
- [x] Wrong State-payment order/application, refund recipient/amount and payment ledger artifact rejected.
- [x] A refund order without a payment record remains representable without claiming payment.
- [ ] Exact-head CI for `7036e7d67937dcb8be80725019cff2b80fc8f400`.

### F — s 5B extension/source verification corrections

- [x] Correct extension duration statement to a maximum of five further ordinary court days.
- [x] Unfold base Form 18 source evidence in the extension response-source proof.
- [x] Unfold extension outcome fixture in Form 19/Form 22 source-chain proof.
- [x] Unfold cancellation-state fixture in composite failure provenance proof.
- [x] Use simplification for `ProviderInformationDeadline.Valid` examples.
- [ ] Exact-head CI for `794f74bee7ea8337c172f8fc0b835d80d8d1574b` / run `51856743954`.

s 5B second proof correction: [x] state the full positive-and-upper-bound extension condition; [x] unfold calendar-verified failure fixture in extension provenance and day-eight expiry regression. Exact-head CI pending for `5580fe5ae656b2d84d723f422286bb807b22401b`.

Regulation 21 conditional notice coverage: [x] changed particulars requires a linked written notice; [x] unchanged particulars permits explicit absence of a notice without invented source evidence. Exact-head CI pending for `1caef4276d7fd221c9267902a83ef0228d6c94b3`.

### Accepted s 5B extension/source verification

- [x] Exact-head CI `51856985549` passed for `5580fe5ae656b2d84d723f422286bb807b22401b`.
- [x] Full Lean build and executable model inventory passed.
- [x] Form 18 timestamp/source record and court-day timeliness proof accepted.
- [x] Form 19/Form 22 source-linked extension decision and cancellation-state relation accepted.
- [x] Two-day extension day-seven/day-eight boundary regressions accepted.


### Accepted G — Regulations 21–22 source provenance

- [x] Exact-head CI `51857096614` passed for `1caef4276d7fd221c9267902a83ef0228d6c94b3`.
- [x] Regulation 21 list/version, publication, DG distribution, change-notice and no-change source branches verified.
- [x] Regulation 22 Form 28, State-payment, optional refund-payment and no-payment source branches verified.
- [x] Positive and negative source identity regressions passed executable inventory.

### H — Regulations 23–24 source provenance audit

- [ ] Map source artifacts for Form 29/Form 30 final orders and the warrant.
- [ ] Preserve separate service events/recipients for respondent and complainant.
- [ ] Audit Form 31/Form 32 extension/discharge and extended-date notices.
- [ ] Add conditional Form 40/Form 41 non-service/alternative-service source records.
- [ ] Preserve the Regulation 23(3)(a) original-order wording issue; do not collapse it into generic certified-copy service.

### H — Regulation 23 source provenance (verification pending)

- [x] Final-order source evidence ties document/artifact, Form 29/Form 30, order, court, judicial officer and case.
- [x] Original warrant source evidence ties warrant, parent final order, court record and complainant service bundle.
- [x] Service-return source evidence is route-specific for respondent and complainant events.
- [x] Positive fixtures and wrong respondent event / wrong warrant identity regressions added.
- [ ] Exact-head CI for `00140bbf33560b381779a274c370b574f42ce885`.
- [ ] Add wrong Form 29/Form 30, issuing court/officer, service recipient and service-return artifact regressions.
- [ ] Continue Regulation 24 Form 31/Form 32 and conditional Form 40/Form 41/Form 42 source provenance.


Regulation 23 source negative coverage expansion: [x] missing Form 29 identity; [x] wrong issuing judicial officer; [x] wrong complainant recipient; [x] substituted respondent return artifact. Exact-head CI pending for `e70ec697c856a58354ffe0f24fff8d28acbcda05`.

Regulation 23 actor proof correction: [x] unfold `IsRegulation32HandServiceActor` in respondent-present/absent source proof branches. Exact-head CI pending for `fc950244cd57a68eee5dd97296712eeeae38a53a`.

### Accepted H — Regulation 23 source provenance

- [x] Exact-head CI `51857869220` passed for `fc950244cd57a68eee5dd97296712eeeae38a53a`.
- [x] Form 29/Form 30 final-order source identity and court/issuing-officer provenance.
- [x] Original warrant provenance and complainant bundle identity.
- [x] Separate respondent/complainant service-return source records.
- [x] Positive and negative source regressions passed inventory.

### I — Regulation 24 party-service source provenance

- [x] Add party-specific Form 31/Form 32 notice and service-return source evidence.
- [x] Separate complainant and respondent service-event/return identities in the fixtures.
- [x] Add positive source-linked service fixtures and a collapsed-event negative regression.
- [ ] Exact-head CI for `539724559f344fd8cb59449dfc7a825acb13b89f`.
- [ ] Add Regulation 24 Form 40/Form 41/Form 42 alternative-service source provenance.


Regulation 24 alternative-service source evidence:
- [x] Separate Form 40 non-service return, Form 41 request, Form 42 court order and requester notification.
- [x] Tie Form 40/Form 41 artifacts to ICMS capture and repository; Form 42 to court record.
- [x] Tie party, requester, case, interim order, non-service event, request and order identities.
- [x] Positive source packet and wrong requester regression.
- [ ] Exact-head CI for `05c5f0f5c2f067dbb0a88f9c425994669906fc3c`.

Regulation 24 alternative-source declaration order: [x] place the linked predicate after `Regulation24AlternativeServiceJoinCompliant`. Exact-head CI pending for `fa917a3d95e473dcd101fcd5ff025a51d31fa2be`.

Regulation 24 alternative-service source regressions: [x] wrong requester; [x] wrong Form 40 repository artifact; [x] wrong Form 42 court-record artifact; [x] wrong requester-notification record. Exact-head CI pending for `09518031d935a6883bb83c7ff5fb597200d14e55`.

Regulation 24 alternative-source join correction: [x] use the Regulation 24 notice/order/party/requester identity fields. Exact-head CI pending for `8da38efadc7580051d4847bfc3ad69bb091f3b30`.

Regulation 24 source identity: [x] bind Form 41 document to alternative request identity and Form 42 document to alternative order identity. Exact-head CI pending for `d26f678a542111d2f8fba7a5a90381a8c7e0007a`.

Regulation 24 alternative-service source: [x] wrong Form 41 document/request identity; [x] wrong Form 42 document/order identity rejected. Exact-head CI pending for `aa62a7d692d59166826c615f2501ab9d6f3a5db7`.

### Accepted I — Regulation 24 source provenance

- [x] Exact-head CI `51859049698` passed for `aa62a7d692d59166826c615f2501ab9d6f3a5db7`.
- [x] Successful Form 31/Form 32 party-specific notice/service-return source provenance.
- [x] Separate complainant/respondent service events and returns.
- [x] Form 40/Form 41/Form 42 and requester-notification alternative-service provenance.
- [x] Positive/negative artifact, requester, request/order and collapsed-event regressions passed.
- [ ] Resolve Regulation 24(5) Form 40/41 capture-timing textual issue through source/legal review; do not invent chronology.

### J — Regulation 25 Form 33 warrant source provenance

- [x] Source evidence for warrant, Form 33, protection order, ICMS capture, repository upload and police submission.
- [x] Same-day issue/capture/upload/submission identity constraints.
- [x] Positive fixture and negative missing-submission / late-upload regressions.
- [ ] Exact-head CI for `ab4e243b3a5111b43db4efe12153d7804d1dcdc6`.


Regulation 25 source provenance: [x] positive identities for order, case, complainant and chosen station; [x] wrong Form 33 court-record identity; [x] wrong police station in submission. Exact-head CI pending for `7e7abf0235f6bdd73424add03e45fabef64d7d4d`.

### Accepted J — Regulation 25 source provenance

- [x] Exact-head CI `51859439334` passed for `7e7abf0235f6bdd73424add03e45fabef64d7d4d`.
- [x] Form 33 warrant and parent protection-order source identities.
- [x] ICMS capture, repository upload and police submission source records.
- [x] Same-day issue/capture/upload/submission and chosen-station continuity.
- [x] Positive and negative source regressions passed.

### K — Regulation 26 further-warrant source provenance

- [x] Form 34 affidavit and existing-warrant disposition source identities.
- [x] Further warrant, repository and relevant-information capture, police bundle and electronic complainant notification.
- [x] Preserve Regulation 26's repository capture route; do not import Regulation 25's ICMS condition.
- [x] Positive source packet and negative existing-warrant / notification-day regressions.
- [ ] Exact-head CI for `a3df100144582d6fd248b05cd8159589fcb891b3`.


### J — Regulation 25 distinct source-event records

- [x] Exact-head CI for base source packet `7e7abf0235f6bdd73424add03e45fabef64d7d4d` (run `51859439334`).
- [x] Require distinct ICMS capture, repository upload and police submission record identities.
- [x] Add negative regressions for capture/upload alias, capture/submission alias and upload/submission alias.
- [ ] Exact-head CI for predicate commit `780de30af4856937cf3ea6411439d7def04de258` (run `51859807999`).
- [ ] Exact-head CI for negative regressions `9a7304dcbd91c1d90f8f79774565e55139242cc7` (run `51859830293`).

### K — Regulation 26 Form 34 / further warrant provenance

Add a source-evidence layer that separately identifies the Form 34 affidavit and its submission to the clerk; existing-warrant disposition evidence; court-issued further warrant and court-record copy; repository upload/capture; certified further-warrant copy and protection-order copy sent to the chosen station; and electronic complainant notification. Preserve the statutory conditionality of the existing-warrant disposition and the hand/electronic submission distinctions. Do not import Regulation 25's ICMS capture rule into Regulation 26.


### K — Regulation 26 further-warrant provenance refinement

- [x] Require nonzero protection-order and chosen police-station source identities.
- [x] Require distinct repository-capture, police-submission and complainant-notification record identities.
- [x] Add five negative regressions: missing order identity, missing station identity, and each pairwise record alias.
- [ ] Exact-head CI for predicate `3540e6aadf15ed5bea9a44744ac08e94739ec4a1` (run `51859935715`).
- [ ] Exact-head CI for tests `cd7f1e7b775971b4c5832b033929815bfc6e0b5f` (run `51859955981`).
- [ ] Audit source-origin/authenticity coverage for the relevant-information capture and the Form 34 affidavit's recorded existing-warrant disposition. Do not add an extra statutory documentary condition without source support.


### K — Verification hygiene correction

- [x] Remove duplicate Regulation 26 fixture declarations that blocked Lean compilation.
- [ ] Exact-head build and executable inventory for `1f5d8c19358ab5de2a00e10f1164d78313b3c3e9` (run `51860115464`).
- [ ] Re-run/confirm the Regulation 25 and Regulation 26 identity regressions against the corrected head.


### L — Regulation 27 Form 35 source provenance

- [x] Add affidavit, police receipt, protection-order and warrant source records.
- [x] Link case, parties, breach term, breach event and police station identities.
- [x] Keep source origin and authenticity assessments explicit.
- [x] Preserve paper certified-copy/original-warrant versus electronic-copy alternatives.
- [x] Add positive paper/electronic fixtures and negative affidavit-artifact/breach-event tests.
- [ ] Exact-head CI for `f60733fd8cd7797b5764bcc4b783e238825be2df` (run `51860245854`).
- [ ] Exact-head CI for `f09db0411e712be1e0d140d7439acc708bd8a3a6` (run `51860289625`).
- [ ] Add negative order/warrant artifact and police receipt substitution tests.
- [ ] Continue Regulation 28 Form 36 source provenance.


### J/K verification placement correction

- [x] Relocate Reg 25 and Reg 26 negative fixtures after their respective declarations to eliminate forward references.
- [ ] Exact-head CI for `94f1815c5d17b68bd5634d636791a8af5a190197`, `a73d56bbe31a3209c60cf45ba869580b14698405`, and `340cee02db2184c8f3e5fa464ded0f14f4f673c9`.

### L — Regulation 27 source regressions

- [x] Reject substituted protection-order artifact.
- [x] Reject substituted warrant artifact.
- [x] Reject missing police receipt identity.
- [x] Reject missing police-receipt source-origin evidence.
- [x] Reject missing warrant-authenticity assessment.
- [ ] Exact-head CI for `a540eee924d3751920b6b76cb2ec3c3ef3e08a79`.


### Accepted J/K — Regulations 25/26

- [x] Regulation 25 source-event record distinctness; exact-head full CI `51860490262` passed.
- [x] Regulation 26 positive protection-order/station identity and pairwise distinct repository capture, police submission and complainant notification records; exact-head full CI `51860511513` passed.
- [x] Fixture/namespace correction exact-head CI `51860459517` passed.


### Accepted L — Regulation 27 Form 35 source provenance

- [x] Exact-head full CI `51860583626` passed.
- [x] Form 35, police receipt, protection-order/warrant artifacts and identity chain.
- [x] Paper/electronic bundle alternatives preserved.
- [x] Positive and negative source regressions passed.

### M — Regulation 28 Form 36 source provenance

- [x] Add notice, duplicate notice, handing/explanation certificates and ICMS/docket/clerk-dispatch source records.
- [x] Tie case, respondent, police member, hearing and notice identities.
- [x] Enforce distinct operational record identities and docket filing by hearing date.
- [x] Tie duplicate notice content to warrant-gateway facts.
- [ ] Exact-head CI for `f1f4e1f58ad218b03d7c4e9cb270692a1af7cbf0` (run `51860764436`).
- [ ] Add negative artifact/record substitution cases if needed after first CI.


### Accepted M — Regulation 28 Form 36 source provenance

- [x] Exact-head full CI `51860764436` passed.
- [x] Form 36/duplicate notice, ICMS, prosecutor docket and clerk-copy dispatch evidence.
- [x] Respondent handover/explanation certificate and warrant-gateway source ties.
- [x] Positive and negative source regressions passed.

### N — Regulation 29 Form 37 / dual-service provenance

- [x] Add Form 37/final-order source artifacts, station and Commissioner notification artifacts, separate service returns and ICMS capture.
- [x] Tie all recipient, case, order, respondent-area, clerk and Form 37 identities.
- [x] Record notification/service/capture times and require service before capture.
- [x] Reject aliasing the two recipient return records.
- [ ] Exact-head CI for `943d28cdbd7a2cb8748229d174917d141c5afb54` (run `51861016427`).


### O — Regulation 30 Form 38 application provenance

- [x] Link Form 38 to clerk record and forwarded copy to other-party forwarding record.
- [x] Bind case, application, applicant, other party and existing protection-order identities.
- [x] Record source origin/authenticity and submission mode.
- [x] Add positive and negative artifact/recipient/record-alias tests.
- [ ] Exact-head CI for `23be32b93ddfc44581e6d234eab032ea697425f3` (run `51861155604`).
- [ ] Exact-head CI for `86277ba4673af80e7f5371981fde3091c293d57c` (run `51861191125`).


### Accepted N — Regulation 29 Form 37 / dual-service provenance

- [x] Exact-head full CI `51861016427` passed.
- [x] Form 37/final-order and separate station/Commissioner notification artifacts.
- [x] Distinct Regulation 32 service-return records and ICMS capture provenance.
- [x] Identity, respondent-area selection, 24-hour notification and service-before-capture constraints.
- [x] Positive and negative source regressions passed.

### P — Regulation 31 Form 39 and party-forwarding provenance

- [x] Tie Form 39 court record to complainant and respondent forwarded copies.
- [x] Preserve case/application/party/applicant/order/clerk identities.
- [x] Require distinct complainant and respondent forwarding records.
- [x] Add positive and negative artifact/recipient/record-alias regressions.
- [ ] Exact-head CI for `2e5512d3df5cacaec4279600b6e65eab3de28905` / run `51861317770`.
- [ ] Exact-head CI for fixture/test commit `9c73af661b02868d0c0c3ae03537b6196e43ed74`.


### Accepted O — Regulation 30

- [x] Exact-head full CI `51861155604` and `51861191125` passed.
- [x] Form 38 clerk filing and other-party forwarded-copy source provenance accepted.


### Accepted P — Regulation 31

- [x] Exact-head full CI `51861317770` passed.
- [x] Form 39 court record and separate complainant/respondent forwarding source records accepted.

### Q — Regulation 33 appeal/review register provenance

- [x] Add notice/outcome register entries, ICMS and repository source records.
- [x] Add conditional related-order and outcome-order evidence.
- [x] Add positive order-present and no-related-order fixtures.
- [x] Add negative outcome-artifact and missing outcome-order ICMS tests.
- [ ] Exact-head CI for `ba294fa6eb05bff39d8789cf88bec348bf5d13ee` (run `51861589241`).
- [ ] Exact-head CI for `c620423de9ad118585fd1e542d20abed230dc3f7`.


### Q — Regulation 33 conditional related-order evidence refinement

- [x] Require document, artifact and register-record evidence when related order is present.
- [x] Preserve the explicit absent-order route with no fabricated source records.
- [x] Add negative tests for missing related-order document, artifact and register entry.
- [ ] Exact-head CI for `a8f7efe4667a73300a213e06132f65f509b226e4` (run `51861747009`).
- [ ] Exact-head CI for `7e65f32761dc6eab6ee38a1626b9fc9db5b5622b`.


- [x] Initial Regulation 33 source packet exact-head CI `51861627601` passed.
- [ ] Conditional related-order completeness refinement exact-head CI `51861747009` pending.


### Accepted Q — Regulation 33

- [x] Initial source packet exact-head CI `51861627601` passed.
- [x] Conditional related-order document/artifact/register completeness exact-head CI `51861747009` passed.
- [x] Explicit no-related-order path and conditional outcome-order ICMS capture verified.


### R — Regulation 34 financial-assistance source provenance

- [x] Add identity link for case, parties, service event, order, cost evidence and means proof.
- [x] Add conditional court-order/cost/means source artifacts.
- [x] Preserve no-order route with explicit absent records.
- [x] Add positive order/no-order fixtures and negative missing order/cost evidence tests.
- [ ] Exact-head CI for runs `51862045029`, `51862074653`, `51862113009`, `51862145834`.


- [x] Bind the order, cost-evidence and means-proof identities inside their source documents/artifacts.
- [ ] Exact-head CI for the identity-to-artifact refinement (`51862258768`, `51862283312`).


### R — Regulation 34 proof/fixture correction

- [x] Move source fixtures after their semantic fixture declarations.
- [x] Populate order/cost/means identity-to-artifact fields.
- [x] Unfold the base source fixture in the no-order proof.
- [ ] Exact-head CI for `195fab933960ccb3587886dfdcc1c0aebf122961` and `cd74fe20e088b346e99df68b20e14a26164f98b9`.


- [x] Bind order, cost and means identities to court-record copies.
- [x] Add negative mismatched court-record identity tests for all three evidence types.
- [ ] Exact-head CI for `df1bb029b07d6ca772427dafdbbd1dbd2ca2f167`, `f27f53f635f61929cafd24b667413d06d36bd667`, `2c500e3588c340a5f88c9411f812b783f91fe885`.


### S — Regulations 35–37 semantic regression coverage

- [x] Reject missing complainant legal-aid coverage.
- [x] Reject omission of the 2017 Legal Aid Regulations import.
- [x] Require transitional preservation where a prior act could have been done under the corresponding new provision.
- [x] Preserve the no-corresponding-act route without inventing a transitional act.
- [x] Assert Regulation 37 commencement date 2023-04-14.
- [ ] Exact-head CI for `2497b35b6d3926072537eff3d3e43d363e8bf261`.


### Accepted R — Regulation 34

- [x] Corrected source suite and explicit no-order path passed exact-head CI `51862624419`.
- [x] Order/cost/means identity-to-document/artifact/court-record correspondence passed `51862775542`.
- [x] Three negative court-record identity substitutions passed `51862823345`.


### Accepted S — Regulations 35–37

- [x] Regulation 35 legal-aid scope/import negative tests passed exact-head CI `51862966106`.
- [x] Regulation 36 conditional transitional preservation tests passed `51862966106`.
- [x] Regulation 37 commencement assertion passed `51862966106`.

### T — Regulations 21–22 operational source evidence

- [x] Extend the existing Act-linked Regulation 21 provider-list join; remove the superseded duplicate model.
- [x] Link provider-list identity/version/content to Act s 5B(8) facts.
- [x] Link Communications DG website ownership, archived publication capture and list artifact.
- [x] Link list/version distribution to Justice DG and actual email or hand-delivery evidence.
- [x] Model provider-change notice conditionally; require written notice evidence when particulars change.
- [x] Preserve explicit absence of notice/artifacts when no particulars changed.
- [x] Regulation 21 website-owner-to-Communications-DG link passed exact-head CI 51867081738.
- [ ] Exact-head CI for archived publication-capture-to-exact-website identity and negative substitution test (51867286177).

- [x] Regulation 22 Form 28 and State-payment source packet passed exact-head CI 51866879550, 51866913659.
- [x] Require explicit absence of Form 28 source packet when no refund order is made.
- [x] Distinguish order issuance from actual refund payment.
- [x] Preserve no-refund-to-State and order-issued/not-yet-paid routes without fabricated payment records.
- [x] Require payment record, artifact and transaction identities when refund payment is observed.
- [x] Bind amount, recipient, source origin and authenticity to the order/payment evidence.
- [x] Negative tests reject missing payment identities and substituted Form 28/payment-record identities.

### U — Section 5B(11)(a) documentary chain

- [ ] Extend the direction/service/transmission evidence chain without treating an attempt as proof of delivery or reading.
- [ ] Link provider response evidence to the relevant direction, service event, content, provider and court record.
- [ ] Preserve explicit absence where no notification or response event occurred.



### Accepted Regulations 21–22 and s 5B(11)(a) follow-on

- [x] Regulation 21 website-owner authority and exact publication-capture identity passed `51867081738` and `51867286177`.
- [x] Regulation 22 Form 28/State-payment/refund source provenance passed `51866879550` and `51866913659`.
- [x] s 5B(11)(a) Form 16/Regulation 32/Form 18 source packet passed `51853434677`.
- [x] s 5B(11)(a) Form 18 response-time/calendar provenance passed `51854827630`.
- [x] Integrated positive Form 19/Form 22 extension source scenario included in current full CI `51867286177`.
- [x] Add negative Form 19 court-submission artifact and Form 22 service-return-event substitution regressions.
- [ ] Exact-head CI for `eb1111f449f33273ebcd33ce95289b28c71fa2a8`.
- [ ] Add source-linked refused-extension, granted-cancellation and refused-cancellation scenarios.


- [x] Form 19 court-submission artifact and Form 22 service-return-event negative source regressions passed exact-head CI `51867929774`.
- [x] Add refused-extension, granted-cancellation and refused-cancellation identity-level scenarios.
- [x] Reject a cancellation outcome paired with an extension application.
- [ ] Exact-head CI for outcome-matrix head `9533636da465f4d4c3ebcc0d652a9b43bc200541`.


- [x] Add source-linked refused-extension Form 19/Form 22 scenario; ensure refusal does not grant an extension.
- [ ] Exact-head CI for `f08faf9aeab90fb4d7d09b3164a9677411fc633d`.


- [x] Add source-linked granted-cancellation Form 19/Form 22 scenario.
- [x] Add source-linked refused-cancellation Form 19/Form 22 scenario.
- [x] Cover all four source-linked Form 19/Form 22 outcomes: extension granted/refused and cancellation granted/refused.
- [ ] Exact-head CI for `72671015ee93e0ff7cd050d6be9f79a52a20f812`.


### U — s 5B(11)(a) Form 19/Form 22 outcome matrix — verification open

- [x] Add source-linked extension-granted and extension-refused scenarios.
- [x] Add source-linked cancellation-granted and cancellation-refused scenarios.
- [x] Correct granted/refused cancellation theorem pairing.
- [x] Preserve Regulation 19 requirement to record reasons for an unsuccessful Form 22 outcome.
- [x] Add negative test rejecting unsuccessful Form 22 outcome without recorded reasons.
- [ ] Exact-head full CI for corrected outcome join head `072d9bd4e8efdcd132b45f469d36bc122fb41535` (run `51870821616`).
- [ ] Exact-head full CI for unreasoned-refusal negative test head `fc3434f8188925e5fce1cdf4f6ae7d3f75a7ceaf`.
- [ ] Confirm response-clock behaviour for refused extension and granted/refused cancellation against the operative statutory text and integrated failure assessment.


- [x] Add the refused-cancellation join to the final source-link proof's unfolding set after CI exposed the residual goal.
- [ ] Exact-head CI for `76e2412b31caf4f2e5ae22130c2b435ad13198c5`.


- [x] Prove that an ungranted/refused extension cannot satisfy the service-linked extension predicate.
- [x] Prove that after five ordinary court days, non-furnishing with no cancellation and no granted extension satisfies the failure predicate.
- [ ] Exact-head CI for response-clock consequence head `188fe55f5f34444937432232938e3929a5f5a2c9` (run `51871488544`).


- [x] Exact-head full CI for corrected Form 19/Form 22 four-outcome source matrix and unreasoned-refusal negative test: `51871276907` (`76e2412b31caf4f2e5ae22130c2b435ad13198c5`).
- [ ] Exact-head CI for response-clock consequence head `188fe55f5f34444937432232938e3929a5f5a2c9` (run `51871488544`).


- [x] Exact-head full CI for response-clock consequence head `188fe55f5f34444937432232938e3929a5f5a2c9`: `51871488544` passed full build and executable inventory.


### s 5B(11)(b) cross-route source regression follow-up

- [x] Add Form 24/Form 26 cross-route substitution negatives in both directions.
- [x] Reject Form 26 evidence from a different challenge concerning the same removal order.
- [x] Reject substituted Form 25 request identity while retaining order/challenge identity.
- [ ] Exact-head full CI for `e9e7ab7f597d5273616e509aea2fda6007814b18`.


### Regulation 20 Form 25/Form 26 source provenance

- [x] Add distinct Form 25 request document and artifact identities with court, service-return and capture copies.
- [x] Add distinct Form 26 affidavit document and artifact identities with court, capture and court-submission copies.
- [x] Bind Form 25/Form 26 source records to the same order, challenge, request, provider, service event and deponent.
- [x] Preserve source-origin and authenticity-assessment propositions separately for each instrument.
- [x] Add positive source-link and negative Form 25/Form 26 artifact-substitution regressions.
- [ ] Exact-head CI for `e8d67319c598a97a5e921ea75a5f2232cf9a5e4c`.


- [x] Exact-head full CI for s 5B(11)(b) Form 24/Form 26 cross-route and same-parent substitution tests: `51872038073` passed at `e9e7ab7f597d5273616e509aea2fda6007814b18`.


- [x] Exact-head full CI for Form 25/Form 26 source provenance and artifact-substitution tests: `51872225535` passed at `e8d67319c598a97a5e921ea75a5f2232cf9a5e4c`.
- [x] Add distinct Form 24 challenge and affidavit source-document/artifact records with court-file/capture copies.
- [x] Add positive and negative Form 24 challenge-artifact and affidavit-artifact regressions.
- [ ] Exact-head full CI for Form 24 source provenance head `f29b5adec4e60168273ec8d5413d5c21206f766d` (run `51872513065`).


- [x] Exact-head full CI for Form 24 challenge/affidavit source provenance: `51872513065` passed at `f29b5adec4e60168273ec8d5413d5c21206f766d`.
- [x] Extend s 5B(1)(b) source link with s 4 application, Form 16 direction and application-affidavit source documents/artifacts and provenance propositions.
- [x] Add negative s 4 application-artifact and Form 16 direction-artifact substitutions.
- [ ] Exact-head CI for s 5B(1)(b) source provenance head `996b4fe8a93afa09ae5a59d1b7ac4c89c1f29fce`.


- [x] Separate Form 16 direction instrument identity from its source artifact identity; bind each to its own court-record copy.
- [x] Add negative Form 16 direction instrument-identity substitution test.
- [ ] Exact-head CI for corrected s 5B(1)(b) source link `8494663a16d2355225cd18d23d0ade8689e6481b`.


- [x] Compose Form 24 source-document/artifact provenance with the s 5B(11)(b) challenge-affidavit/deponent source link.
- [x] Compose Form 25/Form 26 source-document/artifact provenance with the s 5B(11)(b) additional-evidence-affidavit/deponent source link.
- [x] Add positive composite source-link examples for both routes.
- [ ] Exact-head CI for composite Form 24/Form 25/26 source links at `ee76a47f2b419e78ef37ea2c841fe502f72fd5a3`.


- [x] Exact-head full CI for s 5B(1)(b) application/direction source provenance: `51873023892` passed at `8494663a16d2355225cd18d23d0ade8689e6481b`.


- [x] Exact-head full CI for composite Form 24 and Form 25/Form 26 source links: `51873233200` passed at `ee76a47f2b419e78ef37ea2c841fe502f72fd5a3`.
- [x] Add nonzero source transaction identity requirements for Form 24/25/26 records.
- [x] Add Form 24/25/26 source-document and deponent substitution regressions.
- [ ] Exact-head CI for source identity/deponent hardening head `705d4027d8c46bf7d17bb4e2f838625ffc82f0e8`.


- [x] Exact-head full CI for Form 24/25/26 nonzero identity and source-document/deponent negative tests: `51873586687` passed at `705d4027d8c46bf7d17bb4e2f838625ffc82f0e8`.
- [x] Bind Form 24/25/26 source artifact identities to the corresponding Regulation 20 transaction identity-link copies.
- [ ] Exact-head CI for artifact-to-Regulation-20-identity joins `97b28a1a08cba2591bb14a306313082af8fa8d0c`.


- [x] Exact-head full CI for Form 24/25/26 artifact-to-Regulation-20-identity joins: `51873857067` passed at `97b28a1a08cba2591bb14a306313082af8fa8d0c`.


### Regulation 24(4)–(5) conditional capture timing

- [x] Reconcile the wording against official GN R.3289, GG 48428, printed p. 280.
- [x] Model the separate inability-to-serve trigger in subregulation (4) and service-effected trigger in subregulation (5).
- [x] Add partial-service positive scenario with Form 40/41 capture and repository recording.
- [x] Add total-non-service scenario without inventing the subregulation (5) capture trigger.
- [x] Add negative test for missing capture after service under subregulation (3).
- [ ] Exact-head full CI for `f77217e008d8b90141e068311f37fe7afb11190e` (run `51916537832`).
- [ ] Reconcile `Regulation24AlternativeServiceSourceEvidenceLinked` so Form 40/41 capture evidence is conditional on the actual subregulation (5) trigger, without losing provenance where capture exists outside that trigger.


- [x] Exact-head full CI for Regulation 24(4)–(5) conditional timing scenarios: `51916537832` passed at `f77217e008d8b90141e068311f37fe7afb11190e`.
- [x] Compose conditional capture timing with optional Form 40/41/42 source provenance.
- [x] Require a source packet when subregulation (3) service activates the capture duty.
- [x] Permit absent source packet where subregulation (3) service has not occurred, without forbidding optional capture.
- [x] Add partial-service, total-non-service and missing-source regressions.
- [ ] Exact-head full CI for integration head `74b74a1b9dd97ce35c3e5afd8279c49aa6d1cb85` (run `51916912243`).


- [x] Remove the unconditional Form 40/41 capture conjunct from `Regulation24Compliant`; retain the distinct subregulation (4) completion/approach duties.
- [x] Make subregulation (5) capture conditional on service having been effected under subregulation (3).
- [x] Keep source provenance as an optional documentary packet where capture exists; require it when the subregulation (5) capture trigger is active.
- [x] Compose the partial-service route with the other party's successful service join and source record; reject same-party substitution.
- [ ] Exact-head full CI for corrected Regulation 24 base predicate and integrated partial-service proofs: `3a9caa80f3a1da64774aec922fcc580f4e1e395a` (run `51918316317`).


- [x] Exact-head full CI for corrected Regulation 24 base predicate and integrated partial-service proofs: `51918942796` passed at `fb4b83912834859d5d0ec4838a06c5b3cdcadf95`.
- [x] Bind `serviceEffectedUnderSubreg3` to an actual successful party-service join, with matching case/order and a distinct party from the non-service route.
- [x] Reject same-party substitution between successful service and alternative-service branches.
- [x] Preserve optional Form 40/41/42 source evidence when subregulation (5)'s trigger is absent; do not treat absence as prohibited capture.


### Regulation 26 — hand-forwarding and source identity correction

- [x] Apply Regulation 32(2)(b)(ii) certification condition to a hand-delivered protection-order copy in Regulation 26.
- [x] Preserve electronic forwarding without an invented certification requirement.
- [x] Add hand-delivery negative and electronic-delivery positive regressions.
- [x] Require positive Regulation 26 source case identity and issue-day token.
- [x] Require all four Regulation 26 operational record identities to be pairwise distinct.
- [x] Remove redundant duplicate positivity conjuncts in Regulation 25 source predicate.
- [ ] Exact-head full CI for `844a4072f8bac3549d58ea457422755802c39e50` (run `51926619719`).


- [x] Correct the existing inline Regulation 26 verification literal after the new conditional certification field was introduced.
- [ ] Obtain and pass exact-head full CI for corrected fixture head `97e8d809ea9c1897cebec6ab27cb899e156d63fd`.


- [x] Require positive Regulation 25 source warrant identity and issue-day token.
- [x] Add negative tests for consistently zero-valued warrant and issue-day identities.
- [ ] Exact-head full CI for Regulation 25/26 hardening head `44876378f642fb66817bddbe563e8dde4812734e` (run `51927184980`).


- [x] Add Regulation 26 protection-order source-document and artifact identities in court and police-bundle records.
- [x] Add source-origin, authenticity and artifact-match predicates for the protection-order copy.
- [x] Bind the further-warrant artifact to a separate police-bundle artifact identity.
- [x] Add negative protection-order document/artifact and further-warrant bundle-artifact substitution regressions.
- [ ] Exact-head full CI for Regulation 26 expanded provenance head `f822ad14b48439c50ad2a65c3aacf636cdfadac6`.


- [x] Exact-head full CI for Regulation 26 conditional hand-forwarding certification and initial source-key hardening: `51926962459` passed at `97e8d809ea9c1897cebec6ab27cb899e156d63fd`.
- [x] Exact-head full CI for Regulation 25 positive warrant/issue-day source keys and zero-value regressions: `51927184980` passed at `44876378f642fb66817bddbe563e8dde4812734e`.
- [ ] Exact-head full CI for expanded Regulation 26 protection-order/further-warrant police-bundle artifact provenance: `51927466113` at `f822ad14b48439c50ad2a65c3aacf636cdfadac6`.


- [x] Exact-head full CI for Regulation 26 protection-order/further-warrant police-bundle provenance: `51927466113` passed at `f822ad14b48439c50ad2a65c3aacf636cdfadac6`.
- [ ] Reconcile Regulation 27 Form 35 fields against the official Gazette form and identify any omitted required fields.
- [ ] Audit Regulation 27 affidavit, protection-order and warrant receipt provenance against the police-report join.


### Regulation 27 — Form 35 field-level reconciliation

- [x] Reconcile Form 35 Part A complainant particulars, protection-order date/court, respondent particulars, breach dates/places and breach particulars.
- [x] Represent harm-risk reasons, where any, without making them an unconditional substantive arrest finding.
- [x] Represent protection-order/warrant attachments, police-station destination, deponent signature/date and oath/affirmation certification.
- [x] Add negative tests for omitted dates, places, court/date, police station, signature/date and certification.
- [ ] Exact-head full CI for `3b544ef12c188d740c5c98cce296a3f7fa442c2e` (run `51928035068`).


- [x] Bind Form 35 Part A to the complainant as deponent.
- [x] Model Form 35 harm-risk reasons as optional and require recording only where reasons exist.
- [x] Add positive/negative tests for both optional-reasons branches.
- [ ] Exact-head full CI for corrected Form 35 head `3317693a0f7b2cb9e7179629d9cbedb34c500bf6`.


- [x] Bind Form 35 deponent identity to complainant identity and its Form 35/police-receipt copies.
- [x] Add negative deponent substitution regression at police receipt.
- [ ] Exact-head CI for Regulation 27 deponent continuity head `e07f2ed0df14417524a6da7a10365e73d7c31e18`.


- [x] Exact-head full CI for Form 35 prescribed-field model and conditional harm-risk reasons: `51928373735` passed at `3317693a0f7b2cb9e7179629d9cbedb34c500bf6`.
- [ ] Exact-head full CI for Form 35 complainant/deponent source continuity: `51928601936` at `e07f2ed0df14417524a6da7a10365e73d7c31e18`.


- [x] Exact-head full CI for Regulation 27 complainant/deponent continuity: `51928601936` passed at `e07f2ed0df14417524a6da7a10365e73d7c31e18`.
- [x] Add a distinct police-receipt artifact identity and record copy.
- [x] Require police-receipt authenticity assessment and artifact/record match.
- [x] Add negative receipt-artifact substitution and missing-authenticity regressions.
- [ ] Exact-head full CI for Regulation 27 receipt artifact provenance: `51928976874` at `2af4c4f55e4bfca0dd05e6f8b7e83432bad56b42`.


- [x] Exact-head full CI for Regulation 27 police receipt artifact provenance: `51928976874` passed at `2af4c4f55e4bfca0dd05e6f8b7e83432bad56b42`.
- [ ] Reconcile Regulation 28 Form 36 fields against the official Gazette and test any missing notice particulars.


### Regulation 28 — Form 36 field-level reconciliation

- [x] Represent respondent home address, sex, occupation/status and identity number/date of birth separately.
- [x] Represent the Form 36 failure-to-appear warning.
- [x] Add negative regressions for each omitted respondent particular and warning.
- [ ] Exact-head full CI for Form 36 field reconciliation head `4b1e438340cfbed21aec17187791dab78814cb9e` (run `51929398239`).


### Regulation 30 — Form 38 field-level reconciliation

- [x] Add applicant/respondent surname/full names and ID-number-or-date-of-birth particulars.
- [x] Add conditional recording of available address, telephone and work particulars; do not invent unavailable details.
- [x] Identify respondent named in underlying protection order.
- [x] Model all three Form 38 Part B oath-question answers, deponent acknowledgement/execution, oath place/date and commissioner particulars.
- [x] Add omission regressions and positive no-invented-contact-data regression.
- [ ] Exact-head full CI for Form 38 field reconciliation head `8e529953fb9abbbc034950a8a0b7adc07a55e77b`.


### Regulation 29 — Form 37 recipient particulars

- [x] Model station-commander email/fax/telephone and National Commissioner email/fax/telephone as distinct channels.
- [x] Require recording of each available channel without inventing unavailable contact data.
- [x] Model the clerk's date separately from signature.
- [x] Add negative and positive availability regressions.
- [ ] Exact-head full CI for Form 37 recipient particulars head `3d78f22c80f1e6a383e210ce2fa9bf74937b46fb` (run `51937810430`).


- [ ] Exact-head CI for corrected Form 38 field model: `51938122180` at `54ab065fcbd46675bd9f0222f10300af45ce97e4` (prior runs failed on stale test; not accepted).

### Regulation 31 — Form 39 field reconciliation

- [x] Add applicant and respondent ID-number-or-date-of-birth particulars.
- [x] Add original-order issuing court and court-order place.
- [x] Add negative omission regressions.
- [ ] Exact-head full CI for Form 39 field reconciliation head `24ef7965edf37dce6494ff0c85127b04fc2a34e5` (run `51938337876`).


- [x] Exact-head full CI for Regulation 30 Form 38 field model: `51938122180` passed at `54ab065fcbd46675bd9f0222f10300af45ce97e4`.
- [x] Exact-head full CI for Regulation 31 Form 39 party/order particulars: `51938337876` passed at `24ef7965edf37dce6494ff0c85127b04fc2a34e5`.
- [ ] Audit Form 40 field-level service return and link its record/artifact provenance to Regulation 32 route semantics.


**Latest accepted section 1 model:** sexual abuse, including the four statutory effect routes and proof of independence from the external sexual-offence classification. Full CI [52165245832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52165245832) passed at code head `9c53b7edbec06c5fbd31f8d7be0c8535325769ca`.

**Next:** emotional, verbal or psychological abuse. Formalise the general threshold and each of the eight listed examples without treating the examples as exhaustive.


## Latest accepted amendment-aware section 1 definition — court (28 December 2026)

The three enacted text states for the DVA definition of court are formalised and CI-accepted: original Act 116/1998, Act 31/2008 Schedule 1 item 1, and Act 14/2021 s 2. The original family-court alternative is excluded from the later text states. The next execution target remains the earliest incomplete DVA section 1 definition/consumer in statutory order, followed by a DVA-only identity-link audit. No external law or instrument is to be resumed.


## Latest accepted increment — DVA Director-General (28 December 2026)

The s 1-defined Director-General office is formalised as Justice and Constitutional Development and linked to the s 18B(1)(b) consultation entry. The five specifically named departmental Directors-General remain distinct. Exact-head full CI [52198886411](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52198886411) passed. Continue with the next incomplete DVA definition/consumer in enacted order; no non-DVA material is in scope.


## DVA section 1 electronic communication / service / disclosure — 28 December 2026

- [x] Model the three statutory disclosure routes as distinct alternatives.
- [x] Require a qualifying DVA electronic communications service for each route.
- [x] Keep view/copy/download capability limited to storage and link routes.
- [x] Bind link target communication identity to the communication disclosed.
- [x] Require the DVA-defined plural electronic-communications-network qualification for storage and link routes.
- [x] Bind electronic-communication facts to the disclosure facts and require communication identity continuity.
- [x] Bind harassment electronic-communication evidence to the typed DVA electronic-communication facts and event identity.
- [x] Exact-head full CI [52207852636](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52207852636) passed at ca60921eb374567290c5c7744e974b1c20bc501c.
- [x] Preserve separate singular service-network and plural disclosure-network conditions; no same-network identity requirement is imposed without enacted support.
- [x] Audit every Act-only DVA consumer of the plural network definition; correct s 5B host-provider/service identity linkage and preserve the non-equivalence of the singular service-network phrase.

## A5 scope-corrected audit — 28 December 2026

The former section 1 consumer matrix includes legacy references to regulations, prescribed forms, directives, National Instructions, Legal Aid and other external instruments. These do not count toward DVA formalisation. See the scope warning now added to `source/section-1-definitions-coverage-matrix.md` and the active 52-term ledger `source/a5-act-only-definition-consumer-audit-2026-12-28.md`.

New Act-only consumer link: DVA s 1(1) “Minister” → s 2A(1), via `DVASection2A1MinisterDesignationLinkQualifies`. It binds the defined Minister identity, Gazette-notice condition and designated functionary identity. Initial CI [52214555718](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52214555718) failed executable inventory because its negative identity fixture altered both identities. Corrected code head `64272c6a1b24b022c25fd50d845419243e6cb862`; exact-head CI [52214835334](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52214835334) queued; not yet accepted.

Next: source-check remaining Minister uses in DVA ss 5B(9), 9(3)(b)(i), 18(2), 19(1) and 19A(2), excluding any external tariff/instrument content. Then continue the 52-term audit in enacted order.

## DVA section 18(2) complete DPP consultation tranche — 28 December 2026

Act-only model now requires every identity in a source-evidenced complete DPP set to be consulted, before policy determination, with the Minister consulted as part of that determination; no relative order between the consultation stages is imposed. No fixed DPP count/names or external NPA Act content are imported. Source: `source/dva-section18-2-dpp-consultation-coverage-2026-12-28.md`. Exact-head CI pending.

## DVA section 18(1) protected prosecution tranche — 28 December 2026

Act-only module now represents the protected offence classes, DVA related-person and weapon definition links, refusal/withdrawal restriction and both U-096 authorisation interpretations. External NPA/FCA law remains opaque. Added related-person mismatch and U-096 witness regressions; exact-head full CI [52338297511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338297511) passed. Model accepted; U-096 remains open for legal interpretation.

## DVA section 18(3)–(5) SAPS/reporting tranche — 28 December 2026

New Act-only module covers s 18(3) issuance/publication/member compliance; s 18(4)(a) failure misconduct and immediate Secretariat notice; s 18(4)(b) disciplinary duty with Secretariat exception; and s 18(5)(a)–(d) submissions and six-monthly reports. It preserves the enacted s 18(5)(d) text (subparagraph (iii) only). External Acts and actual instruments remain excluded. Source: `source/dva-section18-saps-reporting-act-only-2026-12-28.md`. Exact-head full CI pending.

## A5 clerk — section 18A statutory consumer link — 28 December 2026

Added s 18A(1), (3) to the clerk definition consumer audit. The existing Act-only module binds directive compliance and adequate disciplinary coverage to every DVA-defined clerk; actual directives and disciplinary rules remain excluded. Source: `source/dva-section1-clerk-in-scope-consumer-audit-2026-12-28.md`. Existing exact-head code CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed; documentation CI pending.

## A5 child — section 19(1)(c) beneficiary tranche — 28 December 2026

Linked the DVA child beneficiary in the s 19(1)(c) legal-aid regulation-making subject to the DVA s 1 under-18 definition. External Legal Aid rules and all regulations remain excluded. Source: `source/dva-section19-regulations-2026-12-28.md`. Exact-head full CI pending.

## Section 18B(3) disciplinary safeguard tranche — 28 December 2026

Modelled the failure-triggered duty for adequate disciplinary steps and bound those steps to the same person who failed to comply with a directive. External disciplinary codes and sanctions are excluded. Source: `source/dva-section18b-minimum-topics-2026-12-28.md`. Exact-head full CI pending.

## Section 18B(2) statutory topic tranche — 28 December 2026

Implemented all eight DVA-mandated minimum subject-matter categories and linked the three child-related categories to the DVA s 1 under-18 definition. This is limited to the Act's command about what directives must provide; actual directives and their contents remain outside scope. Source: `source/dva-section18b-minimum-topics-2026-12-28.md`. Exact-head full CI [52330056198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52330056198) passed; accepted.

## A5 Minister consumer tranche — 28 December 2026

The defined Minister now has Act-only consumer compositions for s 2A(1), s 5B(9), s 9(3)(b)(i), s 18(2), s 19(1) and s 19A(2). The s 19A model explicitly separates timely submission from the additional failure-reporting duty: a late failure report does not cure the failure to submit within 12 months. The late-submission validity rule in s 19A(2)(c) remains separate.

No tariff amounts, Gazette determination contents, regulations, prosecution-policy instruments or external NDPP qualification are imported. Exact-head full CI [52215733573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215733573) passed at code head `cd02732de34c00d1cb701198bc331eb9566942b3`.

**Next A5 priority:** continue in section 1 enacted definition order, source-first. Reconcile the earliest unresolved definition and its exact DVA consumers; do not jump over definitions merely because later links are convenient.


## A5 capture definition — accepted 28 December 2026

The capture definition now binds each stored document to the identity of the qualified integrated electronic repository. Its Act-only consumer bridge covers 17 named document kinds in ss 4, 4A, 5 and 6, with same-document and same-clerk joins. The clerk's appointment under the named external Act, directive manner/format, and “other information as may be prescribed” remain opaque. No external instrument content is included. Exact-head full CI [52216171269](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52216171269) passed.


## A5 care giver and child — 28 December 2026

- **Care giver:** known DVA consumer path closed through the section 1 functionary definition to ss 2A(2) and 4(3)(a), with same-person identity. Exact-head CI [52217169903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217169903) passed.
- **Child:** s 4(3)(b)(i) and s 4(4) now consume the DVA under-18 definition. Existing care-giver, child-exposure, s 2A/s 2B reporting and s 7(4) maintenance models remain in the consumer set. Continue the source-first audit; s 5(1A) is still outstanding. No Legal Aid or external child-law content.


## A5 child consumer tranche — 28 December 2026

Accepted child links now include s 4(3)(b)(i), s 4(4), both s 5(1A) investigation routes, s 7(5)(c) address protection and s 7(6) contact power, alongside existing care-giver, child-exposure, s 2A/s 2B reporting and s 7(4) maintenance models. CI: [s 5 run 52217572453](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217572453), [s 7 run 52217987472](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217987472), both passed.

Still open: DVA s 1 complainant's child-in-care extension; the parent/parental-responsibility domestic-relationship route's same-child identity; s 18B child-related minimum-topic class links; complete source-first child consumer inventory. No Children's Act, Mediation Act, Legal Aid or other external content may be imported.


## A5 complainant and parental-child route — 28 December 2026

The direct complainant definition now requires same-person domestic-relationship and typed domestic-violence evidence plus subjected/allegedly-subjected status. The child-in-care extension is separate and does not impose a second relationship/DV requirement on the child. The parent/parental-responsibility route now binds the same under-18 child for both parties and is linked to the respondent definition. Respondent/complainant composition binds the same primary complainant, respondent and relationship evidence. Exact-head full CI [52219483645](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52219483645) passed.

Remaining child A5 work: s 18B child-topic class references and any further source-first consumers. Do not import external child-care, parental-responsibility or other child-law tests.


## A5 child definition — scope boundary correction — 28 December 2026

Do not formalise s 18B(2)(a), (b) or (d) directive-content categories as child consumers. The binding mandate excludes directives and their contents. Do not formalise s 19(1)(c) Legal Aid material. Continue the child definition audit only across in-scope DVA provisions, including s 1, ss 2A/2B, ss 4–5 and s 7. Source-first consumer inventory remains open until every in-scope textual use is classified and linked or given a reasoned disposition.


### Child A5 — emergency-maintenance beneficiary age projection

Added a theorem exposing that the s 1 emergency-maintenance beneficiary class `.child` requires matching DVA child evidence and age under 18; age 18 regression rejects qualification. This is a projection of the existing s 1 predicate, not an added s 7(4) condition. Source records: `source/dva-section1-emergency-monetary-relief-2026-12-28.md`, `source/dva-section7-4-emergency-monetary-relief-2026-12-28.md`. Exact-head full CI [52225648242](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52225648242) passed at code head `8147b92f70e75cf57fd56e28ead60650d8365ca7`.


## A5 clerk of the court — sections 4 and 4A tranche

Implemented the clerk definition links for s 4(1)(b)(i) lodgement and urgent alternative; s 4(2) information duty; s 4(7)(b) immediate application/affidavit submission; s 4A(2) lodgement; s 4A(4) submission; and s 4A(9)(a) notification/forwarding. Capture links for s 4(7)(a) and s 4A(9)(b) already exist in `DVAActOnly/CaptureConsumers.lean`. Source note: `source/dva-section1-clerk-sections4-4a-consumers-2026-12-28.md`. Exact-head full CI [52226456032](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226456032) passed at code head `e8b112f053eb79199923664e916e6d96ec69babc`. Remaining clerk uses: ss 5, 6, 7(4A)(e), 8, 9, 10 and 13. Exclude s 18A directive content.


## A5 clerk of the court — sections 5 and 6 tranche

Implemented s 5(3)(a), 5(3)(c), 5(4)(a)–(b), 5(7)(b)–(c), 5(8)(b), s 6(2A)(a), 6(2B)(b), 6(5) and 6(6)(a) links. Capture duties remain covered by `DVAActOnly/CaptureConsumers.lean`. Source note: `source/dva-section1-clerk-sections5-6-consumers-2026-12-28.md`. Exact-head full CI [52226798134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226798134) passed at `bcccab3a0ed642132f4e0c4ea93d0dbd1e86ea4d`. Remaining clerk uses: ss 7(4A)(e), 8, 9, 10 and 13. Exclude s 18A directive content.


## A5 clerk of the court — sections 7 to 13 tranche

Implemented s 7(4A)(e), s 8(3), s 8(4)(d), s 9(2), s 9(4)(a), s 10(3) and s 13(1)(a)–(b) links. Source note: `source/dva-section1-clerk-sections7-13-consumers-2026-12-28.md`; full consumer audit: `source/dva-section1-clerk-in-scope-consumer-audit-2026-12-28.md`. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed at `5e3f8d04a9ee7a7f098676aa5dc2092840138ea3`. Current transcription's in-scope clerk consumer links across ss 4, 4A, 5, 6, 7(4A), 8, 9, 10 and 13 are represented; s 18A directive content excluded. A5 remains Partial pending permitted-source version/effective-interval reconciliation and independent review.


## A5 close relationship — five-criterion model correction

The prior DVA-only model incorrectly required six separate consideration propositions conjunctively. Corrected to five enacted criteria (paragraph (b) combined), evidence recorded separately, non-empty criterion selection and a court evaluative conclusion. The non-empty selection remains provisional under U-083; legal review of “with regard to the following criteria” and terminal “or” is outstanding. Shared/former-shared residence remains only in the s 1(1)(f) domestic-relationship route; related-person route does not acquire it. Source notes: `source/b1-primary-source-reconciliation-section-1-close-relationship-2026-12-24.md`, `source/section-1-close-relationship-definition-audit.md`. Exact-head full CI [52227809782](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227809782) passed at `80da50a78da224a1a2af8b9eab8ee598f556ef81`.

## Current section 11–13 execution — 28 December 2026

Section 11 attendance/publication, section 12 versioned jurisdiction and section 13 affected-recipient/peace-officer/fee-assistance refinements are integrated into the Act-only core. The latest exact-head full CI gate remains pending. Do not mark these increments accepted until whitespace, proof-hole, Lake, full Lean build and executable model inventory all pass.

Source records: `source/dva-section11-attendance-publication-2026-12-28.md`; `source/dva-section12-jurisdiction-2026-12-28.md`; `source/dva-section13-service-and-fees-2026-12-28.md`.
## Current section 18A, 19 and 19A execution — 28 December 2026

Section 18A clerk directives, section 19 regulation-making conditions and section 19A parliamentary deadlines/failure reports are now represented in the active core. Exact-head full CI is pending for the combined head. Do not mark these increments accepted until the full gate passes.

Sources: `source/dva-section18a-clerk-directives-2026-12-28.md`; `source/dva-section19-regulations-2026-12-28.md`; `source/dva-section19a-parliamentary-deadlines-2026-12-28.md`.
## Section 18(2) consultation sequencing — accepted 28 December 2026

- [x] Preserve the DVA's consultation wording without imposing an order between Minister consultation and DPP consultation.
- [x] Require DPP consultation before prosecution-policy determination.
- [x] Require Minister consultation in the policy determination.
- [x] Require consultation of every identity in an evidenced complete DPP set, without inventing a fixed count or importing the NPA Act.
- [x] Regress omitted DPP, incomplete set evidence and DPP consultation after policy determination.

Exact-head full CI [52338297511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338297511) passed at `ef98b0d44fe3f4c48301949d76dda20a63fc60cb`. Source: `source/dva-section18-2-dpp-consultation-coverage-2026-12-28.md`.


## A5 complainant — s 4(3) identity link — accepted 28 December 2026

- [x] Expose the identity of the actual DVA-defined complainant separately from the primary complainant supporting the child-in-care extension.
- [x] Compose s 4(3) on-behalf application/consent conditions with the DVA section 1 complainant predicate.
- [x] Bind the application record to the actual complainant; for child-in-care route, bind to child identity.
- [x] Add positive child-in-care and negative identity-mismatch regressions.

Exact-head full CI [52338145063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338145063) passed at `085c3c1588e3a527db8d924cd252c17978df3dd7`. Source: `source/dva-section1-complainant-section4-3-identity-link-2026-12-28.md`.


## A5 complainant — s 4(1)(a) — verification pending

- [x] Require the DVA-defined complainant class.
- [x] Bind applicant identity to the actual complainant identity, including the child-in-care route.
- [x] Preserve ex parte requirement and prescribed-form/manner reference as opaque.
- [x] Add positive child-in-care, identity-mismatch and non-ex-parte regressions.
- [x] Exact-head full CI passed, including executable model inventory.

Code commit `7cd57aee3f1e6f301b8707c7f9c60a1130197531`; CI [52338541562](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338541562) passed. Source: `source/dva-section4-1-a-complainant-application-2026-12-28.md`.


## A5 complainant — s 4(2) recipient identity — verification pending

- [x] Distinguish complainant recipient from subsection (3) applicant recipient.
- [x] Consume DVA s 1 complainant definition only for the complainant recipient.
- [x] Bind the child-in-care route to the child's recipient identity.
- [x] Regress mismatched identity and preserve the distinct subsection (3) applicant route.
- [x] Exact-head full CI and executable model inventory passed. Initial dependent-elimination proof errors were corrected.

Corrected code commit `c888b93f986b5b2cc67381bdc59b8bed49a34876`; CI [52339532083](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52339532083) passed. Source: `source/dva-section4-2-complainant-clerk-information-link-2026-12-28.md`.


## DVA sections 4(5)–(6) — verification pending

- [x] Model s 4(5) as permissive eligibility, not mandatory out-of-hours hearing.
- [x] Bind same DVA-defined court, application and complainant; preserve application-information and immediate-harm test.
- [x] Keep s 4(1)(b)(ii) urgent direct-submission route distinct from s 4(5) hearing eligibility.
- [x] Model s 4(6) affidavit accompaniment as optional; accompanying deponent must have knowledge of matter.
- [x] Bind affidavit to same application identity; positive, negative and no-affidavit regressions.
- [ ] Exact-head full CI acceptance.

Initial CI [52339973503](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52339973503) caught two conjunction-projection proof errors, now corrected. Corrected code commit `b430d82dde19be232021bf23a805cbfd4397c193`; exact-head full CI [52340314740](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52340314740) passed, including executable model inventory. Source: `source/dva-section4-5-6-out-of-hours-and-affidavits-2026-12-28.md`.


## DVA section 4(1)(b) lodgement — verification pending

- [x] Compose s 4(1)(a) complainant application with all three lodgement routes.
- [x] Bind clerk, electronic-address and urgent direct destination to the same court.
- [x] Consume s 12 jurisdiction, matching the application date and destination court.
- [x] Preserve urgent direct-submission conditions and any court direction.
- [x] Regress all three positive routes and reject non-urgent direct submission.
- [ ] Exact-head full CI acceptance.

Initial CI [52340947188](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52340947188) caught a missing unfold of versioned court qualification in the fixtures, now corrected. Code commit `36f2fed87957c073222eb906f280d7a6a8f29041`; exact-head full CI [52341232704](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52341232704) passed, including executable model inventory. Source: `source/dva-section4-1-b-lodgement-jurisdiction-link-2026-12-28.md`.


## DVA section 4(7)(b) — verification pending

- [x] Compose clerk submission duty with s 4(1)(b) lodged application.
- [x] Bind same application identity and destination court.
- [x] Require immediate submission and every supporting affidavit.
- [x] Regress wrong application and wrong court identities.
- [ ] Exact-head full CI acceptance.

Initial CI [52341654319](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52341654319) caught a conditional-duty projection error, now corrected. Code commit `b93c7e1ac3cde9ae74f0daebc8580ffaaae99084`; exact-head CI [52341921383](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52341921383) passed, including executable model inventory. Source: `source/dva-section4-7-b-clerk-submission-application-link-2026-12-28.md`.


## DVA section 4(7)(a) capture lifecycle — verification pending

- [x] Bind captured application to the same s 4(1)(b) application identity.
- [x] Capture each supporting affidavit and preserve s 4(6) deponent knowledge.
- [x] Represent other prescribed-information identities without importing prescribed content.
- [x] Require one DVA-defined clerk and one DVA-qualified repository across the set.
- [x] Correlate the source inventories with captured identities and reject duplicate identities.
- [x] Add positive, duplicate-identity and repository-mismatch regressions.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52343606738](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52343606738) caught an omitted unfold of versioned court qualification in fixture simplification; corrected in code head `cb2a4287f54b276dccb8727ece3065dabff87a13`; exact-head full CI [52343860041](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52343860041) passed, including executable model inventory. Source: `source/dva-section4-7-a-capture-lifecycle-2026-12-28.md`.


## DVA section 4A(9)(b) capture lifecycle — verification pending

- [x] Bind monitoring application to s 4A lodgement route and identity.
- [x] Distinguish monitoring notices, respondent returns and station-commander returns.
- [x] Match captured document identities to each category inventory.
- [x] Require same qualified clerk and repository across the set.
- [x] Keep other prescribed information opaque and reject duplicate identities.
- [x] Add positive, wrong-return-category and duplicate-identity regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Code commit `94228c4b34374a94e818f4f831439cd74ae3bf80`; CI [52344386961](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52344386961) passed. Source: `source/dva-section4a-9-b-monitoring-capture-lifecycle-2026-12-28.md`.


## DVA section 4A(9)(a) complainant notification — verification pending

- [x] Bind notifications to the DVA-defined complainant identity.
- [x] Bind the notifying clerk to the s 4A(9)(b) capture clerk.
- [x] Bind issued notice and respondent-return notification to captured document identities.
- [x] Preserve the conditional notification and opaque prescribed form/manner requirements.
- [x] Add positive and negative complainant/notice identity regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Code commit `5f5aaec410be858457dbba280f3e24aac1603e0f`; CI [52344823812](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52344823812) passed. Source: `source/dva-section4a-9-a-notification-complainant-link-2026-12-28.md`.


## DVA section 4A(4) submission link — verification pending

- [x] Compose clerk submission duty with s 4A(9)(b) capture lifecycle.
- [x] Bind same application identity and DVA-defined clerk.
- [x] Preserve submission to court as soon as reasonably possible.
- [x] Regress wrong application identity and missed timing standard.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52345222099](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52345222099) passed Lean build but failed executable inventory on an invalid implication projection; corrected in code head `f6c4a9a272e26353c3ae46cce498db0cca388200`; exact-head CI [52345545274](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52345545274) passed, including executable model inventory. Source: `source/dva-section4a-4-clerk-submission-application-link-2026-12-28.md`.


## DVA section 5(3)(c) interim-order capture — verification pending

- [x] Compose s 5(2) interim-order gateway and issuance with s 5(3)(c) clerk duty.
- [x] Bind same order, complainant and clerk identities.
- [x] Preserve immediate notification and opaque prescribed form/manner.
- [x] Require DVA section 1 capture of the interim order.
- [x] Add positive and negative identity/order-kind regressions.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52346307945](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52346307945) caught an omitted actor-identity unfold and invalid capture-kind constructor in regressions; corrected in code head `f735b76957758c5257c031ade8d130a25d7efdc0`; exact-head CI [52346573409](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52346573409) passed, including executable model inventory. Source: `source/dva-section5-3-c-interim-order-capture-notification-link-2026-12-28.md`.


## DVA section 5(4)(b)–(c) no-order return capture — verification pending

- [x] Bind notification to the DVA complainant from the s 4 application.
- [x] Require no-interim-order trigger, notification of non-issue and return date.
- [x] Bind return-of-service capture to the same qualified clerk.
- [x] Add positive and negative complainant-identity regression.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52347067480](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52347067480) caught omitted complainant-identity unfolding in fixtures; corrected in code head `35c37e32718ba83c14a606b8876357cec8183d12`; exact-head CI [52347342538](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52347342538) passed, including executable model inventory. Source: `source/dva-section5-4-b-c-no-interim-order-return-capture-2026-12-28.md`.


## DVA section 5(5)(a)–(b) return-date notice capture — verification pending

- [x] Preserve ordinary ten-day minimum without capture requirement.
- [x] Require 24-hour written notice to complainant and court on anticipated route.
- [x] Bind same notice document and DVA-defined clerk to section 1 capture.
- [x] Add positive/negative route, document, clerk and dual-recipient regressions.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52348245530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52348245530) found a cross-module private fixture reference; corrected with a local fixture in code head `1dada48002e02170b473a32d4b4f3ed8aa77db64`, exact-head CI pending. Source: `source/dva-section5-5-a-b-return-date-notice-capture-2026-12-28.md`.


## DVA section 5(6) interim order effect — verification pending

- [x] Compose with the DVA s 5(2) interim-order gateway and issuance.
- [x] Bind issued order, served order and respondent identities.
- [x] Make effectiveness conditional on service of notice of existence and content.
- [x] Bind effective date to service date.
- [x] Add positive and negative service/effectiveness regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Initial proof issues (equivalence direction and coercive-behaviour predicate unfolding) corrected in code head `6c26463adf4f4fe1677f8d13d11f76520dc28fef`; exact-head full CI [52365352290](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52365352290) passed. Source: `source/dva-section5-6-interim-order-effect-service-2026-12-28.md`.


## DVA sections 5(7)–(8) service-return lifecycle — verification pending

- [x] Compose post-respondent-service clerk notification and service duty.
- [x] Capture the respondent-service return under its own section 1 capture kind.
- [x] Capture the complainant-service return under its distinct section 1 capture kind.
- [x] Bind both captures and both clerk duties to one qualified clerk and repository.
- [x] Preserve interim-order, warrant and complainant-chosen police-station identity.
- [x] Add positive, wrong-station and wrong-return-kind regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52365565604](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52365565604) caught dependent-elimination failures in theorem projections; corrected code head `33f378170d98963102c1dc8e4f5e3258acaf56b5`; exact-head CI [52365902561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52365902561) passed. Source: `source/dva-section5-7-8-service-return-lifecycle-2026-12-28.md`.


## DVA section 5(9) interim order duration — verification pending

- [x] Compose with s 5(6) service-effect rule and s 5(2) issuance gateway.
- [x] Bind set-aside event to the same interim order identity.
- [x] Preserve competent-court set-aside as an opaque DVA qualification.
- [x] Require in-force status exactly while effective and not set aside.
- [x] Add positive and negative continuation/set-aside regressions.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52366391664](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52366391664) found a reversed contradiction projection, now corrected. Code head `c04f53c95404d3c2fdb6d36d5de616d897b3b1b5`; exact-head CI [52366662374](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52366662374) passed, including executable model inventory. Source: `source/dva-section5-9-interim-order-duration-2026-12-28.md`.


## DVA sections 6(5)–(6) final-order service/capture lifecycle — verification pending

- [x] Compose s 6(5) final-order service duty.
- [x] Compose s 6(6)(a) immediate forwarding to complainant-chosen police station.
- [x] Bind s 6(6)(b) final-order, warrant and both return-of-service capture records.
- [x] Bind same order/warrant identities across service, forwarding and capture.
- [x] Bind all capture records to one DVA-defined clerk and one qualified repository.
- [x] Add positive, wrong-station and wrong-return-kind regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Code head `f94638b77c774076c24d35018fc8ebf0ecfc1e39`; exact-head CI [52367258023](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52367258023) passed. Source: `source/dva-section6-5-6-final-order-service-capture-lifecycle-2026-12-28.md`.


## DVA section 6(7) final-order effect/duration — verification pending

- [x] Bind final-order effect to the s 6(5) respondent-service record and same order identity.
- [x] Bind respondent identity and service time across the effect lifecycle.
- [x] Require effective time to equal service time.
- [x] Strengthen in-force duration to remain true exactly until set-aside.
- [x] Preserve no automatic suspension of execution when appeal is noted.
- [x] Add positive/negative same-order, service, set-aside and appeal regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Code head `b647bde052332296f21950f4358b1b1458d293fe`; exact-head CI [52367817965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52367817965) passed. Source: `source/dva-section6-7-final-order-effect-duration-link-2026-12-28.md`.


## DVA sections 6(1A)(b) and 6(2)(b) evidence record — verification pending

- [x] Distinguish s 6(1) from s 6(1A) and s 6(2) evidence routes.
- [x] Require directed further evidence that is adduced to be considered and included in the record.
- [x] Bind the evidence route to the same final-order route and respondent identity.
- [x] Bind the evidence respondent identity independently to the final-order respondent.
- [x] Derive the directed/considered/recorded consequence for adduced evidence on s 6(1A) and s 6(2), excluding s 6(1).
- [x] Add positive and negative record/identity regressions, including substituted evidence respondent.
- [x] Exact-head full CI acceptance, including executable model inventory.

The prior local-fixture correction passed exact-head CI [52368780754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52368780754). Refinement code head `86e31e548484dca45ceb7f528240460904b96121` exposed a route-match reduction issue in CI [52370593837](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52370593837), corrected in `6e5138314612500eb26c1f772611acd20fd59b53`; exact-head CI [52370854785](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52370854785) passed all gates, including executable model inventory. Source: `source/dva-section6-further-evidence-record-2026-12-28.md`.

## DVA section 6(2)(c)(i) disputed-fact adjournment — verification pending

- [x] Distinguish complainant and respondent application routes.
- [x] Bind applicant identity to the corresponding proceeding party.
- [x] Require opposed hearing and dispute of fact for permission.
- [x] Preserve court discretion not to adjourn.
- [x] Require any adjournment to specify time/date and terms/conditions and afford further-evidence opportunity.
- [x] Add positive and negative regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Code commit `ca235a72bf4403c6514efae3c37f5a682775ea20`; exact-head CI [52371456278](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52371456278) passed. Source: `source/dva-section6-2-c-i-disputed-fact-adjournment-2026-12-28.md`.


## DVA section 6(2)(c)(i)–(ii) linked disputed-fact lifecycle — verification pending

- [x] Give the extension facts hearing, complainant and respondent identities.
- [x] Bind discretionary adjournment and mandatory extension to the same hearing and parties.
- [x] Bind opposed-hearing and disputed-fact state across both paragraphs.
- [x] Derive mandatory extension when the existing extension trigger applies.
- [x] Add positive and negative identity regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Code commit `372ebbed1f7c75dbfca96a7983b586dde1426086`; exact-head CI [52371948327](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52371948327) passed. Source: `source/dva-section6-2-c-disputed-fact-hearing-lifecycle-2026-12-28.md`.


## DVA section 6(3)(b) initiator identity — verification pending

- [x] Bind court-initiated route to absence of a requesting party.
- [x] Bind complainant request to the complainant identity.
- [x] Bind witness request to witness identity, DVA domestic relationship and same respondent.
- [x] Preserve interests-of-justice, unrepresented respondent and question-through-court requirements.
- [x] Add positive and negative initiator identity regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Code commit `be70853bda98f28857e4b78dae985e0e0fb41ffd`; exact-head CI [52372345579](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52372345579) passed. Source: `source/dva-section6-3-b-cross-examination-initiator-identity-2026-12-28.md`.


## DVA section 6 evidence-consideration continuity — verification pending

- [x] Bind the further-evidence record consideration fact to the final-order hearing consideration fact.
- [x] Require agreement whenever evidence is adduced under s 6(1A) or s 6(2).
- [x] Preserve the s 6(1) route exclusion.
- [x] Add a negative regression for inconsistent consideration facts.
- [x] Exact-head full CI acceptance, including executable model inventory.

Code commit `bff81d33b4b6c6bf1bdac0e3d46f1ecc03d91842`; exact-head CI [52372796957](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52372796957) passed. Source: `source/dva-section6-evidence-consideration-continuity-2026-12-28.md`.


## DVA section 6(5) service recipient identity — verification pending

- [x] Bind respondent service recipient to the respondent identity.
- [x] Bind complainant copy/warrant recipient to the complainant identity.
- [x] Bind s 6(7) respondent to the s 6(5) service respondent.
- [x] Add negative substituted respondent-recipient regression.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52373350579](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52373350579) and [52373415213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52373415213) caught theorem projection/fixture omissions, corrected in code head `c2dd370c91867f61fdeb912b54b5c92a26d659d0`; exact-head CI [52373712091](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52373712091) passed all gates, including executable model inventory. Source: `source/dva-section6-5-service-recipient-identity-2026-12-28.md`.


## DVA section 6(5) service actor qualification — verification pending

- [x] Require DVA s 1 qualification and matching identity for clerk service.
- [x] Require court identification for peace-officer service.
- [x] Keep sheriff qualification opaque.
- [x] Add positive and negative actor qualification regressions.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52374532504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374532504) found missing actor-predicate unfolding in lifecycle fixtures, corrected in `8dc14dcf3c46fbb6e2d049a0bc1cb5288aa70fe7`; sheriff route regression added in `951f7decce546fdf46673ccd6ea2e616ebef24be`; exact-head full CI [52374837706](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374837706) and [52374897029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374897029) passed all gates, including executable model inventory. Source: `source/dva-section6-5-service-recipient-identity-2026-12-28.md`.


## DVA section 6(2A)(a) same interim-order identity — verification pending

- [x] Compose the s 6(2A)(a) no-show duty with the s 5(9) duration model and its s 5(6)/s 5(2) dependencies.
- [x] Bind the extended interim order to the same order identity.
- [x] Bind complainant and respondent to the underlying s 5 application identities.
- [x] Bind the no-show in-force condition to the established interim-order state.
- [x] Preserve both absence routes and route-specific respondent notification.
- [x] Add positive and negative order/party identity regressions.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Code commit `3bde826c475452bcbd02d67750ab5f19792b4f3a`. Source: `source/dva-section6-2a-interim-order-extension-identity-link-2026-12-28.md`.


## DVA section 6(2B) no-interim disposition party continuity — verification pending

- [x] Preserve the s 5(4) no-interim return-date track and prior-evidence consideration.
- [x] Preserve the new oral-evidence date and discharge alternatives.
- [x] Require both-party notice only on the new-date route.
- [x] Bind complainant/respondent identities to the same DVA section 1 application/evidence parties.
- [x] Add positive new-date/discharge and negative party-identity regressions.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Code commit `53d4820f187bd671c98db5e3212957fe3370737c`. Source: `source/dva-section6-2b-no-interim-disposition-party-link-2026-12-28.md`.


## DVA section 6(2A)(b) extended-date discharge continuity — verification pending

- [x] Compose discharge with the s 6(2A)(a) same-order extension lifecycle.
- [x] Bind the discharged order to the same extended interim order.
- [x] Bind the absent complainant to the same s 5 application complainant.
- [x] Preserve discretionary discharge; no automatic discharge.
- [x] Add positive and negative order/complainant regressions.
- [x] Exact-head full CI acceptance.

Initial code head `bf321ea1418c0ee44d31163d2dde3b593493e7c5` had identity theorem projection errors; corrected in `d42df4a392aa113498a682c625d9f05ccc598aea`. Exact-head full CI [52388783825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52388783825) passed at code head `25cf59aa59a1a1abdd75cbded9230ee87485b6ed`. Source: `source/dva-section6-2a-b-extended-date-discharge-identity-link-2026-12-28.md`.


## DVA ss 6(2A)(a) and 6(2B)(b) clerk notification actor — verification pending

- [x] Bind s 6(2A) notification actor to a DVA-defined clerk and same identity.
- [x] Bind s 6(2B) new-date notification actor conditionally to a DVA-defined clerk.
- [x] Preserve no-notification discharge alternative under s 6(2B).
- [x] Add positive/negative actor identity and discharge boundary regressions.
- [ ] Exact-head full CI acceptance, including executable model inventory.

Initial CI [52389193754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52389193754) caught two identity-theorem projection issues, corrected in `b63520729912bd47cab48da6b2b5f234caf28e73`; exact-head full CI pending. Source: `source/dva-section6-2a-2b-clerk-notification-actor-link-2026-12-28.md`.


## DVA s 6(2A)/(2B) notification recipient identity — verification pending

- [x] Bind s 6(2A) complainant notice to the same complainant.
- [x] Bind s 6(2A) respondent notice to the same respondent on the both-absent route only.
- [x] Bind s 6(2B) new-date notice recipients to the same application parties.
- [x] Preserve s 6(2B) discharge without notice.
- [x] Add negative wrong-recipient regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Code commit `ca6d7d34a86bd6b91144c9b4a1c39e923fd40bfa`; exact-head full CI [52389757040](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52389757040) passed. Source: `source/dva-section6-2a-2b-clerk-notification-actor-link-2026-12-28.md`.


## DVA section 1 member of SAPS — s 8(4)–(6) consumer link — verification pending

- [x] Bind s 8(4)(a) handover member identity to the DVA section 1 member qualification.
- [x] Preserve same member through s 8(5) harm assessment, conditional notice and s 8(6) charge-rights explanation.
- [x] Keep external Police Service Act membership criteria opaque.
- [x] Add positive, negative and no-handover boundary regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Initial proof refinement exposed a reversed member-identity equality composition; corrected in code head `566be0b4fc9f3c4b9ff7666cbefdd85b75d95b64`. Exact-head full CI [52390481418](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52390481418) passed. Source: `source/dva-section1-member-of-saps-section8-consumer-link-2026-12-28.md`.


## DVA section 1 health care personnel — s 18B(3) consumer — verification pending

- [x] Compose s 18B(3) with the DVA seven-route functionary definition.
- [x] Preserve the health-care-personnel route's two cumulative DVA conditions.
- [x] Keep the "any other person" route distinct.
- [x] Add positive/negative identity, designation and other-person regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Module `DVAActOnly/Section18BFunctionaryConsumer.lean`; core integration commit `036a23716a77fffe0fde71052b9110b6ee230935`; corrected code head `ab23ce623cb2e7d337cea65fc04bb59cd3ce9ac1`; exact-head full CI [52391120854](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52391120854) passed. Source: `source/dva-section1-health-care-personnel-section18b-consumer-link-2026-12-28.md`.


## DVA section 1 Director-General — s 18A/s 19A consumer link — verification pending

- [x] Bind the s 19A s 18A-directive failure-report authority to the DVA-defined office.
- [x] Compose the s 19A failure-report route with the s 18A directive-event model.
- [x] Keep s 18B's separately named responsible Directors-General distinct.
- [x] Add positive late-submission and negative wrong-authority regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Module `DVAActOnly/Section19ADirectorGeneralConsumer.lean`; core integration `b80c2171d9efebba522c7e46fa155897b5f04e4f`; exact-head full CI [52391706416](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52391706416) passed. Source: `source/dva-section1-director-general-s18a-s19a-consumer-link-2026-12-28.md`.


## DVA ss 1 peace officer/member of SAPS — s 18B(2)(d) consumer — verification pending

- [x] Model SAPS member and peace officer as distinct alternative actor routes.
- [x] Bind each selected actor to its DVA section 1 qualification and same identity.
- [x] Preserve external Police Service Act and Criminal Procedure Act definitions as opaque.
- [x] Add positive both-route and negative identity/qualification regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Module `DVAActOnly/Section18BSceneAssistanceActorLink.lean`; core integration `d1a56544cf12ec6f5044692ebddf13f915ce4f3f`; exact-head full CI [52392132127](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52392132127) passed. Source: `source/dva-section1-peace-officer-saps-s18b-2d-consumer-link-2026-12-28.md`.


## DVA section 1 residence — s 13(1)(a)–(b) consumer link — verification pending

- [x] Link the residence service-location alternative to a qualifying DVA section 1 residence and same place identity.
- [x] Keep business, employment and study service locations independent of residence evidence.
- [x] Link the s 13(1)(b) shared-residence trigger to one qualifying place and same complainant/respondent identities.
- [x] Add positive, missing-evidence, non-residence-location and identity-mismatch regressions.
- [x] Exact-head full CI acceptance, including executable model inventory.

Module `DVAActOnly/Section13ResidenceDefinitionLink.lean`; corrected module head `798491a93c4ba7eac25d64af111d04c553dd63de`; core integration `d86f7226dc30a30a32d9cd4b809f5e29d1b59f6f`; exact-head full CI [52401657254](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52401657254) passed. Source: `source/dva-section1-residence-act-only-section13-consumer-link-2026-12-29.md`.


## DVA section 3A — private-residence entry — accepted

- [x] Model the DVA-defined SAPS member, report, physical-violence element and DVA domestic-violence incident gateway.
- [x] Require qualifying s 1 residence and separate private-residence evidence.
- [x] Bind the information-holder to the same person at the same residence.
- [x] Model warrantless entry, confined purposes, audible demand, notice and the conditional reasonable-force limit.
- [x] Keep the Criminal Procedure Act s 26 proviso opaque.
- [x] Exact-head full CI [52402218045](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402218045) passed, including executable model inventory.

Module `DVAActOnly/Section3APrivateResidenceEntry.lean`; core integration `ca617032949ad4a1625403dfcd19d6b73b7bb728`. Source: `source/dva-section3a-act-only-private-residence-entry-2026-12-29.md`.


## DVA section 1 residence — domestic-relationship sixth route — accepted

- [x] Bind the close-relationship/shared-or-formerly-shared route to a qualifying DVA section 1 residence.
- [x] Bind the same complainant and respondent identities to the residence relation.
- [x] Preserve the other five domestic-relationship routes without a residence requirement.
- [x] Preserve the separate related-person definition without importing shared residence.
- [x] Exact-head full CI [52402274795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402274795) and core integration [52402300853](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402300853) passed.

Module `DVAActOnly/Section1DomesticRelationshipResidenceLink.lean`; core integration `2658b9dc02505836a399df903e39d3cfa84a7658`. Source: `source/dva-section1-residence-domestic-relationship-consumer-link-2026-12-29.md`.


## DVA section 1 residence — s 4A(1), (5)–(6) consumer link — verification pending

- [x] Bind a qualifying DVA complainant and same respondent to one qualifying joint residence.
- [x] Preserve application/window inputs.
- [x] Preserve the two conjunctive s 4A(6) reasonable-grounds requirements and sworn/affirmed/additional-evidence basis.
- [x] Keep notice issuance discretionary and delegated material outside scope.
- [x] Exact-head full CI acceptance, including executable model inventory.
- [x] Full section 4A Act-only lifecycle formalisation completed 29 December 2026; see `source/section-4a-exact-gazette-collation.md` coverage map.

Module `DVAActOnly/Section4AResidenceDefinitionLink.lean`; core integration `e7200c392a70f6792e27c4b82d6535a619ec1b04`; exact-head full CI [52402835079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402835079) passed. Source: `source/dva-section1-residence-act-only-section4a-consumer-link-2026-12-29.md`.


## A5 continuation — section 1 typed abuse-definition consumers

- [x] Review damage-to-property typed definition and both statutory mechanisms.
- [x] Verify all four alternative complainant-property nexuses and same complainant/property identity links.
- [x] Verify actual wilful damage and threat routes remain distinct.
- [x] Trace damage-to-property into the Act-only section 1 domestic-violence umbrella.
- [x] Review emotional/verbal/psychological abuse direction and harm requirements.
- [x] Confirm inclusive illustrations are not mandatory gateways.
- [x] Trace emotional-abuse predicate into the Act-only section 1 domestic-violence umbrella.
- [ ] Continue source-first review of remaining definition classes and all operative DVA consumers.
- [ ] Complete exhaustive A5 text-hit, version and effective-interval reconciliation.

Audit record: `source/a5-act-only-definition-consumer-audit-2026-12-28.md`. The checked definition-to-umbrella links are documented; A5 overall is not closed.


## Current section 4A(1) increment — 29 December 2026

- [x] Distinguish the three s 4A(1) application-window routes in the Act-only model.
- [x] Bind the simultaneous route to the same s 4(1) application identity.
- [x] Preserve the no-interim-order and before-final-order/discharge boundaries.
- [x] Apply the prescribed form/manner condition only to the order-in-force route.
- [x] Retain the DVA s 1 complainant/respondent/joint-residence link.
- [x] Add route projection theorems and negative regressions.
- [ ] Obtain exact-head full CI for the integrated code and all documentation commits.
- [x] Complete the remaining s 4A lifecycle.
- [ ] Continue the wider A5 source/version audit.

Source: `source/dva-section4a-1-application-window-routes-2026-12-29.md`.


## Section 4A lifecycle progress — 29 December 2026

- [x] s 4A(1): three application-window routes formalised, integrated and exact-head CI accepted (run 52408473640).
- [x] s 4A(3): optional affidavit packet, same-application identity and affiant-knowledge condition formalised and integrated.
- [x] s 4A(3) exact-head full CI passed (run 52408613171).
- [x] s 4A(5) prompt consideration/additional evidence and record inclusion.
- [x] s 4A(6) notice threshold/discretionary issuance continuity.
- [x] s 4A(7) notice terms, assignment, period/conditions and conditional execution powers.
- [x] s 4A(8) service/confidential annexure.
- [x] s 4A(9)(a) notification and certified-copy lifecycle; reconcile existing (b) capture.
- [x] s 4A(10) execution and same-member continuity.
- [x] s 4A(11) expiry report and submitter/delegation evidence.
- [x] s 4A(12) National Commissioner / Director-General consultation duty.

Sources: `source/dva-section4a-1-application-window-routes-2026-12-29.md`; `source/dva-section4a-3-supporting-affidavits-2026-12-29.md`.


## Section 4A(5)–(6) work — 29 December 2026

- [x] Model mandatory prompt consideration after s 4A(4) submission.
- [x] Preserve discretionary additional evidence and oral/affidavit evidence kinds.
- [x] Require evidence actually considered to form part of the proceedings record.
- [x] Join s 4A(6) issuance threshold to the same considered application and court.
- [x] Preserve conjunctive reasonable-grounds findings and discretionary issuance.
- [x] Exact-head full CI passed for s 4A(5)–(6) integration (run 52409343741).

Source records: `source/dva-section4a-5-court-consideration-2026-12-29.md`; `source/dva-section4a-5-6-consideration-issuance-continuity-2026-12-29.md`.


### Section 4A(5) verification repair

- [x] Replace incorrect nested-conjunction projections with explicit Lean constructor decomposition.
- [x] Remove unused compliance argument from the optional-evidence theorem and align the core inventory.
- [x] Corrected exact-head full CI passed (run 52409343741); the bridge and core inventory were included.


### Section 4A(5)–(6) bridge verification correction

- [x] Correct the mismatch regression to use the supplied inequality against the lifecycle equality.
- [x] Remove unused assumptions from the regression fixtures.
- [ ] Confirm exact-head full CI for corrected code head `d1a056edbafd89a62e28a5fe9fae227c67cb7c51`.


## Section 4A(7) — 29 December 2026

- [x] Distinguish the three selectable monitoring action classes.
- [x] Bind notice, complainant, respondent, joint residence and assigned member identities.
- [x] Bind station commander to the station servicing the complainant's residence area.
- [x] Require a DVA-qualified SAPS member under the station command and specified notice period/conditions.
- [x] Make entry conditional on prevention and force conditional on resistance/reasonable necessity.
- [x] Exact-head full CI passed for s 4A(7) (run 52410339226).
- [ ] Continue s 4A(8) service/confidential Annexure and s 4A(9) notification/capture reconciliation.

Source: `source/dva-section4a-7-monitoring-directions-2026-12-29.md`.


## Section 4A(8) — 29 December 2026

- [x] Require service of the same notice on the station commander and respondent.
- [x] Bind each recipient and distinct service event to the same notice.
- [x] Preserve prescribed manner as an opaque DVA condition.
- [x] Prohibit disclosure of an attached Annexure to the respondent.
- [x] Require an Annexure when electronic-contact direction is selected.
- [x] Exact-head full CI passed for s 4A(7)–(8) integration (run 52410339226).

Source: `source/dva-section4a-8-notice-service-2026-12-29.md`.


## Section 4A(10) — 29 December 2026

- [x] Restrict execution scope to s 4A(7)(b) and (c), excluding paragraph (a).
- [x] Bind execution to the same notice and assigned member.
- [x] Require prescribed manner when execution occurs.
- [x] Exact-head full CI passed for s 4A(7)–(8) and s 4A(10) (run 52410339226).

Source: `source/dva-section4a-10-execution-2026-12-29.md`.


### Section 4A(10) proof repair

- [x] Correct action-kind projection to select the visit/entry predicate.
- [x] Correct prescribed-manner projection to apply the execution implication.
- [ ] Confirm corrected exact-head full CI for `0ef21d6494b0c4eef9a4e031c02360f20a34ccab`.


## Section 4A(11) — 29 December 2026

- [x] Bind expiry report to same notice and specified period.
- [x] Require expiry, prescribed information, clerk filing, at-expiry filing and prescribed manner.
- [x] Distinguish station-commander and delegate submitter routes.
- [x] Bind delegate route to the same station commander without inventing a written-authority condition.
- [x] Exact-head full CI passed for s 4A(11) (run 52410493364).

Source: `source/dva-section4a-11-expiry-report-2026-12-29.md`.


## Section 4A(12) — 29 December 2026

- [x] Bind issuer to National Commissioner identity.
- [x] Bind consultation to the DVA s 1 Director-General office.
- [x] Make issuance conditional on instructions being necessary, and purpose-bound to giving effect to s 4A.
- [x] Preserve the express s 18(3) cross-reference and instruction identity continuity.
- [x] Exact-head full CI passed (run 52410819727).

Source: `source/dva-section4a-12-national-instructions-2026-12-29.md`.


## Section 4A lifecycle milestone — 29 December 2026

**The Act-only formalisation of all twelve subsections of DVA s 4A is complete at the current statutory layer.** The complete map is recorded in `source/section-4a-exact-gazette-collation.md` and the subsection-specific source notes. It composes the existing (2), (4) and (9) filing/processing/capture/notification links with the new explicit models for (1), (3), (5)–(8), (10)–(12).

The final s 4A(12) code head `21f66db9aa26bb9edf65544e6cba0ed3e8203389` passed exact-head full CI [52410819727](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410819727): whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. This head included all preceding section 4A code modules and core integrations. The final full documentation-head workflow remains to be checked after this roll-up.

This closes only the bounded Act-only s 4A lifecycle layer. It does not close B5's broader section 4 forms/instrument audit, A5's 52-term section 1 definition-consumer audit, Act-wide source/version reconciliation or independent legal review. Next primary work target: resume A5 from the remaining section 1 typed-abuse definitions and their actual Act-only consumers; keep source/version reconciliation open.


## A5 — economic abuse non-exhaustive route (29 December 2026)

- [x] Preserve the enacted open-ended “includes” wording in the Act-only typed predicate.
- [x] Keep the externally supported residual characterisation explicit; add no invented test.
- [x] Map the open route into the s 1 domestic-violence umbrella with complainant identity.
- [x] Add positive/negative residual-route and identity-mismatch regressions.
- [x] Add a positive s 5(2) interim-order consumer regression.
- [x] Complete direct-symbol search for economic-abuse-specific consumers and document generic s 1/s 4/ss 5–6 consumer pathways.
- [x] Exact-head full CI passed (run 52411522322).
- [ ] Continue A5 for remaining definition classes and complete source/version/effective-interval reconciliation.

Source: `source/dva-section1-economic-abuse-open-includes-act-only-link-2026-12-29.md`.


## A5 — physical abuse non-exhaustive route (29 December 2026)

- [x] Preserve the amended definition's open “includes—” wording in the Act-only predicate.
- [x] Retain the nine enumerated mechanisms and their existing complainant/substance qualifiers.
- [x] Add externally supported residual characterisation without inventing a further test.
- [x] Integrate with section 1 umbrella and same-complainant identity.
- [x] Add positive/negative umbrella regressions and s 5(2) operative-consumer regression.
- [x] Exact-head full CI passed (run 52412128373).
- [ ] Continue A5 for remaining definition classes and complete source/version/effective-interval reconciliation.

Source: `source/dva-section1-physical-abuse-open-includes-act-only-link-2026-12-29.md`.


## A5 — sexual abuse operative consumer (29 December 2026)

- [x] Preserve the four alternative s 1 sexual-abuse effects.
- [x] Keep the external Sexual Offences Act classification outside the DVA qualification predicate.
- [x] Confirm umbrella form and same-complainant identity linkage.
- [x] Exercise the sexual-abuse route through the s 5(2) interim-order prima-facie evidence gateway.
- [x] Add negative complainant-identity mismatch regression.
- [x] Exact-head full CI passed (run 52413037723).

Source: `source/dva-section1-sexual-abuse-operative-consumer-2026-12-29.md`.


## A5 — related-person abuse and child exposure (29 December 2026)

- [x] Related-person abuse: four routes, shared harm condition, actor/respondent and same complainant/related-person identities audited.
- [x] Confirm related-person routes are family, household or court-assessed close relationship; no shared-residence requirement.
- [x] Add s 5(2) interim-order regression for related-person abuse.
- [x] Exact-head full CI passed (run 52412743964).
- [x] Child exposure: three alternative modes, under-18 DVA child, intentional causation and same underlying event audited.
- [x] Add s 5(2) interim-order regression for child exposure.
- [x] Exact-head full CI passed (run 52412887822).
- [ ] Continue A5 remaining definition classes and complete source/version/effective-interval reconciliation.

Sources: source/dva-section1-related-person-abuse-operative-consumer-2026-12-29.md; source/dva-section1-child-exposure-operative-consumer-2026-12-29.md.


## A5 — spiritual abuse operative consumer (29 December 2026)

- [x] Preserve all three statutory routes and their route-specific conditions.
- [x] Preserve actor/respondent identity binding.
- [x] Confirm umbrella form and complainant identity linkage.
- [x] Exercise the constitutional-freedom route through the s 5(2) gateway.
- [x] Add negative actor/respondent identity mismatch regression.
- [x] Exact-head full CI passed (run 52413345269).

Source: `source/dva-section1-spiritual-abuse-operative-consumer-2026-12-29.md`.


## A5 — sexual abuse operative consumer (29 December 2026)

- [x] Preserve the four alternative DVA effects.
- [x] Keep external sexual-offence classification independent of DVA qualification.
- [x] Confirm section 1 umbrella and complainant identity continuity.
- [x] Add positive s 5(2) and negative complainant-mismatch regressions.
- [x] Exact-head full CI passed (run 52413037723).
- [ ] Continue remaining A5 definition classes and source/version/effective-interval reconciliation.

Source: source/dva-section1-sexual-abuse-operative-consumer-2026-12-29.md.


## A5 — elder abuse operative consumer (29 December 2026)

- [x] Preserve Older Persons Act s 30(2) as an opaque external qualification.
- [x] Require the DVA domestic relationship for the same complainant/respondent.
- [x] Bind the older person to the complainant and actor to respondent.
- [x] Exercise elder abuse through the s 5(2) interim-order gateway.
- [x] Add negative older-person identity mismatch regression.
- [x] Exact-head full CI passed (run 52413570128).

Source: `source/dva-section1-elder-abuse-operative-consumer-2026-12-29.md`.


## A5 — intimidation operative consumer (29 December 2026)

- [x] Preserve four statutory paragraphs and eight concrete routes.
- [x] Preserve common compulsion intent and lawful-right conditions across all routes.
- [x] Preserve electronic conveyance, induced fear and received-threat distinctions for paragraph (d).
- [x] Exercise violence against another person through the s 5(2) gateway.
- [x] Add negative lawful-right regression.
- [x] Exact-head full CI passed (run 52413740491).

Source: `source/dva-section1-intimidation-operative-consumer-2026-12-29.md`.


## A5 — harassment operative consumer (29 December 2026)

- [x] Preserve nine statutory paragraphs and ten operational mechanisms.
- [x] Preserve paragraph-specific target, communication, consent, permission, property and disclosure-effect conditions.
- [x] Retain both paragraph (a) relative-clause scope readings as unresolved.
- [x] Exercise non-consensual monitoring/tracking through the s 5(2) gateway.
- [x] Exact-head full CI passed (run 52413972369).

Source: `source/dva-section1-harassment-operative-consumer-2026-12-29.md`.


## A5 — residual domestic-violence conduct operative consumer (29 December 2026)

- [x] Preserve the six paragraph (j) behaviour natures.
- [x] Require behaviour towards the complainant and other than forms (a)–(i).
- [x] Preserve actual harm OR reasonable belief as the residual-only disjunction.
- [x] Exercise actual-harm route through the s 5(2) gateway.
- [x] Add negative regression for absence of both harm alternatives.
- [x] Exact-head full CI passed (run 52414163268).

Source: `source/dva-section1-residual-conduct-operative-consumer-2026-12-29.md`.


## A5 — unauthorised entry operative consumer (29 December 2026)

- [x] Preserve residence versus workplace/study alternatives.
- [x] Apply the matching non-sharing condition to the premises kind.
- [x] Require actual entry and absence of complainant consent.
- [x] Exercise permanent-residence route through the s 5(2) gateway.
- [x] Add negative consent regression.
- [x] Exact-head full CI passed (run 52414340253).

Source: `source/dva-section1-unauthorised-entry-operative-consumer-2026-12-29.md`.


## A5 — sexual harassment operative consumer (29 December 2026)

- [x] Preserve four alternative routes and their route-specific requirements.
- [x] Bind actor to respondent and target to complainant.
- [x] Join paragraph (b) electronic disclosure to typed DVA electronic-communication evidence and recipient fact.
- [x] Confirm s 7(1)(a) prohibition consumer and existing positive/negative regressions.
- [x] Preserve distinction between s 7(1)(a) direct prohibition and s 7(1)(b) helper route.

Source: `source/dva-section1-sexual-harassment-operative-consumer-2026-12-29.md`.


## A5 — coercive behaviour operative consumer (29 December 2026)

- [x] Preserve both compulsion/force alternatives and corresponding lawful-right conditions.
- [x] Exercise the second alternative through s 5(2); the first was already exercised.
- [x] Preserve absence of actor field and leave respondent attribution to the DVA evidence-link layer.
- [x] Correct the earlier source-note overstatement about actor identity.
- [x] Exact-head full CI passed (run 52414736266).

Source: `source/dva-section1-coercive-behaviour-operative-consumer-2026-12-29.md`.


## A5 — controlling behaviour operative consumer (29 December 2026)

- [x] Preserve dependence OR subservience as the opening gateway.
- [x] Keep four illustrations non-exhaustive and non-mandatory.
- [x] Exercise subservience through s 5(2) without an illustration; dependence was already covered.
- [ ] Confirm exact-head full CI (run 52414736266).

Source: `source/dva-section1-controlling-behaviour-operative-consumer-2026-12-29.md`.


## A5 — additional operative consumer regressions (29 December 2026)

- [x] Damage-to-property threat route through s 5(2), with vested-interest property nexus (CI 52414033278).
- [x] Related-person abuse through s 5(2), with same related person and common harm condition (CI 52412743964).
- [x] Child exposure through s 5(2), with DVA child, intentional causation and same underlying event (CI 52412887822).
- [x] Emotional abuse through s 5(2), without requiring an illustrative example (CI 52414710271).
- [x] Confirm previously queued sexual, spiritual, elder, intimidation, harassment, residual, unauthorised-entry, coercive and controlling increments all passed full CI (runs 52413037723, 52413345269, 52413570128, 52413740491, 52413972369, 52414163268, 52414340253 and 52414736266).
- [ ] Continue remaining section 1 definitions and source/version/effective-interval reconciliation.



## A5 — weapon definition and direct consumers (29 December 2026)

- [x] Preserve six paragraph (a) Firearms Control Act categories as opaque DVA cross-reference.
- [x] Preserve paragraph (b) other-object likelihood: grievous bodily harm OR dangerous wound, excluding paragraph (a).
- [x] Trace s 7(2) surrender term and same weapon/s 9 identity link.
- [x] Trace s 9 seizure/custody/marking weapon identity chain.
- [x] Trace s 18 weapon-threat aggravator and optional evidence qualification without inventing a separate threat-item ID.
- [x] Trace s 9(3)(b)(i) Minister value reference and same seized-weapon identity.
- [x] Exact-head full CI passed (run 52414710271).

Source: source/dva-section1-weapon-operative-consumer-2026-12-29.md.


## A5 — disability definition and direct consumers (29 December 2026)

- [x] Preserve six impairment classes.
- [x] Preserve moderate OR severe limitation.
- [x] Preserve function OR daily-activity limitation and causation by impairment.
- [x] Trace s 1 protected-person/care-giver consumer.
- [x] Trace s 2A functionary reporting consumer.
- [x] Trace s 7(4) emergency-maintenance beneficiary consumer.
- [x] Confirm positive/negative regressions and same-recipient identity in all three.
- [x] Exact-head full CI passed (run 52414710271).

Source: source/dva-section1-disability-operative-consumer-2026-12-29.md.


## A5 — disability predicate and consumer correction (29 December 2026)

- [x] Require moderate OR severe limitation (reject mild).
- [x] Require functional/daily-activity limitation.
- [x] Require explicit impairment-to-limitation causation.
- [x] Preserve all six DVA impairment domains as alternatives.
- [x] Update care-giver, s 2A and s 7(4) DVA-only consumer fixtures.
- [x] Add s 19(1)(c) disability candidate-recipient link with same-recipient identity.
- [x] Strengthen s 19 child recipient identity link.
- [x] Predicate/consumer CI passed (run 52415929348); s 19 identity-link CI passed (run 52416381138).
- [x] Theorem-name precision CI passed (run 52416569442).

Source: `source/dva-section1-disability-act-only-consumer-2026-12-29.md`.


## A5 — court definition bounded consumer closure (29 December 2026)

- [x] Preserve original Act 116/1998, Act 31/2008 and Act 14/2021 text states.
- [x] Reconcile operative court consumers in ss 4, 4A, 5, 5A, 5B, 5C, 6–13 and 15.
- [x] Classify s 16, s 18A and Schedule literal hits as external title/clerk/amended-Act scope, not DVA court consumers.
- [x] Confirm helper-module compositions and same-court identity links.
- [x] Bounded full CI passed (run 51825814800).
- [ ] Verify later authoritative current consolidation under A1/B1; the 3 April 2024 comparison snapshot is not certified as a complete current consolidation.

Source: `source/section-1-court-definition-consumer-closure-2026-12-25.md`.


## A5 — protection-order definition and consumers (29 December 2026)

- [x] Distinguish s 5 interim from s 6 final order sources.
- [x] Include s 5 interim orders in general context.
- [x] Exclude s 5 interim orders when the term is used in s 6.
- [x] Bind s 8(1) warrant authorisation to the same issued order identity.
- [x] Bind s 6(5) final-order service to the same final s 6 order identity.
- [ ] Confirm exact-head full CI executable inventory for `57ff1569e67686396c5308ec471d36a40b525157` (run 52417886500; Lean build passed, inventory running).

Source: `source/dva-section1-protection-order-act-only-consumer-2026-12-29.md`.


## A5 — protection-order consumer CI repair (29 December 2026)

- [x] Correct section 8 regression to unfold the Act-only protection-order predicate.
- [x] Correct section 6(5) service regression to unfold the s 6 definition link and predicate.
- [ ] Confirm exact-head full CI for repaired main head; do not accept until model inventory passes.

Source: `source/dva-section1-protection-order-act-only-consumer-2026-12-29.md`.


### Protection-order link propagation — 29 December 2026

- [x] Propagate the s 6 final-order definition link into the s 6(5)–(7) capture/effect lifecycle fixture.
- [x] Propagate the general-context definition facts into the s 8 breach/warrant lifecycle fixture.
- [ ] Confirm exact-head full CI and executable inventory after propagation.

Source: `source/dva-section1-protection-order-act-only-consumer-2026-12-29.md`.


## A5 — protection-order definition and consumers (29 December 2026)

- [x] Distinguish interim s 5 and final s 6 order sources.
- [x] Include interim orders in general context; exclude them in s 6 context.
- [x] Bind s 8(1) warrant authorisation to the same issued order identity.
- [x] Bind s 6(5) service to the same final s 6 order identity.
- [x] Propagate the definition link through s 6(5)–(7) service, forwarding, capture and effect.
- [x] Exact-head full CI passed (run 52419132602).

Source: `source/dva-section1-protection-order-act-only-consumer-2026-12-29.md`.


### A5 network host identity proof repair

- [x] Correct host-route projection theorem to decompose the provider-use branch explicitly.
- [ ] Confirm exact-head full CI for `b3399a12daf463154a80aa522550f023877aa292`.


## A5 — electronic communications network consumer identity audit — ACCEPTED (29 December 2026)

- [x] Audit all direct Act-only consumers: disclosure storage/link, harassment communication evidence, s 5B(6)(a)/s 5B(12) host.
- [x] Bind host provider identity and hosting service identity to the removal-order target provider/service.
- [x] Preserve host/disclosure provider distinction and singular/plural network wording distinction.
- [x] Positive and negative host identity regressions passed.
- [x] Exact-head full CI passed (run 52419802794).

Source: `source/section-1-electronic-disclosure-section-5b-infrastructure-link-2026-12-25.md`.


## A5 — emergency monetary relief same-party identity hardening (29 December 2026)

- [x] Bind maintenance protected-person evidence to the same beneficiary identity.
- [x] Reject beneficiary evidence identity substitution.
- [x] Bind s 7(4) financial-needs complainant identity to the order complainant.
- [x] Bind s 7(4) financial-needs respondent identity to the order respondent.
- [x] Reject substituted party identity in the financial-needs consideration.
- [ ] Confirm exact-head full CI for `7c967bd9dc0d9c77f1ecdd0a24625ea548da81f7`.

Sources: `source/dva-section1-emergency-monetary-relief-2026-12-28.md`; `source/dva-section7-4-emergency-monetary-relief-2026-12-28.md`.


## A5 — emergency monetary relief same-party identity audit — ACCEPTED (29 December 2026)

- [x] Bind maintenance protected-person evidence to the same beneficiary identity.
- [x] Reject beneficiary evidence identity substitution.
- [x] Bind s 7(4) financial-needs complainant identity to the order complainant.
- [x] Bind s 7(4) financial-needs respondent identity to the order respondent.
- [x] Reject substituted party identity in the financial-needs consideration.
- [x] Exact-head full CI passed (run 52420449603).

Sources: `source/dva-section1-emergency-monetary-relief-2026-12-28.md`; `source/dva-section7-4-emergency-monetary-relief-2026-12-28.md`.


## A5 — related-person definition consumer audit — ACCEPTED (29 December 2026)

- [x] Search the current DVA text for all operative related-person occurrences.
- [x] Reconcile all direct Act-only consumer modules.
- [x] Bind each related-person record to the same complainant and target/subject identity.
- [x] Preserve distinct risk/prior-harm and threat/best-interests subjects where the DVA does not require one person.
- [x] Preserve complainant as sexual-harassment target when related-person characteristics are the subject of the content.
- [x] Confirm no additional operative uses in ss 3, 11 or 17.
- [x] Exact-head full CI passed (run 52420449603).

Source: `source/dva-section1-related-person-act-only-consumer-audit-2026-12-29.md`. U-083 and A5 source/version/effective-interval reconciliation remain open.


## A5 — respondent definition / section 4(2)(b) consumer (29 December 2026)

- [x] Bind the respondent in the s 4(2)(b) conditional criminal-complaint information duty to the DVA section 1 respondent predicate.
- [x] Bind respondent and complainant identities to the same s 4(2) record.
- [x] Preserve complainant versus s 4(3) applicant as distinct information recipients.
- [x] Cover criminal-offence trigger true and false branches.
- [x] Reject respondent identity substitution.
- [ ] Confirm exact-head full CI for `5dc1dfbfeb700e452549e9ebe31a360f0fce8b3f`.

Source: `source/dva-section4-2-respondent-criminal-complaint-link-2026-12-29.md`.


### Section 4(2) respondent-link child-in-care identity refinement

- [x] Separate actual complainant identity from primary complainant relationship anchor.
- [x] Bind respondent relationship evidence to primary complainant identity.
- [x] Bind both recipient branches to DVA complainant evidence without treating the s 4(3) applicant as complainant.
- [x] Add child-in-care regression with distinct child, primary complainant and respondent identities.
- [ ] Confirm exact-head full CI (run 52422532397).


### Section 4(2) identity-refined proof follow-through

- [x] Import the primary-person identity function from the respondent/complainant bridge.
- [x] Correct proof tuple arities and equality orientations.
- [x] Unfold the primary-person identity in the s 4(3) applicant regression.
- [ ] Confirm exact-head full CI (run 52423017228).


### Section 4(2) child-in-care applicant regression — 29 December 2026

- [x] Unfold DVA complainant qualification and direct complainant qualification.
- [x] Unfold actual complainant identity and primary complainant identity separately.
- [x] Unfold child-in-care, underlying complainant and domestic-violence evidence fixtures.
- [ ] Confirm exact-head full CI (run 52425941635).


## Section 4(4) representative child application — 29 December 2026

- [x] Preserve separate child-personal and representative application routes.
- [x] Bind personal application to the child's identity.
- [x] Require an explicit “acting on behalf of child” fact for representative applications.
- [x] Add negative regression for representative application without that fact.
- [x] Expose the requirement through the Act-only core.
- [x] Exact-head full CI passed (run 52426396908).

Source: `source/dva-section4-4-representative-child-application-2026-12-29.md`.


### Section 4(4) same-child identity strengthening

- [x] Replace generic representative-action flag with an identity-bearing child reference.
- [x] Require representative application child identity to equal the same application child identity.
- [x] Reject a mismatched child identity.
- [x] Expose same-child equality through the Act-only core.
- [ ] Confirm exact-head full CI.


### Section 4(4) fixture repair

- [x] Add the new child-reference field to the remaining personal-applicant negative fixture.
- [ ] Confirm exact-head full CI for `8e1dd01b36cc850a2aaa75b251a1a27ab8a8eef6`.


## Section 4 lifecycle — current audit continuation (29 December 2026)

- [x] Source-first audit identified the missing join between the s 4(2) subsection 3 recipient and the actual s 4(3) applicant.
- [x] Implemented the identity-bearing composite and positive/negative regressions in `DVAActOnly/Section4Applications.lean`.
- [ ] Confirm exact-head full CI for implementation commit `629c2794575f816daa9a46db096fbf51f70cc851`; do not mark accepted before all gates and executable inventory pass.
- [ ] Continue s 4 lifecycle cross-stage audit: ensure representative/direct/child application identity is carried consistently into the applicable lodgement, capture and submission route; keep the s 4(5) out-of-hours consideration gateway distinct from ordinary eligibility; reconcile clerk information and capture actor identities where the statute requires continuity.
- [ ] Reconcile all s 4 models against the exact substituted Gazette wording and the effective interval; retain opaque prescribed-form/manner and external-law boundaries.


## Section 4 representative application lifecycle — 29 December 2026

- [x] Add a representative s 4(3) → s 4(1)(b) lodgement/jurisdiction composite with positive and negative regressions.
- [ ] Confirm exact-head full CI for `eff11e5fc09a0925834e57cdfbd315dd9ee89f79`.
- [ ] Connect representative s 4(1)(b) lodgement to s 4(7)(a) repository capture and s 4(7)(b) immediate clerk submission; preserve the same application, clerk, court and affidavit identities.
- [ ] Verify the direct and representative routes remain distinct, and that the s 4(4) child route is not accidentally forced through s 4(3) applicant/consent restrictions.


- [ ] Re-run and confirm exact-head CI after the section 4(2) projection repair at `34baef52d9224702835749b8dc4194416a7bfd07`; prior run [52429853214](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52429853214) failed executable inventory on this projection.


- [ ] Confirm full Lean build and executable inventory after the representative-lodgement fixture-order correction at `6ad6b8abb85a3cd0bda1077d3d2f045bb2c0cae2`; run [52429985344](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52429985344) failed on fixture declaration order and the s 4(2) projection.


- [x] Add representative s 4(3) → s 4(1)(b) → s 4(7)(a) repository capture → s 4(7)(b) immediate clerk submission composite, with positive and application-identity negative regressions.
- [ ] Confirm exact-head CI for representative lifecycle commit `571673c4ccc5fe50a9ed4d99b69483aff3da5a85`.
- [ ] Continue cross-stage audit of s 4(2), independent s 4(4) child applications and s 4(5) out-of-hours consideration; do not conflate their applicant routes.


- [ ] Confirm exact-head CI for `9224f32942f6d909c8437867589558ce32a0e764` after the second s 4(2) theorem projection correction; prior run [52430184798](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430184798) failed executable inventory on that projection.


## Section 4 representative route — verification roll-up (29 December 2026)

- [x] s 4(2) representative recipient is the actual s 4(3) applicant; same complainant/primary identity regressions.
- [x] s 4(3) representative application → s 4(1)(b) lodgement and s 12 jurisdiction.
- [x] s 4(7)(a) representative application/affidavit/prescribed-information capture.
- [x] s 4(7)(b) same clerk/application/court immediate submission.
- [x] Exact-head full CI [52430415731](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430415731) passed at `9224f32942f6d909c8437867589558ce32a0e764`.
- [ ] Verify subsequent submission-vs-capture affidavit inventory equality and missing-affidavit negative regression at `7f0d9cf04220413c68688e93ed6625182771618f`.
- [ ] Continue s 4 jurisdiction-party identity audit, s 4(4) independent child route boundaries and s 4(5) court-consideration identity/timing audit.


## Section 4 / s 12 jurisdiction identity audit — 29 December 2026

- [x] Add explicit selected-basis → complainant/respondent identity mapping; keep cause-of-action independent.
- [x] Add direct-route positive/wrong-party regressions and representative-route wrong-party regression.
- [ ] Confirm exact-head full CI for jurisdiction identity commits `ca48fef6cb7bca9ed7ca2c1cadc94a1cc86e6a91`, `1846b4f69fdd7ee8d0457f3bd9a85812f35a993e`, `ba94f87de5887d32e2295293bd1c3a22f0ad90a6`.
- [ ] Audit the remaining s 12 connection bases and ensure every route's party mapping is exercised, including respondent alternatives and the cause-of-action alternative.


- [x] Verify representative s 4(7)(b) submission affidavit inventory equals the same application's captured supporting-affidavit inventory; missing-affidavit negative regression; exact-head full CI [52430573080](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52430573080) passed at `7f0d9cf04220413c68688e93ed6625182771618f`.


## Section 4(5) identity and discretion — 29 December 2026

- [x] Bind consideration to the same application, court and DVA complainant identity.
- [x] Add positive and negative identity regressions.
- [ ] Confirm exact-head full CI for `639c2e1164c9b152b09499938627bad198c13f05`.
- [ ] Continue s 4(5) timing/trigger boundary audit and ensure s 4(4) child applications are not silently swept into the s 4(1) reference.


- [x] Compose s 4(5) out-of-hours consideration with the same direct s 4(1)(b) lodged application, court and complainant identity.
- [ ] Verify exact-head CI for `45c531d42b6963ec06d7f21ea4046b17ade14e6e` and the selected-basis jurisdiction identity regressions.


- [ ] Confirm exact-head CI after the jurisdiction identity fixture and s 4(5) court/projection corrections: `35fd6b55c394822b5f322bf9e8d156eacb108aed`.


- [x] Add direct-route capture/submission parity with same clerk/application/court and exact captured/submitted affidavit inventory equality.
- [ ] Verify exact-head CI for direct-route parity and the preceding jurisdiction identity/s 4(5) consumer corrections.


- [ ] Confirm exact-head CI after the direct capture fixture correction at `8c27c702148b9fceb49741a0110a3f56c62a6424`.


## Section 4 lifecycle identity/jurisdiction chain — accepted 29 December 2026

- [x] s 4(2) actual representative recipient/applicant and complainant identity.
- [x] Direct and representative s 4(1)(b) selected s 12 basis → same complainant/respondent identity; cause-of-action independent.
- [x] Direct and representative s 4(7)(a) repository capture → s 4(7)(b) immediate clerk submission; same application, court, clerk and exact affidavit inventory.
- [x] s 4(5) same direct application/court/complainant identity.
- [x] Exact-head full CI [52431880757](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52431880757) passed at `8c27c702148b9fceb49741a0110a3f56c62a6424`.
- [ ] Continue the independent s 4(4) child-route boundary review and section 4 source/version reconciliation.
- [ ] Resume remaining A5 definition-consumer audit and Act-wide source/version reconciliation.


## A5 sheriff and peace-officer service consumers — 29 December 2026

- [x] Source-first inventory of s 5(3)(a), s 6(5)(a), s 13(1)(a)–(b).
- [x] Bind sheriff routes to DVA sheriff qualification; bind peace-officer routes to DVA peace-officer qualification, retaining court identification only where s 5/s 6 expressly require it.
- [x] Add positive and negative actor qualification regressions in both service modules.
- [ ] Confirm exact-head full CI for `eaa79b96c9b7dc448a18aaa9cff3b2f9791b6109` and `301e42a6ff1b24094f989a901666933ec8ad4994`.


- [ ] Confirm exact-head full CI for the DVA-only sheriff/peace-officer qualification implementation at `dc8d221fa5d14fa05537e2425b3fb6acb621b87a`; the prior external module import was rejected and has been replaced by DVA-only facts/predicates.


- [x] A5 spiritual abuse: source-first three-route audit, s 5(2) positive consumer and actor/respondent negative regression; exact-head full CI [52413345269](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413345269) passed.


- [x] Add same-actor identity mismatch regressions for sheriff and peace-officer routes in ss 5/6 and s 13; add the s 5/s 6 peace-officer court-identification negative.
- [ ] Confirm exact-head CI for the DVA-only sheriff/peace-officer service consumer increment.


- [x] A5 third-party actor: source-first operative consumer inventory, same respondent/complainant attribution, s 1(2)(a) remedy and s 1(2)(b) concurrent s 4 application composition; exact-head CI [52158046272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52158046272) passed. PHA merits remain external; A5 remains open.


- [ ] Confirm exact-head CI after adding sheriff evidence/person identity equality in ss 5/6 and 13: `ad200d973d82ed18a215e77ed519349490437759`.


- [ ] Confirm exact-head CI after propagating the DVA service actor evidence through `Section13ServiceAndFees.lean` and `Section13ResidenceDefinitionLink.lean` at `7b1642382aee5751d32b5270f280d226dc9580e4`.


- [x] Bind s 5/s 6 peace-officer identification to the same directing court; include a different-court negative regression.
- [x] Test both appointed and acting sheriff qualification alternatives.
- [ ] Confirm exact-head CI for the full sheriff/peace-officer service consumer chain, including s 13 residence/shared-residence fixtures.


- [x] A5 peace officer and sheriff: source-first ss 5(3)(a), 6(5)(a)–(b), 13(1)(a)–(b) consumer audit, same-actor identity, same directing court for ss 5/6 peace officer, appointed/acting sheriff alternatives; exact-head CI [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685) passed.


- [x] A5 intimidation: source-use inventory, electronic paragraph (d) modes and s 4/s 5(2)/s 6 umbrella-consumer composition; CI [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723) and downstream build [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685) passed.


- [x] A5 sexual harassment: source-use inventory, typed paragraph (b) electronic-disclosure route, s 5B(6)(a) host/provider/service join, and s 4/s 5(2)/s 6 umbrella consumer composition; CI [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723), [52419802794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52419802794), [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685) passed.


- [x] Add positive/negative route regressions for cohabitation, family relationship and engagement/dating/customary/intimate domestic-relationship routes.
- [ ] Confirm exact-head full CI for `2417655e87c5106047cd85e883b10a42e9ae3ca9`.
- [ ] Resolve U-083 close-relationship “with regard to” interpretation through legal/source review; do not invent cumulative criteria gates.


- [x] Verify six-route domestic-relationship positive/negative regression increment; exact-head full CI [52435092410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52435092410) passed.
- [ ] Resolve U-083 close-relationship criteria interpretation through legal/source review.


- [x] Add s 7(4) same-beneficiary evidence identity and same-complainant/respondent financial-needs identity joins; exact-head full CI [52420449603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52420449603) passed.


- [x] Add s 8(3) same-complainant affidavit-filer identity join and negative substitution regression.
- [ ] Confirm exact-head full CI for `35bef3091bbbf16cdb0d88435f1d8d95748f56e5`.


- [ ] Confirm exact-head CI for the section 8(3) affidavit identity link after moving its negative regression behind the fixture at `2c74289a19a986dfd6d0e41d8d4e2fcd1d031a9a`.


- [x] Verify s 8(3) same-complainant affidavit-filer identity join and negative substitution regression; exact-head full CI [52435855688](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52435855688) passed.


## Stage 1 — three-register source-unit reconciliation (29 December 2026)

- [x] Integrate the 38 nested-register rows previously absent from the locator ledger: 37 s 1 definition parents and s 2(c). Current locator ledger: 720 rows.
- [x] Add seven unnumbered operative nodes to the nested register: s 2 opening clause; s 11(1)(a) proviso; s 12(1) conclusion; s 16 incorporation sentence; two s 17 consequence connectors; s 20 operative sentence. Current nested register: 693 rows.
- [x] Reconcile all 720 locator rows across the nested register and separate Preamble/Schedule register: 720 one-to-one candidate mappings, zero unmatched rows, zero destination collisions.
- [x] Generate 720 unique proposed canonical statutory IDs from normalized statutory paths; the s 6A(3)(i) parent/path inconsistency is corrected.
- [x] Synchronize the 355 previously Unassessed locator entries from their mapped nested-register B1 source/hierarchy dispositions; zero locator rows remain labelled Unassessed.
- [x] Verify and accept all 720 source-path/canonical-ID mappings against the permitted enacted/Gazette source records, with exact instrument and printed locator recorded per row. Proclamation-dependent effective intervals remain unassigned. See `source/whole-act-nested-unit-audit-2026-12-29.md` and `source/b1-locator-to-nested-register-candidate-crosswalk-2026-12-29.md`.
- [ ] Accept/freeze the canonical ID scheme and document controlled migration rules for future source-path corrections.
- [x] Reproduce the 676-row B1–B2 processing counter at category level: 35 component headings + 589 labelled candidates + 52 definition-parent candidates = 676.
- [x] Publish the 693-row B1–B2 output attachment manifest, listing each nested-register ID, its proposed canonical ID where available, all AR attachments, and unattached rows; 458 IDs attach across 93 AR entries, with 19 IDs attached to multiple AR entries. See `source/b1-b2-row-level-attachment-manifest-2026-12-29.md`.
- [x] Reconstruct the historical 676-row B1–B2 generator/input membership row-by-row from the exact 686-row historical register snapshot, with the ten supplemental hierarchy/source-version nodes excluded. See `source/b1-b2-676-row-generator-input-manifest-2026-12-29.md`.
- [x] Add section 17's 18-unit B1 primary-source/hierarchy reconciliation, including both unnumbered consequence connectors and the Act 14 whole-section / Act 15 paragraph-only amendment operations. See `source/b1-primary-source-reconciliation-section-17-2026-12-29.md`.
- [x] Attach the separately registered unnumbered operative sentences for s 14 and s 16 to AR-071 and AR-074, respectively; regenerate the 693-row output manifest (460 attached, 233 unattached, 19 multiply attached, zero unknown). The historical 676-row input remains unchanged because both supplemental nodes were added after that input snapshot.
- [x] Complete declaration-level active-module routing for all 93 ActRule rows against the actual `DVAActOnly` Lake build and `DomesticViolenceActCore`; zero AR rows remain unmapped to active declarations. See `source/b2-active-module-alignment-audit-2026-12-29.md`; exact-head full CI [52503444730](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52503444730) passed at code head `a101fb9734a664b882f759fcc48335264831e80a`.
- [ ] Complete the 693-unit nested source-to-B2 semantic review: link each operative nested unit to the exact active declaration(s), identify every missing statutory element, version operation, exception, actor, trigger, discretion, consequence and consumer; add or disposition positive, negative and boundary proof/test evidence. The 93/93 ActRule module routing result is not this acceptance.
- [ ] Freeze the canonical ID scheme with controlled migration rules after independent review of the accepted source-path mapping.
- [ ] Complete A1/A2 source/version closure, reverse traceability and independent legal review. Stage 1 remains open until all are closed.



## 29 December 2026 — section 4/4A commencement-source reconciliation

- [x] Correct the section 4 and section 4A exact Gazette collation records: preserve enacted text-version lineage; do not assign effective intervals where Act 116 s 22 / Act 14/2021 s 28(1) requires an excluded proclamation.
- [x] Correct the focused DVA-only section 4/4A source and consumer notes to the same unresolved-interval disposition.
- [x] Verify exact source-correction head `5f7e8d07a36a497f4221eaf6f931b6ee5d038708`; full CI [52569757735](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52569757735) passed all gates.
- [ ] Complete the entire Stage 1 nested-unit semantic/source/version and reverse-traceability audit. The section 4 stage is not accepted by this documentation correction.


## 29 December 2026 — s 4(6) attachment and regression correction

The previously unattached s 4(6) node `DVA:s-4:L794:6` is now attached to AR-017 (s 4(5)–(6)). Four executable examples cover optionality, knowledgeable deponent, no-knowledge rejection and wrong-application rejection. Output counts: 461 attached, 232 unattached, 19 multiply attached, zero unknown across 693 nodes. Exact-head full CI [52571015881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52571015881) passed at `ae9ec0b1142c8998bfa9de7ad83f075e199a28cb`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Stage 1 remains open.


## 29 December 2026 — latest Stage 1 attachment and Section 5B updates

The 18 additional previously unattached operative nodes are attached to their active AR rows as itemised in `source/b1-b2-unattached-operative-node-closure-2026-12-29.md`. The current 693-node output relation has 483 attached, 210 unattached, 22 multiply attached and zero unknown IDs. The 210 remaining nodes are exactly 184 section 1 definition nodes and 26 component roots. The historical 676-row input membership is unchanged; 481 input IDs are attached and 195 are not attached to the 93 AR anchors. The 18-node attachment closure passed [52576276029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576276029). The s 5B(5)(a) affidavit-object identity refinement passed exact-head full CI [52576567647](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576567647). The s 5B(12) host definition is attached to AR-033 for s 5B(6)(a), verified by [52575243148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52575243148). The remaining typed host/disclosure consumers and full Stage 1 semantic/version/reverse-traceability audit remain open.


## 29 December 2026 — Section 5B typed host/disclosure consumers

Section 5B(1)(b)(v) and s 5B(3)(b)(ii)(cc) now have typed DVA-only host/disclosure consumer links in `DVAActOnly.Section5BHostDisclosureConsumers`. The first binds candidate host/disclosure clues to the same communication and provider/service, with the DVA s 5B(12) definition on the host route and no invented equality with the directed provider. The second binds the served provider's own service, affidavit assertions and same communication, preserving the no-host OR no-disclosure cancellation ground. Non-use remains an applicant assertion, not a court finding. Exact-head full CI [52580603178](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52580603178) passed at `e58bbae130a2c878d98d61b06efde30a9238b8fb`.

This closes the two named consumer links only. Full s 5B nested-unit semantic/source-version review and the whole-Act Stage 1 audit remain outstanding.


## 29 December 2026 — component-root disposition

The 26 unattached component roots are explicitly classified as structural headings/container roots with no independent operative proposition; their child units remain separately represented. The remaining 184 unattached nodes are all section 1 definition units for A5 consumer closure. The raw 693-node relation remains 483 attached / 210 unattached / 22 multiply attached / zero unknown. Disposition ledger: `source/b1-b2-unattached-component-root-disposition-2026-12-29.md`. The 26 root dispositions passed source-register/manifest cross-check. Continue with the 184 section 1 definition units and their actual consumers; do not force component headings into ActRule rows.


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


## 29 December 2026 — AR-051 routing discrepancy corrected

The B2 active-module alignment row for AR-051 (s 7(1)(c), (3)–(4)) previously omitted `DVAActOnly.Section7SharedResidenceHousingPayments`, despite that module carrying the s 7(1)(c) shared-residence prohibition and s 7(3) rent/mortgage obligation. The crosswalk and active-module audit now distinguish those predicates from s 7(4) emergency monetary relief, which remains in `DVAActOnly.Section7EmergencyMonetaryRelief`. Crosswalk commit `21131b93b77d8af1c3e7238c244ff9600b9a430c`; audit commit `53a02b638094a9cdd3675a936f7af789657e08a6`; progress entry in `docs/COMPLETION_PROGRESS.md`. This corrects declaration routing only. The 693-unit semantic/source/version/proof/test/reverse-traceability audit and AR-051 acceptance remain open; no checklist acceptance item is closed by this correction.


## 29 December 2026 — section 7(4) court qualification refinement

The section 7(4) emergency monetary-relief order predicate now binds the statutory court to the DVA section 1 court definition and requires the court identity in the order to match the identity in the section 1 court facts. Added a projection theorem and separate negative regressions for court-identity mismatch and a family-court-only fact pattern under the current section 1 text. Source record: `source/dva-section7-4-emergency-monetary-relief-2026-12-28.md`; code commits `70e8539d738638545f400c501d0b4f22cce6917f` and `5f15d27798d199879badcfb747391847fc4260ba`; B2 crosswalk/audit commits `849f042adfcae6f36489c2ae790bca46c938a822` and `636d3df203290afb3f73ff3a0dc2fe411079996e`. Exact-head full CI [52612116700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52612116700) was queued at the corrective code head; documentation updates require exact-head verification. This does not close AR-051 or Stage 1. The s 1 court text's effective interval remains unresolved under the permitted source restriction.


### Section 7(4) verification correction — 29 December 2026

The first exact-head run [52612116700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52612116700) exposed a Lean fixture-syntax error in nested court-facts literals; the library build reached the s 7(4) module and rejected those records. Corrected the fixtures to use typed `s7DistrictCourtFacts` and `s7FamilyCourtFacts` constructors in commit `e6886cb1cd39f3bcdc05efd518b984d96fe1b256`. Corrective exact-head CI [52612460910](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52612460910) is queued. Keep the s 7(4) increment unaccepted until that exact run passes all gates.


### Section 7(4) second verification repair — 29 December 2026

Exact-head run [52612460910](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52612460910) exposed twelve unreplaced nested court-facts fixture literals and two simplification obligations. Corrected all fixtures using the typed district-court constructor and added the required court-predicate unfoldings in `3601f2982a99d160ffd14c1fa3e625a96c0f213b`. Exact-head full CI [52612779551](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52612779551) is queued. Do not mark the s 7(4) increment accepted until this run passes all gates.


### Section 7(4) court qualification — accepted bounded increment

Exact-head full CI [52613079252](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52613079252) passed at code head `d6df3c43fe918b73086f22a052ebc1ad35a86110`. The s 7(4) order model now consumes the DVA section 1 court definition, binds court identity and includes separate negative regressions for identity mismatch and non-qualifying family-court-only facts. Source: `source/dva-section7-4-emergency-monetary-relief-2026-12-28.md`. This bounded refinement is accepted; it does not close AR-051, the remaining s 7 nested-unit review or Stage 1.


### Section 7(1)(c)/(3) identity and finance regression increment — pending verification

The s 7(1)(c) shared-residence predicate now binds direct complainant evidence's respondent identity to the respondent named in the prohibition facts; a negative mismatch regression was added, and the child-in-care route remains without an invented respondent identity. The s 7(3) model already required regard to both parties' financial needs/resources; a separate complainant-side negative regression now complements the respondent-side test. The section 1 residence-definition consumer tests and core theorem were updated. Source: `source/dva-section7-shared-residence-housing-payments-2026-12-28.md`. Code commits: `d009c6f0d6b4af21d541752b42a0518f2d751663`, `07d9b12affb89aef77af10598d77be345676dbe6`, `1e4c6ac13781a6ea31a19af950eb60b041ef4c5d`, `c871a49401d189f894ce812c7c60cb072a26794`. Exact-head full CI [52614025299](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52614025299) passed at code head `c871a49401d189f894ce812c7c60cb072a26794d`. This bounded increment is accepted; the full AR-050/AR-051 nested-unit semantic/source/version/reverse-traceability audit remains open.


### AR-051 nested-unit audit matrix and branch regressions — pending exact-head CI

Created `source/b2-ar051-nested-unit-semantic-review-2026-12-29.md` for the three nested IDs attached to AR-051, recording source/version split, active predicates, regression evidence and remaining acceptance work. Added positive s 7(1)(c) section 5-source coverage and separate s 7(3) rent-only and mortgage-only examples, showing each payment kind is independently permitted. Code commit `00e2e70a0338d2e584b285a103fc09aed54cbc5a`; exact-head full CI [52614915186](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52614915186) passed at `00e2e70a0338d2e584b285a103fc09aed54cbc5a`. The added branch regressions are accepted; do not close AR-051, because nested-unit semantic/source/version and reverse-traceability acceptance remains open.


### U-108 — section 7(2)(a)(i)–(ii) conjunction interpretation

The printed “and” is preserved. `DVASection7_2OrderConjunctionReading` explicitly parameterises `bothTermsRequired` and `eitherTermMayBeSelected`; no interpretation is silently selected. Added the complementary peace-officer-only positive case and neither-term negative case under the permissive reading. Code commit `7e6f52be4df28080c6ca31b21f5f173a52bc6444`; exact-head CI [52615651022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52615651022) is running. The unresolved legal construction is now tracked as U-108 in `docs/UNRESOLVED_ISSUES.md` and explained in `source/b2-s7-2-conjunction-interpretation-2026-12-29.md`. Closure requires independent legal construction review or an explicit, reasoned retention of the dual model. Do not choose one reading by assumption.


### U-108 — section 7(2)(a)(i)–(ii) conjunction interpretation

The B1 source hierarchy preserves “and” between sibling subparagraphs. The active model exposes both `bothTermsRequired` and `eitherTermMayBeSelected` readings; added peace-officer-only positive and neither-term negative regressions. The focused source/model note is `source/b2-s7-2-conjunction-interpretation-2026-12-29.md`; U-108 is in `docs/UNRESOLVED_ISSUES.md`. Exact-head full CI [52615651022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52615651022) passed at code head `7e6f52be4df28080c6ca31b21f5f173a52bc6444`; the added regressions are accepted, while the legal construction remains open under U-108. Independent legal construction review remains required; do not choose a reading by assumption.


### Section 7(2) selected-branch activation — pending exact-head CI

The paragraph (a) order-evidence branch and paragraph (b) recommendation-evidence branch now require their respective nested `orderImposed` / `recommendationMade` propositions to be true when selected. Negative regressions reject an absent order and an absent recommendation. This corrects a vacuous implication path without resolving U-108's conjunction interpretation. Code commit `5b3031728018492179b2e285cd5cd1d8b5f5cbb7`; exact-head full CI [52616487008](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52616487008) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The s 7(2) source/model note is `source/b2-s7-2-conjunction-interpretation-2026-12-29.md`.


### Section 7(2) nested identity regression tranche — pending exact-head verification

Added negative regressions for weapon-term respondent mismatch, accompaniment beneficiary mismatch, paragraph (a) order identity mismatch, and paragraph (b) recommendation complainant mismatch. Code commit `fc01ac5c15d98914df2b06327a64f51faafd4b85`; exact-head full CI [52617134158](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52617134158) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Accepted bounded identity-regression tranche; U-108 remains an independent legal-construction hold.


### Section 7(1)(a)–(b) conduct/helper boundary regressions — pending exact-head CI

Added a positive s 7(1)(a) attempting-conduct case and a negative complainant-identity mismatch case. Added separate negative s 7(1)(b) cases where the respondent did not enlist the helper and where the helper was not intended to commit the act. Code commit `ceb1a00794b7fc55365b6af541b0b5af7c8cbec1`; exact-head full CI [52617769271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52617769271) passed all gates, including full Lean build and executable model inventory. This bounded s 7(1)(a)–(b) regression tranche is accepted. This is a bounded regression tranche within AR-050; full section 7 nested-unit semantic/source/version/reverse-traceability review remains open.


### Section 7(4A)(a)–(d) referral/warrant/report/context regression tranche — pending exact-head CI

Added positive and negative examples for the paragraph (a) appearance-order gateway, paragraph (b) warrant route, paragraph (c) prosecutor report duty, and paragraph (d) contextual application. Negative cases reject missing section 6 hearing evidence, a failure-to-appear location mismatch, an absent report, and a substituted report identity. Code commit `ecdd5eae4903da8f4c249b638e9dd7a29c25dfa1`; exact-head full CI [52618048198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52618048198) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. This bounded s 7(4A)(a)–(d) regression tranche is accepted. External PTSAA ss 33 and 35 remain opaque DVA cross-reference interfaces.


### Section 7(5)(b) direction identity regressions — pending exact-head CI

Added negative regressions rejecting a safety direction attached to a different protection order and one naming a different protected person. Code commit `54011761c8d29cfe7e3dffed90017163d46f090a`; exact-head full CI [52618769961](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52618769961) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The two s 7(5)(b) identity regressions are accepted. AR-053 nested-unit source/version/semantic/reverse-traceability acceptance remains open.


### Section 7(1)(gA) communication-term identity and specification regressions — pending exact-head CI

Added negative regressions rejecting a communication term bound to the wrong respondent and a purported term not specified in the protection order. Code commit `67f5e830b3100e241c2ad6986295893a418b2c4f`; exact-head full CI [52618928327](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52618928327) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The two s 7(1)(gA) respondent/order-specification regressions are accepted. The electronic-disclosure route continues to use the DVA s 1 definition; the make-available route remains an opaque communication identity as required by the source boundary.


### Section 8(1) explicit section 6 final-order source regression — pending exact-head CI

The source audit confirmed that `termUsedInSection6` is a use-context flag, not the originating order source. Existing positive fixtures already covered both `.section5Interim` and `.section6Final`; no source-route defect was found. The redundant added positive example was removed. A negative regression remains to reject marking the definition as used in the s 6 context while exercising s 8. The first exact-head run [52619633207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52619633207) passed the Lean build but failed executable inventory because the new example unfolded a nonexistent fixture name; this was corrected in commit `8599a4c05a6f5928e683dea3f6e01f58daa2eaf7`. Corrective exact-head full CI [52619939691](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52619939691) passed at `8599a4c05a6f5928e683dea3f6e01f58daa2eaf7`, including all gates and executable inventory. The context-boundary regression is accepted; the earlier failed run is retained as a recorded fixture correction.


### Section 8(1) mandatory order/suspension regression tranche — pending exact-head CI

Added negative tests rejecting omission of either mandatory order (warrant authorisation or execution suspension), and a positive boundary test confirming that where s 7 terms are not complied with, the warrant is not suspended. Code commit `e5e6b25e38c2ff42d564e12b637ca396002f44f9`; exact-head full CI [52620398219](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52620398219) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The mandatory-order and suspension-boundary tranche is accepted. This supplements the existing positive/negative s 8(1) source/context and s 8(2) duration coverage.


### Section 8(2) set-aside termination positive regression — pending exact-head CI

Added a positive status example confirming that once the protection order is set aside, the warrant does not remain in force even if it has not been executed or cancelled. This complements the existing positive post-execution cancellation case and negative cases rejecting a still-live warrant after set-aside and cancellation before execution. Code commit `048457eb09915e5a44f78edacbbd531472168a8e`; exact-head full CI [52620894695](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52620894695) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The s 8(2) set-aside termination branch is accepted.


### Section 8(4)(c)–(d) notice and duplicate-forwarding regressions — pending exact-head CI

Added negative regressions rejecting the notice route when no notice is issued despite insufficient arrest grounds, and rejecting failure to forward the duplicate original to the clerk immediately. Code commit `19d622611d478d984c5092e024385c7eceb651ae`; exact-head full CI [52621538096](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52621538096) passed all gates, including full Lean build and executable model inventory. The notice-issued and duplicate-forwarding regressions are accepted. This extends the existing s 8 notice content, same-respondent, certificate, prima facie production and clerk/member identity coverage.


### Section 8(5) four-factor completeness regressions — pending exact-head CI

Added four separate negative regressions rejecting omission of (a) the risk-to-person/property factor, (b) seriousness of alleged breach, (c) elapsed time since alleged breach, and (d) nature/extent of prior harm in the domestic relationship. Code commit `895ef4eef084c64625647dd0bb8c7d1142928167`; exact-head full CI [52621703271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52621703271) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. All four s 8(5) factor-omission regressions are accepted. This directly exercises the four mandatory s 8(5) considerations as separate gates.


### Section 8(6) simultaneous-charge applicability boundary — pending exact-head CI

Added a positive boundary example where the simultaneous-charge right is not applicable: the s 8(6) duty is not triggered, and the member need not provide the information/explanation. Code commit `c53d63b50effc91915626fb666b234e69c909f56`; exact-head full CI [52622290866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52622290866) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The s 8(6) non-applicability boundary is accepted.


### Section 9 weapon identity, return and forfeiture semantics — pending exact-head CI

Extended the active DVA-only model (not the legacy namespace) to bind paragraph (a) retained weapon identity to the seizure order; paragraph (b) marking, custody, return and forfeiture to the same seized weapon; actual return to an issued court order and satisfied conditions; and low-value forfeiture to both the below-threshold fact and the court's satisfaction. Added negative regressions for custody/return/forfeiture item substitution, unsatisfied return conditions, and low value without court satisfaction. Also bound s 9(4)(a) clerk notification facts to the same protection-order, respondent and court identities, with negative mismatch tests. The initial implementation required follow-up fixture updates in the shared clerk-consumer module and projection-theorem destructuring after the new conjuncts were added; the first exact-head runs failed executable inventory/build for those omissions. The corrected code head is `1077a606132c4ce4ec4f8bb2825488e3b9c109ec`; corrected exact-head full CI [52624571258](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52624571258) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory, at `1077a606132c4ce4ec4f8bb2825488e3b9c109ec`. The section 9 identity/forfeiture tranche is accepted. Earlier failed runs are retained as correction history, not treated as accepted evidence. AR-059–061 remain open.


### Section 9(1) mandatory seizure-order trigger — pending exact-head CI

Corrected the active predicate so that when a qualifying DVA court is satisfied on evidence placed before it that a qualifying weapon is in the respondent's possession/control and one of the two statutory grounds holds, the seizure order must actually be made. The predicate still separately validates an order if made, including its weapon specification, evidence, direction to SAPS and employment-requirement override. Added a negative regression rejecting omission of the mandatory order when the trigger holds, and a positive boundary showing no order is required when the court is not satisfied on the evidence. Code commit `d2d090fee5337a9bd7a3645ace9da18ef1f55fad`; exact-head full CI [52627084077](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52627084077) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The mandatory-order trigger correction is accepted as a bounded s 9(1) semantic increment.


### Section 9(1) target/ground coverage tranche — accepted

Expanded the positive/negative regression set across the threat targets (respondent self, person in a domestic relationship, related person and any other person) and best-interests subjects (respondent, person in a domestic relationship and related person), including respondent-attribution rejection and both state-of-mind and inclination-to-violence grounds alongside the intoxicating-liquor/drugs route. Added rejection of a missing s 4(1) affidavit from the evidence when filed and of an order that improperly preserves employment-based possession requirements. Exact-head full CI [52627453283](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52627453283) passed at `49ea1aea0619ecb6ba5e204a164bcd1e1a3be5b9`, including full build and executable inventory. Bounded regression acceptance only; AR-059 remains open.


### Section 9(3) forfeiture alternatives and section 9(4)(b) conditional duties — pending exact-head CI

Added positive coverage for the 12-month no-return-order and safety-interest forfeiture grounds, plus a negative check that forfeiture must be to the State. Added independent negative tests for omission of the station commander's firearm-authorisation determination, FCA s 102 fitness determination, notification of the National Commissioner, and receipt of the clerk's notification; added a positive boundary confirming those duties are not triggered before a final s 6 order is issued. Code commit `065b9f4c32102f4b7a029ae8369c1b87f446559e`; exact-head full CI [52627789628](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52627789628) passed all gates, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The forfeiture alternatives and conditional station-commander duty tranche is accepted as bounded regression coverage.


### Section 9(4)(a) final-order notification duty — pending exact-head CI

Added independent negative regressions for failure to notify the relevant station commander, failure to notify the National Commissioner, failure to notify as soon as reasonably possible, failure to use the prescribed manner, and a final-order notification not tied to a section 6 order. Added a positive boundary confirming no notification duty is triggered by this predicate when no final s 6 order has issued. The prescribed manner remains an opaque statutory cross-reference; no regulation or form content is imported. Code commit `bb2e97a68f6f539052069987c532435cf7b94746`; exact-head full CI [52628831323](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52628831323) passed all gates, including full Lean build and executable model inventory. The bounded s 9(4)(a) notification tranche is accepted.


### Section 9(3) court-authority and court-identity continuity — pending exact-head CI

The semantic audit found that the s 9(3) model recorded court determination for retention and return, but did not bind those determinations to the court that made the seizure order; forfeiture also lacked an explicit court-order requirement. Added `retentionPeriodCourtIdentity`, `returnOrderCourtIdentity`, `returnConditionsCourtIdentity`, `forfeitureOrderMadeByCourt` and `forfeitureOrderCourtIdentity`, all bound to `seizureOrderFacts.courtIdentity` at the relevant stage. Added negative tests for each court-identity mismatch and for forfeiture without a court order. The first exact-head run [52629149514](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52629149514) passed the full Lean build but failed executable inventory because two later-added positive forfeiture fixtures had not set the new court-order fact. Corrected those fixtures in commit `c4683f453553f3686db45f9bc1eb741e34eca6bb`; Corrective exact-head full CI [52629414234](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52629414234) passed all gates, including full Lean build and executable model inventory. The court-authority and same-court identity constraints are accepted as a bounded s 9(3) increment; the earlier inventory failure remains recorded as a fixture correction.


### Section 10(2) court-order application prerequisite — pending exact-head CI

The active s 10(2) predicate previously checked the statutory satisfaction findings and applicant-role proviso when an order was issued, but did not require that a s 10(1) application had actually been made. Added `courtOrderIssued → applicationMade`, a theorem projecting the prerequisite, and a negative regression rejecting a court order when `applicationMade := False`. The court's power remains discretionary; no order is required merely because an application exists. Code commit `b0dee2884643cf48dc02a9cebd1bba2914cebf5d`; exact-head full CI [52630567423](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52630567423) passed all gates, including full Lean build and executable model inventory. The s 10(2) application-prerequisite increment is accepted as bounded regression coverage; AR-064 remains open.


### Section 10 application/opposition/court/notice regression expansion — pending exact-head CI

Expanded s 10(1)(a) negative coverage for a non-s 6 order, missing written notice to either recipient, unprescribed manner, wrong other-party identity and court mismatch. Expanded s 10(1)(b) negative coverage for lack of service, opposition before service, wrong opposing party/applicant/order/court, unwritten notice, missing either recipient and missing grounds/facts. Expanded s 10(2) tests for each of the three satisfaction findings, order identity and applicant identity, plus a positive no-order/discretion boundary. Expanded s 10(3) negative tests for failure to notify either party and failure to use the prescribed manner. The initial exact-head run [52631494392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52631494392) failed compilation because three new clerk-notice examples preceded their fixture declarations. The examples were moved after `s10ClerkNotice` in corrective commit `b079b5c1270e864717f5850ec967b7019a0347ba`; exact-head full CI [52631817958](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52631817958) passed all gates, including full Lean build and executable model inventory. The expanded s 10 application/opposition/court/notice regression tranche is accepted as bounded coverage.


### Section 11 attendance/publication exception regressions — pending exact-head CI

Expanded s 11 coverage with a negative test for an other attendee without a qualifying DVA court, a separate direct-identity publication prohibition test, three negative law-report exception tests (party names, party identity, witness identity), and negative court-direction tests for lack of interests-of-justice satisfaction and information unrelated to DVA proceedings. Code commit `fd0c0f98295b8fdc98958808730520ea42ada57a`; exact-head full CI [52632484011](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52632484011) passed all gates, including full Lean build and executable model inventory. The s 11 attendance/publication exception tranche is accepted as bounded regression coverage.


### Section 12 original-version jurisdiction correction — pending exact-head CI

The historical source audit found that `DVASection12BasisAllowed` admitted only the generic respondent-residence constructor under the original Act, omitting the original complainant residence/business/employment, respondent business/employment and cause-of-action connections. Corrected the original-version predicate and added separate positive regressions for each restored connection, plus negative tests for study and the amended respondent residence refinements that were not present in the original text. The first version run [52633336646](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52633336646) exposed a dependent section 4 negative fixture that incorrectly treated original complainant temporary residence as disallowed; it now tests the genuinely amended-only study basis. The next run [52633786525](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52633786525) exposed two finite-catalogue proof scripts that did not reduce the expanded basis predicate; these were repaired. Exact-head run [52634418343](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52634418343) then identified a missing `classical` scope in the original-only catalogue theorem. This was repaired at `8a08f407c1afc2c917463726a08a8711db28b25e`; exact-head full CI [52643129509](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52643129509) passed the full build and executable model inventory. Bounded s 12 correction accepted; complete AR-068 and Stage 1 remain open.


### Section 12 exactness proof repair — 30 December 2026

Exact-head CI [52634418343](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52634418343) built the main library targets but failed during the section 12 finite-catalogue exactness proof: the `simp` proof did not discharge the `List.mem`/version-predicate equivalence. Replaced that proof with constructor-case reduction via `decide` in code commit `eabee14c4745801e3457fe3f7f9493d1be09bcbf`. Exact-head full CI [52656347472](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52656347472) is running. Next: confirm all gates including executable inventory, then update accepted code head and continue AR-068 review. Do not treat the section 12 tranche as accepted until that run succeeds.


### Section 12 decidability repair — exact-head verification running

The follow-up run [52656347472](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52656347472) confirmed the catalogue theorem now reduces to constructor cases but showed that the proof still needed a local `classical` scope to supply decidability for the proposition-valued membership equivalence. Restored `classical` before `cases basis <;> decide` in code commit `5cb12338ad54d12c056dd73b78830bc173d38d9c`. Exact-head full CI [52656665808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52656665808) has passed the formalisation build and is executing model inventory. Do not accept until that inventory and the complete workflow pass.


### Section 12 exactness proof — constructive simplification follow-up

Run [52656665808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52656665808) confirmed the explicit `classical` scope made the proof compile but made `decide` non-computable (`Classical.choice`), so it failed the model build. Replaced the proof with constructor cases and `simp` without a classical scope in code commit `cfd2178b1a88cce3bf11350ec2ed6ceefde50658`. Exact-head full CI [52656999760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52656999760) is running. Section 12 remains unaccepted until full CI and model inventory pass.


### Section 12 respondent original-residence bridge regression — pending CI

Nested-unit review found that the respondent bridge had positive tests for original business/employment and amended residence/study/business/employment, but lacked an explicit positive test for the original undifferentiated respondent-residence connection and a negative test proving that constructor is rejected under the substituted text. Added both regressions in `DVAActOnly/Section12RespondentLink.lean`, commit `e675fedb05efb8da4d2acc41c1efc0036357cf16`. Exact-head full CI [52658039014](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52658039014) is running. This is a bounded AR-068 semantic correction; do not accept until full build and executable inventory pass.


### Section 13 shared-residence bridge fixture repair — pending exact-head CI

The latest exact-head full CI [52660343539](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52660343539) built the main formalisation but failed the model inventory build for `Section13SharedResidenceEndToEnd`: a shared-residence fixture had not been updated after the source model gained the respondent-side residence identity and use fields. Updated the fixture to bind the respondent to the same residence (identity 80) and assert use of that same residence. Corrective code commit `2606bc87447ad0026eb4b08ff69fb1f1385227c4`; await exact-head full CI and inventory before acceptance.


### Section 13 shared-residence fixture repair accepted — 30 December 2026

The exact-head run [52660343539](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52660343539) passed the primary build but the executable inventory's secondary module build found that `s13EndToEndSharedFacts` had not been updated after the respondent-side residence identity/use fields were added to the shared-residence link. The fixture now sets `respondentResidenceIdentity := 80` and `respondentUsesSameResidence := True`, binding respondent and complainant to the same DVA-defined residence used by the ordinary service leg. Corrective code commit `2606bc87447ad0026eb4b08ff69fb1f1385227c4`; exact-head full CI [52662586680](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52662586680) passed every gate, including full Lean build and executable inventory. Documentation synchronisation commits `242aac5962437e67b6068902d7c29770bd969a76` and `e0eb22cc7baa9e96f2e1655fce7b423d6eefd7a4` also passed exact-head full CI [52662671921](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52662671921) and [52662718122](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52662718122). This accepts the fixture repair only; it does not close AR-073, all section 13 nested units, Stage 1 or the project.


### Section 1 emotional/verbal/psychological abuse — historical text version restored — 30 December 2026

The source-first audit found that the existing Act-only module represented the substituted six-descriptor/eight-example definition but did not separately model the original Act 116/1998 pattern-based definition. Added a distinct original-version predicate requiring a pattern of degrading or humiliating conduct towards the complainant, with the original three repeated-conduct illustrations and the serious-invasion qualifier for obsessive possessiveness/jealousy. The original predicate does not acquire the later express mental/psychological-harm gateway. Added positive and negative pattern/direction regressions and illustration qualifier/subject tests; exposed the original three-example count in the Act-only core inventory. Corrected the section 1 exact-collation and A5 note to leave the Act 14/2021 substituted effective interval unresolved, rather than relying on excluded Proclamation R.117/2023. Initial inventory runs [52664614450](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52664614450) and [52664736215](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52664736215) exposed a proof projection error in the optional-illustration theorem; replaced the unnecessary simplifier step with direct projection in code commit `f4318e9b0e7fb24d31b19201b3ae701794059940`. Exact-head full CI [52665007255](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52665007255) is running. Do not accept this increment until full Lean build and executable inventory pass. The current substituted consumer remains distinct from the historical predicate; no unsupported commencement date is assigned.


### Section 12 finite-catalogue proof repair and exact-head acceptance — 30 December 2026

The failed exact-head run [52634418343](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52634418343) was inspected at the job-log level. The error was not an executable-inventory defect: `dva_s12_current_basis_list_exact` lacked a local classical decidability scope for proposition-valued list membership. Added `classical` before constructor-case simplification in that theorem. The corrected code head is `c5a6b3d252458d320cd2210b9e93691fbfb29a64`; exact-head full CI [52673462058](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52673462058) passed all gates, including full Lean build and executable model inventory. Section 12 correction is accepted as a bounded code increment only. AR-068, Stage 1, independent legal review and Stages 2–11 remain open.

### Section 12 court-definition version separation — 30 December 2026

The nested AR-068 audit found that `DVASection12CourtHasJurisdiction` and both party bridges were using the latest s 1 court definition regardless of the independently selected s 12 text version. This erased the intervening Act 31 of 2008 s 1 substitution and incorrectly conflated three enacted court-definition states. Added `courtTextVersion : DVASection1CourtTextVersion` to `DVASection12JurisdictionFacts`; the general jurisdiction predicate, complainant bridge, respondent bridge and core projection theorem now consume `DVASection1CourtQualifiesForVersion` using that explicit field. Section 4 and section 4 capture fixtures now state their court version explicitly. Historical section 12 fixtures use the 2008 court-definition state for the original s 12 text; substituted s 12 fixtures use the Act 14/2021 court-definition state. Added positive/negative tests for the original family-court alternative, its removal in the 2008 and 2021 texts, and the district-magistrates-court states. Exact-head full CI [52676418166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52676418166) passed all gates, including executable model inventory. This accepts the bounded cross-version model correction; AR-068 and Stage 1 remain open for full nested-unit source/version/effective-interval/evidence/reverse-traceability acceptance and independent legal review.

## Current-Act section 7 same-residence identity tranche — exact-head accepted

For current statutory units `DVA:s-7:L1482:d` and `DVA:s-7:L1492:g`, the specified part is now explicitly bound to the same shared residence identified in the protection order. The s 7(1)(d) and (g) predicates enforce parent-residence identity; the s 7(1)(d) and (g) DVA residence consumer links bind the residence, parties and applicable complainant residence use. Negative regressions reject a different parent residence; s 7(1)(g) also rejects missing ordinary residence use. Exact-head full CI [52684144367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52684144367) passed at `8a51071aa7ae6616059a92678fe59506638ee9b8`. This is a bounded correction only; AR-050 remains open.


## Current-Act section 7(1)(gA) and 7(2) context closure — accepted

- `DVA:s-7:L1492:gA`: term model requires qualifying s 7(1) protection-order context, DVA court, complainant/respondent, matching order/respondent identities; positive s 5 and s 6 routes. Source: `source/dva-section7-1-ga-electronic-communication-order-term-2026-12-28.md`. Exact-head full CI [52686106639](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52686106639) passed.
- `DVA:s-7:L1515:2`: additional condition requires a qualifying s 7(1) context and an affirmative base-order fact, with same order/source/court/parties. Source: `source/dva-section7-2-base-order-link-2026-12-30.md`. Exact-head full CI [52686699011](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52686699011) passed.

These bounded units are accepted; AR-050 remains open for the rest of section 7 and whole-Act completion.


## Current-Act s 7(6) child-contact court/conditions closure — accepted

`DVASection7ChildContactPowerQualifies` now requires a DVA-qualified court and matching court identity. A present `contactConditionsReference` requires `contactConditionsSpecifiedByCourt`; absent conditions remain permissible. Positive and negative regressions cover both contact outcomes, age/child identity, best-interests finding and an unapproved condition reference. Core projection: `act_only_core_s7_6_child_contact_power_requires_same_child_and_best_interests`. Source: `source/dva-section7-6-child-contact-court-conditions-2026-12-30.md`. Exact-head full CI [52687384460](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52687384460) passed at `743ecae5b7457ebc73b938ded9ce6eff30889370`.


**s 7(6) final regression head:** `6c162eb00bd837460711105ca7a94d60fb452240`, exact-head full CI [52687796761](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52687796761) passed. Added a positive no-conditions contact route and a negative non-DVA-court route; no discretionary conditions are forced when the court selects none.


### Current-Act section 7(5)(a) per-detail necessity — accepted 31 December 2026

- `DVA:s-7(5)(a)`: each included physical, home, study or work address or contact detail must be individually identified as necessitated by the nature of the protection-order terms. Default omission remains compliant. Active predicate: `DVASection7_5AddressOmissionCompliant` in `DVAActOnly/Section7AddressProtection.lean`. Source: `source/dva-section7-5a-per-detail-necessity-2026-12-30.md`. Exact-head full CI [52945849785](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52945849785) passed at `a68dd6b367b4055d8be3e39bfd453d5ac55b7391`. U-111 resolved; AR-050 remains open.


### Current-Act section 7(5)(c) and 7(4A)(e) child-address continuity — accepted 31 December 2026

- `DVA:s-7:L1564:c`: the physical, home and work addresses of a complainant or related person who is a DVA child must not be disclosed until a children's court inquiry has been held. The child-address facts now bind disclosure and protection-order identities and the order's complainant/protected-person identities. `DVASection7ChildAddressNonDisclosureCompliant` is the active predicate.
- Dependent `DVA:s-7:L1547:e`: the nested child-address record used when producing the s 6 hearing record at the s 7(4A) enquiry is bound to the same protection order as the paragraph (a) appearance order. `DVASection7_4ARecordProductionCompliant` and the core projection expose this continuity.

Source: `source/dva-section7-5c-child-address-order-identity-2026-12-31.md`. Exact-head full CI [52947787719](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52947787719) passed at code head `f657c203a18fff9093e0691f215bd7fb3a471bb3`, including full Lean build and executable model inventory. U-112 resolved; AR-050 remains open.
