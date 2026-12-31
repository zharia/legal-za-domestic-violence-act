# Batch 6 nested-unit source, semantic and reverse-traceability review

**Date:** 1 January 2027  
**Batch:** AR-051–AR-060  
**Scope:** s 7(3)–(7), s 8(1)–(6), and s 9(1)–(3).  
**Source inventory:** `source/b1-nested-source-unit-register-2026-12-23.md`  
**Primary sources:** `source/b1-primary-source-reconciliation-section-7-2026-12-24.md`, `source/b1-primary-source-reconciliation-section-8-2026-12-24.md`, `source/b1-primary-source-reconciliation-section-9-2026-12-24.md`; exact Gazette collations for sections 7, 8 and 9.  
**Active core:** `DomesticViolenceActCore.lean`.

## Scope and source-unit count

This batch contains **56 source-register rows**:
- s 7(3)–(7), including inserted s 7(4A) and its five child units: 20 units;
- s 8 component heading plus s 8(1)–(6): 22 units;
- s 9 component heading plus s 9(1)–(3): 14 units.

The component headings are included once where the corresponding section begins in this batch. s 7's component heading was included in Batch 5; s 9(4) is outside Batch 6 and belongs to the next relevant batch.

## Source/version boundaries

- s 7(3), (4) and (6) are retained from the principal Act; s 7(4A), (5) and (7) are amended/inserted by Act 14 of 2021 s 13. The s 7(4) text anchor is the original Act; it was not substituted by the 2021 amendment.
- s 8(1), (4)–(6) were amended by Act 14 of 2021 s 14; s 8(2)–(3) are retained text.
- s 9 was substituted in full by Act 14 of 2021 s 15. Its current heading and text are used; former "arms and dangerous weapons" heading text is not carried forward.
- Act 14/2021 s 28(1) commencement remains unresolved within the permitted source boundary. No proclamation-derived date or operative status is inferred.
- The section 1 weapon, court, related-person and prescribed-form consumers remain subject to their own source/version boundaries. This audit does not silently resolve those dependencies.

## Unit-by-unit source-to-model matrix

