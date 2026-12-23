# DVA section 1 weapon definition → section 9 custody consumer link

**Review date:** 23 December 2026  
**Checklist:** A5 — definitions and interpretive provisions  
**DVA anchors:** s 1(1), definition of “weapon”; ss 9(2)–(3)  
**Primary source for the consumer:** Act 14 of 2021 s 15, GG 45824, 28 January 2022, printed pp. 50–52; effective 14 April 2023 under Proclamation R.117 of 2023.  
**Definition source:** Act 14 of 2021 s 2, GG 45824, printed pp. 4–18; same commencement boundary.  
**Related source records:** `source/section-9-exact-gazette-collation.md`; `source/section-1-omitted-arm-dangerous-weapon-stalking-exact-collation.md`.

## Statutory distinction

The substituted section 1 definition of “weapon” has two limbs:

- paragraph (a): six specified categories defined by reference to Firearms Control Act 60 of 2000 s 1 — airguns, ammunition, imitation firearms, muzzle-loading firearms, firearms and handguns;
- paragraph (b): another object likely to inflict grievous bodily harm or a dangerous wound if used to commit an assault.

The substituted DVA s 9 deliberately consumes those same limbs. Subsection (2) applies to a weapon contemplated in paragraph (a) of the definition and requires SAPS retention plus the evidentiary-record referral/submission route. Subsection (3) applies to a weapon contemplated in paragraph (b) and requires distinctive marking and police custody for a court-determined period, with return and forfeiture governed by that subsection.

This is a definition-to-consumer correspondence, not a general Firearms Control Act formalisation. The six FCA categories remain external classification inputs under the s 1 predicate. The residual-object route remains governed by the DVA likelihood condition.

## Lean connection

`DomesticViolence/ProtectionOrders.lean` now defines:

- `Section9CustodyClassForWeapon`, mapping all six paragraph (a) constructors to the paragraph (a) custody class and the residual-object constructor to the paragraph (b) class;
- `Section9WeaponDefinitionLink`, which carries both the definition evidence and section 9 custody facts, together with identity tokens for the defined item and seized item;
- `Section9WeaponDefinitionLinkedCompliant`, which requires section 9 custody compliance, satisfaction of the applicable section 1 definition limb, same-item identity and the matching custody class.

The existing custody constructor name `firearmOrArmUnderFirearmsControlAct` is retained for compatibility, but its documentation now expressly states that it denotes the whole paragraph (a) class. It must not be read as saying that every paragraph (a) item is itself a firearm.

## Regressions

`DomesticViolence/Verification.lean` now includes:

- a positive paragraph (a) example using the FCA classification gate and s 9(2) custody route;
- a positive paragraph (b) example using the residual-object likelihood gate and s 9(3) custody route;
- explicit mapping checks for all six paragraph (a) constructors and the residual-object constructor;
- negative examples rejecting an unqualified FCA item, mismatched definition/custody identities, and a paragraph (b) object assigned to the paragraph (a) custody class.

The tests verify the source-defined boundary and do not infer that a particular item has actually been seized, that a court has made a finding, or that an external FCA classification is correct.

## Limits and disposition

This closes one narrow A5 consumer-link gap between the s 1 weapon definition and ss 9(2)–(3). It does not close A5, A1, A2 or E2; it does not formalise FCA s 1 or s 102 generally; and it does not replace independent South African legal review.

**CI status:** code commits `0e9c3131f396149f5a337451698183c006122311` and `740fe15b37cf8b8bde154da9e3bf03579b4a4d96` were pushed to `main`. Exact-head Lean CI passed in [run 51359391528](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51359391528) for regression commit `740fe15b37cf8b8bde154da9e3bf03579b4a4d96`, including pinned Lean 4.19.0 installation, whitespace and proof-hole checks, the full formalisation build and executable model inventory. This verifies technical compilation and the executable inventory, not legal correctness or statutory completeness.
