# Section 1 “domestic relationship” — parent and six route source-unit mapping

**Issue:** U-256  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L186:domestic-relationship`  
**Nested source units:** `DVA:s-1:L189:a`, `DVA:s-1:L192:b`, `DVA:s-1:L196:c`, `DVA:s-1:L199:d`, `DVA:s-1:L201:e`, `DVA:s-1:L204:f`  
**Implementation:** `DVAActOnly/Relationships.lean`, `DVAActOnly/ResidenceDefinition.lean`, `DVAActOnly/Section1DomesticRelationshipResidenceLink.lean`, `DomesticViolenceActCore.lean`, `Main.lean`  
**Status:** Accepted. Implementation/source exact-head full CI [53254109991](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53254109991) passed at `a022628502f4fcadc576706c9443f3eb283a5f21`; executable model inventory passed.

## Source and mapping

The DVA s 1(1) definition at `source/domestic-violence-act-116-of-1998.md`, lines 194–212, enumerates six relationship routes:
- (a) married under law, custom or religion;
- (b) live or lived together in a relationship in the nature of marriage;
- (c) parents of a child or persons with/having had parental responsibility;
- (d) family members related by consanguinity, affinity or adoption;
- (e) engagement, dating or customary relationship, including actual or perceived romantic, intimate or sexual relationship of any duration;
- (f) close relationship with shared or previously shared residence.

The exact source-unit mapping is:
| Source unit | Active route |
|---|---|
| `DVA:s-1:L189:a` | `.marriedUnderLawCustomOrReligion` |
| `DVA:s-1:L192:b` | `.cohabitingInNatureOfMarriage` |
| `DVA:s-1:L196:c` | `.parentOrParentalResponsibility` |
| `DVA:s-1:L199:d` | `.familyConsanguinityAffinityOrAdoption` |
| `DVA:s-1:L201:e` | `.engagedDatingCustomaryOrActualOrPerceivedIntimate` |
| `DVA:s-1:L204:f` | `.closeRelationshipAndSharedResidence` |

## Formalisation and proof/test evidence

Added `DVASection1DomesticRelationshipSourceUnit`, forward and reverse mappings to `DVASection1DomesticRelationshipRoute`, two round-trip theorems, a six-entry inventory proof and an exact-image theorem proving that the existing route list is exactly the image of the six source units. The active core exposes the bijection, cardinality and exact-image equality through `act_only_core_s1_domestic_relationship_source_units_map_bijectively_to_routes`. `Main.lean` prints the parent and all six child IDs plus the executable child count.

Existing route predicates and tests remain unchanged. They preserve the exact marriage, cohabitation, parent/parental-responsibility, family, engagement/dating/customary/intimate and close-relationship/shared-residence alternatives. The s 1 close-relationship assessment and shared-residence condition remain separate and are required only for route (f). No shared-residence requirement is added to routes (a)–(e).

## Acceptance boundary

This maps one definition parent and its six numbered route children. It does not close the complete per-occurrence A5 consumer audit, resolve U-083's close-relationship threshold, reconcile the effective interval for Act 14/2021 s 2, or certify independent legal review.

Implementation commits: `131d5041` (source-unit/route bijection), `d352302c` (active-core projection), `4c7d9688` (executable inventory output). Exact-head full CI [53254109991](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53254109991) passed at source/matrix head `a022628502f4fcadc576706c9443f3eb283a5f21`, including executable model inventory. U-256 is accepted.
