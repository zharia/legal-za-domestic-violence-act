# Section 1 electronic communications infrastructure → section 5B event link

**Date:** 25 December 2026  
**DVA anchors:** s 1(1), definitions “disclose by means of an electronic communications service”, “electronic communication”, “electronic communications identity number”, “electronic communications network”, “electronic communications service” and “electronic communications service provider”; s 5B(1)(b)(i) and related provider-direction gateway.  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed pp. 8–10; s 10, printed pp. 38–42.  
**External source boundary:** ECA 36 of 2005, s 1 and Chapter 3 remain external qualification/version inputs.

## Gap

The section 1 predicates represented the disclosure, payload, network, service, provider and technical identity-number definitions separately. The existing s 5B provider link joined provider qualification to the judicial direction gateway, but it did not bind a particular disclosure event to the same electronic communication, qualifying service, network, provider and originating identity-number record. The generic `ElectronicDisclosureFacts` fields could therefore be supplied independently of the typed infrastructure records.

The DVA's general identity-number definition permits a technical label representing origin **or** destination. Section 5B(1)(b)(i), however, specifically requests the identity number **from where** the electronic communication was disclosed. The s 5B consumer must therefore select the origin limb, not accept a destination-only label.

## Implementation

`DomesticViolence/ElectronicCommunications.lean` adds `Section5BDisclosureInfrastructureLink` and `Section5BDisclosureInfrastructureLinkedPermitted`. The composite record carries:

- the s 5B(1) direction gateway;
- the disclosure act and its electronic-communication/service predicates;
- the typed electronic payload;
- the qualifying service and network;
- the licensed-or-exempt provider;
- the originating electronic communications identity number; and
- correlation tokens joining the direction, disclosure, communication, service, network, provider and identity-number event.

The composite predicate preserves the service's broadcasting exclusion, the network's ECA-network OR computer-system route, the provider's Chapter 3 licence OR exemption, and the conditional accessibility requirements for storage/link disclosure. The provider's statutory qualification remains separate from the court's belief that this particular provider can furnish the requested particulars.

The identity number is required to satisfy the general DVA identity-number predicate and the s 5B-specific origin condition. It is not treated as a natural-person identifier. Correlation tokens do not authenticate a provider, communication, subscriber or event.

## Regression coverage

`Verification.lean` adds a positive end-to-end send-to-other-recipient fixture and negative cases for a destination-only identity number, mismatched service/network identity, provider identity substitution, broadcasting service and disclosure-event mismatch. The existing disclosure predicate continues to govern the send/store/link alternatives; the composite link does not make every electronic disclosure elsewhere in the Act subject to a provider or originating-number requirement.

## Boundaries

This is a bounded s 5B(1)(b)(i) consumer link, not an ECA-wide model. Current ECA version, licence/exemption register evidence, actual provider capability, subscriber identity, event authenticity and real-world transmission evidence remain external. The model does not assert that the direction was actually issued or that the provider furnished information.

**Verification — accepted:** exact-head full CI passed for code head `f50ec5b709e695ada00b97292b165250027e7c64` in [run 51830127862](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51830127862), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. U-105 is resolved for this bounded s 5B(1)(b)(i) event join.

## Current Act-only integration status — 28 December 2026

The active build is `DVAActOnly`; the mixed-scope legacy `DomesticViolence` library and its `DomesticViolence/ElectronicCommunications.lean` implementation are not evidence of current Act-only closure. The active consumer is `DVAActOnly/Section5BDirectedParticulars.lean`.

The DVA-only direction gateway consumes `DVASection1ElectronicCommunicationFacts`, which in turn requires the section 1 disclosure predicate and communication-identity continuity. The particulars record separately requires an origin-role identity number and binds its technical label to the assigned-person particulars. This increment adds the missing event join: `originatingIdentityNumberCommunicationIdentity` must equal the communication identity carried by the section 5B direction gateway. A theorem exposes that projection, and a negative regression rejects an origin label attached to a different communication.

**Textual correction:** section 5B(1)(b)(i) asks for “the electronic communications identity number from where the electronic communication originated”. The statutory wording is origin-focused; it does not say “from where ... was disclosed”. The model and this audit use the enacted origin wording. The general section 1 identity-number definition still permits origin OR destination, while this particular consumer selects origin.

This is a bounded DVA-internal consumer join. It does not establish the authenticity of the communication, the real-world assignment of a label, provider records, or external ECA qualification. Those remain evidence/opaque inputs, not imported legal tests.

## Remaining section 5B consumer — subsection (6)(a)

