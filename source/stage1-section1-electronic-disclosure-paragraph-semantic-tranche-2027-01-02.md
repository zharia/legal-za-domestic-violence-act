# Section 1 semantic tranche U-318 — electronic-disclosure paragraph units

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53306468780](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306468780) passed at `4dc4e5d54406b9437ef84b4697145e7192a82e02`, including executable model inventory.  
**Scope:** Three numbered paragraph source units under the disclosure-by-electronic-communications-service definition.

## Canonical source units

| Unit | Canonical ID | Route |
|---|---|---|
| (a) | `DVA:s-1:L170:a` | send an electronic communication to the intended recipient OR any other person |
| (b) | `DVA:s-1:L173:b` | store the communication on a qualifying electronic communications network with view OR copy OR download capability |
| (c) | `DVA:s-1:L176:c` | send OR otherwise make available a link to a stored communication on a qualifying network with view OR copy OR download capability |

The unnumbered parent `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service` was mapped separately in U-278. U-318 closes the three numbered child source units without counting the parent twice.

## Implementation

The fact-bearing predicate is in `DVAActOnly/DiscloseByMeansOfElectronicCommunicationsService.lean`; source-unit mapping is in `DVAActOnly/DiscloseByMeansOfElectronicCommunicationsServiceSourceUnit.lean`.

Added `DVASection1DisclosureParagraphSourceUnit` with exact (a)/(b)/(c) source IDs and a bijection to the existing `DVASection1DisclosureRouteKind` constructors. Forward/reverse round-trip theorems, a three-entry inventory theorem and exact-image theorem prove that the three statutory child units map exactly to send, store and link routes. `DomesticViolenceActCore.lean` exposes the source-unit round-trip and exact-image theorem. `Main.lean` prints all three canonical child IDs and the child inventory count.

## Semantic and test evidence

The existing parent predicate requires a qualifying DVA electronic communications service for all three routes. The store and link routes additionally require a qualifying DVA electronic communications network and at least one of view/copy/download. The send route does not inherit storage/network access requirements. The link route binds the stored communication identity to the communication identity in the disclosure facts.

Positive regressions cover:
- sending to intended recipient and to another person;
- each of view, copy and download capability for stored content;
- link sent and link otherwise made available; and
- distinct stored-network identity where the DVA wording does not expressly require identity with the service's singular network.

Negative regressions reject:
- stored content with no view/copy/download capability;
- a non-qualifying network;
- link to a different stored communication;
- a link with no access capability; and
- a non-qualifying broadcasting service.

## Acceptance gates

- [x] Three statutory paragraph source IDs mapped exactly.
- [x] Forward/reverse route bijection and exact-image proof added.
- [x] Parent/service and route-specific network/access conditions retained.
- [x] Existing positive/negative model regressions inventoried.
- [x] Active-core theorem and executable Main inventory updated.
- [x] Exact-head full CI, including executable model inventory — CI 53306468780.
- [x] Documentation-synchronised exact-head full CI — CI 53306468780.

**Acceptance:** U-318's three child nodes are accepted. U-318 adds three new nodes: detailed semantic evidence advances from 123/184 to 126/184; whole-Act unit-level evidence advances from 659/720 to 662/720. The disclosure parent remains a separate not-yet-semantically-counted node under U-278. External telecommunications-law content and commencement/effective-interval questions remain outside this bounded tranche.
