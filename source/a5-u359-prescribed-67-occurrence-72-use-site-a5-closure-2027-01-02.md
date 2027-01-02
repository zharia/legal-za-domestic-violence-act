# U-359 — prescribed 67-occurrence / 72-use-site A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “prescribed”; operative use-sites across ss 2–13 and s 19 non-consumer boundary.

## 1. Exact occurrence accounting

The current-Act occurrence inventory records **67** literal hits on **64** lines:
- two hits within the s 1 definition sentence (the defined term and its self-reference);
- 65 hits outside that definition sentence across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10, 13 and 19.

The section/line distribution and exact locator list are recorded in `source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md`. Multiple occurrences may share a line; line count is not the occurrence count.

## 2. Use-site reconciliation

The master `DVASection1PrescribedConsumerUse` inventory contains **72 distinct operative use-sites** across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The 65 literal hits outside the s 1 definition sentence are grouped into those 72 use-sites or explicit non-consumer dispositions; the 65 hits are not falsely treated as 65 independent use-sites.

The inventory has:
- exact-length proof;
- duplicate-free proof;
- exhaustive-membership proof for the declared use-site type;
- canonical use-site tags bound to the actual statutory event/matter identity;
- operational links to the relevant DVA-only predicate and prescribed instrument/information/manner requirement; and
- 15 negative theorems rejecting wrong use-sites, event identities and matter/document identities across the five additional s 9/s 10/s 13 joins.

The s 5B subinventory has 19 distinct use-site constructors and all 19 operational joins. The five additional sites in ss 9, 10 and 13 are linked conditionally to the actual statutory event and relevant order/document identity by `DVAActOnly/Section9To13PrescribedLink.lean`.

## 3. Section 19 boundary

- s 19(1)(a) and (d) describe subjects of the regulation-making power, not downstream event-level consumer use-sites.
- s 19(1)(e) uses the verb “prescribe”, not the defined adjective “prescribed”.
- These three references are expressly dispositioned in `source/dva-section1-prescribed-s19-nonconsumer-disposition-2026-12-31.md`.
- Regulations, prescribed forms and delegated instrument contents remain opaque; no external regulation content is imported.

## 4. Verification evidence

- U-107 accepted the 72-site “prescribed” use-site audit and the s 19 non-consumer disposition.
- Exact-head full CI [53029936199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53029936199) passed at code head `6481d69111daa08489f6c879740169e65b72f68b`, including full Lean build and executable model inventory.
- Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) also passed full Lean build and executable model inventory.
- The 72-site inventory is bounded to use-site completeness and operational joins; it does not establish the contents or legal validity of external regulations.

## 5. A5 acceptance

- [x] All 67 literal occurrences accounted for on 64 lines.
- [x] Two s 1 definition-sentence occurrences distinguished from the 65 outside hits.
- [x] All 72 distinct operative use-sites inventoried and proven exact-length, duplicate-free and complete for the declared use-site type.
- [x] All five added s 9/s 10/s 13 joins bound to actual event and order/document identities.
- [x] s 5B's 19-site inventory preserved.
- [x] s 19(1)(a), (d) and (e) explicitly classified as non-consumer/verb references.
- [x] External regulation contents and forms remain opaque.
- [x] Full code-head CI and executable model inventory passed.

**Accounting:** U-359 closes the bounded A5 “prescribed” term. The accepted-term count advances from **42/52 to 43/52**, and the remaining queue decreases from **10/52 to 9/52**. Global 720-unit reverse traceability and independent legal review remain separate.
