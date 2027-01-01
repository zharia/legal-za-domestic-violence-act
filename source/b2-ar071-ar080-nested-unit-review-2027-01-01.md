# Batch 8 nested-unit source, semantic and reverse-traceability review

**Date:** 1 January 2027  
**Batch:** AR-071–AR-080  
**Scope:** s 14, s 15(1)–(2), s 16 and s 17(1)–(3).  
**Source inventory:** `source/b1-nested-source-unit-register-2026-12-23.md`  
**Crosswalk:** `source/b2-actrule-93-row-crosswalk-2026-12-23.md`.

## Denominator

The Batch 8 slice contains **29 nested-source units**:
- s 14: 2 units (component and sole operative entitlement);
- s 15: 7 units (component, subsections (1) and (2), and (2)(a)–(d));
- s 16: 2 units (component and unnumbered operative incorporation sentence);
- s 17(1)–(3): 18 units (component, offence/penalty structure, four paragraphs, penalty branches, s 17(2), s 17(3), actor branches and unnumbered connectors).

The s 17(4) unit is excluded and belongs to AR-081. The 29-row count is a nested-register slice, not a claim that the whole 693-row register has been semantically accepted.

## Source/version and interpretation boundaries

- **s 14:** retained original Act 116/1998 text; it confers permission to be represented by a legal representative. It does not create a duty to appoint counsel or a public-funding entitlement.
- **s 15:** substituted by Act 14/2021 s 20, GG 45824, p. 54. Its effective interval remains unresolved under Act 14/2021 s 28(1). Section 15(2)(c) and (d) preserve the literal s 5B(6) and s 5B(7) references. The apparent subject/reference mismatch remains open under U-076; the model does not silently swap the references.
- **s 16:** substituted by Act 14/2021 s 21. Its effective interval remains unresolved under s 28(1). The two named appeal/review enactments remain opaque; the recorded Gazette/consolidation citation variance is not resolved by inference.
- **s 17(1)–(3):** substituted by Act 14/2021 s 22; commencement interval remains unresolved under s 28(1). The current-only model does not introduce historical text selectors.
- **s 17(1)(d):** current affidavit/declaration wording substituted by Act 15/2023 s 19, GG 50430, p. 22. The source/version interval is preserved. The model represents the current text only.
- **s 17(2):** retains the exact s 5A(3) witness-offence link.
- **s 17(3):** retains the exact s 5B(11)(a)–(d) failure routes and separate provider/employee penalty branches.

## Unit-by-unit source-to-model matrix

