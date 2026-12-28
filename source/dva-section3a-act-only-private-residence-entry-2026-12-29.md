# DVA section 3A — Act-only private-residence entry formalisation — 29 December 2026

## Source and scope

Section 3A was inserted by Domestic Violence Amendment Act 14 of 2021, section 6, effective 14 April 2023. The exact Gazette collation is recorded in `source/section-3a-exact-gazette-collation.md`.

This model covers only the DVA's section 3A. Its express "notwithstanding the proviso to section 26 of the Criminal Procedure Act, 1977" reference is retained as an opaque external cross-reference. No Criminal Procedure Act test, search power or procedure is imported.

## Act-only implementation

Added `DVAActOnly/Section3APrivateResidenceEntry.lean` and integrated it into `DomesticViolenceActCore.lean`.

The entry gateway composes:
- a qualifying DVA-defined SAPS member;
- receipt by that member of a report;
- an alleged offence containing an element of physical violence;
- a qualifying DVA domestic-violence incident;
- a qualifying section 1 residence;
- separate evidence that the residence is private;
- the information-holder's presence at that residence; and
- the member's reasonable suspicion that the information-holder is in that private residence.

The residence definition does not itself establish private character. The person who may furnish information is bound to the person actually at the residence. The entry execution predicate requires warrantless entry, the two confined statutory purposes, an audible demand for admission and notification of the purpose. Force is permitted only where the occupier does not provide admission, resistance is encountered and the force is reasonably necessary to overcome that resistance.

## Regression coverage

- Positive complete entry gateway.
- Positive complete entry execution including limited necessary force.
- Negative non-private-residence evidence.
- Negative alleged offence without physical-violence element.
- Negative mismatch between the information-holder and person at the residence.
- Negative force not reasonably necessary.

## Verification

Corrected module commit: `86ee612a4299d0c21a13ec1b7530a5fba23e2770`; core integration commit: `ca617032949ad4a1625403dfcd19d6b73b7bb728`. Exact-head full CI [52402218045](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402218045) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
