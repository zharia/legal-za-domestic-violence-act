# Section 1 “prescribed” — section 5A(1) subpoena consumer closure

**Date:** 31 December 2026  
**Status:** ACCEPTED — one s 5A prescribed-manner use-site operationally joined.  
**Code head:** `b9edf42a4b48d97dd1fe76aa625687113218e212`.  
**Exact-head full CI:** [53026722003](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53026722003) — passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Source and operational consumer

Section 5A(1) authorises the court, in proceedings under the Act, to cause a person to be subpoenaed as a witness or to provide a book, document or object where the evidence appears essential to the just decision of the case. The subpoena must be issued in the prescribed manner.

The active implementation is `DVAActOnly/Section5APrescribedLink.lean`:

- `DVASection5ASubpoenaPrescribedLinked` composes the existing `DVASection5ASubpoenaPermitted` gateway with `DVASection1PrescribedUseEvidenceQualifies`.
- Canonical use-site: `.section5ASubpoenaManner`.
- The evidence event and matter identities both bind to `DVASection5ASubpoenaFacts.subpoenaIdentity`.
- Regressions reject a wrong issuance event and a wrong canonical use-site.
- The existing DVA-proceedings, evidence-kind, essentiality and court-issuance requirements remain intact.

The subpoena manner itself remains opaque. No court rules or external procedural instruments are imported.

## Master inventory

This adds the 42nd canonical constructor to the master `DVASection1PrescribedConsumerUse` inventory. At this code head the inventory has exact-length, duplicate-free and constructor-completeness proofs. The next source-first batches are ss 5, 6, 8, 9, 10, 13 and 19; the remaining 65 literal occurrences outside the section 1 definition sentence still require grouping into distinct use-sites or explicit disposition.