The source-first scan also identifies s 5B(6)(a): where a protection order is issued, the court must at the same time issue the removal/disabling order to the electronic communications service provider whose service is used to host or disclose the electronic communication used to commit domestic violence. Section 5B(12) supplies the DVA's own definition of “host”.

The current `DVAActOnly/Section5BProviderDuties.lean` represents whether a removal/disabling order was served and complied with, but its `DVASection5BRemovalOrderFacts` does not carry the communication, the ordered provider identity, or a typed host/disclose relation. It therefore does not yet prove that the order is directed to the provider identified by the statutory s 5B(6)(a) relation. This is an outstanding consumer link, not a completed part of the origin-number increment.

The next implementation must distinguish the provider whose service was used to disclose the communication from a provider whose service was used to host it. It must preserve the DVA's s 5B(12) host conditions (storage on a DVA electronic communications network used to provide an electronic communications service, with view/copy/download accessibility) without importing the external network definition. It must not presume that the provider directed under s 5B(1)(b) is the same provider as the host/disclosing provider; the DVA's s 5B(1)(b)(v) expressly contemplates identification of the provider whose service was used to host or disclose.

The general section 1 disclosure predicate continues to govern the disclose branch. The host branch must be tied to the same electronic communication identity and its own host facts. No provider/service identity equivalence should be invented where the enacted text does not require it.

**Exact-head verification:** the DVA-only directed-particulars event join and negative mismatched-communication regression passed the full pinned workflow in [run 52277138358](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277138358) at code head `44fde6629c3147d958555766b587fb3715718e58`. The first implementation attempts exposed incorrect conjunction projections; those were corrected, and the cited run is the successful corrected head. The subsequent core-level theorem exposes the same event-identity join from `DomesticViolenceActCore.lean` and passed exact-head full CI [run 52277262855](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277262855).

## Section 5B(6)(a) typed removal-order target implementation — 28 December 2026

Added `DVAActOnly/Section5BRemovalOrderLink.lean` and integrated it into `DomesticViolenceActCore.lean`. The target record binds the protection-order issue, the removal/disabling order issue and their same-time condition; the ordered provider identity; and the ordered communication identity. It requires the typed DVA electronic communication and a qualified DVA electronic communications service provider.

The provider-use alternatives remain distinct:
- **Used to disclose:** the ordered provider's qualifying service identity must match the service identity in the communication's typed section 1 disclosure facts.
- **Used to host:** a typed host record must identify the same communication, a qualifying DVA electronic communications network, at least one view/copy/download capability, and the factual relation that the network is used to provide that provider's service. The host provider need not be the provider whose service was used to disclose the communication.

This preserves the DVA s 5B(12) host definition and the “host OR disclose” alternatives in s 5B(6)(a). It does not force a same-provider identity across the two alternatives, and it does not presume that the provider directed under s 5B(1)(b) is the provider ordered under s 5B(6)(a).

Regressions accept a disclosure-provider target and a distinct host-provider target; reject provider identity mismatch, communication identity mismatch, non-simultaneous issue and host storage without any accessibility capability. The module and core integration passed exact-head full CI [run 52278366613](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52278366613), including the executable model inventory. A later service-identity mismatch regression is also included in that run. The separate section 7 term work is documented independently.

## Section 5B(1)(b)(iii) destination identity join — 28 December 2026

The directed-particulars record already selected a DVA destination-role identity number and bound its owner identity to the complainant named by the direction gateway. It did not yet bind that destination-number record to the same communication event as the origin number. Added `complainantDestinationIdentityNumberCommunicationIdentity`, requiring equality with the gateway communication identity, a projection theorem, a negative mismatched-event regression and a core theorem exposing both endpoint identities together.

The origin and destination technical identity numbers are now each explicitly associated with the same communication identity. The destination number remains associated with the complainant; the origin number remains associated with the person assigned that technical label. The destination-event join passed exact-head full CI [run 52279780464](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279780464), and the core theorem exposing both endpoints passed [run 52279797184](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279797184).


## A5 network-definition consumer identity audit — 29 December 2026

The outstanding A5 network-consumer check covered every direct DVA-only code use found by symbol search:

