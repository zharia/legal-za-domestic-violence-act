# Section 5B(11)(c) removal-command compliance and variation identity

**Date:** 25 December 2026  
**DVA anchors:** ss 5B(6)(a), 5B(6)(d), 5B(11)(c), 17(3).  
**Model:** `DomesticViolence/ElectronicCommunications.lean`.

## Statutory rule

Section 5B(11)(c) criminalises failure to comply with an order under subsection (6)(a) to remove or disable access to the identified electronic communication, or with a variation made under subsection (6)(d). The subsection (6)(d) power also permits setting aside the order. A set-aside must not be modelled as a continuing operative removal command.

## Implementation

Added `Section5BRemovalCommandSource`, distinguishing an original subsection (6)(a) order from a subsection (6)(d) variation order. `Section5BRemovalCommandComplianceAssessment` records the command, its order and communication identities, the provider and recipient, actor/provider relationship, hosting/disclosure nexus, operative-command status, and whether removal/disablement occurred immediately.

`Section5BRemovalCommandIdentityLinked` requires the correct originating order route, an operative removal command, the provider's hosting/disclosure nexus, provider/recipient identity continuity and actor qualification. The offence predicate requires an operative command and either non-performance or failure of immediate performance. The set-aside outcome is excluded from the variation route. The resulting predicate is projected to the existing s 17(3) failure class.

## Regressions

Positive cases cover an original order and a variation order; negative cases cover set-aside, immediate compliance and wrong order recipient; actor tests cover a provider and an employee with/without the employment relationship. Exact-head CI pending.

## Boundaries and review points

The Act says "immediately" but does not prescribe a numerical number of hours in s 5B(6)(a); the model therefore uses a qualitative evidence input and invents no numerical deadline. The `operativeRemovalCommand` and immediate-performance facts require evidence from the actual order and execution record. Identity tokens are correlation keys, not authentication. Independent legal review should confirm the treatment of a subsection (6)(d) order that varies (rather than sets aside) the original command, and whether the record schema should distinguish the variation's precise operative terms from the original command. Full source/form/service and evidence-provenance audit remains open.


**Verification:** exact-head full CI [51836758265](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51836758265) passed for code head `ed24c44729152beafbced7a0c4779810c0b72ed1`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