| Canonical source-unit ID | Current statutory unit | Active DVA-only model modules | Semantic proof/test evidence |
|---|---|---|---|
| `DVA:s-7:L1514:3` | s 7(3) | `DVAActOnly.Section7SharedResidenceHousingPayments` | dva_s7_3_has_two_named_housing_payment_kinds; dva_s7_3_housing_payment_requires_shared_residence_prohibition_and_both_party_finances; rent-only, mortgage-only, both-kind and missing-finance regressions |
| `DVA:s-7:L1518:4` | s 7(4) | `DVAActOnly.Section7EmergencyMonetaryRelief` | dva_s7_4_order_requires_DVA_qualified_court; dva_s7_4_maintenance_order_binds_same_beneficiary_evidence; dva_s7_4_financial_needs_are_bound_to_same_parties; dva_s7_4_order_power_requires_both_parties_financial_needs_and_resources; no-order/no-relief boundary |
| `DVA:s-7:L1522:4A` | s 7(4A) | `DVAActOnly.Section7SubstanceAbuseEnquiry` | dva_s7_4a_a_appearance_order_requires_section6_evidence_and_probability_gateway; dva_s7_4a_a_evidence_binds_same_hearing_order_and_respondent; dva_s7_4a_a_requires_specified_jurisdictional_court_and_appearance_details; dva_s7_4a_b_warrant_requires_failure_at_same_appearance_place_and_time; dva_s7_4a_c_report_duty_requires_relevant_court_prosecutor_and_report; dva_s7_4a_d_appearance_triggers_contextual_section35_application; dva_s7_4a_e_record_production_requires_same_hearing_record_and_s7_5; positive/negative evidence, trigger, warrant, report, contextual application and certification regressions |
| `DVA:s-7:L1523:a` | s 7(4A)(a) | `DVAActOnly.Section7SubstanceAbuseEnquiry` | dva_s7_4a_a_appearance_order_requires_section6_evidence_and_probability_gateway; dva_s7_4a_a_evidence_binds_same_hearing_order_and_respondent; dva_s7_4a_a_requires_specified_jurisdictional_court_and_appearance_details; dva_s7_4a_b_warrant_requires_failure_at_same_appearance_place_and_time; dva_s7_4a_c_report_duty_requires_relevant_court_prosecutor_and_report; dva_s7_4a_d_appearance_triggers_contextual_section35_application; dva_s7_4a_e_record_production_requires_same_hearing_record_and_s7_5; positive/negative evidence, trigger, warrant, report, contextual application and certification regressions |
| `DVA:s-7:L1531:b` | s 7(4A)(b) | `DVAActOnly.Section7SubstanceAbuseEnquiry` | dva_s7_4a_a_appearance_order_requires_section6_evidence_and_probability_gateway; dva_s7_4a_a_evidence_binds_same_hearing_order_and_respondent; dva_s7_4a_a_requires_specified_jurisdictional_court_and_appearance_details; dva_s7_4a_b_warrant_requires_failure_at_same_appearance_place_and_time; dva_s7_4a_c_report_duty_requires_relevant_court_prosecutor_and_report; dva_s7_4a_d_appearance_triggers_contextual_section35_application; dva_s7_4a_e_record_production_requires_same_hearing_record_and_s7_5; positive/negative evidence, trigger, warrant, report, contextual application and certification regressions |
| `DVA:s-7:L1537:c` | s 7(4A)(c) | `DVAActOnly.Section7SubstanceAbuseEnquiry` | dva_s7_4a_a_appearance_order_requires_section6_evidence_and_probability_gateway; dva_s7_4a_a_evidence_binds_same_hearing_order_and_respondent; dva_s7_4a_a_requires_specified_jurisdictional_court_and_appearance_details; dva_s7_4a_b_warrant_requires_failure_at_same_appearance_place_and_time; dva_s7_4a_c_report_duty_requires_relevant_court_prosecutor_and_report; dva_s7_4a_d_appearance_triggers_contextual_section35_application; dva_s7_4a_e_record_production_requires_same_hearing_record_and_s7_5; positive/negative evidence, trigger, warrant, report, contextual application and certification regressions |
| `DVA:s-7:L1540:d` | s 7(4A)(d) | `DVAActOnly.Section7SubstanceAbuseEnquiry` | dva_s7_4a_a_appearance_order_requires_section6_evidence_and_probability_gateway; dva_s7_4a_a_evidence_binds_same_hearing_order_and_respondent; dva_s7_4a_a_requires_specified_jurisdictional_court_and_appearance_details; dva_s7_4a_b_warrant_requires_failure_at_same_appearance_place_and_time; dva_s7_4a_c_report_duty_requires_relevant_court_prosecutor_and_report; dva_s7_4a_d_appearance_triggers_contextual_section35_application; dva_s7_4a_e_record_production_requires_same_hearing_record_and_s7_5; positive/negative evidence, trigger, warrant, report, contextual application and certification regressions |
| `DVA:s-7:L1547:e` | s 7(4A)(e) | `DVAActOnly.Section7SubstanceAbuseEnquiry` | dva_s7_4a_a_appearance_order_requires_section6_evidence_and_probability_gateway; dva_s7_4a_a_evidence_binds_same_hearing_order_and_respondent; dva_s7_4a_a_requires_specified_jurisdictional_court_and_appearance_details; dva_s7_4a_b_warrant_requires_failure_at_same_appearance_place_and_time; dva_s7_4a_c_report_duty_requires_relevant_court_prosecutor_and_report; dva_s7_4a_d_appearance_triggers_contextual_section35_application; dva_s7_4a_e_record_production_requires_same_hearing_record_and_s7_5; positive/negative evidence, trigger, warrant, report, contextual application and certification regressions |
| `DVA:s-7:L1553:5` | s 7(5) | `DVAActOnly.Section7AddressProtection`, `DVAActOnly.Section7ChildSafeguards` | dva_s7_5_a_each_included_detail_requires_order_term_necessity; dva_s7_5_b_direction_requires_same_protected_person_and_DVA_court; dva_s7_5_c_address_rule_requires_DVA_child; dva_s7_5_c_address_rule_binds_same_order_and_protected_person; child inquiry/no-inquiry and protected-address regressions |
| `DVA:s-7:L1554:a` | s 7(5)(a) | `DVAActOnly.Section7AddressProtection`, `DVAActOnly.Section7ChildSafeguards` | dva_s7_5_a_each_included_detail_requires_order_term_necessity; dva_s7_5_b_direction_requires_same_protected_person_and_DVA_court; dva_s7_5_c_address_rule_requires_DVA_child; dva_s7_5_c_address_rule_binds_same_order_and_protected_person; child inquiry/no-inquiry and protected-address regressions |
| `DVA:s-7:L1559:b` | s 7(5)(b) | `DVAActOnly.Section7AddressProtection`, `DVAActOnly.Section7ChildSafeguards` | dva_s7_5_a_each_included_detail_requires_order_term_necessity; dva_s7_5_b_direction_requires_same_protected_person_and_DVA_court; dva_s7_5_c_address_rule_requires_DVA_child; dva_s7_5_c_address_rule_binds_same_order_and_protected_person; child inquiry/no-inquiry and protected-address regressions |
| `DVA:s-7:L1564:c` | s 7(5)(c) | `DVAActOnly.Section7AddressProtection`, `DVAActOnly.Section7ChildSafeguards` | dva_s7_5_a_each_included_detail_requires_order_term_necessity; dva_s7_5_b_direction_requires_same_protected_person_and_DVA_court; dva_s7_5_c_address_rule_requires_DVA_child; dva_s7_5_c_address_rule_binds_same_order_and_protected_person; child inquiry/no-inquiry and protected-address regressions |
| `DVA:s-7:L1569:6` | s 7(6) | `DVAActOnly.Section7ChildSafeguards` | dva_s7_6_contact_power_requires_DVA_child_and_same_child; dva_s7_6_contact_power_requires_DVA_qualified_court; dva_s7_6_contact_power_requires_contact_conditions_to_be_court_specified; dva_s7_6_contact_power_requires_court_best_interests_finding; U-142 same protection-order/respondent binding and negative mismatch regressions pass exact-head CI |
| `DVA:s-7:L1571:a` | s 7(6)(a) | `DVAActOnly.Section7ChildSafeguards` | dva_s7_6_contact_power_requires_DVA_child_and_same_child; dva_s7_6_contact_power_requires_DVA_qualified_court; dva_s7_6_contact_power_requires_contact_conditions_to_be_court_specified; dva_s7_6_contact_power_requires_court_best_interests_finding; U-142 same protection-order/respondent binding and negative mismatch regressions pass exact-head CI |
| `DVA:s-7:L1573:b` | s 7(6)(b) | `DVAActOnly.Section7ChildSafeguards` | dva_s7_6_contact_power_requires_DVA_child_and_same_child; dva_s7_6_contact_power_requires_DVA_qualified_court; dva_s7_6_contact_power_requires_contact_conditions_to_be_court_specified; dva_s7_6_contact_power_requires_court_best_interests_finding; U-142 same protection-order/respondent binding and negative mismatch regressions pass exact-head CI |
| `DVA:s-7:L1575:7` | s 7(7) | `DVAActOnly.Section7OtherRemedies` | dva_s7_7_a_prohibits_refusal_merely_because_other_remedies_exist; dva_s7_7_b_opinion_triggers_mandatory_limited_period_order; negative opinion/identity/period regressions |
| `DVA:s-7:L1576:a` | s 7(7)(a) | `DVAActOnly.Section7OtherRemedies` | dva_s7_7_a_prohibits_refusal_merely_because_other_remedies_exist; dva_s7_7_b_opinion_triggers_mandatory_limited_period_order; negative opinion/identity/period regressions |
| `DVA:s-7:L1578:i` | s 7(7)(a)(i) | `DVAActOnly.Section7OtherRemedies` | dva_s7_7_a_prohibits_refusal_merely_because_other_remedies_exist; dva_s7_7_b_opinion_triggers_mandatory_limited_period_order; negative opinion/identity/period regressions |
| `DVA:s-7:L1580:ii` | s 7(7)(a)(ii) | `DVAActOnly.Section7OtherRemedies` | dva_s7_7_a_prohibits_refusal_merely_because_other_remedies_exist; dva_s7_7_b_opinion_triggers_mandatory_limited_period_order; negative opinion/identity/period regressions |
| `DVA:s-7:L1585:b` | s 7(7)(b) | `DVAActOnly.Section7OtherRemedies` | dva_s7_7_a_prohibits_refusal_merely_because_other_remedies_exist; dva_s7_7_b_opinion_triggers_mandatory_limited_period_order; negative opinion/identity/period regressions |
| `DVA:component:s-8` | s 8 | `DVAActOnly.Section8WarrantLifecycle`, `DVAActOnly.Section8BreachResponse`, `DVAActOnly.Section8PrescribedLink` | component scope; child source units mapped below; active core imports verified |
| `DVA:s-8:L1594:1` | s 8(1) | `DVAActOnly.Section8WarrantLifecycle`, `DVAActOnly.Section8PrescribedLink` | dva_s8_1_protection_order_requires_both_warrant_orders; dva_s8_1_execution_suspension_tracks_section7_compliance; prescribed form and s5-interim/s6-final source regressions |
| `DVA:s-8:L1597:a` | s 8(1)(a) | `DVAActOnly.Section8WarrantLifecycle`, `DVAActOnly.Section8PrescribedLink` | dva_s8_1_protection_order_requires_both_warrant_orders; dva_s8_1_execution_suspension_tracks_section7_compliance; prescribed form and s5-interim/s6-final source regressions |
| `DVA:s-8:L1600:b` | s 8(1)(b) | `DVAActOnly.Section8WarrantLifecycle`, `DVAActOnly.Section8PrescribedLink` | dva_s8_1_protection_order_requires_both_warrant_orders; dva_s8_1_execution_suspension_tracks_section7_compliance; prescribed form and s5-interim/s6-final source regressions |
| `DVA:s-8:L1604:2` | s 8(2) | `DVAActOnly.Section8WarrantLifecycle` | dva_s8_2_warrant_remains_in_force_until_statutory_termination; set-aside and post-execution-cancellation routes |
| `DVA:s-8:L1607:3` | s 8(3) | `DVAActOnly.Section8WarrantLifecycle` | dva_s8_3_affidavit_triggers_further_warrant_for_same_parties; dva_s8_3_further_warrant_affidavit_belongs_to_same_complainant; prescribed-form and old/new-warrant identity regressions |
| `DVA:s-8:L1611:a` | s 8(3)(a) | `DVAActOnly.Section8WarrantLifecycle` | dva_s8_3_affidavit_triggers_further_warrant_for_same_parties; dva_s8_3_further_warrant_affidavit_belongs_to_same_complainant; prescribed-form and old/new-warrant identity regressions |
| `DVA:s-8:L1613:b` | s 8(3)(b) | `DVAActOnly.Section8WarrantLifecycle` | dva_s8_3_affidavit_triggers_further_warrant_for_same_parties; dva_s8_3_further_warrant_affidavit_belongs_to_same_complainant; prescribed-form and old/new-warrant identity regressions |
| `DVA:s-8:L1615:4` | s 8(4) | `DVAActOnly.Section8BreachResponse`, `DVAActOnly.Section8PrescribedLink` | dva_s8_4_a_warrant_handover_requires_prescribed_breach_affidavit; dva_s8_4_b_reasonable_grounds_require_immediate_arrest; dva_s8_4_c_insufficient_grounds_require_immediate_notice; dva_s8_4_d_duplicate_original_has_prima_facie_effect; identity, notice, immediate forwarding and branch regressions |
| `DVA:s-8:L1616:a` | s 8(4)(a) | `DVAActOnly.Section8BreachResponse`, `DVAActOnly.Section8PrescribedLink` | dva_s8_4_a_warrant_handover_requires_prescribed_breach_affidavit; dva_s8_4_b_reasonable_grounds_require_immediate_arrest; dva_s8_4_c_insufficient_grounds_require_immediate_notice; dva_s8_4_d_duplicate_original_has_prima_facie_effect; identity, notice, immediate forwarding and branch regressions |
| `DVA:s-8:L1621:b` | s 8(4)(b) | `DVAActOnly.Section8BreachResponse`, `DVAActOnly.Section8PrescribedLink` | dva_s8_4_a_warrant_handover_requires_prescribed_breach_affidavit; dva_s8_4_b_reasonable_grounds_require_immediate_arrest; dva_s8_4_c_insufficient_grounds_require_immediate_notice; dva_s8_4_d_duplicate_original_has_prima_facie_effect; identity, notice, immediate forwarding and branch regressions |
| `DVA:s-8:L1626:c` | s 8(4)(c) | `DVAActOnly.Section8BreachResponse`, `DVAActOnly.Section8PrescribedLink` | dva_s8_4_a_warrant_handover_requires_prescribed_breach_affidavit; dva_s8_4_b_reasonable_grounds_require_immediate_arrest; dva_s8_4_c_insufficient_grounds_require_immediate_notice; dva_s8_4_d_duplicate_original_has_prima_facie_effect; identity, notice, immediate forwarding and branch regressions |
| `DVA:s-8:L1629:i` | s 8(4)(c)(i) | `DVAActOnly.Section8BreachResponse`, `DVAActOnly.Section8PrescribedLink` | dva_s8_4_a_warrant_handover_requires_prescribed_breach_affidavit; dva_s8_4_b_reasonable_grounds_require_immediate_arrest; dva_s8_4_c_insufficient_grounds_require_immediate_notice; dva_s8_4_d_duplicate_original_has_prima_facie_effect; identity, notice, immediate forwarding and branch regressions |
| `DVA:s-8:L1632:ii` | s 8(4)(c)(ii) | `DVAActOnly.Section8BreachResponse`, `DVAActOnly.Section8PrescribedLink` | dva_s8_4_a_warrant_handover_requires_prescribed_breach_affidavit; dva_s8_4_b_reasonable_grounds_require_immediate_arrest; dva_s8_4_c_insufficient_grounds_require_immediate_notice; dva_s8_4_d_duplicate_original_has_prima_facie_effect; identity, notice, immediate forwarding and branch regressions |
| `DVA:s-8:L1636:iii` | s 8(4)(c)(iii) | `DVAActOnly.Section8BreachResponse`, `DVAActOnly.Section8PrescribedLink` | dva_s8_4_a_warrant_handover_requires_prescribed_breach_affidavit; dva_s8_4_b_reasonable_grounds_require_immediate_arrest; dva_s8_4_c_insufficient_grounds_require_immediate_notice; dva_s8_4_d_duplicate_original_has_prima_facie_effect; identity, notice, immediate forwarding and branch regressions |
| `DVA:s-8:L1640:d` | s 8(4)(d) | `DVAActOnly.Section8BreachResponse`, `DVAActOnly.Section8PrescribedLink` | dva_s8_4_a_warrant_handover_requires_prescribed_breach_affidavit; dva_s8_4_b_reasonable_grounds_require_immediate_arrest; dva_s8_4_c_insufficient_grounds_require_immediate_notice; dva_s8_4_d_duplicate_original_has_prima_facie_effect; identity, notice, immediate forwarding and branch regressions |
| `DVA:s-8:L1646:5` | s 8(5) | `DVAActOnly.Section8BreachResponse` | dva_s8_5_requires_all_four_harm_factors_to_be_considered; four separate negative factor-omission regressions; risk/prior-harm subject identity |
| `DVA:s-8:L1649:a` | s 8(5)(a) | `DVAActOnly.Section8BreachResponse` | dva_s8_5_requires_all_four_harm_factors_to_be_considered; four separate negative factor-omission regressions; risk/prior-harm subject identity |
| `DVA:s-8:L1652:b` | s 8(5)(b) | `DVAActOnly.Section8BreachResponse` | dva_s8_5_requires_all_four_harm_factors_to_be_considered; four separate negative factor-omission regressions; risk/prior-harm subject identity |
| `DVA:s-8:L1654:c` | s 8(5)(c) | `DVAActOnly.Section8BreachResponse` | dva_s8_5_requires_all_four_harm_factors_to_be_considered; four separate negative factor-omission regressions; risk/prior-harm subject identity |
| `DVA:s-8:L1656:d` | s 8(5)(d) | `DVAActOnly.Section8BreachResponse` | dva_s8_5_requires_all_four_harm_factors_to_be_considered; four separate negative factor-omission regressions; risk/prior-harm subject identity |
| `DVA:s-8:L1660:6` | s 8(6) | `DVAActOnly.Section8BreachResponse` | dva_s8_6_warrant_handover_triggers_charge_rights_explanation; same-member and complainant identity; not-applicable boundary regression |
| `DVA:component:s-9` | s 9 | `DVAActOnly.Section9WeaponSeizure`, `DVAActOnly.Weapon` | component scope; child source units mapped below; active core imports verified |
| `DVA:s-9:L1668:1` | s 9(1) | `DVAActOnly.Section9WeaponSeizure`, `DVAActOnly.Weapon` | dva_s9_1_mandatory_trigger_requires_seizure_order; dva_s9_1_seizure_order_requires_weapon_and_statutory_ground; domestic-relationship target/subject binds to complainant (U-143); three possession-risk grounds, threat-target and best-interests classes; weapon possession/control, affidavit and order identity regressions |
| `DVA:s-9:L1674:a` | s 9(1)(a) | `DVAActOnly.Section9WeaponSeizure`, `DVAActOnly.Weapon` | dva_s9_1_mandatory_trigger_requires_seizure_order; dva_s9_1_seizure_order_requires_weapon_and_statutory_ground; domestic-relationship target/subject binds to complainant (U-143); three possession-risk grounds, threat-target and best-interests classes; weapon possession/control, affidavit and order identity regressions |
| `DVA:s-9:L1678:b` | s 9(1)(b) | `DVAActOnly.Section9WeaponSeizure`, `DVAActOnly.Weapon` | dva_s9_1_mandatory_trigger_requires_seizure_order; dva_s9_1_seizure_order_requires_weapon_and_statutory_ground; domestic-relationship target/subject binds to complainant (U-143); three possession-risk grounds, threat-target and best-interests classes; weapon possession/control, affidavit and order identity regressions |
| `DVA:s-9:L1681:i` | s 9(1)(b)(i) | `DVAActOnly.Section9WeaponSeizure`, `DVAActOnly.Weapon` | dva_s9_1_mandatory_trigger_requires_seizure_order; dva_s9_1_seizure_order_requires_weapon_and_statutory_ground; domestic-relationship target/subject binds to complainant (U-143); three possession-risk grounds, threat-target and best-interests classes; weapon possession/control, affidavit and order identity regressions |
| `DVA:s-9:L1683:ii` | s 9(1)(b)(ii) | `DVAActOnly.Section9WeaponSeizure`, `DVAActOnly.Weapon` | dva_s9_1_mandatory_trigger_requires_seizure_order; dva_s9_1_seizure_order_requires_weapon_and_statutory_ground; domestic-relationship target/subject binds to complainant (U-143); three possession-risk grounds, threat-target and best-interests classes; weapon possession/control, affidavit and order identity regressions |
| `DVA:s-9:L1685:iii` | s 9(1)(b)(iii) | `DVAActOnly.Section9WeaponSeizure`, `DVAActOnly.Weapon` | dva_s9_1_mandatory_trigger_requires_seizure_order; dva_s9_1_seizure_order_requires_weapon_and_statutory_ground; domestic-relationship target/subject binds to complainant (U-143); three possession-risk grounds, threat-target and best-interests classes; weapon possession/control, affidavit and order identity regressions |
| `DVA:s-9:L1687:2` | s 9(2) | `DVAActOnly.Section9WeaponSeizure` | dva_s9_2_paragraph_a_weapon_must_be_retained_and_record_referred; firearm-class restriction; same evidence record to clerk referral, station commander and National Commissioner |
| `DVA:s-9:L1694:3` | s 9(3) | `DVAActOnly.Section9WeaponSeizure` | dva_s9_3_other_object_requires_marked_police_custody; same-weapon marking/custody/return/forfeiture; U-144 forbids simultaneous returned/forfeited state; respondent-or-owner recipient; court identity, return conditions and three forfeiture grounds |
| `DVA:s-9:L1697:a` | s 9(3)(a) | `DVAActOnly.Section9WeaponSeizure` | dva_s9_3_other_object_requires_marked_police_custody; same-weapon marking/custody/return/forfeiture; U-144 forbids simultaneous returned/forfeited state; respondent-or-owner recipient; court identity, return conditions and three forfeiture grounds |
| `DVA:s-9:L1700:b` | s 9(3)(b) | `DVAActOnly.Section9WeaponSeizure` | dva_s9_3_other_object_requires_marked_police_custody; same-weapon marking/custody/return/forfeiture; U-144 forbids simultaneous returned/forfeited state; respondent-or-owner recipient; court identity, return conditions and three forfeiture grounds |
| `DVA:s-9:L1706:i` | s 9(3)(b)(i) | `DVAActOnly.Section9WeaponSeizure` | dva_s9_3_other_object_requires_marked_police_custody; same-weapon marking/custody/return/forfeiture; U-144 forbids simultaneous returned/forfeited state; respondent-or-owner recipient; court identity, return conditions and three forfeiture grounds |
| `DVA:s-9:L1709:ii` | s 9(3)(b)(ii) | `DVAActOnly.Section9WeaponSeizure` | dva_s9_3_other_object_requires_marked_police_custody; same-weapon marking/custody/return/forfeiture; U-144 forbids simultaneous returned/forfeited state; respondent-or-owner recipient; court identity, return conditions and three forfeiture grounds |
| `DVA:s-9:L1712:iii` | s 9(3)(b)(iii) | `DVAActOnly.Section9WeaponSeizure` | dva_s9_3_other_object_requires_marked_police_custody; same-weapon marking/custody/return/forfeiture; U-144 forbids simultaneous returned/forfeited state; respondent-or-owner recipient; court identity, return conditions and three forfeiture grounds |

