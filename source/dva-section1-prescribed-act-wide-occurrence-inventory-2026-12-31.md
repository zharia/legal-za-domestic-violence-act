## 31 December 2026 — current implementation checkpoint (supersedes earlier counts below)

**Latest accepted code commit:** 6481d69111daa08489f6c879740169e65b72f68b on main. Exact-head full CI [53029936199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53029936199) passed, including the DVA-only import boundary, whitespace check, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The earlier regression-hardening attempt failed on incorrect conjunction projections; those proofs were corrected against the actual evidence structure and the exact-head run above passed.

**Prescribed-use status:** 72 distinct operative use-sites are represented in DVAActOnly/Definitions.lean. The five additional sites are s 9(4)(a), s 10(1)(a), s 10(3), s 13(1)(a) and s 13(1)(c), linked conditionally to the actual statutory event and bound to the relevant order/document identity in DVAActOnly/Section9To13PrescribedLink.lean. Fifteen negative theorems reject wrong use-sites, event identities and matter/document identities across all five links. Section 19(1)(a) and (d) describe subjects of the regulation-making power rather than downstream consumer uses; s 19(1)(e) uses the verb “prescribe”. Their source disposition is recorded in source/dva-section1-prescribed-s19-nonconsumer-disposition-2026-12-31.md. U-107's “prescribed” use-site audit is closed.

**Still open:** the remaining section 1 definition-consumer audit beyond “prescribed”; the 93-rule semantic review; per-unit source-to-predicate/proof/test acceptance and reverse traceability across the 720-unit source register; semantic-vacuity and cross-section identity review; bounded interpretation and commencement issues; and independent South African legal review. A successful Lean build is not legal completeness.

# Current-Act “prescribed” occurrence inventory

**Date:** 31 December 2026  
**Source:** `source/domestic-violence-act-116-of-1998.md`, the repository's current working transcription of the operative Act.  
**Purpose:** source-first inventory for A5 definition-to-use closure. This is an occurrence inventory, not proof that each use is linked to a Lean consumer.

## Result

A case-insensitive text scan finds **67 literal occurrences on 64 lines**. Two occurrences are within the section 1 definition sentence itself (the defined term and its self-reference); **65 occurrences lie outside the definition** in sections 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10, 13 and 19. Several lines contain more than one statutory occurrence (for example, prescribed manner and prescribed form on the same line); therefore line count is not the use-site count. The s 5B module's finite 19-constructor list is a separate finer-grained use-site breakdown; one repeated reference in the s 5B(2) proviso concerns the same prescribed-service condition.

## Section distribution and transcription line locators

- 1. Definitions: 1 occurrence line(s) — 490.
- 2. Duty to assist and inform complainant of rights: 2 occurrence line(s) — 619, 623.
- 2A. Obligations of functionaries relating to domestic violence: 2 occurrence line(s) — 642, 645.
- 2B. Obligation to report domestic violence and to provide information: 2 occurrence line(s) — 677, 681.
- 3. Arrest by peace officer without warrant and assistance to complainant: 2 occurrence line(s) — 715, 719.
- 4. Application for protection order: 3 occurrence line(s) — 754, 772, 807.
- 4A. Domestic violence safety monitoring notice: 8 occurrence line(s) — 823, 852, 875, 881, 894, 897, 900, 901.
- 5. Consideration of application and issuing of interim protection order: 9 occurrence line(s) — 942, 955, 963, 970, 971, 974, 998, 1006, 1013.
- 5A. Attendance of witnesses: 1 occurrence line(s) — 1024.
- 5B. Electronic communications service provider to furnish particulars to court: 16 occurrence line(s) — 1064, 1066, 1098, 1099, 1108, 1129, 1134, 1135, 1148, 1156, 1157, 1161, 1162, 1167, 1198, 1202.
- 6. Issuing of final protection order: 7 occurrence line(s) — 1302, 1314, 1343, 1358, 1379, 1390, 1393.
- 8. Warrant of arrest upon issuing of protection order: 4 occurrence line(s) — 1605, 1616, 1624, 1635.
- 9. Seizure of weapons: 1 occurrence line(s) — 1726.
- 10. Variation or setting aside of protection order: 2 occurrence line(s) — 1748, 1767.
- 13. Service of documents: 2 occurrence line(s) — 1835, 1846.
- 19. Regulations: 2 occurrence line(s) — 2072, 2085.

