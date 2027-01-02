# U-344 — electronic-disclosure parent and three-route A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “disclose by means of an electronic communications service”.

## 1. Exact occurrence

The secondary literal occurrence index records **one** occurrence of the defined phrase, at s 1(1), transcription line 168. The canonical parent source unit is:

`DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service`.

The current source is reconciled to the Act 14 of 2021, s 2 collation in `source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md`. The consolidated transcription is used only as the occurrence locator.

## 2. Parent and child route structure

The parent is unnumbered. Its three numbered child source units are:

| Source child | Canonical ID | Model route |
|---|---|---|
| (a) | `DVA:s-1:L170:a` | Send an electronic communication to the intended recipient OR any other person. |
| (b) | `DVA:s-1:L173:b` | Store the communication on a qualifying DVA electronic communications network where it can be viewed OR copied OR downloaded. |
| (c) | `DVA:s-1:L176:c` | Send OR otherwise make available a link to a stored communication on a qualifying DVA network where it can be viewed OR copied OR downloaded. |

All three routes require a qualifying DVA electronic communications service. The storage and link routes additionally require a qualifying DVA electronic communications network and at least one of the three access capabilities. The send route does not inherit storage/network-access conditions. The link route binds the stored communication identity to the communication identity in the disclosure facts. No identity equality is imposed between the service's singular “electronic communication network” wording and the separately named storage network where the DVA does not expressly impose it.

## 3. Typed predicate and consumer

The active parent predicate is `DVASection1DisclosureQualifies` in `DVAActOnly/DiscloseByMeansOfElectronicCommunicationsService.lean`. The parent source-unit mapping is in `DVAActOnly/DiscloseByMeansOfElectronicCommunicationsServiceSourceUnit.lean`; the three child mappings are in the same source-unit module.

The direct definition consumer is `DVASection1ElectronicCommunicationQualifies` in `DVAActOnly/ElectronicCommunication.lean`. It requires:
- an electronic representation of information;
- a qualifying disclosure under `DVASection1DisclosureQualifies`; and
- equality between the disclosure communication identity and the electronic communication identity.

This is the direct consumer of the defined phrase. Downstream harassment, intimidation, s 5B and s 7 models carry typed electronic-communication evidence; they do not independently reinterpret the disclosure definition.

## 4. Proof and verification evidence

- U-278 maps the single unnumbered parent source unit and its exact three-route image.
- U-318 maps the three child paragraph source units (a), (b), (c) bijectively to send, store and link routes, with round-trip and exact-image theorems.
- U-334 accepts the parent semantic tranche, including common service qualification, route-specific network/access conditions, same-stored-communication identity and positive/negative regressions.
- U-319 accepts the electronic-definition parent and its disclosure consumer link.
- Documentation-synchronised exact-head full CI passed for U-318 [53306468780](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306468780), U-334 [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250), and U-319 [53306874492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306874492). Each included the executable model inventory.

## 5. A5 acceptance

- [x] Single literal parent occurrence located and reconciled to the current s 1 source unit.
- [x] Three child routes mapped distinctly and exhaustively.
- [x] Common DVA service requirement and route-specific network/access conditions retained.
- [x] Electronic-communication consumer requires the disclosure predicate and same communication identity.
- [x] Positive and negative regressions cover each route and material failure condition.
- [x] Source-to-model and model-to-source mappings are recorded; no additional operative occurrence of the defined phrase is identified in the occurrence index.
- [x] Exact-head full CI and documentation-synchronised executable model inventory evidence recorded.

**Accounting:** U-344 closes this bounded A5 term. The accepted-term count advances from **27/52 to 28/52**, and the remaining queue decreases from **25/52 to 24/52**. This does not close the global A1 source/effective-interval ledger, external telecommunications-law questions, or independent Act-wide legal review. External ECA definitions remain opaque and are not imported.