## Reverse traceability: active modules to source-unit groups

| Active module | Source-unit group | Reverse map |
|---|---|---|
| `DVAActOnly.Section7SharedResidenceHousingPayments` | s 7(1)(c), (3) | Shared-residence prohibition and both rent/mortgage payment categories; positive alternatives and finance-factor negatives. |
| `DVAActOnly.Section7EmergencyMonetaryRelief` | s 7(4) | Compensation/maintenance relief, court qualification, beneficiary and party-finance joins. |
| `DVAActOnly.Section7SubstanceAbuseEnquiry` | s 7(4A) | Appearance, warrant, prosecutor report, contextual application and hearing-record production. |
| `DVAActOnly.Section7AddressProtection` | s 7(5)(a)–(b) | Default omission, necessity exception and protective directions. |
| `DVAActOnly.Section7ChildSafeguards` | s 7(5)(c), (6) | Child-address non-disclosure and child-contact best-interests decision; U-142 adds the same protection-order/respondent link (pending CI). |
| `DVAActOnly.Section7OtherRemedies` | s 7(7) | Prohibited refusal and mandatory limited-period order when both opinion elements hold. |
| `DVAActOnly.Section8WarrantLifecycle` | s 8(1)–(3) | Mandatory authorisation/suspension orders, warrant duration, further warrant and same-party identity. |
| `DVAActOnly.Section8BreachResponse` | s 8(4)–(6) | Handover, harm assessment, arrest/notice branches, duplicate-original forwarding, charge-rights explanation. |
| `DVAActOnly.Section8PrescribedLink` | s 8(1), (4)–(6) | Prescribed-form and manner consumers. |
| `DVAActOnly.Section9WeaponSeizure` | s 9(1)–(3) | Mandatory seizure, firearm-class retention/referral, other-object custody/return/forfeiture. |
| `DVAActOnly.Weapon` | s 9(1)–(3) | Section 1 weapon classification and class-specific handling link. |

