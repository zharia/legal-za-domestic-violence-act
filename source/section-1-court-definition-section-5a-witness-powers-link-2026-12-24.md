# Section 1 “court” definition → section 5A(1)–(2)(b) witness powers

**Review date:** 24 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 5A(1), s 5A(2)(b), read with s 5A(3)  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 10, GG 45824, printed p. 32 (insertion of s 5A); current s 5A commenced on 14 April 2023 under Proclamation R.117 of 2023, GG 48419. The page-image comparison is recorded in `source/section-5a-5c-gazette-page-image-collation.md`.

## Operative relationship

Section 5A(1) gives the court a discretionary power, at any stage of proceedings under the Act, to cause a person to be subpoenaed as a witness or to provide a book, document or object, where the evidence appears to the court essential to the just decision of the case and the subpoena is issued in the prescribed manner.

Section 5A(2)(b) addresses a different route: a person already attending DVA proceedings, though not subpoenaed as a witness, may be warned by the court to remain in attendance until excused. This is distinct from the subpoenaed-person duty in s 5A(2)(a). Section 5A(3) then attaches its offence to a person subpoenaed under subsection (1) or warned under subsection (2), together with one of the separately enumerated failures.

The current s 1 “court” definition governs the judicial actor exercising both powers: a magistrates’ court for a district contemplated in the Magistrates’ Courts Act.

## Lean implementation

`DomesticViolence/InterimOrders.lean` now defines `Section5ACourtDefinitionLink` and `Section5ACourtDefinitionLinked`. The link requires identity continuity between the court conducting the proceedings, the court exercising the s 5A power and the court-qualification record, together with `IsDvaCourt`.

For s 5A(1), `Section5ASubpoenaCourtLinkedPermitted` composes the existing subpoena gateway with the defined-court qualification. The original proceedings, prescribed-manner, material-evidence, essentiality and exercise-of-power conditions are preserved unchanged. `Section5ASubpoenaCourtDefinitionCompliant` makes clear that the qualification requirement is activated by an actual subpoena, not merely by the existence of proceedings.

For s 5A(2)(b), `Section5AWitnessWarningFacts` and `Section5AWitnessWarningCourtDefinitionCompliant` represent the distinct warning route. If the court warns a person to remain, the person must be attending proceedings under the Act, must not have been subpoenaed as a witness, and the warning court must satisfy the section 1 definition.

The identity values are opaque correlation tokens. They do not authenticate a real-world court, establish territorial jurisdiction, or prove the factual correctness of the court's essentiality assessment.

## Regressions

`DomesticViolence/Verification.lean` adds:
- a positive qualified-court subpoena case and projection preserving the existing s 5A(1) conditions;
- rejection of a non-Magistrates’ Court, a mismatched judicial-actor identity, a non-district court and a court outside the Magistrates’ Courts Act framework;
- a no-subpoena boundary showing that the qualification is not imposed merely because proceedings exist;
- a positive s 5A(2)(b) warning case;
- rejection of a warning by a non-qualifying court, a warning to a person not present, and the warning route where the person was already subpoenaed; and
- a no-warning boundary that does not demand court qualification where no warning is made.

## Disposition and limits

This closes the section 1 “court” definition-use tranche for the s 5A(1) subpoena power and s 5A(2)(b) warning power. It does not complete s 5A. In particular, the existing s 5A(3) offence predicate still uses a proposition-valued “warned under subsection (2)” input; the identity join from a particular warning event/person to the offence record remains a separate semantic task. The model does not authenticate a court or determine whether evidence is in fact essential to a just decision.

Together with the s 4, s 5, s 11, s 12 and s 13 increments, six identified court-consumer tranches are now linked. Other court uses in ss 5B, 5C, 6–10, 15–16, 18A and the Schedule remain candidates for source-grounded reconciliation. A5 remains partial; A1/A2 source dependencies, A3 s 6A commencement evidence and independent South African legal review remain open.


**Code and verification trail:** model commit `e5dc2ea1f26855e460b36e03c5910bc9d3b58bd1`; initial regression commit `344e1fbb98b1b86b5fc2a26c9a7895ccfd5d92d2` exposed a proof error in the no-subpoena boundary (the model build passed, but the executable inventory failed). Corrected regression commit: `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`. Exact-head full CI [51628222792](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51628222792) passed for corrected regression head `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The model-only exact-head run [51627801153](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51627801153) also passed.
