# DVA section 1(1) "electronic communication" — Act-only formalisation — 28 December 2026

## Enacted text and source hierarchy

Inserted by Domestic Violence Amendment Act 14 of 2021, section 2, substituting DVA section 1. The exact Gazette wording is reproduced and compared with the current transcription in `source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md`, definition 4 (GG 45824, printed pp. 6 and 8).

The DVA defines electronic communication as electronic representations of information in any form; the examples are expressly non-exhaustive ("includes without limitation"). They include voice, sound, data, text, video, animation, visual images, moving images, pictures that are real, simulated or manipulated, and combinations or parts. The representations must be disclosed by means of an electronic communications service.

## Lean representation

`DVAActOnly/ElectronicCommunication.lean` is integrated into `DomesticViolenceActCore`. The representation-kind enumeration records every named example, all three picture natures, combinations/parts and an open additional-representation case. The qualifying predicate preserves two distinct requirements: representation of information AND disclosure by means of a DVA electronic communications service.

Positive regressions cover voice, simulated pictures, combinations/parts and an additional electronic representation. Negative regressions reject absence of information representation and absence of disclosure by means of the service.

## Unresolved internal dependency

The service condition is represented as a DVA-internal proposition. Its separate section 1 definition ("electronic communications service") and the identity-linked composition between the event and service have not yet been completed in this Act-only tranche. The model does not import the Electronic Communications Act or define any external service/network rule. A typed disclosure record now binds the communication identity and DVA service identity to the same disclosure event. Negative regressions reject mismatched communication and service identities. The service's singular network condition remains a separately documented textual dependency.

## Verification

The initial definition model passed [52177875549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52177875549). The subsequent typed communication-to-service evidence join and its identity-mismatch regressions passed exact-head full CI [52181742744](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52181742744) at `ab6657a864b9cf562e5a5c06a1855510d2f53b95`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.


## Typed DVA disclosure/service integration — 28 December 2026

The earlier statement that the service definition and identity-linked composition were incomplete is superseded. DVASection1ElectronicCommunicationFacts now contains DVASection1DisclosureFacts; the latter requires a qualifying DVA electronic communications service and one of the three DVA-defined disclosure routes. The communication identity is explicitly equated with the disclosed communication identity. The harassment electronic-communication evidence branch now consumes the typed electronic-communication record and binds its event identity to the communication identity.

The DVA service definition's singular “electronic communication network” condition remains separate. The disclosure storage/link routes consume typed facts for the DVA-defined plural “electronic communications network”. No identity requirement between the service's singular network and the storage network is invented, and the two wordings are not silently equated. Exact-head full CI [52206775596](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52206775596) passed at 05c46f730b6340fd5121e08c818af5b619bc6f89.
