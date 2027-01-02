# Section 1 “disclose by means of an electronic communications service” — parent source-unit mapping

**Issue:** U-278  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service`  
**Implementation:** `DVAActOnly/DiscloseByMeansOfElectronicCommunicationsServiceSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The definition is one unnumbered parent source unit. It maps to three alternative DVA model routes:
1. sending an electronic communication to the intended recipient or another person;
2. storing the communication on a qualifying electronic communications network where it can be viewed, copied or downloaded; and
3. sending or otherwise making available a link to a stored communication on a qualifying network where it can be viewed, copied or downloaded.

The route-specific requirements remain in the existing parent predicate. All routes require a qualifying DVA electronic communications service. Storage and link routes additionally require a qualifying DVA electronic communications network and at least one listed access capability. No identity equality is imposed between the service's singular “electronic communication network” wording and the separate storage-network wording where the Act does not expressly impose it.

## Formalisation and evidence

Added a one-entry source-unit inventory, canonical parent ID, exact three-route image theorem, and a projection theorem proving that every qualifying disclosure route uses a qualifying DVA electronic communications service. The active core imports the mapping and Main prints the parent ID, source-unit count and route count.

## Acceptance

- [x] Single unnumbered parent identified; no paragraph children invented.
- [x] Send, store and link alternatives mapped distinctly.
- [x] Shared qualifying-service requirement preserved.
- [x] Existing storage/link network and access-capability requirements unchanged.
- [x] Exact route-image theorem and active-core/Main inventory added.
- [x] Exact-head full CI [53278148369](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278148369) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53278261359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278261359) passed.

## Boundary

This increment is source-unit mapping, not full A5 per-use closure. External telecommunications-law content remains opaque. The source/version/effective-interval and independent legal-review gates remain open.
