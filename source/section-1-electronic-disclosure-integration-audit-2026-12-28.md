# Section 1 electronic disclosure — integration and boundary audit

**Date:** 28 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, section 1(1), and the amending provisions that amend that definition only.

## Formalised statutory alternatives

`DVAActOnly/DiscloseByMeansOfElectronicCommunicationsService.lean` represents the three alternatives in the DVA definition:

1. sending an electronic communication to its intended recipient or another person;
2. storing an electronic communication on an electronic communications network where it can be viewed, copied or downloaded; and
3. sending or otherwise making available to a person a link to a stored electronic communication on an electronic communications network where it can be viewed, copied or downloaded.

Each route requires the qualifying DVA electronic communications service. Only the storage and link routes additionally require a qualifying DVA electronic communications network and at least one of the three stated accessibility capabilities. The direct-send route does not inherit those storage conditions.

## Identity and composition

The disclosure fact record carries the communication identity and the service facts. The link route carries the identity of the stored communication and requires it to equal the identity of the communication being disclosed. This prevents a link to a different stored communication from satisfying the route.

`DVAActOnly/ElectronicCommunication.lean` composes the electronic-communication definition with the disclosure predicate and requires identity continuity between the communication and its disclosure facts.

`DVAActOnly/Harassment.lean` imports that typed electronic-communication model. The harassment evidence path distinguishes ordinary communication from electronic communication and requires the electronic disclosure events to carry a qualifying electronic-communication record with the same communication identity. The abusive-disclosure mechanisms therefore consume the DVA disclosure definition rather than a free-standing assertion that electronic disclosure occurred.

## Textual boundaries preserved

- The singular network wording in the DVA electronic communications service definition remains a distinct service condition.
- The plural DVA-defined electronic communications network is required by the storage and link alternatives.
- No identity equality is imposed between the service's singular network and the storage/link network: the DVA text does not expressly impose that join.
- The three accessibility capabilities are alternatives, not cumulative requirements.
- No content from an external statute named in a DVA definition is imported. External qualifications remain opaque.
- Regulations, prescribed forms and other instruments are not used as sources or model inputs.

## Regression coverage

The disclosure module includes positive cases for intended-recipient sending, sending to another person, each individual storage accessibility alternative, and both link actions. Negative cases reject storage without any accessibility capability, a non-qualifying network, a link to a different communication, a link with no accessibility capability, and a service excluded by the DVA definition. A separate regression confirms that the stored-content network need not be identified with the service's singular network.

The electronic-communication module composes all three disclosure routes. The harassment module contains identity-mismatch rejection and route-sensitive electronic disclosure fixtures.

## Current disposition

**Model implementation:** present.  
**Electronic-communication composition:** present.  
**Harassment evidence composition:** present.  
**Three-route/accessibility distinction:** represented and regression-tested.  
**Network identity boundary:** explicitly preserved.  
**Independent legal/source review:** remains open; this note records the model's textual interpretation and does not claim external legal validation.

## Next work

Continue the section 1 definition-to-operative-use audit in enacted order. For this definition, inspect every DVA consumer and verify that it composes the typed disclosure predicate where the statutory wording requires disclosure, while preserving any distinct service-contact or communication-receipt alternatives. Do not broaden this task to provider instruments, prescribed forms, regulations or external statutes.