| Canonical source-unit ID | Statutory unit | AR | Active DVA-only module(s) | Semantic proof/test evidence |
|---|---|---|---|---|
| `DVA:component:s-14` | s 14 | AR-071 | `DVAActOnly.Section14LegalRepresentation` | DVASection14LegalRepresentationPermitted; dva_s14_representation_is_available_to_party; positive permission; negative non-party, wrong representative-party and wrong proceeding identity |
| `DVA:s-14:L1849:entitlement` | s 14 | AR-071 | `DVAActOnly.Section14LegalRepresentation` | DVASection14LegalRepresentationPermitted; dva_s14_representation_is_available_to_party; positive permission; negative non-party, wrong representative-party and wrong proceeding identity |
| `DVA:component:s-15` | s 15 | AR-072/073 | `DVAActOnly.Section15Costs` | Section 15 container; child units map discretionary s 15(1) and mandatory s 15(2) cost orders |
| `DVA:component:s-16` | s 16 | AR-074 | `DVAActOnly.Section16AppealReviewCrossReference` | DVASection16AppealReviewCrossReferenceCompliant; both current Acts required; same DVA proceeding; missing-source and wrong-proceeding regressions |
| `DVA:component:s-17` | s 17 | AR-075–080 | `DVAActOnly.Offences`, `DVAActOnly.Section17ECSP` | Section 17 container; operative child units and offence/penalty connectors mapped below |
| `DVA:s-15:L1853:1` | s 15(1) | AR-072 | `DVAActOnly.Section15Costs` | DVASection15DiscretionaryCostsOrderQualifies; stated conduct satisfaction; relevant regard; same assessed party; negative missing conduct/regard and wrong-party tests |
| `DVA:s-15:L1857:2` | s 15(2) | AR-073 | `DVAActOnly.Section15Costs` | DVASection15MandatoryCostsOrderQualifies; final s 6 order trigger; same respondent, final order and court; all four cost heads; U-147 identity regressions |
| `DVA:s-15:L1860:a` | s 15(2)(a) | AR-073 | `DVAActOnly.Section15Costs` | DVASection15MandatoryCostCategory.serviceOfProcessOrDocuments; omission regression; same final-order/court/party trigger |
| `DVA:s-15:L1862:b` | s 15(2)(b) | AR-073 | `DVAActOnly.Section15Costs` | DVASection15MandatoryCostCategory.obtainingInformationUnderSection5B1b; omission regression; literal s 5B(1)(b) reference |
| `DVA:s-15:L1864:c` | s 15(2)(c) | AR-073 | `DVAActOnly.Section15Costs` | DVASection15MandatoryCostCategory.providingInformationReferredToInSection5B6; omission regression; literal s 5B(6) reference retained under U-076 |
| `DVA:s-15:L1866:d` | s 15(2)(d) | AR-073 | `DVAActOnly.Section15Costs` | DVASection15MandatoryCostCategory.removalOrDisablingAccessToElectronicCommunicationReferredToInSection5B7; omission regression; literal s 5B(7) reference retained under U-076 |
| `DVA:s-17:L1878:1` | s 17(1) | AR-075–078 | `DVAActOnly.Offences` | DVASection17Subsection1LiabilityApplies; same paragraph and conviction-history penalty; offence/conviction connector theorem |
| `DVA:s-17:L1880:a` | s 17(1)(a) | AR-075 | `DVAActOnly.Offences` | DVASection17ParagraphAContraventionQualifies; U-148 same issued s 7 order, imposed/current term, term kind, respondent and breach; positive and negative identity/current-validity regressions |
| `DVA:s-17:L1882:b` | s 17(1)(b) | AR-076 | `DVAActOnly.Offences`, `DVAActOnly.Section11AttendancePublication` | publication occurs and identity-publication rule is breached; no-risk negative and identity-risk positive |
| `DVA:s-17:L1884:c` | s 17(1)(c) | AR-077 | `DVAActOnly.Offences`, `DVAActOnly.Section11AttendancePublication` | valid s 11(2)(b) court direction applies and is not complied with; law-report exception negative |
| `DVA:s-17:L1886:d` | s 17(1)(d) | AR-078 | `DVAActOnly.Offences`, `DVAActOnly.Section8BreachResponse` | DVASection17ParagraphDCurrentTextSatisfied; U-149 typed s 8(4)(a) affidavit or Act-application declaration; same document/declarant/application; materiality and wilfulness cumulative |
| `DVA:s-17:L1892:i` | s 17(1)(i) | AR-075 | `DVAActOnly.Offences` | DVASection17CurrentPenaltyFor paragraph A first/subsequent conviction route; five-/ten-year imprisonment maxima |
| `DVA:s-17:L1894:aa` | s 17(1)(i)(aa) | AR-075 | `DVAActOnly.Offences` | dva_s17_current_a_first_conviction_five_years; first-conviction fine/imprisonment alternatives and both permitted |
| `DVA:s-17:L1897:bb` | s 17(1)(i)(bb) | AR-075 | `DVAActOnly.Offences` | dva_s17_current_a_subsequent_conviction_ten_years; subsequent-conviction fine/imprisonment alternatives; both not permitted |
| `DVA:s-17:L1900:ii` | s 17(1)(ii) | AR-076–078 | `DVAActOnly.Offences` | DVASection17CurrentPenaltyFor paragraphs B–D; two-/four-year penalty branch |
| `DVA:s-17:L1902:aa` | s 17(1)(ii)(aa) | AR-076–078 | `DVAActOnly.Offences` | dva_s17_current_b_to_d_first_conviction_two_years; first-conviction fine/imprisonment alternatives and both permitted |
| `DVA:s-17:L1905:bb` | s 17(1)(ii)(bb) | AR-076–078 | `DVAActOnly.Offences` | dva_s17_current_b_to_d_subsequent_conviction_four_years; subsequent-conviction fine/imprisonment alternatives and both permitted |
| `DVA:s-17:L1908:2` | s 17(2) | AR-079 | `DVAActOnly.Offences`, `DVAActOnly.Section5AWitness` | DVASection17Subsection2OffenceCommitted = DVASection5AWitnessOffence; six-month penalty and witness process/failure regressions |
| `DVA:s-17:L1912:3` | s 17(3) | AR-080 | `DVAActOnly.Offences`, `DVAActOnly.Section17ECSP`, `DVAActOnly.Section5BProviderDuties` | Four s 5B(11)(a)–(d) failure routes; two actor classes; same actor/provider identity; DVA-defined provider link |
| `DVA:s-17:L1916:a` | s 17(3)(a) | AR-080 | `DVAActOnly.Offences`, `DVAActOnly.Section17ECSP` | Provider actor route; fine ceiling R10,000; same DVA-defined provider identity |
| `DVA:s-17:L1918:b` | s 17(3)(b) | AR-080 | `DVAActOnly.Offences`, `DVAActOnly.Section17ECSP` | Employee actor route; same employee/employer/provider identity; six-month imprisonment ceiling; fine/imprisonment/both alternatives |
| `DVA:s-16:L1872:incorporation` | s 16 | AR-074 | `DVAActOnly.Section16AppealReviewCrossReference` | DVASection16AppealReviewCrossReferenceCompliant; both current Acts required; same DVA proceeding; missing-source and wrong-proceeding regressions |
| `DVA:s-17:L1890:offence-consequence` | s 17 | AR-075–078 | `DVAActOnly.Offences` | Shared s 17(1) offence/penalty connector; same paragraph and conviction-history selector, including U-148 paragraph (a) breach predicate |
| `DVA:s-17:L1914:actor-penalty-consequence` | s 17 | AR-080 | `DVAActOnly.Offences`, `DVAActOnly.Section17ECSP` | Shared s 17(3) actor/penalty connector; same provider/employee actor identity and actor-specific penalty |