All modules listed above are directly imported by `DomesticViolenceActCore.lean`. This confirms active-core reachability, not by itself full semantic acceptance.

## Semantic boundaries and review focus

1. **s 7(3):** rent and mortgage are separate selectable payment kinds; either or both may be ordered. Both parties' financial needs and resources must be considered, and the obligation must be bound to the same shared-residence prohibition, parties and respondent.
2. **s 7(4):** compensation and maintenance are separate section 1 relief categories. Keep the DVA-qualified court and same-party financial-needs links; do not treat eligibility to make an order as an obligation to make one.
3. **s 7(4A):** appearance order, warrant on failure to appear, prosecutor's report, contextual application of the external Act and hearing-record production are separate events. Do not import the external Act's substantive procedures beyond the DVA cross-reference.
4. **s 7(5):** default address/contact-detail omission, necessity exception, discretionary safety direction and child-address non-disclosure are distinct. Paragraph (c) names physical, home and work addresses, not study/contact details.
5. **s 7(6):** refusal of contact and conditional contact are alternatives; child identity and best-interests finding must match. U-142 additionally binds the respondent and order identity; its active-core composition and exact-head CI passed at 1633c86cad84dbbffa017595d3802bd20d130703.
6. **s 7(7):** other remedies alone cannot justify refusal. The limited-period duty arises only when both statutory opinion elements hold and binds the same provision, order, period and party.
7. **s 8(1)–(3):** authorisation and suspension orders are both mandatory; execution suspension tracks s 7 compliance; warrant remains in force until one of the two statutory termination routes; further warrant requires the same complainant and prescribed affidavit.
8. **s 8(4)–(6):** preserve the reasonable-grounds arrest versus insufficient-grounds immediate notice split; four s 8(5) considerations; notice contents and duplicate-original immediate forwarding; charge-rights explanation when applicable. Keep member, warrant, complainant, respondent and clerk identities continuous.
9. **s 9(1):** the seizure trigger is mandatory once the court is satisfied on evidence that a qualifying weapon is in respondent possession/control and one of the statutory grounds holds. The threat ground applies whether or not the threat was made by means of the seized weapon.
10. **s 9(2)–(3):** firearm-class weapons are retained by SAPS and the same evidence record is referred to the station commander and National Commissioner; residual weapons receive distinctive marking and police custody, with court-controlled return and forfeiture. The return recipient depends on whether the respondent owns the weapon.

