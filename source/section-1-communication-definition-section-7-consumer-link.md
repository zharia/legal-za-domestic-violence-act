# Section 1 communication definitions → section 7(1)(gA) consumer link

**Review date:** 23 December 2026  
**Checklist:** A5 — definitions and interpretive provisions  
**DVA anchors:** s 1(1), “electronic communication”, “communication”, and “disclose by means of an electronic communications service”; s 7(1)(gA).  
**Primary source:** Act 14 of 2021 ss 2 and 13(a), GG 45824, 28 January 2022, printed pp. 6–8 and 44–46.  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419.  
**Source records:** `source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md`; `source/section-7-exact-gazette-collation.md`.

## Statutory distinction

Section 7(1)(gA) permits a protection-order prohibition against either:

1. disclosing any **electronic communication**; or
2. making available any **communication**,

as may be specified in the protection order.

The two nouns are not interchangeable. The DVA's s 1 definition of “electronic communication” requires an electronic representation disclosed by means of a qualifying electronic communications service. The separate general definition of “communication” concerns information or ideas imparted by non-electronic means and expressly excludes electronic communications. The defined disclosure-by-service concept separately distinguishes direct sending from storage and link disclosure; view/copy/download accessibility applies to the storage and link alternatives, not direct sending.

The section 7 consumer link therefore preserves the two statutory object classes. It does not treat the second limb as a catch-all that can absorb electronic communications, nor does it import the storage/link accessibility requirement into the electronic-communication definition.

## Lean connection

`DomesticViolence/ProtectionOrders.lean` now defines:

- `Section7CommunicationEvidence`, a disjoint evidence sum for the electronic-communication limb and the non-electronic communication limb;
- `Section7CommunicationEvidence.Qualifies`, which delegates to `IsDvaElectronicCommunication` or `IsDvaCommunication` respectively;
- `Section7CommunicationDefinitionLink`, which links the evidence to the s 7 communication prohibition, requires the communication to be specified in the protection order, and requires the order's communication identity to match the evidence identity.

This is a definition-to-consumer link. It does not decide whether a particular protection order should be issued, what terms are necessary, whether a communication was in fact disclosed, or whether the evidence is authentic.

## Regressions

`DomesticViolence/Verification.lean` now includes:

- a positive electronic-communication route;
- a positive non-electronic communication route;
- rejection where the order does not specify the communication;
- rejection where the order and evidence refer to different communications;
- rejection of an electronic item presented through the general non-electronic “communication” limb; and
- rejection when the evidence is attached to a different section 7 prohibition.

## Limits and disposition

This closes one narrow A5 cross-section consumer gap for s 7(1)(gA). It does not close the full 52-term use reconciliation, A1, A2 or A3; does not formalise the ECA; and does not replace independent South African legal review. The existing s 5B electronic-disclosure link remains separate and unchanged.

**CI status:** code commits `7026d5d4e94778a4bed5e587af84b7f6f00c9e4c` (model) and `05792992103152b655c55ac837314307dd71b885` (regressions) were committed directly to `main`. Exact-head Lean CI passed in [run 51367606350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51367606350) for regression commit `05792992103152b655c55ac837314307dd71b885`. Pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed. This verifies technical compilation and the executable inventory, not legal correctness or statutory completeness.