## Batch 8 semantic corrections

### U-147 — s 15(2) same final-order/court identity

The mandatory cost-order predicate now carries both the final s 6 protection-order identity and its issuing-court identity, plus the corresponding cost-order identities. Where the final-order trigger applies, the costs order must be against the same respondent, attached to the same final order and made by the same court. The four statutory cost heads remain mandatory. Positive/negative tests reject a different final-order identity and a different court identity. The literal s 5B(6)/(7) cross-references remain unchanged under U-076.

### U-148 — s 17(1)(a) typed s 7 order/term/breach

The former bare contravention proposition is replaced by a typed record identifying the s 7 order, respondent, term kind, term identity and breach. It requires an order issued under s 7, a term imposed in that order, current operativeness, actual breach and equality of the breach's order, term kind, term and respondent. Positive/negative regressions cover mismatched order, term, term kind, respondent, non-operative term, missing order, missing term and absent breach. The projection is in the active core.

### U-149 — s 17(1)(d) typed document/application/declarant

The paragraph (d) route distinguishes an affidavit referred to in s 8(4)(a) from a declaration relating to an Act application. The affidavit route consumes typed `DVASection8BreachAffidavitFacts`, requires prescribed form and the stated s 8(4)(a) contravention content, and binds the false statement to the same affidavit identity and complainant/declarant. The declaration route binds the statement to the same document, declarant and application identity, and requires an application contemplated in the Act. Material falsity and wilfulness remain cumulative. Positive/negative route and identity regressions are present.

## Reverse traceability: active modules to source-unit groups

| Active module | Source-unit scope | Reverse map |
|---|---|---|
| `DVAActOnly.Section14LegalRepresentation` | s 14 | Representation entitlement and party/proceeding/representative identity. |
| `DVAActOnly.Section15Costs` | s 15(1)–(2) | Discretionary conduct-based costs; mandatory final-order-triggered four-head costs; U-147 same-order/court link; U-076 literal references. |
| `DVAActOnly.Section16AppealReviewCrossReference` | s 16 | Two current appeal/review cross-references applied to DVA proceedings and same proceeding identity. |
| `DVAActOnly.Offences` | s 17(1)(a)–(d), s 17(2), s 17(4) | Current offence predicates, paragraph/conviction penalty selector, U-148 s 7 breach, U-149 document/application/declarant route, witness and reporting cross-references. |
| `DVAActOnly.Section17ECSP` | s 17(3) | Four s 5B(11) failure routes, actor identity, provider definition and distinct provider/employee penalties. |
| `DVAActOnly.Section5AWitness` | s 17(2) | Exact s 5A(3) witness-offence facts. |
| `DVAActOnly.Section8BreachResponse` | s 17(1)(d) affidavit route | Typed s 8(4)(a) affidavit identity, complainant/declarant, prescribed form and contravention statement. |
| `DomesticViolenceActCore.lean` | all Batch 8 units | Active-core projections for s 14–17 duties and U-147/U-148/U-149 corrections. |

## Acceptance status

**Source-unit denominator:** 29/29 identified.  
**Source/version mapping:** reconciled to the permitted Act/Gazette source hierarchy; commencement holds retained.  
**Semantic corrections:** U-147, U-148 and U-149 implemented and verified.  
**Reverse traceability:** module-to-source groups and per-unit matrix recorded.  
**Exact-head full CI:** passed at `18f37e9f8b9835324a815ba667d73be8e3d69380` ([workflow 53104451043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53104451043)).  
**Batch 8 AR-071–AR-080: ACCEPTED** for the 29 nested source units and mapped semantic/test evidence. U-076 remains explicitly held.

Acceptance gates:
- verify all 29 rows against the source and B1/B2 ledger join;
- verify active-core reachability and every cited predicate/theorem/regression;
- preserve U-076 and all s 28(1)/Act 15/2023 temporal holds;
- pass exact-head full CI including DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory.


## Verification record

Exact-head full CI passed at `18f37e9f8b9835324a815ba667d73be8e3d69380`: [workflow 53104451043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53104451043). The pinned Lean build, DVA-only import boundary, proof-hole scan, whitespace check and executable model inventory succeeded.
