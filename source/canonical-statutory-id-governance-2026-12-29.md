# Canonical statutory identifier governance — 29 December 2026

**Status:** policy established for the reconciled 720-unit source inventory; automated enforcement and any future source-correction migration remain controlled follow-up work.  
**Scope:** Act 116 of 1998, its Schedule, and only provisions of amending Acts that amend Act 116.  
**Controlling inventory:** `source/b1-locator-to-nested-register-candidate-crosswalk-2026-12-29.md`.

## 1. Identifier authority

The canonical identifier denotes a statutory source-unit path, not a source-file line, extracted row number, module name, ActRule number, or current wording fragment. The `DVA:` namespace is reserved for this Act's source units. The canonical path is normalised from the enacted structural locator and preserves the statutory hierarchy: section, subsection, paragraph, subparagraph, definition/list/recital unit, and Schedule item as applicable.

The 720 identifiers currently recorded in the three-register crosswalk are unique and source-path accepted. This is a closed inventory snapshot for the 29 December 2026 audit, not a claim that all 720 units are operative rules or that every unit has been semantically formalised.

## 2. Stability rules

1. **No line-number identity.** Source-line and snapshot IDs remain provenance/navigation keys only. A transcription reflow or line movement must not change a canonical statutory ID.
2. **No semantic renaming.** Do not rename an ID merely because a module, explanation, heading label, or preferred English description changes.
3. **Hierarchy is material.** Parent/child changes require explicit source evidence and a migration; do not flatten a nested clause or treat repeated labels as globally unique.
4. **Version is separate.** An amendment changes the text-version record and source operation, not the identity of the statutory unit, where the statutory path is retained. Inserted/repealed/replaced units retain their own version/effect dispositions.
5. **No reuse.** A retired identifier is never assigned to a different statutory unit.
6. **No inferred commencement.** Canonical identity does not establish commencement or effective dates. Proclamation-dependent intervals remain unassigned where the permitted source corpus does not establish them.

## 3. Controlled migration protocol

A canonical ID may change only when the permitted enacted text or a verified transcription/hierarchy correction demonstrates that the recorded statutory path is wrong. A migration record must contain:

- old ID and proposed new ID;
- exact permitted instrument, section, printed folio/page and paragraph/structural locator;
- reason for correction and the evidence that distinguishes it from a mere wording or line-number change;
- old and new parent/child relationships;
- affected locator, nested-register and Preamble/Schedule rows;
- every affected B1–B2 attachment, ActRule row, active Lean declaration, source note, test and reverse-traceability entry;
- a retained old-ID alias marked retired and pointing to the new ID; and
- a deterministic uniqueness/reference validation result.

The migration is committed as one documented change on `main`. No downstream reference may be silently rewritten, and no historical source snapshot is deleted.

## 4. Freeze and acceptance boundary

For the 29 December 2026 inventory, the 720 canonical IDs are frozen against opportunistic renaming. The freeze can be changed only by the controlled migration protocol above. The canonical-ID policy closes the policy-definition subtask; it does **not** close:

- per-unit source/version and retained-text semantic review;
- actor, trigger, condition, exception and consequence formalisation;
- active Lean declaration mapping and proof/test evidence for each unit;
- reverse traceability and coverage validation;
- independent legal review.

The 676-row historical B1–B2 input count, 693 nested-register row count, 27 Preamble/Schedule row count, 483 attached-ID count and 210 unattached-ID count are inventory metrics, not alternative canonical denominators.

## 5. Verification

The current crosswalk records 720 unique canonical IDs for 720 source units, zero unmatched locator rows and zero destination collisions. The row-level attachment manifest records zero unknown attached IDs and zero nested-register IDs without a canonical crosswalk mapping. A future CI validator should enforce uniqueness, referential integrity, and the migration/alias rules; until that validator exists, this document is the human-controlled migration contract.


## Output-attachment metric correction — 29 December 2026

The s 4(6) nested node `DVA:s-4:L794:6` is now attached to AR-017. Historical s 4(6) checkpoint metrics: 693 nested nodes; 483 attached; 210 unattached; 22 multiply attached; zero unknown. The 720-row canonical locator mapping and 676-row historical input membership are unchanged. Exact-head full CI [52571015881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52571015881) passed at `ae9ec0b1142c8998bfa9de7ad83f075e199a28cb`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## Output attachment metric update — 29 December 2026

Current output metrics: 693 nested nodes; 483 attached; 210 unattached; 22 multiply attached; zero unknown. The remaining unattached nodes are exactly 184 section 1 definition nodes and 26 component roots. The historical 676-row input is unchanged; 481 are attached to AR rows and 195 are outside the AR anchor relation. The 18-node closure is listed in `source/b1-b2-unattached-operative-node-closure-2026-12-29.md`; exact-head CI [52576276029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576276029) passed. The canonical locator mapping remains 720/720 and the historical input membership remains 676 rows. These output metrics do not alter the canonical-ID denominator and do not imply semantic acceptance.


## Independent historical-input verification — 1 January 2027

The 676-row input membership was independently parsed and compared with the historical register fetched at commit `9702a29a13676f5b11770272186eaea76f0106c2`. The historical register blob SHA matches the recorded `d3a7f82f9b4924e01e1d2082818430b380c84739`. Verification results:

- Historical snapshot: 686 rows, 686 unique canonical IDs.
- Input manifest: 676 rows, 676 unique IDs, zero duplicates.
- Every input ID exists in the historical snapshot and the current register.
- Exact historical set difference: the ten supplemental nodes listed in this manifest; no other exclusions.
- Category arithmetic: 35 component headings + 589 labelled source-unit candidates + 52 section 1 definition parents = 676.
- Current nested register: 693 rows/unique IDs; exactly seven later-added units beyond the historical 686-row snapshot, all listed separately in this manifest.
- No missing historical input IDs; no overlap error between the historical input and the seven later-added nodes.

**Disposition:** historical input membership/provenance is closed. The original generator executable is not stored in this repository; this verification proves the exact input set against its historical source snapshot and deterministic category rule, not byte-for-byte execution of an unavailable generator binary.
