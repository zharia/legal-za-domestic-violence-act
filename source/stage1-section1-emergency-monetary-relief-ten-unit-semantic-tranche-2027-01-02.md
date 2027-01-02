# Section 1 semantic tranche U-332 — emergency monetary relief (ten units)

**Date:** 2 January 2027  
**Status:** IMPLEMENTATION REPAIRED — exact-head full CI pending  
**Scope:** Ten canonical units: parent, two top-level alternatives, and seven numbered compensation categories.

## Canonical source-unit inventory

| Canonical ID | Meaning |
|---|---|
| `DVA:s1-def:L301:emergency-monetary-relief` | emergency monetary relief parent |
| `DVA:s-1:L303:a` | compensation route |
| `DVA:s-1:L306:i` | medical, optical, dental and related expenses |
| `DVA:s-1:L308:ii` | relocation and accommodation expenses |
| `DVA:s-1:L310:iii` | household necessities |
| `DVA:s-1:L312:iv` | loss of earnings |
| `DVA:s-1:L314:v` | education expenses |
| `DVA:s-1:L316:vi` | psychosocial services and counselling expenses |
| `DVA:s-1:L318:vii` | transportation costs |
| `DVA:s-1:L320:b` | maintenance route |

## Active model and semantic conditions

Active model: `DVAActOnly/EmergencyMonetaryRelief.lean`; source mapping: `DVAActOnly/EmergencyMonetaryReliefSourceUnits.lean`; section 7 consumer projection: `DVAActOnly/Section7EmergencyMonetaryRelief.lean`.

The parent has two alternatives: compensation OR maintenance.

**Compensation** requires a monetary loss actually suffered, the loss to have occurred before or at protection-order issue, and the loss to have resulted from domestic violence. The seven named categories remain source children; the model's `otherMonetaryLoss` constructor represents the definition's open “including” scope and is not misrepresented as an eighth numbered child. The source-unit inventory is exactly ten entries (parent + (a) + seven children + (b)).

**Maintenance** requires a beneficiary who is a child OR person with a disability OR older person; the beneficiary must be in the complainant's care; the respondent must have a duty of care to that beneficiary; and maintenance proceedings under the referenced legislation must be pending. The beneficiary identity is joined to protected-person status evidence. The referenced external statutes remain opaque.

## Repair and regression evidence

The previous model already had positive/negative tests for named compensation categories, loss timing, domestic-violence causation, beneficiary status, complainant care and respondent duty. This tranche strengthened two missing boundaries:
- positive residual compensation case for `otherMonetaryLoss`, proving the open “including” scope remains open; and
- negative compensation case rejecting no monetary loss, plus a negative maintenance case rejecting non-pending proceedings.

Added theorem: `dva_s1_emergency_maintenance_requires_pending_proceedings`; active-core projection: `act_only_core_s1_emergency_maintenance_requires_pending_proceedings`. The seven category names remain a typed inventory. Existing positive cases cover child, person-with-disability and older-person beneficiary classes; negative cases reject under-18/beneficiary status mismatches, absent care and absent duty.

## Acceptance gates

- [x] Ten canonical source units identified.
- [x] Compensation OR maintenance alternatives preserved.
- [x] Compensation loss, timing and causation are cumulative.
- [x] Seven named categories and open residual category distinguished.
- [x] Maintenance beneficiary class, care, duty and pending-proceedings conditions retained.
- [x] New residual-category and missing-loss/pending-proceedings regressions added.
- [x] Active-core pending-proceedings projection added.
- [ ] Exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head full CI.

**Accounting:** U-332 adds ten new nodes to the 184-node semantic denominator only after exact-head full CI passes. It is not yet counted. External Maintenance Act/Older Persons Act detail, source/effective interval and independent legal review remain separate.
