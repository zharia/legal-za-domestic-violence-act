# DVA section 1(1) "electronic communication" — Act-only formalisation — 28 December 2026

## Enacted text and source hierarchy

Inserted by Domestic Violence Amendment Act 14 of 2021, section 2, substituting DVA section 1. The exact Gazette wording is reproduced and compared with the current transcription in `source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md`, definition 4 (GG 45824, printed pp. 6 and 8).

The DVA defines electronic communication as electronic representations of information in any form; the examples are expressly non-exhaustive ("includes without limitation"). They include voice, sound, data, text, video, animation, visual images, moving images, pictures that are real, simulated or manipulated, and combinations or parts. The representations must be disclosed by means of an electronic communications service.

## Lean representation

`DVAActOnly/ElectronicCommunication.lean` is integrated into `DomesticViolenceActCore`. The representation-kind enumeration records every named example, all three picture natures, combinations/parts and an open additional-representation case. The qualifying predicate preserves two distinct requirements: representation of information AND disclosure by means of a DVA electronic communications service.

Positive regressions cover voice, simulated pictures, combinations/parts and an additional electronic representation. Negative regressions reject absence of information representation and absence of disclosure by means of the service.

## Unresolved internal dependency

The service condition is represented as a DVA-internal proposition. Its separate section 1 definition ("electronic communications service") and the identity-linked composition between the event and service have not yet been completed in this Act-only tranche. The model does not import the Electronic Communications Act or define any external service/network rule. The service identity field is retained for the later DVA-internal join; it is not yet proof of that join.

## Verification

Exact-head full CI [52177875549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52177875549) passed at `d8b0c6f0cd758ad121dd25e09a5c97714305c7ab`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
