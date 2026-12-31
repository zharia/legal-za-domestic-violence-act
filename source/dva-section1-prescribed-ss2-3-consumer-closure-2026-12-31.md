# Section 1 “prescribed” — ss 2, 2A, 2B and 3 consumer closure

**Date:** 31 December 2026  
**Code head:** `03ff4a33dac5378552c4d80f66e44beea1ac2047`  
**Exact-head full CI:** [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) — success.

## Disposition

Eight additional statutory use-sites are now joined to operational records. Together with the 19 s 5B sites, the bounded current inventory contains **27 distinct use-sites across ss 2, 2A, 2B, 3 and 5B**.

`DVASection1PrescribedConsumerUse` in `DVAActOnly/Definitions.lean` is the master finite inventory for these 27 sites. Lean proves exact length 27, duplicate-freedom and completeness. `DVASection1PrescribedUseEvidence` carries a canonical use-site, event identity, matter identity and opaque s 1 prescribed matter. Its qualifying predicate checks all four links, including the s 1 requirement that the matter be provided for by a s 19 regulation.

The s 5B-specific 19-constructor inventory maps into the master inventory through `DVASection5BPrescribedUse.toSection1ConsumerUse`; every mapping is proved to be a member of the 27-site list.

## Eight additional use-sites

| # | Use-site | Operational wrapper | Trigger / identity anchor |
|---:|---|---|---|
| 1 | s 2 notice information | `DVASection2PrescribedLinked` | If reasonably possible; notice identity |
| 2 | s 2 explanation manner | Same | If reasonably possible; explanation identity |
| 3 | s 2A report form | `DVASection2AReportPrescribedLinked` | On the s 2A reporting trigger; report identity |
| 4 | s 2A report submission manner | Same | Same report identity and trigger |
| 5 | s 2B report form | `DVASection2BReportPrescribedLinked` | If a report is made; report identity |
| 6 | s 2B report submission manner | Same | Same report identity |
| 7 | s 3 prescribed shelter/public-health list | `DVASection3PrescribedLinked` | s 3(3)(b) no-order OR no-pending-application gateway; list identity |
| 8 | s 3 notice information | Same | Same gateway and reasonable possibility of handing notice; notice identity |

## Source-semantic boundaries

- **s 2:** the notice-information requirement and the explanation-in-prescribed-manner requirement are distinct use-sites. The latter is correctly assigned to s 2(1)(c).
- **ss 2A and 2B:** report form and submission manner are distinct use-sites. Typed evidence is required only when the applicable reporting trigger/report event occurs.
- **s 3:** the prescribed list and prescribed notice information are the two prescribed use-sites in s 3(3)(b)(i)–(ii). Paragraph s 3(3)(b)(iii) requires explanation of the notice content but does **not** say “in the prescribed manner”; no such use-site is invented.
- Notice/list content and prescribed form/manner schemas remain opaque. The model does not import delegated regulations or form templates.

## Verification

Exact-head full CI [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) passed at code head `03ff4a33dac5378552c4d80f66e44beea1ac2047`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Remaining Act-wide work

The bounded 27-site inventory is not the whole-Act A5 closure. The other current section groups with “prescribed” occurrences are ss 4, 4A, 5, 5A, 6, 8, 9, 10, 13 and 19. They still require source-first grouping into distinct use-sites and operational consumer joins or explicit opaque/non-mechanisable dispositions. The full scan records 65 literal occurrences outside the s 1 definition sentence; these are not 65 necessarily distinct use-sites, and the s 2–3 and s 5B subsets above are already mapped.

The 93-rule semantic review, per-unit 720-source-unit Lean proof/test and reverse traceability, bounded interpretation/commencement issues and independent legal review remain open.