## Current disposition

**Source-unit mapping: 56/56 rows assigned to active modules and evidence.**  
**Active-core composition: imports verified.**  
**Source/version review: linked to the dedicated Gazette and primary-source reconciliations.**  
**Batch 6 AR-051–AR-060: ACCEPTED** for source-unit mapping, semantic model coverage, reverse traceability and executable verification.

Acceptance requires every row's source/version and semantic assertions to be checked, all identified gaps corrected or explicitly held, positive/negative/boundary tests, reverse traceability and exact-head full CI. The 720/720 whole-Act source-path mapping is not whole-Act semantic acceptance.


## Inventory denominator correction

The first source-register reconciliation produced an intermediate count of 50 rows. This was superseded when s 7(4A) and its five child units were included; the final denominator is 56, and the matrix above includes all 56.


## U-143 — s 9(1) domestic-relationship identity gap (1 January 2027)

The source review identified an underconstrained identity category in s 9(1)(a) and (b): the model used opaque boolean fields instead of linking the "person in the domestic relationship" to the complainant identity under the section 1 definition. Removed both booleans; threat target and best-interests subject now require identity equality with the complainant. Added positive and negative regressions for each. Code commit `b69ddcca64507598df7409255f1b02159cb3a0e4`; exact-head CI pending. U-143 is open pending verification.


