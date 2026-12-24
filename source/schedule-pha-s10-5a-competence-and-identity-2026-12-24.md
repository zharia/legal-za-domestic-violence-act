# Protection from Harassment Act s 10(5)(a) — competence and complainant continuity

**DVA source unit:** `DVA:schedule:PHA:s10(5)(a):L2191`  
**Parent unit:** `DVA:schedule:group:PHA:L2179`  
**Amending instrument:** Domestic Violence Amendment Act 14 of 2021, s 27 and Schedule, Government Gazette 45824, 28 January 2022, printed folio 66.  
**Effective date:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419.  
**Scope:** the precise PHA s 10(5)(a) amendment made by the DVA Schedule; not the PHA generally.

## Enacted rule

The Schedule substitutes PHA s 10(5)(a). The proviso applies where the complainant is not in possession of, or not in the process of applying for, a DVA protection order against harassment. In that circumstance, the PHA court may not refuse:

1. to issue a protection order; or
2. to impose a condition or make an order which it is competent to impose or make under PHA s 10,

merely on the grounds that other legal remedies are available to the complainant.

The Schedule deletes the bracketed words `[or stalking]` from the DVA cross-reference. That deletion does not remove stalking conduct from DVA harassment; the amended DVA definition retains stalking within harassment.

## Semantic refinements

### 1. The two protected outcomes are not identical

The protection-order limb has no additional competence phrase. The conditions/other-orders limb is expressly limited to relief the PHA court is competent to impose or make under s 10. The previous model treated both outcomes as unqualified. The revised predicate preserves the competence condition only on the second limb.

### 2. The statutory gateway is disjunctive

The trigger is satisfied where the complainant is either:
- not in possession of a DVA harassment protection order; or
- not in the process of applying for one.

The model keeps these alternatives independent. It does not require both to be true.

### 3. “The complainant” is one referent throughout

The same complainant is bound across:
- the DVA-order possession/application status being assessed;
- the beneficiary of the other legal remedies said to be available;
- the person for whom refusal to issue the PHA protection order is assessed; and
- the person for whom refusal to impose the condition/other order is assessed.

This prevents a status or remedy belonging to one person from being used to determine the PHA refusal rule for another.

### 4. “Merely on the grounds” remains a causal limitation

The refusal facts are specifically represented as refusals solely because other legal remedies are available. The model does not prohibit a refusal supported by some other lawful ground merely because another remedy also exists.

## Lean model and regressions

`DomesticViolence/Schedule.lean` now defines:
- `SchedulePHASection10Facts`;
- `SchedulePHASection10ComplainantLinked`;
- `SchedulePHARefusalProhibited`;
- `schedule_pha_refusal_requires_same_complainant`; and
- `schedule_pha_refusal_protection_applies_to_both_outcomes`.

The predicate requires the four complainant references to identify the same person. When the statutory gateway and other-remedy condition apply, it prohibits refusal of the protection order solely for that reason, and prohibits refusal of a condition/other order on that reason where the court is competent to grant it.

Regressions cover:
- the non-possession gateway;
- the separate non-application gateway;
- the boundary where neither gateway alternative applies;
- the absence of another available legal remedy;
- the competence qualification for conditions/other orders; and
- four substituted-person cases covering the DVA-order status, other-remedy beneficiary and both PHA refusal outcomes.

## Verification

Exact-head full CI [51554013413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51554013413) passed against code head `4edf9bb1b87485235fa51356fdac7fa6b21e97c8`, including the Lean build and executable model-inventory check.

## Limits and remaining work

This model represents the DVA Schedule's amendment to PHA s 10(5)(a) only. It does not formalise the PHA generally, determine the availability of a particular remedy, decide whether the court is competent to grant a particular condition/order, or decide any other ground for refusal. Those are explicit inputs or matters outside this bounded DVA interface.

The five Schedule units still require complete A1/B1/B2 source-version and legal-effect reconciliation. Independent South African legal review remains outstanding.
