# U-370 — harassment paragraph (a) belief-scope active-core acceptance

**Date:** 2 January 2027  
**Status:** BOUNDED FORMALISATION AND ACTIVE-CORE PROJECTION ACCEPTED; U-078 LEGAL HOLD REMAINS OPEN  
**DVA anchor:** s 1(1), definition of “harassment”, paragraph (a)(i)–(ii) and trailing “which inspires” clause  
**Related work:** U-078, U-265, U-306  
**Implementation head:** `f93ad15949b7647102424b6b13051d4138375fcd`  
**Exact-head full CI:** [53339522281](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53339522281) — SUCCESS, including DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory.

## 1. Formal alternatives

The active model in `DVAActOnly/Harassment.lean` parameterises the trailing belief clause under:
- `.bothFollowingAndLoitering` — common-scope reading;
- `.loiteringOnly` — nearest-antecedent reading.

The existing `DVASection1HarassmentQualifies` alias retains common-scope as the provisional default. The alternative is not silently selected as settled law.

## 2. Active-core changes

`DomesticViolenceActCore.lean` now exposes:
- `act_only_core_s1_harassment_belief_scope_inventory_is_exact`: exact two-entry list and duplicate-freedom;
- `act_only_core_s1_harassment_default_is_common_scope`: proof that the public alias is exactly the common-scope reading.

`Main.lean` reports the two readings, identifies the common-scope default and labels U-078 unresolved. The underlying positive/negative regressions in `Harassment.lean` continue to prove:
- unreasonable following without the belief condition qualifies only under the loitering-only reading;
- the same facts do not qualify under common scope;
- loitering without the belief condition does not qualify under either reading.

## 3. Source and commencement boundary

The enacted Act 14/2021 s 2 text is the permitted primary source. Its s 28(1) makes commencement proclamation-dependent; the proclamation is outside the permitted project corpus. The effective interval is therefore **unresolved** here. The earlier proclamation-derived 14 April 2023 assertion has been superseded. National Instructions and later delegated instruments are excluded and are not used to establish the statutory text or effective interval.

## 4. Acceptance

- [x] Both syntactic readings remain explicit and parameterised.
- [x] Common-scope provisional default is proved.
- [x] Exact two-reading active-core inventory and duplicate-freedom proved.
- [x] Main executable inventory identifies both readings and the unresolved legal hold.
- [x] Existing positive/negative scope regressions retained.
- [x] Act-only commencement boundary corrected; no proclamation-derived date asserted.
- [x] Exact-head full CI passed.
- [ ] Qualified legal interpretation of U-078 remains open.
- [ ] Independent qualified South African legal review remains a whole-project release gate.

**A5 effect:** none. Harassment remains one of the two open A5 term dispositions; A5 remains **50/52 accepted; 2/52 open**. This is a bounded formalisation closure, not a legal interpretation or whole-project completion.