## U-143 closure — s 9(1) domestic-relationship identity

The section 1 domestic relationship is between complainant and respondent. The model no longer accepts an opaque boolean for the "person in the domestic relationship": s 9(1)(a) target and s 9(1)(b) subject now equal the complainant identity. The positive and mismatch regressions pass exact-head full CI at code head `1633c86cad84dbbffa017595d3802bd20d130703` ([53057306628](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53057306628)). U-143 is closed for implementation/executable verification. Batch 6 remains in progress pending all other 56-row source, semantic and reverse-traceability gates.


## U-144 — s 9(3) returned/forfeited state gap

The prior model admitted a weapon simultaneously marked as returned and subject to forfeiture. The forfeiture branch now requires that the weapon has not already been returned; three positive forfeiture fixtures were corrected, and a negative regression rejects the conflicting state. Code commit `e6029f08987ee5509ae728d74ef838c542167b9f`; exact-head CI pending. U-144 is open until verification passes.


## U-144 closure — s 9(3) return/forfeiture state

The model now requires `¬ weaponReturned` for forfeiture. Positive examples were updated and the returned/forfeited conflict is rejected by a negative regression. Exact-head full CI passed at `e6029f08987ee5509ae728d74ef838c542167b9f` ([53057417927](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53057417927)). U-144 is closed for implementation and executable verification; the Batch 6 row remains open pending the full batch acceptance gate.


