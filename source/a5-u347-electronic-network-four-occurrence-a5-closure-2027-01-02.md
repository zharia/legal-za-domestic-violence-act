# U-347 — electronic communications network four-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition of “electronic communications network”.

## 1. Exact occurrence inventory

The A5 secondary literal index records **four** occurrences, all in s 1 definition text:

| Locator | Source context | Disposition |
|---:|---|---|
| 181 | “disclose by means of an electronic communications service”, paragraph (b) | Stored-communication route requires a qualifying DVA electronic communications network and at least one of view/copy/download capability. |
| 185 | Same definition, paragraph (c) | Link-to-stored-communication route requires a qualifying DVA electronic communications network and at least one of view/copy/download capability. |
| 297 (first occurrence) | “electronic communications network” definition | Defined term itself; one of two alternatives is the opaque network definition referenced from ECA s 1. |
| 297 (second occurrence) | Same definition | The DVA expressly includes a computer system as the second alternative. |

No other literal occurrence is recorded in the current A5 index. The two paragraph routes and the two occurrences within the unnumbered definition parent are separately accounted for.

## 2. Definition and formalisation

Canonical source parent: `DVA:s1-def:L289:electronic-communications-network`. The definition has two alternatives:
1. an electronic communications network within the referenced ECA s 1 definition; OR
2. a computer system, expressly included by the DVA.

The active predicate is `DVASection1ElectronicCommunicationsNetworkQualifies` in `DVAActOnly/ElectronicNetwork.lean`. The external ECA route is an opaque qualification; no ECA content is imported. The computer-system route qualifies directly under the DVA's own wording. The source-unit mapping in `DVAActOnly/ElectronicNetworkSourceUnit.lean` proves the one-entry parent inventory maps to exactly these two routes.

## 3. Consumers and identity

- **Disclosure paragraph (b):** `DVASection1DisclosureQualifies` consumes the network predicate for the stored-communication route, together with view/copy/download capability.
- **Disclosure paragraph (c):** the same predicate is consumed for the link-to-stored-communication route, with the stored communication identity preserved.
- **s 5B host/disclosure:** `DVASection5BHostDisclosureParticularsLinked` and `DVASection5BHostQualifies` consume the DVA network predicate in the hosting/particulars path and preserve communication, provider, service and network identity relationships.

The send-to-person disclosure route does not inherit network-storage conditions. The electronic communications service definition's singular “network” wording is not silently equated with the separate plural defined network where the DVA does not expressly impose that identity condition.

## 4. Source and verification evidence

- U-284 maps the unnumbered parent and its two alternatives; exact-head full CI [53279749467](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279749467) and documentation-synchronised CI [53279897061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279897061) passed.
- U-319 revalidates the four electronic definition parents, including the network definition; exact-head full CI [53306874492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306874492) passed.
- U-344 accepts the three-route disclosure definition and its direct electronic-communication consumer; the store and link routes consume the network predicate.
- Positive and negative regressions cover the opaque referenced-definition route, the DVA computer-system inclusion, store/link access capability and rejection of an unqualified external route.
- Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed, including full Lean build and executable model inventory.

## 5. A5 acceptance

- [x] All four literal occurrences located and assigned.
- [x] Two definition alternatives preserved: opaque ECA reference OR DVA computer-system inclusion.
- [x] Store and link disclosure routes mapped to the network predicate and access capability.
- [x] s 5B host/disclosure consumer mapped without importing external ECA content.
- [x] Communication, provider, service and network identity relationships preserved.
- [x] Positive/negative regressions and exact-head CI evidence recorded.

**Accounting:** U-347 closes the bounded A5 “electronic communications network” term. The accepted-term count advances from **30/52 to 31/52**, and the remaining queue decreases from **22/52 to 21/52**. The external ECA source-currency question and independent Act-wide legal review remain separate.
