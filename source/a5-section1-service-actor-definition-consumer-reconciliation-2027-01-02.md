# A5 / U-157 tranche — section 1 service-actor definition consumers (clerk, sheriff, peace officer)

**Date:** 2 January 2027  
**Definitions:** s 1(1) “clerk of the court”, “peace officer”, “sheriff”  
**Consumers:** ss 5(3)(a), 5(4)(a), 6(5)(a)–(b), 13(1)(a)–(c)

## Scope and method

This tranche reconciles the three DVA-defined service-actor classes against the active DVA-only s 5/s 6/s 13 service models. It is not an attempt to formalise the external Sheriffs Act, Criminal Procedure Act, or other incorporated enactment. Those qualifications remain opaque evidence inputs under the DVA-only mandate.

## Findings and active consumers

### Clerk of the court

- The s 5(4)(a) clerk-directed show-cause route consumes the DVA clerk qualification and binds the clerk facts to the clerk identity.
- U-239 joins the s 10(3) varied/set-aside outcome notice to s 13(1)(a) ordinary service on both parties. The s 10(3) clerk remains responsible for causing the notice to be served; each actual s 13 service independently uses a qualified clerk, sheriff or peace officer. The composition binds the same notice document and correct recipient and preserves the s 10(3) clerk facts. Exact-head full CI [53234234828](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234234828) passed.
- U-240 joins the s 4A(8) notice to s 13(1)(a) ordinary service on the station commander and respondent. It binds the same notice document, each correct recipient and each corresponding service event; both service actors independently satisfy the s 13 DVA qualification. No same-actor rule is inferred. Exact-head full CI [53234898809](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234898809) passed.
- U-241 adds the s 5(7)(c) complainant-side certified-order and original-warrant service as two separate s 13(1)(a) ordinary-service documents. Both bind to the same complainant and s 5(7)(c) service event; actual s 13 actors may be clerk, sheriff or peace officer, each independently qualified. Exact-head full CI [53236428227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53236428227) passed every gate, including executable model inventory.
- U-242 closes the analogous evidence-level gap for the s 6(5)(b) certified final-order copy and original warrant: separate typed s 13 prescribed-manner evidence is bound to each exact service record, document and event. Accepted code head `d7f65b9f297a1139c745af464a81605ca0055cd5`; exact-head full CI [53238935125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238935125) passed every gate, including executable model inventory.
- U-234 joins the triggered s 13(1)(a) ordinary-service record to the exact same clerk facts and actor identity. The no-directed-service branch remains conditional.
- U-234 active-core projection: `act_only_core_s13_s5_no_order_ordinary_service_uses_same_notice_respondent_event_and_clerk`.

### Peace officer

- The s 5(3)(a) and s 6(5)(a)–(b) service actor models retain the court-identification condition for the peace-officer route.
- U-240 preserves the peace-officer as one of the s 13(1)(a) permitted service alternatives for the s 4A(8) notice; its actual qualification remains a DVA evidence input.
- The s 13(1)(a)–(b) actor definition is separately typed; it does not import an additional court-identification condition absent from the s 13 text.
- U-232 and U-233 map the s 6/s 5 peace-officer actor route to the corresponding s 13 peace-officer route while preserving the same actor identity. The two route predicates remain distinct; no external qualification is formalised.

### Sheriff

- The s 5(3)(a) and s 6(5)(a)–(b) service routes retain the DVA sheriff qualification and the same-actor identity.
- U-232 and U-233 match the s 6/s 5 sheriff route to the s 13 sheriff route and preserve actor identity.
- Appointed-sheriff and acting-sheriff routes remain separate evidence alternatives; actual appointment and external statutory status are opaque.
- U-240 preserves the sheriff as one of the s 13(1)(a) permitted service alternatives for the s 4A(8) notice; no same-actor requirement is added.

## Identity and route evidence

| Increment | Active-core theorem | Exact-head CI |
|---|---|---|
| U-232 s 6(5)(a) original-order ordinary service | `act_only_core_s13_s6_ordinary_service_uses_same_original_order_recipient_event_and_actor` | [53219431882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219431882) |
| U-233 s 5(2)/(3)(a) interim-order ordinary service | `act_only_core_s13_s5_ordinary_service_uses_same_interim_order_respondent_event_and_actor` | [53219806612](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219806612) |
| U-234 s 5(4)(a) show-cause ordinary service | `act_only_core_s13_s5_no_order_ordinary_service_uses_same_notice_respondent_event_and_clerk` | [53220304543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53220304543) |
| U-235 s 6(5)(b) complainant copy/warrant ordinary service | `act_only_core_s13_s6_complainant_ordinary_service_uses_same_copy_warrant_recipient_and_effective_actor` (including both route projections) | [53222842204](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53222842204) |
| U-236 s 5(4)(a) application/affidavit packet ordinary service | `act_only_core_s13_s5_no_order_application_packet_uses_same_application_respondent_event_and_clerk` | [53223034438](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53223034438) |

All listed exact-head runs passed the DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory.

## Disposition

**Accepted bounded consumer reconciliation:** s 5/s 6/s 13 ordinary service links for the clerk, sheriff and peace-officer actor routes now have explicit same-actor/route continuity where the source permits it, including the s 6(5)(b) complainant-side copy/warrant route with the effective same-actor or recipient-specific override preserved, and the s 5(4)(a) application/affidavit packet joined to the same clerk-directed service event. The section 1 matrix has been updated with the active consumer/theorem references.

**Still open:** the full 52-term definition-consumer audit; complete 184-node section 1 definition-unit semantic/source-version/proof/test reconciliation; all other 693 nested-unit source-to-predicate/test and reverse mapping; cross-section semantic-vacuity and chronology; retained legal/commencement holds; and independent qualified South African legal review. This tranche does not close A5 or U-157 globally.

- U-243–U-246 add typed prescribed-manner evidence to the earlier ordinary-service joins: s 6(5)(a) respondent original order, s 5(2)/(3)(a) respondent interim order, and the conditional s 5(4)(a) show-cause notice and application/affidavit packet. Each prescribed-link record is bound to the exact original service facts; no evidence is required when the s 5(4)(a) clerk-service trigger is absent. Code head `e442ec32c7f88d80d2c121bfab09726fc48be143`; exact-head CI [53239381599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53239381599) passed the formalisation build; executable model inventory is pending.