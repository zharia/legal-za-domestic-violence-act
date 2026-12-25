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