1. **Section 1 disclosure storage/link routes** in `DVAActOnly/DiscloseByMeansOfElectronicCommunicationsService.lean`: each route carries its own typed DVA network facts, requires the network definition and view/copy/download capability, and the link route binds the stored communication to the same communication identity. The direct-send route does not acquire a network-storage requirement.
2. **Harassment communication routes** in `DVAActOnly/Harassment.lean`: storage and link disclosure alternatives are carried inside the typed electronic communication evidence. The event identity is joined to the same communication, and the disclosure predicate applies the network qualification and capability rules. The service's singular “electronic communication network” condition is not equated with the definition's plural “electronic communications network”; no same-network identity is invented across those distinct textual expressions.
3. **Section 5B(6)(a), read with s 5B(12), host branch** in `DVAActOnly/Section5BRemovalOrderLink.lean`: audit found that the host record carried a network qualification, accessibility and a bare provider-service relation, but did not explicitly bind the host provider/service identities to the provider selected by the removal-order target. The record now carries `hostingProviderIdentity` and `hostingServiceIdentity`; the host predicate requires them to equal the target provider identity and that provider's service identity. The same communication identity, qualifying network, accessibility and network-to-service relation remain required.

Positive host regression retains a host provider distinct from the disclosure provider. Negative regressions reject both a substituted host-provider identity and a substituted hosting-service identity. This binds the provider whose service was used to host the communication without incorrectly requiring it to be the separate provider whose service was used to disclose it, or the provider identified in the earlier s 5B(1)(b) direction gateway. No external ECA network or Chapter 3 licensing test is imported. No equality is imposed between the network used for storage and the singular network condition inside the service definition.

**Code changes:** `DVAActOnly/Section5BRemovalOrderLink.lean`, commits `af1a4af5c1182dd5448d7da3df8ca738bd07d437` and `dec9bab10cc20f97faca9414009ca02b7c750e2a`. Exact-head full CI passed [run 52419802794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52419802794) at code head `b3399a12daf463154a80aa522550f023877aa292`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Accepted.


### A5 network host identity proof repair

The first network-identity implementation run [52419599484](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52419599484) passed whitespace, proof-hole, Lake and full Lean build, but the executable inventory found one theorem proof that attempted to simplify the whole target predicate instead of first projecting its final provider-use branch. The theorem now explicitly decomposes the target conjunction, extracts the host-route predicate and then projects provider/service identity equality. Corrected code head: `b3399a12daf463154a80aa522550f023877aa292`. Exact-head full CI pending; do not accept until model inventory passes.


## Section 5B(12) nested source-node attachment — 29 December 2026

The source node `DVA:s-5b:L1247:12` for the DVA's definition of “host” is attached to AR-033, the s 5B(6)(a) removal-order target consumer. This is a bounded source-to-consumer attachment only. The s 5B(1)(b)(v) particulars route and s 5B(3)(b)(ii)(cc) cancellation-ground route remain separate typed host/disclosure consumers and are not treated as closed by the AR-033 attachment. Exact-head full CI [52575243148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52575243148) passed at `7c2cc4cbe9742a38c56dff4b1bf397141623edaf`, including the active host/provider/service identity regressions.


## Typed s 5B(1)(b)(v) and s 5B(3)(b)(ii)(cc) consumer closure — 29 December 2026

The DVA-only active module `DVAActOnly.Section5BHostDisclosureConsumers` now binds the s 5B(1)(b)(v) host/disclosure candidate clues to the same communication and typed provider/service evidence, using the s 5B(12) host definition where the clue is a host route. It also binds the s 5B(3)(b)(ii)(cc) cancellation assertion to the served provider's own service and same communication, preserving the statutory no-host OR no-disclosure disjunction. The host provider remains distinct from the directed provider where the Act does not require identity. Non-use is represented as an applicant affidavit assertion, not as a judicial finding. Exact-head full CI [52580603178](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52580603178) passed at `e58bbae130a2c878d98d61b06efde30a9238b8fb`. Details and limitations: `source/dva-section5b-host-disclosure-consumer-links-2026-12-29.md`.


## A5 identity-number occurrence closure — U-348 — 2 January 2027

The A5 occurrence index records one s 1 definition hit and four s 5B hits: the origin number in s 5B(1)(b)(i), the assigned-person particulars in (ii), and the origin/destination numbers in (iii). U-348 maps all five occurrences to the single source parent and the two role alternatives, then to the s 5B origin/assignment/destination consumer chain.

The s 5B-specific origin requirement is preserved: the general s 1 definition permits origin OR destination, but s 5B(1)(b)(i) selects the origin role. The assigned-person record is not collapsed into the technical label, and the destination number remains bound to the complainant and same communication identity. U-348 accepts the bounded A5 term; the external numbering scheme and real-world assignment authenticity remain opaque.

Source: `source/a5-u348-electronic-identity-number-five-occurrence-a5-closure-2027-01-02.md`. U-331 semantic CI [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250) and the latest full-repository code-head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed.
