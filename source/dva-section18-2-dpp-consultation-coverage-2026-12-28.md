# DVA section 18(2) — complete Directors of Public Prosecutions consultation — 28 December 2026

## Statutory requirement

Section 18(2) requires the National Director of Public Prosecutions, in consultation with the Minister and after consultation with the Directors of Public Prosecutions, to determine prosecution policy and issue policy directives regarding any offence arising from an incident of domestic violence.

The DVA-defined Minister qualification and same-identity link remain in `DVAActOnly/MinisterConsumers.lean`. This increment strengthens the DPP consultation stage: a single Boolean is insufficient to demonstrate that the plural officeholder class has been consulted.

## Act-only representation

Added `DVASection18DPPConsultationCoverage`:
- `requiredDPPIdentities` is the source-evidenced set of DPP identities required for the statutory consultation;
- `consultedDPPIdentities` is the consultation record; and
- `requiredDPPSetComplete` is an opaque evidence input that the required set is complete.

`DVASection18DPPConsultationCoverageComplete` requires a nonempty complete set and consultation of every identity in it. `DVASection18CompleteConsultationFacts` composes that coverage with the existing s 18(2) DVA Minister consultation and policy/directive outputs, and requires DPP consultation to precede policy determination while the Minister participates in that determination. It does **not** impose an order between the Minister and DPP consultation stages.

The DPP set is not hard-coded. No names, count, appointment criteria or NPA Act content are imported. The complete-set evidence remains an external source-backed input.

## Regression coverage

- Positive: all identities in the complete required set appear in the consultation record.
- Negative: one required DPP is omitted.
- Negative: the required DPP universe is not evidenced as complete.
- Negative: DPP consultation after policy determination is rejected. The model does not require the Minister consultation to occur before or after the DPP consultation.
- The existing Minister identity, external NDPP qualification, DPP consultation, policy determination and policy-directive issuance conditions remain composed.

## Implementation

- `DVAActOnly/MinisterConsumers.lean`: DPP coverage and ordered consultation composition.
- `DomesticViolenceActCore.lean`: `act_only_core_s18_2_consults_every_DPP_in_complete_set`.

The earlier legacy model is documented in `source/section-18-2-dpp-consultation-coverage-2026-12-23.md`; this increment brings the complete-set check into the Act-only core. The regression fixture expressly rejects DPP consultation after policy determination, while no order is imposed between Minister consultation and DPP consultation.

## Verification

Implementation commits:
- `4a65814a7398f3c4998d7bc85eb7c583f1144044` — complete-set coverage and regressions.
- `e6f2de79418ed1a37c0ee6a4fbc287dd1ddb1fa6` — Act-only core integration.

Exact-head full CI [52336423117](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52336423117) passed at code head `befcc5b9523620a38f61ff8f868eb340129ec4bd`, including executable model inventory. The later consultation-order correction removes an unsupported ordering between Minister and DPP consultation, explicitly requires DPP consultation before policy determination and requires Minister consultation as part of policy determination. The negative regression for DPP consultation after determination passed exact-head full CI [52337458977](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52337458977) at `ef98b0d44fe3f4c48301949d76dda20a63fc60cb`. No fixed DPP count or identity is assumed. **Current model accepted.**
