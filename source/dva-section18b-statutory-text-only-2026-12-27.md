# DVA section 18B statutory directive requirements — 27 December 2026

## Scope

This module formalises only the requirements that appear in section 18B of the Domestic Violence Act. It does not import, quote, interpret or model any departmental directive, National Instruction, regulation, form, policy or other external instrument. The directives themselves remain outside the repository's formalisation scope.

## Section 18B(1): issuer, consultation and purpose

DVAActOnly/Section18BDirectives.lean enumerates the five responsible Director-General classes, seven Cabinet portfolios for consultation and three other consultation offices. The issuance predicate requires participation/consultation across each statutory list, a matter reasonably necessary or expedient for the DVA purpose, a matter to be followed by functionaries and other relevant persons dealing with domestic-violence incidents, direction to achieve the objects of the DVA, and Gazette publication.

## Section 18B(2): minimum directive topics

The eight minimum statutory subject matters are enumerated as a minimum inventory, not a closed list, because the DVA text says "without limiting the scope". The model requires every enumerated minimum topic to be provided by the directives, but does not model the content of any directive.

## Section 18B(3): disciplinary coverage

The two actor classes are functionaries and other persons. Where a person in either class fails to comply with a directive, the statutory compliance predicate requires adequate disciplinary steps for that class.

## Section 18B(4): Parliament before effect

The model requires submission to Parliament before directives take effect. It does not import parliamentary procedure or any external instrument.

## Verification

The Section18BDirectives module builds in the active DVAActOnly library. The first exact-head runs failed because of unrelated physical-abuse and section 2A proof issues and, later, mismatched inventory identifiers in the core. The core and executable inventory identifiers have now been corrected to the module's actual declarations. Exact-head CI is pending.
