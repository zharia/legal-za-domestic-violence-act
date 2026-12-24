# Section 1 “court” definition → section 9 seizure, custody and return decisions

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 9(1), s 9(3)(b), read with the return-order provisions in s 9(3).  
**Primary source:** Act 14 of 2021 s 15, GG 45824; current s 9 effective 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Source collation: `source/section-9-exact-gazette-collation.md`.

## Gap

The s 9 seizure, custody and return models represented the court's duties and discretionary decisions, but did not consistently bind the court decision to the section 1 DVA-court class.

## Implementation

`Section9CourtDefinitionLink` in `DomesticViolence/ProtectionOrders.lean` binds the proceeding court, decision court and qualification record to one identity satisfying `IsDvaCourt`.

The link is composed with:
- s 9(1) seizure: qualification activates when the court orders SAPS seizure on one of the two evidence-before-court grounds;
- s 9(3) other-weapon custody: qualification activates where the other-weapon route requires a court-determined retention period and return only by court order; and
- s 9 return: qualification activates when the court orders return of the identified weapon.

The existing evidence, statutory-ground, weapon identity, recipient, retention-period and return-condition requirements remain unchanged. The firearm and other-weapon custody routes remain distinct.

## Regressions

Positive tests cover seizure, other-weapon custody and return by a qualified court. Negative tests reject a non-Magistrates' Court and a mismatched return-decision court. A no-seizure test confirms that no court qualification event is fabricated where the statutory seizure trigger and order are absent.

Identity values are model correlation tokens, not real-world authentication, territorial jurisdiction or proof of the evidence.

## Verification

Code head: `fdb3d62d27d9795148f1541ac836620563b8da0c`. Exact-head CI pending. This closes only the identified s 9 court-definition consumers; forfeiture, other court powers and the broader A5 audit remain open.


## Combined exact-head verification — 25 December 2026

The latest combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed the complete Lean formalisation workflow, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory: [CI run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876). This verifies the code in this note as part of the combined repository head. The note's bounded scope and stated external/legal-review limitations remain unchanged.
