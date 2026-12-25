# B1 primary-source reconciliation — electronic communications infrastructure terms

**Review date:** 25 December 2026  
**DVA anchors:** s 1(1), definitions of “electronic communications identity number”, “electronic communications network”, “electronic communications service” and “electronic communications service provider”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed pp. 8–9  
**External source:** Electronic Communications Act 36 of 2005 (ECA), including s 1 and Chapter 3  
**Status:** DVA source hierarchy and semantic composition reconciled; ECA version/licensing evidence and event-level service linkage remain separate obligations.

## 1. Four unnumbered source parents

Each of the four terms is one unnumbered definition parent beneath DVA s 1(1), with no enacted paragraph children.

- **Electronic communications identity number** — a technical identification label representing the origin or destination of an electronic communication. It is not necessarily a telephone number or a natural-person identifier.
- **Electronic communications network** — imports the ECA s 1 electronic-communications-network concept and expressly includes a computer system.
- **Electronic communications service** — a service consisting wholly or mainly of conveyance of electronic communications over an electronic communications network, excluding broadcasting services.
- **Electronic communications service provider** — a person or entity licensed under ECA Chapter 3, or exempted from that licensing, to provide an electronic communications service.

## 2. Semantic correspondence

The existing model has separate types and predicates:
- `ElectronicCommunicationsIdentityNumber` / `IsDvaElectronicCommunicationsIdentityNumber` — origin OR destination label;
- `ElectronicNetworkQualification` / `IsDvaElectronicCommunicationsNetwork` — ECA network OR computer system;
- `ElectronicServiceQualification` / `IsDvaElectronicCommunicationsService` — wholly/mainly conveyance AND qualifying network AND not broadcasting;
- `ElectronicCommunicationsProviderQualification` / `IsDvaElectronicCommunicationsServiceProvider` — person/entity AND ECA Chapter 3 licence OR exemption AND provides the qualifying service.

The identity-number definition is kept separate from the service-provider identity. A technical origin/destination label does not prove who sent, received or provided a communication.

## 3. External-source and temporal boundaries

The DVA imports ECA concepts; this B1 note validates the DVA's source-unit hierarchy and current semantic correspondence only. The current ECA consolidated text, licensing/exemption registers, and any later amendments must be reconciled under E2 before a particular provider or network is treated as qualifying.

The electronic-communication definition's payload openness is recorded separately in `source/b1-primary-source-reconciliation-section-1-electronic-communication-2026-12-25.md`. The disclosure routes are recorded in `source/b1-primary-source-reconciliation-section-1-electronic-disclosure-2026-12-25.md`. This note does not claim that every electronic disclosure event is already joined to a particular network, service, provider and identity number.

## 4. Acceptance

- [x] Validate four unnumbered definition parents and no paragraph children.
- [x] Preserve the technical identity label's origin/destination disjunction.
- [x] Preserve ECA network OR computer-system inclusion.
- [x] Preserve service conveyance, network and broadcasting exclusion elements.
- [x] Preserve provider person/entity and licence OR exemption conditions.
- [ ] Complete ECA version and commencement audit.
- [ ] Reconcile current provider licensing/exemption evidence.
- [ ] Complete event-level joins between disclosure, service, network, provider and identity number.
- [ ] Independent legal review of imported ECA definitions.

**This closes four bounded B1 source hierarchies only; E2, A5 and Act-wide acceptance remain open.**


The current model build passed in run 51771861073. ECA version/licensing and event-level service/provider joins remain open external and consumer obligations.