## Scope and exclusions

- Only current DVA text is counted. Historical wording is not inventoried as a deliverable.
- The section 1 definition refers internally to regulations made under s 19. Regulation contents, prescribed forms and delegated instruments remain opaque and excluded.
- The verb “prescribe” in s 19 is not counted as an occurrence of the defined adjective “prescribed”; it is a separate regulation-making power.
- Each operative occurrence must be classified as a form, manner, information, list, notice, service or other statutory requirement, then linked to the exact active DVA-only predicate and its event/identity conditions.
- A generic Boolean or standalone `Prop` field is not, by itself, evidence that the s 1 definition is consumed. The model must bind the prescribed evidence to the actual event/record or explicitly justify why the term is not a definition use.

## Current s 5B status

The 19 distinct s 5B use-sites are catalogued in `source/dva-section1-prescribed-s5b-current-consumer-2026-12-31.md`; all 19 have accepted operational joins in the active DVA-only core. The 65 occurrences outside the definition are not all 65 independent use-sites. The current master inventory contains 67 operationally joined use-sites across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6 and 8. Repeated textual mentions must be grouped only where they refer to the same statutory event/condition. The other section groups (ss 9, 10, 13 and 19) still require source-first grouping, consumer joins or explicit opaque/non-mechanisable dispositions.

## Acceptance rule

Do not close the A5 “prescribed” row until the full 65-occurrence scan has been grouped into a source-verified use-site inventory and every distinct use-site has a disposition. The s 5B subset is already closed; the other sections still require actual consumer joins or justified opaque/non-mechanisable dispositions, with positive/negative/boundary tests for conditional triggers and identity continuity.




## 31 December 2026 — s 5B prescribed-use closure and Act-wide remainder

The finite s 5B inventory contains **19** distinct use-site constructors, all 19 now operationally joined. The earlier proposed twentieth use-site (a prescribed-form affidavit for s 5B(4)(b) additional evidence) was unsupported: that provision requires the provider's additional evidence by affidavit but does not prescribe the form of that affidavit. Under s 5B(6)(c), the court's request is made by affidavit in the prescribed form, while the provider's additional evidence is by affidavit. The current 19-constructor inventory preserves this distinction.

Exact-head full CI [53027340678](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53027340678) passed at code head `06b8f737c3e09a1a2452d2fa0291c655a568761c`. The full Act-wide scan contains 65 occurrences outside the s 1 definition sentence. The s 5B subset is already grouped into 19 operational use-sites; the remaining occurrences in ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 6, 8, 9, 10, 13 and 19 still require grouping and disposition. The 65 textual occurrences are not presumed to be 65 distinct statutory use-sites.


## 31 December 2026 — 67-site master consumer inventory

The master `DVASection1PrescribedConsumerUse` inventory now covers 67 distinct use-sites across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6 and 8. It has exact-length, duplicate-free and completeness proofs. Generic prescribed-use evidence is tagged by canonical use-site and bound to operational event/matter identities and the s 1/s 19 definition. The s 5B 19-site subinventory maps into the master inventory. Exact-head full CI [53028533593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028533593) passed at code head `84638419042d7693bd114178b37f8e67da83cde6`.

The full scan still records 65 literal occurrences outside the s 1 definition sentence. The remaining section groups are ss 9, 10, 13 and 19. These must be source-grouped into distinct use-sites and linked or expressly dispositioned; the 65 occurrences are not 65 necessarily distinct use-sites.
