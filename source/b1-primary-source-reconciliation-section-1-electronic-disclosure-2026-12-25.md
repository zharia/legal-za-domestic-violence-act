# B1 primary-source reconciliation — section 1(1) “disclose by means of an electronic communications service”

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), defined term “disclose by means of an electronic communications service”  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed folio 6  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419  
**Status:** B1 parent/child hierarchy and legal-effect classification reconciled using the existing exact Gazette collation. No Lean code changed; no fresh page-image inspection is claimed.

## 1. Source and version

The definition was inserted by Act 14 of 2021 s 2 as part of the whole-section substitution of DVA s 1. The existing exact-text collation compares the Gazette wording with the current repository transcription and records a match. The definition commenced on 14 April 2023. No later amendment to this defined term is identified in the bounded version register used for this tranche.

The exact collation covers this term alongside the Director-General, disability, electronic communication and electronic communications identity number definitions. It records the full Act 14 Gazette page-image coverage in the existing A1 register; this note makes no claim of fresh visual inspection.

## 2. B1 hierarchy

Canonical definition parent: `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service`.

| Canonical child | Enacted route | B1 disposition |
|---|---|---|
| `DVA:s-1:L170:a` | Send an electronic communication to its intended recipient or another person | Paragraph (a), direct-send route. |
| `DVA:s-1:L173:b` | Store an electronic communication on an electronic communications network where it can be viewed, copied or downloaded | Paragraph (b), storage route. |
| `DVA:s-1:L176:c` | Send or otherwise make available a link to a stored electronic communication where it can be viewed, copied or downloaded | Paragraph (c), link route. |

The introductory “means to—” creates one definition parent with three enacted paragraph children. The requirement that disclosure be by means of an electronic communications service is part of the parent lead-in and applies to all three routes.

The view/copy/download accessibility condition is located within paragraphs (b) and (c). It does not qualify the direct-send route in paragraph (a). That scope is a semantic relation between the parent and two children, not an additional unnumbered B1 child or a universal condition imported into paragraph (a).

## 3. Legal-effect classification

This is a defined-act classification. It identifies three ways in which an electronic communication is disclosed through a qualifying service. It does not itself create a prohibition, duty, direction power or offence. Those consequences arise only where another provision consumes the defined act and supplies its own conditions.

The three routes remain alternatives. The stored-content accessibility condition must not be applied to direct sending, and the service requirement must not be dropped from any route.

## 4. Lean correspondence and boundary

The existing `ElectronicDisclosureFacts` / `IsDvaElectronicDisclosure` representation preserves the three disclosure routes and the conditional accessibility requirement. The s 5B(1) consumer link is separately documented in `source/section-1-electronic-disclosure-emergency-relief-audit.md`. This B1 tranche changes no Lean declarations or verification examples and makes no fresh Lean-verification claim.

## 5. Acceptance and remaining work

- [x] Anchor the definition to Act 14 of 2021 s 2, GG 45824, printed folio 6.
- [x] Reuse the exact Gazette/transcription collation and state the page-image-review limitation.
- [x] Validate one definition parent and three enacted paragraph children.
- [x] Preserve the service condition as parent-level scope across all three routes.
- [x] Preserve accessibility only for the storage and link routes.
- [x] Distinguish the defined act from an independent duty, prohibition or offence.
- [ ] Complete the remaining section 1 parent/child and version dispositions.
- [ ] Complete the full A1 retained-text redline, discrepancy disposition and independent legal review.

**This closes one bounded section 1 B1 hierarchy tranche only. It does not close A1, B1, B2, A5 or the whole Act.**

## 6. Related records and primary sources

- Exact Gazette collation: `source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md`.
- Existing semantic/A5 audit: `source/section-1-electronic-disclosure-emergency-relief-audit.md`.
- Current 52-definition sequence: `source/section-1-current-definition-sequence-reconciliation.md`.
- Act 14 of 2021: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023: https://www.gov.za/sites/default/files/gcis_document/202304/48419rg11571proc117.pdf


## 7. Act-only formalisation and identity boundary — 28 December 2026

The DVAActOnly/DiscloseByMeansOfElectronicCommunicationsService.lean module now represents the three enacted paragraph routes as typed alternatives. The service qualification is a parent-level condition on all three routes. The view/copy/download capability is represented only on the storage and link alternatives; direct sending requires no storage capability. The link route also binds the stored communication identity to the communication being disclosed.

The storage and link routes now consume typed DVA electronic-communications-network facts. This is required because those paragraphs expressly use the separately defined plural term “electronic communications network”; the model preserves the DVA's express inclusion of a computer system and leaves the externally referenced network definition opaque. The service definition's singular phrase “electronic communication network” remains a separate condition on the service. The DVA text does not expressly require the network on which content is stored to be identical to the network over which the service conveys communication, so no such identity condition is imposed. The singular and plural terms are not silently equated.

The electronic-communication model now consumes this typed disclosure record and binds the disclosed communication identity to the represented communication. The harassment model's electronic-communication evidence branch consumes the same typed DVA communication facts and checks identity continuity. These are DVA-only internal links.

Exact-head full CI [52207852636](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52207852636) passed at ca60921eb374567290c5c7744e974b1c20bc501c: whitespace check, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory all passed. This accepts the current typed model, not the unresolved singular/plural semantic question.

## 8. Remaining work

- [ ] Reconcile the singular/plural network wording using only DVA Act/amending-Act text; do not assume equivalence from the shared word “network”.
- [ ] Audit the DVA-defined electronic communications network model and its DVA consumers for identity continuity, without importing the Electronic Communications Act definition.
- [ ] Continue section 1 definition/consumer audit in enacted order.
- [ ] Complete the wider DVA provision/version reconciliation and exact-head verification.

## 9. Cross-layer harassment regressions — 28 December 2026

The harassment consumer now has direct regressions for the two non-send disclosure alternatives. A storage-route electronic communication with download capability qualifies through the DVA electronic-communication definition and the s 1 harassment paragraph (h) evidence path. A link made available to another person, with copy capability, qualifies through the same chain and the paragraph (i) evidence path. A negative regression rejects the paragraph (i) path when the stored-communication identity differs from the electronic communication identity.

Implementation: `DVAActOnly/Harassment.lean`, helper `harassmentElectronicCommunicationFixtureWithRoute`, with three cross-layer examples. Code commit: `12398d1369467617ff5a859095b3c30fd4976977`.

The regressions do not assert that the service's singular “electronic communication network” and the storage/link plural “electronic communications network” are the same network. The service qualification remains a separate parent-level condition; the storage/link network qualification remains local to those routes.

Exact-head full CI [52208550141](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52208550141) passed at code head `12398d1369467617ff5a859095b3c30fd4976977`, including the full Lean build and executable model inventory. This accepts the cross-layer regression increment; the subsequent provider-definition integration is tracked separately.