## Batch 6 verified corrections status

U-142 (s 7(6)), U-143 (s 9(1)(a)/(b)) and U-144 (s 9(3)) are closed for implementation and executable verification. U-142/U-143 passed exact-head full CI at `1633c86cad84dbbffa017595d3802bd20d130703`; U-144 passed at `e6029f08987ee5509ae728d74ef838c542167b9f`. Batch 6 remains IN PROGRESS: the 56 source-unit slice still requires complete row-by-row source/semantic review, explicit proof/regression acceptance, reverse-traceability audit and one final exact-head full CI for the completed batch.


## Batch 6 acceptance — 1 January 2027

**Disposition: ACCEPTED for AR-051–AR-060.**

- [x] 56/56 canonical source-register rows mapped, including s 7(4A) and its five child units.
- [x] Source/version boundaries reconciled against the primary-source/Gazette records named above; Act 14/2021 s 28(1) commencement holds retained.
- [x] All mapped model modules are reachable from `DomesticViolenceActCore.lean`.
- [x] Per-unit proof/test evidence and semantic boundaries recorded; U-142 (s 7(6)), U-143 (s 9(1)) and U-144 (s 9(3)) are closed.
- [x] s 7(4A) appearance, warrant, report, contextual-deeming, certification and child-address branches have positive, negative and boundary regressions.
- [x] Exact-head full CI passed at code head `65ea40cbb9c324a7a7bb36af7b6fe43a0b62a1f5` ([53058619786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53058619786)), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory.

This acceptance does not close U-145's separate B1 locator/nested-register/B1–B2 alignment issue, the remaining AR-061–AR-093 programme, 720-row source-path provenance, whole-Act definition-consumer audit, commencement holds or independent legal review.
