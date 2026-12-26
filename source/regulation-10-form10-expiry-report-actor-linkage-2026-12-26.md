# Regulation 10 — Form 10 expiry-report actor and court linkage

**Date:** 26 December 2026  
**Implementation:** `DomesticViolence/RegulationSemantics.lean`  
**Regression suite:** `DomesticViolence/Verification.lean`

## Source-to-model disposition

The existing Form 10 model already distinguished the expiry-report actor as either the station commander or a delegate, and required the expiry report to be submitted to court within 48 hours. The actor enumeration was not, however, operationally bound to a named submitter or a named court. This left the prescribed actor field semantically inert: a record could satisfy the deadline proposition without identifying who filed it or where it was filed.

The refinement adds:
- a positive expiry-report identity;
- a positive submitter identity;
- a positive station-commander identity;
- a positive court identity;
- an explicit authorisation proposition for the delegate route; and
- an explicit submission-to-court proposition.

The actor choice now controls the submitter rule. If the selected actor is the station commander, the submitter identity must equal the station-commander's identity. If the selected actor is a delegate, the delegate-authorisation proposition must hold. The existing 48-hour requirement remains independently required.

## Regression coverage

Positive cases:
- station commander submits the report to the identified court;
- a separately identified delegate submits with station-commander authorisation.

Negative cases:
- station-commander route with a different submitter;
- delegate route without authorisation;
- missing court identity;
- report not submitted to court.

## Scope and limitation

This refinement binds the prescribed Form 10 actor selection to the identity and court destination in the expiry-report record. It does not infer that a delegate is authorised merely because a name is present; authorisation remains an explicit evidence proposition to be supported by the source instrument or case record. The 48-hour temporal predicate remains an abstract verified condition, not a calendar-arithmetic implementation in this increment.

Exact-head CI for the complete change is pending; see [the completion ledger](../docs/COMPLETION_PROGRESS.md).


## Operational station-commander identity join

The expiry-report station-commander identity is now also linked to the station commander who receives the safety-monitoring notice in the Regulation 10 operational identity record. This prevents the Form 10 report from naming a different commander from the operational recipient. A negative regression rejects a substituted commander identity. The report submitter remains separately bound according to the selected actor route: station commander identity equality, or explicit delegate authorisation.
