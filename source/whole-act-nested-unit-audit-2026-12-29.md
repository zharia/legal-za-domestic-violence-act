# Whole-Act nested-unit audit — 29 December 2026

**Plan stage:** 1 of 11 — Whole-Act provision audit  
**Branch:** `main` only  
**Scope:** Act 116 of 1998, its Schedule, and only those provisions of amending Acts that alter Act 116  
**Status:** IN PROGRESS — NOT ACCEPTED

## 1. Audit result

The live repository contains four related but non-identical B1 inventory artefacts:

- The B1 locator ledger now contains **720 distinct IDs**. The pre-integration ledger had 682 rows; 38 rows from the corrected nested register (37 s 1 definition parents and s 2(c)) have since been integrated. All 720 locator rows now carry a recorded B1 disposition. The 355 rows previously marked Unassessed have been synchronized from their mapped nested-register source/hierarchy dispositions; the other 365 retain their existing B1 dispositions. This does not establish B2 semantic acceptance, Lean proof/test coverage or independent legal review.
- The corrected B1 nested source-unit register now contains **693 distinct IDs**. Its extraction summary records 589 labelled candidates, 52 definition-parent candidates, four parenthesised cross-reference fragments excluded, zero unclassified label shapes and zero repeated candidate statutory paths after contextual hierarchy rules. It records contextual hierarchy treatment for s 6(3)(b), s 11(1)(a) and s 17(1), source-unit hierarchy work for section 1 definitions, and seven separately registered unnumbered operative units.
- The separate Preamble/Schedule register contains **27 source-unit rows** covering the long title, Preamble recitals, enacting formula, Arrangement and Schedule parent/operative amendment units.
- The B1–B2 candidate ID join records **676 B1 rows processed**, 93/93 ActRule records linked to at least one candidate ID, and 483 distinct IDs attached to an ActRule in the current output relation. Its processing count is not a count of attached IDs; its exact row membership is now reconstructed in `source/b1-b2-676-row-generator-input-manifest-2026-12-29.md`.

The three source-unit registers use related but non-identical identifier namespaces. Before integration, only 22 IDs were common to the 682-row locator ledger and 686-row nested register. After integrating the 38 nested-only rows and adding the seven unnumbered nodes, 62 raw IDs are common. The 720 locator-row count, 693 nested-register count, 27 Preamble/Schedule rows and 676 B1–B2 processing count remain different metrics, not competing estimates of one established statutory denominator.

A further inspection of the B1–B2 join output establishes the following:

- The **676** figure is described by the join as B1 rows processed; it is not the number of distinct source-unit IDs attached to ActRule rows.
- The join output now contains **461 distinct IDs** that occur in the 693-row nested register, attached across the 93 ActRule entries.
- The join now includes both the component headings and separately registered operative sentences for AR-071 and AR-074: `DVA:component:s-14` plus `DVA:s-14:L1849:entitlement`, and `DVA:component:s-16` plus `DVA:s-16:L1872:incorporation`. These two supplemental operative nodes were not members of the historical 676-row input; they are now attached in the current output relation. The component-versus-operative-unit gap for ss 14 and 16 is closed at the B1–B2 attachment level.
- **232** nested-register IDs do not occur in the join output. This is not, by itself, a defect: the join explicitly excludes or does not target definition-parent units, component headings, Preamble/Schedule units and other material outside the 93 ActRule anchor granularity. Each still requires a separate disposition in the whole-Act register.
- The join's **676** processing counter is reproducible at the extraction-category level: **35 component headings + 589 labelled candidates + 52 definition-parent candidates = 676**. The corrected nested register now contains 693 nodes: the 676 extraction-category units plus 10 supplemental hierarchy/source-version nodes already present in the corrected register and the seven unnumbered operative nodes added on 29 December. The 676 figure is therefore a defined processing subset, not the total nested-register row count or a legal-unit denominator. The row-level input manifest reconstructs all 676 historical rows from the exact 686-row register snapshot at `9702a29a13676f5b11770272186eaea76f0106c2`, excluding the ten identified supplemental hierarchy/source-version nodes. The seven later-added unnumbered units are explicitly outside that historical snapshot. The category counts reconcile exactly: 35 component headings + 589 labelled candidates + 52 definition parents = 676.

The three-register candidate crosswalk at [`b1-locator-to-nested-register-candidate-crosswalk-2026-12-29.md`](b1-locator-to-nested-register-candidate-crosswalk-2026-12-29.md) now processes all **720 locator rows** and records **720 one-to-one mappings with zero unmatched rows and zero destination collisions**: all **693** nested-register rows and all **27** Preamble/Schedule rows. Mapping methods comprise 62 exact snapshot-ID matches, 35 component-heading mappings, 27 exact Preamble/Schedule source-unit matches, 587 unique section/label/source-line mappings, two text/source-line mappings and seven explicit hierarchy/source-note mappings. The seven unnumbered operative units now have distinct nested-register nodes: the s 2 opening clause; s 11(1)(a) interests-of-justice proviso; s 12(1) concluding words; s 16 incorporation sentence; two s 17 consequence clauses; and the s 20 operative sentence.

The canonical-path uniqueness check exposed an internal s 6A hierarchy inconsistency: the s 6A(3)(i) row's status said it was a sibling of (h), but its path/parent columns still carried the earlier provisional parent. The nested register now records path `s 6A(3)(i)` and parent `s 6A(3)`. The resulting path-derived identifier is `DVA:s6a(3)(i)`, distinct from the parent `DVA:s6a(3)`.

A parent-reference integrity scan of the 693 nested-register rows found **zero orphan or unresolved parent references**: all 601 explicit non-root parent references resolve to an existing node/path; 35 component roots use the `Act` sentinel; 57 source/version rows carry a full statutory locator without a separate parent column. Two child-path prefix exceptions (s 18(1)(i) and s 18(1)(ii)) are intentional: their parent is the unnumbered shared scope clause, and the s 18 source note confirms that relationship.

The 38 nested-register rows previously absent from the locator ledger (37 s 1 definition parents and s 2(c)) have been integrated as distinct locator rows. All 693 nested-register rows and all 27 Preamble/Schedule rows are now reached by the crosswalk. Bounded primary-source path tranches have accepted 720 mappings: 27 Preamble/Schedule units; 18 section 17 units; 47 sections 2–3A units; 51 sections 4/4A units; 123 sections 5–5C units; 63 sections 6/6A units; 65 sections 7, 9 and 14–16 units; 42 additional sections 10–14 units; 69 sections 18–22 units; 22 section 8 units; and 185 section 1 units. The accepted source locators are Act 116/1998 folios 2 and 8; Act 14/2021 ss 1, 3–12, 22 and 27 at the printed folios recorded in the crosswalk; and Act 15/2023 s 19, printed page 22. The section 5 whole-section substitution is Act 14/2021 s 9, folios 28–30; s 5A insertion is s 10, folios 32–34; ss 5B–5C insertions are s 10, folios 32–38; s 6 substitution is s 11, folios 40 and 42; and s 6A insertion is s 12, folios 42–44. This accepts all 720 source paths but **does not** close Stage 1; no candidate statutory paths remain, or prove that every unit has been semantically formalised and tested.

The locator and nested-register IDs remain deterministic snapshot locators, not durable statutory identifiers. The crosswalk supplies a path-derived canonical ID for every unit. **The final consolidated result is 720/720 source-path mappings accepted, with zero candidate paths remaining**, as confirmed in sections 17 and 18 below and in the canonical crosswalk. The section-by-section counts in sections 8–17 are historical tranche checkpoints, not current outstanding counts; their intermediate residual figures are superseded by the final 720/720 reconciliation. The normalizer excludes source line numbers; any later correction to a statutory path must use a controlled canonical-ID migration. The crosswalk's ID/label/line correspondence remains a navigation aid and does not substitute for the separate semantic, version, proof/test and legal-review gates.


## 2. Component count reconciliation

The 720 current rows reconcile as follows (including component-heading rows and manually added unnumbered units). The 720-row source-path acceptance is complete; this table is an inventory count, not an operative-rule count:

| Component | Current locator rows |
|---|---:|
| Front matter / Preamble / Arrangement | 19 |
| s 1 | 185 |
| s 2 | 5 |
| s 2A | 15 |
| s 2B | 10 |
| s 3 | 10 |
| s 3A | 7 |
| s 4 | 22 |
| s 4A | 29 |
| s 5 | 37 |
| s 5A | 12 |
| s 5B | 64 |
| s 5C | 10 |
| s 6 | 43 |
| s 6A | 20 |
| s 7 | 36 |
| s 8 | 22 |
| s 9 | 20 |
| s 10 | 9 |
| s 11 | 16 |
| s 12 | 8 |
| s 13 | 8 |
| s 14 | 2 |
| s 15 | 7 |
| s 16 | 2 |
| s 17 | 19 |
| s 18 | 19 |
| s 18A | 5 |
| s 18B | 15 |
| s 19 | 13 |
| s 19A | 9 |
| s 20 | 2 |
| s 21 | 3 |
| s 22 | 3 |
| Schedule | 14 |
| **Total** | **720** |

The 720 count is a locator-ledger count, not a count of independently proved operative rules. It includes headings and source-line candidates. The three-register candidate crosswalk maps all 693 nested-register rows and all 27 Preamble/Schedule rows, with no unmatched locator rows. The 676 B1–B2 processing counter is a separate metric and is not a legal-unit denominator. None of these counts is yet a safe completion denominator.

## 3. Source and hierarchy limitations

The locator ledger says it was initially extracted from `source/domestic-violence-act-116-of-1998.md`, a transcription of the SAFLII consolidation updated to 3 April 2024. That file expressly identifies itself as a secondary comparison transcription, not the authoritative promulgated text. It is useful for navigation and candidate discovery only; it cannot establish legal wording or close a statutory unit.

The locator ledger's original 589-candidate extraction was line-based and did not itself reconstruct nested parent-child hierarchy. The separate corrected nested register supplies that hierarchy and its 38 previously absent rows have now been imported into the locator ledger. The remaining limitations are:

- the original extraction still relies on a secondary comparison transcription for navigation and candidate discovery;
- the source units are now represented across the locator and nested registers, but their primary-source verification and semantic treatment remain to be accepted;
- the Preamble and Schedule hierarchy is maintained in its separate 27-row register;
- abbreviated excerpts and line-based IDs do not establish exact enacted wording or durable statutory identity;
- the 93-row ActRule join remains provisional and does not establish per-unit semantic coverage.

Accordingly, **no exhaustive legal-unit acceptance is claimed**. Every candidate path must still be verified against the permitted enacted text and amendment instructions, with the exact primary Gazette locator recorded.

The row-level output attachment manifest at `source/b1-b2-row-level-attachment-manifest-2026-12-29.md` has been regenerated against the complete canonical crosswalk. It lists all 693 current nested-register IDs, all canonical IDs and every attached AR ID; it reproduces 483 attached IDs across 93 AR rows, 22 multiply attached IDs and 210 unattached rows, with zero unknown attachment IDs. The separate 676-row input manifest reconstructs the historical generator/input membership. Together these close the B1–B2 input/output inventory provenance subtask; semantic coverage and proof/test acceptance remain open.

## 4. Disposition rules applied

Each candidate must ultimately be assigned one of the controlling plan's dispositions:

1. formally represented and proved;
2. retained unchanged with source lineage;
3. literal opaque cross-reference;
4. unresolved interpretation/source issue; or
5. out-of-scope legacy quarantined.

The disposition must identify the exact permitted source unit and amendment/version operation, legal effect, Lean declaration or reasoned non-formalisation, relevant regressions/proofs, and any unresolved issue. A section heading, module name, source-line candidate or descriptive ActRule record is insufficient.

## 5. Known source/interpretation holds retained

This audit does not resolve or overwrite U-083, U-096, the s 7(2)(a)(i)–(ii) conjunction issue, or proclamation-dependent commencement uncertainty under Act 14/2021 s 28(1), including s 6A, and Act 15/2023 s 35(2) for its DVA amendment. The permitted texts establish only s 19A's publication commencement; all other proclamation-dependent or unspecified commencement dates remain absent. No proclamation, regulation, prescribed form, directive, National Instruction, other statute, case law, commentary or administrative source is used to close a DVA proposition.

## 6. Required work to close stage 1

- Preserve the accepted 720/720 source-path mappings; perform a controlled correction only if a later source discrepancy is found. Do not reopen the completed locator-to-register/source-path mapping task without new contradictory evidence.
- Verify the seven newly added unnumbered nodes and their parent/child/legal-effect classifications against the permitted enacted text; preserve the existing contextual parent/child work and verify each disputed hierarchy path against permitted enacted text and amendment instructions.
- Complete semantic disposition of every accepted source unit: operative proposition, actor, trigger, conditions, exceptions, consequence, amendment/version operation, active Lean declaration or reasoned non-formalisation, and positive/negative/boundary evidence. The structural hierarchy and canonical path mapping are reconciled; legal semantics and proof/test acceptance are not.
- Give every node a stable canonical statutory identifier and exact permitted source locator; do not rely on line-based snapshot IDs.
- Record the relevant amending provision and version operation; leave effective intervals unresolved wherever the permitted texts do not establish them.
- Map each node to its actual Lean/test/proof anchor or an explicit non-mechanisable/unresolved disposition.
- Reconcile the Preamble, long title, enacting formula, inserted sections, s 20 amendment operations, ss 21–22 and every Schedule operation.
- Obtain exact-head verification after any implementation changes and synchronise the controlling checklist, traceability and progress ledger.

**Structural/source-path inventory acceptance is complete at 720/720. Stage 1 as a whole remains IN PROGRESS — NOT ACCEPTED** until every node has the semantic, amendment/version, Lean disposition, proof/test and reverse-traceability evidence required by the controlling plan.

## 7. Verification note

This is a source-inventory and audit-record correction. It makes no change to Lean semantics and does not claim a legal formalisation increment. Exact-head CI must be reported separately from legal acceptance.

## 7. Bounded primary-source path acceptance and commencement correction — 29 December 2026

The separate Preamble/Schedule register's 27 rows are now accepted as source-path-verified canonical units in the crosswalk. The accepted units are the long title, 15 Preamble propositions and enacting formula (17 units) at Act 116/1998, GG 19537, printed folio 2; the Arrangement (one unit) inserted by Act 14/2021 s 1, GG 45824, printed folios 2 and 4; and four Schedule parent rows plus five operative Schedule amendment units (nine units) inserted by Act 14/2021 s 27, GG 45824, printed folios 64 and 66. Existing source notes provide the legal-effect classification and identify the DVA-only amendment scope. The existing Preamble page-image collation and Schedule printed-page image check are reused; no fresh image inspection is claimed.

This acceptance is limited to source-path identity and exact printed locators. It does not assign commencement dates: Act 116/1998 s 22 and Act 14/2021 s 28(1) make commencement proclamation-dependent, and proclamations are excluded by the binding source mandate. The only commencement date retained from the permitted texts is s 19A's publication commencement under Act 14/2021 s 28(2).

The authoritative provision/version register has been corrected to record text-version sequence without importing proclamation-derived effective intervals. B1 source notes for the front matter, Schedule and sections 2–19 have been aligned where reviewed. B1–B2 exact row-level input provenance, per-unit Lean/test dispositions, and all later Stage 1 acceptance checks remain open. **Stage 1 remains IN PROGRESS — NOT ACCEPTED.**

## 8. Bounded primary-source path acceptance — section 17 (18 units)

The section 17 B1 reconciliation identifies 18 current source units with exact statutory paths and parent/child relationships. The crosswalk's corresponding canonical IDs have been accepted against Act 14/2021 s 22, GG 45824, printed folio 56, and Act 15/2023 s 19, GG 50430, printed page 22 for the paragraph-only s 17(1)(d) overlay. The existing exact Gazette collations record the page-image checks; no fresh image inspection is claimed. The accepted 18-unit tranche is listed in the crosswalk and detailed in `source/b1-primary-source-reconciliation-section-17-2026-12-29.md`.

This accepts source-path identity and the enacted version operations only. Commencement/effective intervals remain unresolved under Act 14/2021 s 28(1) and Act 15/2023 s 35(2). B2 semantic, Lean proof/test, reverse-traceability and independent legal review remain open. At that tranche point, 45 of 720 mappings had been accepted. The subsequent section 2–3A tranche in section 9 raises the current total to **92 accepted mappings; 628 remain candidates**. Stage 1 remains IN PROGRESS — NOT ACCEPTED.

## 9. Bounded primary-source path acceptance — sections 2–3A (47 units)

The B1 reconciliation for sections 2–3A records 41 labelled source units and five section-component headings; the later whole-Act inventory adds the separately identified unnumbered s 2 opening operative clause. The crosswalk's 47 corresponding canonical IDs are accepted against the following exact permitted source locators: original s 2 heading/opening clause/s 2(a)–(b), Act 116/1998, GG 19537, printed folio 8; s 2(c), Act 14/2021 s 3, GG 45824, printed folio 18; ss 2A–2B, Act 14/2021 s 4, GG 45824, printed folios 18–20; s 3, Act 14/2021 s 5, GG 45824, printed folio 20; and s 3A, Act 14/2021 s 6, GG 45824, printed folio 22. The 47 IDs and row-by-row source allocation are recorded in the crosswalk. The unnumbered opening clause is expressly documented in the addendum to `source/b1-primary-source-reconciliation-sections-2-to-3a-2026-12-24.md`; it is not a numbered paragraph.

The existing source collation and page evidence are reused; no fresh image inspection is claimed. This accepts source-path identity and version operations only. Commencement dates remain unresolved under Act 116 s 22 and Act 14 s 28(1), which require excluded proclamations. Together with the 27 front-matter/Arrangement/Schedule and 18 section 17 units, **92 of 720 mappings are accepted; 628 remain candidates**. Stage 1 remains IN PROGRESS — NOT ACCEPTED.

## 10. Bounded primary-source path acceptance — sections 4 and 4A (51 units)

The section 4/4A B1 source reconciliation records 21 labelled units in s 4, 28 labelled units in s 4A and two section-component headings. The corresponding 51 crosswalk canonical IDs are accepted against Act 14/2021 s 7, GG 45824, printed folios 22–24 (substitution of s 4), and Act 14/2021 s 8, GG 45824, printed folios 24–28 (insertion of s 4A). The detailed hierarchy and semantic boundaries are recorded in `source/b1-primary-source-reconciliation-sections-4-and-4a-2026-12-24.md`. The existing page evidence is reused; no fresh page-image inspection is claimed.

This accepts source-path identity and enacted version operations only. It does not accept B2 semantics, Lean proof/test coverage, reverse traceability or independent legal review. The repository-capture duties in s 4(7)(a) and s 4A(9)(b) are enacted text, but their effective commencement is not assigned because Act 14/2021 s 28(1) requires an excluded proclamation. With this tranche, **143 of 720 mappings are accepted; 577 remain candidates**. Stage 1 remains IN PROGRESS — NOT ACCEPTED.

## 11. Bounded primary-source path acceptance — sections 5–5C (123 units)

The sections 5/5A B1 source note identifies 36 labelled units in s 5 and 11 in s 5A, plus two component headings. The sections 5B/5C B1 source note identifies 63 labelled units in s 5B and nine in s 5C, plus two component headings. The corresponding 123 crosswalk canonical IDs are accepted against the enacted operations and exact printed locators: current s 5 whole-section substitution, Act 14/2021 s 9, GG 45824, folios 28–30; s 5A insertion, Act 14/2021 s 10, folios 32–34; ss 5B–5C insertions, Act 14/2021 s 10, folios 32–38. The historical Act 55/2003 insertion of former s 5(1A) remains a separate version-history fact; its commencement date is not established by permitted text, and the current s 5(1A) is part of the 2021 whole-section substitution.

The detailed hierarchy and source-version records are source/b1-primary-source-reconciliation-sections-5-and-5a-2026-12-24.md and source/b1-primary-source-reconciliation-sections-5b-and-5c-2026-12-24.md. Existing collation/page-image evidence is reused; no fresh page-image inspection is claimed. This accepts source-path identity and version operations only. It does not accept B2 semantics, Lean proof/test coverage, reverse traceability or independent legal review. Commencement remains unresolved under Act 14/2021 s 28(1) and Act 55/2003 s 34. **266 of 720 mappings are accepted; 454 remain candidates.** Stage 1 remains IN PROGRESS — NOT ACCEPTED.

## 12. Bounded primary-source path acceptance — sections 6 and 6A (63 units)

The section 6 B1 source note records 42 labelled units; the section 6A source note records 19 labelled units; each has a separate component heading. The corresponding 63 crosswalk canonical IDs are accepted against Act 14/2021 s 11, GG 45824, printed folios 40 and 42 (whole-section substitution of s 6), and Act 14/2021 s 12, GG 45824, printed folios 42–44 (insertion of s 6A). The detailed hierarchy and semantic boundaries are in source/b1-primary-source-reconciliation-section-6-2026-12-24.md and source/b1-primary-source-reconciliation-section-6a-2026-12-25.md. No fresh page-image inspection is claimed.

This accepts source-path identity and enacted version operations only. It does not accept B2 semantics, Lean proof/test coverage, reverse traceability or independent legal review. Commencement remains unresolved under Act 14/2021 s 28(1), including s 6A; neither commencement nor non-commencement nor operational deployment is inferred. **329 of 720 mappings were accepted at this earlier tranche point; 391 remained candidates before the later section 7/9/14–16 and 10–14/18–22 acceptances.** Stage 1 remains IN PROGRESS — NOT ACCEPTED.

## 13. Bounded primary-source path acceptance — sections 7, 9 and 14–16 (65 units)

The crosswalk's 65 canonical IDs for s 7 (36 units), s 9 (20), s 14 (one), s 15 (seven) and s 16 (one) are accepted against the controlling permitted text. For s 7, the original heading and retained s 7(3), (4) and (6) map to Act 116/1998, GG 19537, printed folio 10; the amended units map to Act 14/2021 s 13, GG 45824, printed folios 44–48. Section 9 is wholly substituted by Act 14/2021 s 15, printed folios 50–52. Section 14 is original Act 116/1998 text, printed folio 18, with no amendment operation identified in the bounded five-amending-Act corpus. Sections 15 and 16 are wholly substituted by Act 14/2021 ss 20 and 21 respectively, printed folio 54.

The detailed source/hierarchy records are source/b1-primary-source-reconciliation-section-7-2026-12-24.md, source/b1-primary-source-reconciliation-section-9-2026-12-24.md, source/b1-primary-source-reconciliation-section-14-2026-12-24.md, source/b1-primary-source-reconciliation-section-15-2026-12-24.md and source/b1-primary-source-reconciliation-section-16-2026-12-24.md. Existing Gazette collations and page checks are reused; no fresh page-image inspection is claimed. This accepts source-path identity and version operations only; B2 semantics, Lean proof/test coverage, reverse traceability and independent legal review remain open. Commencement dates remain unresolved where the permitted Acts require an excluded proclamation. **720 of 720 mappings are accepted; zero candidate mappings remain.** Stage 1 remains IN PROGRESS — NOT ACCEPTED.

## 14. Bounded primary-source path acceptance — sections 10–14 (42 additional units)

The three-register crosswalk now accepts 43 additional canonical paths for ss 10–14 against the existing exact-operation and retained-text collations consolidated in `source/sections-10-to-14-combined-source-status.md`. Act 14/2021 ss 16–19 supply the identified substitutions to ss 10–13; the specific retained units and s 14 are mapped to Act 116/1998. The source record expressly limits this acceptance to bounded subsection-level collation and does not claim a complete historical token-level redline. The 43 accepted paths are listed individually in the crosswalk. This raises the cumulative accepted count from 394 to 436; 284 mappings remain candidates at this tranche point.

## 15. Bounded primary-source path acceptance — sections 18–22 (69 units)

The crosswalk accepts 69 additional canonical paths for ss 18–22 against `source/sections-18-to-22-combined-source-status.md` and its underlying exact Gazette collations. This includes the Act 1/2011 s 18 paragraph lineage, Act 14/2021 insertions/substitutions for ss 18A–20 and the Schedule, and retained original Act text for ss 21–22. The exact source instrument and printed folio/page are recorded per row in the crosswalk. Commencement is not inferred where the permitted Acts require a proclamation. This raises the cumulative accepted count from 436 to **505**; **215 mappings remain candidates**. Neither tranche closes A1 or B1 globally, accepts B2 semantics, establishes per-unit Lean proof/test coverage, or supplies independent legal review.

## 16. Bounded primary-source path acceptance — section 8 (22 units)

The 22 source paths for s 8 are accepted against the exact-operation, retained-text and B1 hierarchy records. Act 14/2021 s 14 supplies the s 8(1), ss 8(4)–(5) and s 8(6) amendment operations; ss 8(2)–(3) remain from Act 116/1998. The crosswalk lists all 22 accepted source units, including the component heading, with their exact statutory paths and Gazette locators. The existing section 8 B1 reconciliation confirms all 21 labelled units and their legal-effect hierarchy. Commencement remains unassigned under the permitted source boundary. The cumulative source-path acceptance at this tranche is **527/720**, leaving **193** candidate mappings. B2 semantic adequacy, per-unit Lean proof/test coverage, reverse traceability and independent legal review remain separate gates.

## 17. Bounded primary-source path acceptance — section 1 (185 units)

The 185 section 1 source paths are accepted against the bounded source collation in `source/section-1-statutory-text-collation.md`, the integrated 52-definition sequence and page-locator reconciliation in `source/section-1-current-definition-sequence-reconciliation.md`, the original-definition identity/version ledger and the dedicated definition-level exact-text collations. Act 14/2021 s 2 substitutes s 1 in full; printed pages 4–18 contain the current s 1(1) definition sequence and subsection (2). The crosswalk records each definition parent and labelled child with its canonical path and the Gazette page containing the definition. The existing records establish 24 original definition identities, 31 new definitions, the 52-term current sequence and a separate exact collation of s 1(2)(a)–(c). This acceptance is limited to source paths and hierarchy; it does not close the separate Act-wide A1 retained-text/currency gate, B2 semantics or per-unit Lean verification.

The section 1 tranche added 185 paths to the previous 527. The final eight structural units were then accepted in the crosswalk: Preamble component heading, s 16 unnumbered operative sentence, s 17 component heading, Schedule component heading and four nested Schedule/PHA label units. The crosswalk now records **720/720 accepted** source paths and unique canonical IDs, with zero candidate mappings remaining. Stage 1 remains IN PROGRESS — NOT ACCEPTED for the separate semantic, proof/test, traceability and global source-review gates.

## 18. Final primary-source path acceptance — remaining eight structural units

The final eight mappings are accepted against the existing exact permitted-source records: the Preamble component heading (Act 116/1998, GG 19537, folio 2); the sole unnumbered s 16 operative sentence (Act 14/2021 s 21, GG 45824, p. 54); the s 17 component heading (Act 14/2021 s 22, GG 45824, folio 56); the Schedule component heading and four nested PHA outcome labels (Act 14/2021 s 27 and Schedule, GG 45824, folios 64 and 66). The crosswalk now records **720/720** one-to-one source-path mappings with unique proposed canonical IDs, zero unmatched rows, zero destination collisions and zero unaccepted candidate paths.

This completes the B1 source-path/canonical-ID mapping subtask only. It does not close A1 global source-currency and retained-text acceptance, B2 semantic acceptance, per-unit Lean proof/test coverage, reverse traceability, or independent legal review. Stage 1 remains IN PROGRESS — NOT ACCEPTED.



## 19. Seven unnumbered operative units — model mapping update

The seven unnumbered units integrated on 29 December now have a dedicated semantic/model mapping ledger at [`source/stage1-unnumbered-operative-unit-semantic-mapping-2026-12-29.md`](stage1-unnumbered-operative-unit-semantic-mapping-2026-12-29.md). It records the exact canonical statutory ID, operative effect, active DVA-only model anchor, proof/test evidence and remaining boundary for each unit.

A specific Stage 1 gap has been corrected for current s 20: `DVAActOnly.Schedule` now represents the s 20 incorporation of each Schedule row by binding it to its exact non-empty third-column instruction, and the module is imported into `DomesticViolenceActCore`. The five provision-level DVA-only interfaces remain distinct from the Schedule's four enactment groupings. Exact-head full CI [52541958671](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52541958671) passed at code head `78941de9b3067cd609891f77740602bec4adf654`.

The s 11(1)(a) proviso now has a positive exclusion regression in addition to the existing negative boundaries; exact-head CI [52542111094](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52542111094) passed at `f7dcc567296c1d2e6d61eec7c1940a7f23dd1740`. The s 17(1) unnumbered offence-consequence connector now has an explicit offence-plus-conviction predicate, same-paragraph/version/history penalty projection and positive/negative regressions; exact-head full CI [52542162486](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52542162486) passed at `48838849a93b5fba138386b217a1f5ff8ed732ec`.

These are bounded unit-level advances only. Stage 1 remains **IN PROGRESS — NOT ACCEPTED** until every one of the 693 nested-register units and 27 Preamble/Schedule units has an accepted semantic/version disposition, active model or reasoned non-formalisation, positive/negative/boundary evidence, bidirectional traceability and source review. Stages 2–11 remain outstanding.


## 20. Binding DVA-only source boundary and quarantine audit (29 December 2026)

The binding scope mandate in `docs/DVA_SCOPE_MANDATE.md` limits substantive authority to Act 116 of 1998 and the provisions of Acts 55/2003, 31/2008, 1/2011, 14/2021 and 15/2023 that amend it. The DVA's references to external Acts/instruments remain opaque; no external statutory content, delegated instrument, prescribed form, directive, National Instruction or proclamation is formalised.

Verified active boundary:

- `lakefile.lean` declares the DVA-only library/core and does not declare the legacy `DomesticViolence` tree as a library.
- `DomesticViolenceActCore.lean` imports DVA-only modules and does not import the legacy tree.
- `DomesticViolence/`, root `DomesticViolence.lean`, `assistant/` and `ontology/` are explicitly quarantined and excluded from the DVA completion denominator.
- DVA-only cross-reference modules preserve external Older Persons Act, health-care, peace-officer, weapon, court and clerk qualifications as opaque inputs.
- The DVA's own s 18A/s 18B, s 19 and s 4A(12) statutory requirements remain in scope; actual directive/regulation/National Instruction content is not modelled.
- The DVA Schedule is represented only as the four DVA Schedule groupings and five exact third-column amendment operations; external target Acts are not formalised.

Commencement corrections:

- Proclamation-derived commencement dates are excluded. Act 116 s 22, Act 55/2003 s 34, Act 31/2008 s 11(1), Act 1/2011 s 37, Act 14/2021 s 28(1) and the Act 15/2023 s 19 amendment have unresolved effective intervals where the permitted text does not state a date.
- Act 14/2021 s 28(2) alone expressly commences DVA s 19A on publication (28 January 2022).
- The active DVA-only chronology records text versions without assigning excluded dates. Four active module comments were corrected, and the CI boundary script now rejects proclamation-derived dates/named commencement proclamations in `DVAActOnly`.

The A1 page-image register and master collation ledger now use proportionate source verification: exact collation of amended/inserted DVA text, focused retained-text checks at partial amendment/version boundaries, targeted image checks for material/OCR-sensitive passages and explicit disposition of identified discrepancies. No blanket character-by-character redline or fresh page-by-page inspection is required. U-053 is closed from enacted DVA text; U-052 and U-054 are quarantined as external statute/proclamation metadata issues.

The source notes that contained proclamation-derived dates now carry scope-correction banners; the legacy external-source reviews are labelled historical/out of scope. See `docs/OUT_OF_SCOPE_QUARANTINE_REGISTER_2026-12-29.md`.

**CI status:** exact-head full CI [52545723283](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52545723283) passed at code head `6bf8afa90ef76ff550feeb6106fa7703207ae90c`, including the import/date-boundary check, whitespace validation, proof-hole rejection, Lake resolution, full Lean build and executable model inventory. Whole-Act completion remains open.


## 19. Stage 1 continuation — s 12(1)(a) complainant-definition consumer (29 December 2026)

The canonical source unit `DVA:s12(1)(a)` is the complainant's permanent/temporary residence, study, business or employment connection. It has been advanced from section-level routing to a dedicated active DVA-only identity-bound bridge:

- source unit: `DVA:s12(1)(a)`;
- permitted source: Act 14/2021 s 18, GG 45824, printed p. 54, as the amendment to DVA s 12(1)(a);
- active model: `DVAActOnly/Section12ComplainantLink.lean`, imported by `DomesticViolenceActCore.lean`;
- operative predicate: `DVASection12ComplainantConnectionQualifies`;
- proof anchors: `dva_s12_complainant_connection_requires_DVA_defined_complainant`, `dva_s12_complainant_connection_binds_same_person`, and `dva_s12_complainant_connection_requires_matching_court_area`;
- regressions: valid direct complainant route; valid child-in-care route; rejection at age 18; complainant identity mismatch; and court-area mismatch;
- source record: `source/dva-section12-complainant-territorial-connection-2026-12-29.md`.

The bridge deliberately applies only when the selected s 12 connection is one of the five complainant connections. It does not impose complainant qualification on the separate respondent connections or cause-of-action route. The text-version parameter is retained; no commencement date is inferred from excluded proclamation material.

**Acceptance status:** accepted at exact code head `7fb8e186975aff7360906b8a77387008627a131d`; full CI [52548170329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548170329) passed all gates, including executable model inventory. This is one nested-unit semantic increment, not closure of all s 12 units or Stage 1. Reverse traceability and independent review remain open.


## 20. Stage 1 continuation — s 12(1)(b) respondent-definition consumer (29 December 2026)

The s 12(1)(b) respondent territorial-connection unit now has a dedicated DVA-only source-to-Lean bridge in `DVAActOnly/Section12RespondentLink.lean`, integrated by `DomesticViolenceActCore.lean`. It composes the DVA s 1 respondent/complainant definition link, binds the same respondent identity, retains the original single respondent-residence route versus the substituted permanent/temporary residence, study, business and employment alternatives, and requires the selected connection to match the court area.

- source unit: `DVA:s12(1)(b)`;
- permitted source: Act 14/2021 s 18, GG 45824, printed p. 54;
- active predicate: `DVASection12RespondentConnectionQualifies`;
- proof anchors: `dva_s12_respondent_connection_requires_DVA_defined_respondent`, `dva_s12_respondent_connection_binds_same_person`, and `dva_s12_respondent_connection_requires_matching_court_area`;
- regressions: valid substituted respondent temporary-residence route, respondent identity mismatch, and court-area mismatch;
- source record: `source/dva-section12-complainant-territorial-connection-2026-12-29.md`.

**Acceptance status:** accepted for the s 12(1)(b) respondent bridge at exact code head `674b78c0e3917c4ea907de3f6851354c82341da4`; full CI [52548726304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548726304) passed all gates. Together with the accepted s 12(1)(a) complainant bridge, both party-based jurisdiction limbs now have identity-bound DVA definition links. The s 12(1)(c) cause-of-action positive/negative regressions are accepted at exact code head `58637d15cfaeb74e920c7293ccb60ce7de64a7c6`; full CI [52548666676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548666676) passed. The unnumbered jurisdictional conclusion and s 12(3) enforceability have explicit proof/test anchors in `DVAActOnly/Section12Jurisdiction.lean`. The four-way s 12(2) original/substituted × complainant/respondent no-minimum-period regression matrix is accepted at code head `8fc055746f295330ec5af814e4bca7779f5a53f4`; full CI [52548895220](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548895220) passed. Stage 1 remains open.


## 21. Stage 1 continuation — s 13(1)(a)–(b) cumulative shared-residence service

A further semantic composition gap was identified in the existing s 13 models: paragraph (a)'s immediate service on the person affected and paragraph (b)'s special hand/personal-service rule were separately modelled, but the active core did not yet require both predicates to concern the same service actor and affected/served person.

The new `DVAActOnly/Section13SharedResidenceEndToEnd.lean` composes the ordinary affected-recipient service predicate with the shared-residence personal-service predicate. It binds the same actor identity and route, the actual served person, and the paragraph (b) document-group-selected recipient. Positive regressions cover both the respondent and complainant document groups; negative regressions reject a served-person mismatch and an actor mismatch. Source note: `source/dva-section13-shared-residence-end-to-end-2026-12-29.md`.

**Acceptance status:** pending exact-head CI. This closes no s 13 unit until the new composition passes all CI gates; source/version and reverse traceability remain open.


## 22. Stage 1 continuation — s 13(1)(a)–(b) cumulative service accepted

The s 13 shared-residence end-to-end composition is accepted at exact code head `d12b5e10e84af568aa8fbc2e8672821209575098`; full CI [52549656289](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52549656289) passed the DVA-only import boundary, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The accepted predicate composes paragraph (a)'s immediate service on the affected person in the prescribed manner with paragraph (b)'s hand/personal-service and correct-party rule for the specified shared-residence document groups. It binds the same service actor and selected affected/served person. Positive tests cover both respondent and complainant document groups; negative tests reject actor and recipient mismatch. Source: `source/dva-section13-shared-residence-end-to-end-2026-12-29.md`.

This acceptance closes only the identified cumulative composition gap. It does not constitute whole-section or Stage 1 acceptance; other s 13 nested units, source/version disposition and reverse traceability remain subject to the whole-Act pass.


## 23. Stage 1 continuation — s 13(1)(c) alternative-service execution binding

The existing alternative-service model represented the court's order gateway but did not bind that order to the document and person actually served. `DVAActOnly/Section13AlternativeServiceExecution.lean` now composes the order gateway with an execution record: the same document and affected person are bound, the actual served person must be the person affected, and the executed alternative must match the court's specified form or manner. Positive and negative regressions cover a valid execution, document mismatch, recipient mismatch and departure from the order specification. The module is integrated into `DomesticViolenceActCore.lean`.

Source record: `source/dva-section13-alternative-service-execution-2026-12-29.md`. **Accepted:** exact-head full CI [52552899600](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52552899600) passed at code head `bb43a7c367c6f57d82e4eea149b21830424fa61c`. This is a bounded s 13(1)(c) semantic increment, not closure of the remaining s 13 nested units or Stage 1.


## 24. Stage 1 continuation — s 13(2) fee beneficiary/document identity

The s 13(2) fee-beneficiary bridge now binds the fee record's document identity to the actual service-document identity. The respondent branch retains its DVA s 1 respondent/complainant definition link; the complainant branch retains the direct DVA s 1 complainant qualification in the base predicate. A document-identity mismatch regression has been added. Source: `source/dva-section13-service-and-fees-2026-12-28.md`.

The previous full model-inventory failure at [52550635246](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52550635246) exposed an invalid projection in the existing respondent fee-beneficiary theorem; the proof was repaired at code head `c1d492e6fc50d26ec425684241563ab3a7ed480a`. **Acceptance of the repair and document-identity extension is pending exact-head CI.**


## 25. Stage 1 continuation — s 15(1) costs-order party identity

The discretionary s 15(1) costs predicate now requires the identity of the party against whom costs are ordered to equal the identity of the party whose conduct is assessed. A positive case and negative wrong-party identity regression have been added to `DVAActOnly/Section15Costs.lean`. Source record: `source/dva-section15-costs-2026-12-28.md`.

The source record's earlier 14 April 2023 commencement claim has also been corrected: the substituted s 15 effective interval is unresolved under the permitted-source boundary because Act 14 of 2021 s 28(1) requires a proclamation excluded from substantive use. The model remains versioned without assigning that date. **Accepted:** exact-head full CI [52553541455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52553541455) passed at code head `1115ee953f104e45602210c9bd371ead2a70699b`.


## 26. Stage 1 refinement — s 13(1)(c) order necessity and s 13(2) triggered respondent link

The alternative-service execution predicate now requires a court order whenever alternative service is actually effected; it also binds the execution to the order's document, affected person, recipient and specified alternative. A negative no-order execution regression is included. The s 13(2) respondent-definition link has been narrowed to the statutory trigger (service under the Act, payable fee and lack of means), so an untriggered respondent case does not acquire an invented evidential prerequisite. The fee record remains bound to the actual service document. Source notes: `source/dva-section13-alternative-service-execution-2026-12-29.md` and `source/dva-section13-service-and-fees-2026-12-28.md`.

**Accepted:** exact-head full CI [52552899600](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52552899600) passed at code head `bb43a7c367c6f57d82e4eea149b21830424fa61c`. These changes refine the semantic conditions and exceptions; they do not close s 13 or Stage 1.


## 27. Stage 1 continuation — s 14 representation/proceeding identity

The s 14 permissive representation predicate now binds the party and the representative's act to the same proceeding identity, as well as binding the representative to the same party. Positive and negative regressions cover valid representation, a non-party, wrong party and wrong proceeding. Source: `source/dva-section14-legal-representation-2026-12-28.md`. **Accepted:** exact-head full CI [52553664054](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52553664054) passed at code head `ae9859bb2f21719d52799216bc2cd2b4a07feaa7`.


## 28. Stage 1 continuation — s 16 appeal/review proceeding identity

The versioned s 16 cross-reference model now binds the proceeding under the DVA to the same proceeding identity to which the applicable version's appeal/review references are applied. Original and substituted reference sets remain distinct; external appeal/review provisions remain opaque. A wrong-proceeding identity regression rejects the mismatch. Source: `source/section-16-exact-gazette-collation.md`. **Accepted:** exact-head full CI [52554837491](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52554837491) passed at code head `91cb448ef8d72dd81c89c3aed57950eca39adf77`.


## 29. Stage 1 continuation — s 22 commencement date gating

The active s 22 commencement model now represents the fixed date as `Option Nat`, requires an actual date input in addition to the statutory presidential-fixing and Gazette-publication conditions, and returns no date unless both gateway conditions hold. Positive parameterised and negative missing-date regressions are included. No actual proclamation date is imported or inferred; the date remains unresolved under the permitted source boundary. The B2 AR-093 row and section 21–22 source record have been corrected to remove the inaccurate statement that a s 22 date is separately sourced from `DVAActOnly.AmendmentChronology`. Source: `source/sections-21-22-repeal-savings-commencement-formalisation-2026-12-23.md`.

**Acceptance status:** pending exact-head full CI.


## 30. Stage 1 continuation — DVA-only recipient links for ss 2A and 2B

The active DVA-only build now has a recipient-definition link for s 2A(2)(a)(ii), s 2B(1) and s 2B(2)(c) in `DVAActOnly/Section2BRecipientDefinitionLink.lean`, imported by `DomesticViolenceActCore.lean`. The model preserves the exact statutory distinction between an initial report to the SAPS institution under s 2B(1) and a prescribed submission to an individual SAPS member under s 2B(2)(c); the s 2A route also requires an individual social worker or SAPS member. Report/procedure identities are bound and the two s 2B recipients are not forced to be the same person. Positive and negative qualification regressions are included. Source: `source/dva-section2a-2b-recipient-definition-links-2026-12-29.md`.

**Acceptance status:** the bounded DVA-only recipient-definition increment passed exact-head full CI [52563347989](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563347989), including executable model inventory. The legacy recipient link is not counted as DVA-only acceptance. The s 2A(2)(a)(ii), s 2B(1) initial-recipient and s 2B(2)(c) prescribed-submission links are accepted at the bounded consumer level; complete nested-unit/source-version review and reverse traceability remain open.


## 31. Stage 1 continuation — section 22 commencement gateway semantic acceptance (29 December 2026)

The active `DVAActOnly.ClosingProvisions` module provides the section 22 short-title and commencement model. The commencement predicate requires all three relevant facts: a date fixed by the President by proclamation, publication in the Gazette, and an identified date. The optional date projection returns no value if either gateway condition fails. Positive parameterised and negative missing-date/absent-proclamation/absent-publication regressions are present. No actual proclamation date is imported.

The earlier source note's Department of Justice consolidation and general amendment-history references are now explicitly excluded; the permitted source basis is the enacted Act 116 of 1998, GG 19537, sections 21–22. Source path mapping is already included in the 720/720 locator acceptance; exact source locator and bidirectional source-to-Lean reconciliation remain Stage 1/A1 work.

**Bounded semantic/model acceptance:** exact-head full CI [52554837491](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52554837491) passed at `91cb448ef8d72dd81c89c3aed57950eca39adf77`; the subsequent exact-head full CI [52563347989](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563347989) also passed with the active module in the inventory. Section 22's semantic/model increment is accepted; source/version traceability and independent review remain open. Stage 1 remains open.


## 32. Stage 1 source-boundary correction — section 13 commencement record (29 December 2026)

The section 13(1) exact Gazette collation no longer assigns 14 April 2023 as an effective date and no longer lists Proclamation R.117/2023 or the general South African Government Act-history page as authorities. Act 14/2021 s 28(1) is proclamation-dependent; because the proclamation is outside the permitted source boundary, the substituted s 13(1) effective interval remains unresolved. The admitted wording sources remain Act 116/1998 s 13 and Act 14/2021 s 19, GG 45824, printed folio 54. This is a source-boundary correction, not a new semantic acceptance. The B1 hierarchy/source-operation reconciliation remains bounded; per-unit semantic/proof coverage, reverse traceability and independent review remain open. Exact-head full CI [52565087248](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52565087248) passed at documentation/source commit `568669ae5f1980ec7e9995f03c41930dc9c95939`, including executable model inventory.


## 33. Verification update — section 13 commencement source-boundary correction accepted (29 December 2026)

The corrected section 13 exact-Gazette collation, nested-unit audit and completion ledger passed exact-head full CI [52565087248](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52565087248) at `568669ae5f1980ec7e9995f03c41930dc9c95939`. The DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. The correction is accepted as a source-boundary/commencement-record correction only; it does not close section 13 B2 semantic coverage, A1 source currency, reverse traceability or Stage 1.


## 34. Stage 1 continuation — DVA-only recipient-definition links for ss 2A and 2B accepted (29 December 2026)

The active `DVAActOnly.Section2BRecipientDefinitionLink` module supplies recipient-definition links for s 2A(2)(a)(ii), s 2B(1) and s 2B(2)(c). It distinguishes an individual social-worker/SAPS-member recipient under s 2A(2)(a)(ii), the social-worker/SAPS-institution alternatives for the initial s 2B(1) report, and the individual social-worker/SAPS-member recipient for the later s 2B(2)(c) submission. The initial and later recipients are not forced to be the same person, and no member requirement is invented for the institutional initial-report route.

Exact-head full CI [52563347989](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563347989) passed at `cfa406f7ceb2205de435bfd46cf2f384bc5235a2`, including the DVA-only boundary, proof-hole scan, full Lean build and executable model inventory. The B2 crosswalk and active-module alignment rows AR-003 and AR-005 now include the new module. This is bounded recipient-consumer acceptance only; complete s 2A/2B nested-unit semantic/source review, reverse traceability and independent review remain open.


## 35. Stage 1 source-boundary correction — section 20 and Schedule commencement (29 December 2026)

Corrected `act14-2021-s20-schedule-audit.md` and `section-20-schedule-exact-gazette-collation.md`. The former 14 April 2023 commencement conclusion and Proclamation R.117/2023 reference are no longer used. Act 14/2021 s 28(1) makes commencement proclamation-dependent, but the binding DVA source mandate excludes non-amending instruments; s 20 and all Schedule amendment effective intervals remain unresolved. The 28 January 2022 publication commencement of s 19A remains separate. This is a source/commencement correction, not a new B2 semantic acceptance.


## 36. Verification update — section 20/Schedule source-boundary correction passed CI (29 December 2026)

Exact-head full CI [52567247426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52567247426) passed at source/documentation head `62991bf055d0628296ad2486c0ad7da1bf62f0f6`. The DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. The s 20/Schedule effective interval remains unresolved; no proclamation date is imported.


## 37. Stage 1 source-boundary reconciliation — sections 4 and 4A (29 December 2026)

Corrected the exact Gazette collations for s 4 and s 4A and the focused DVA-only s 4/s 4A source and consumer notes. The enacted operations (Act 14/2021 s 7 substitution of s 4; s 8 insertion of s 4A) remain established by the permitted Acts. Their effective intervals are unresolved because Act 14/2021 s 28(1) requires an excluded proclamation. The original s 4 commencement is likewise not assigned because Act 116 s 22 is proclamation-dependent. No date is inferred from a proclamation, Gazette publication date or secondary source. Exact-head full CI [52569757735](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52569757735) passed at `5f7e8d07a36a497f4221eaf6f931b6ee5d038708`. This corrects source metadata only; it does not accept every nested s 4/s 4A unit or close Stage 1.


## 38. Stage 1 B1–B2 attachment correction — s 4(6) (29 December 2026)

The nested source-unit node `DVA:s-4:L794:6` was unattached in the row-level manifest despite having an active DVA-only semantic predicate. AR-017 now covers s 4(5)–(6), and the s 4(6) node is attached to it. Four executable examples were added for optional absence of an affidavit, a knowledgeable accompanying affidavit, rejection of an accompanying affidavit from a person without knowledge, and rejection of an affidavit associated with a different application. The current 693-node output relation now has 461 attached nodes, 232 unattached nodes, 19 multiply attached nodes and zero unknown IDs. This is a traceability/regression correction, not whole-Act semantic closure. Exact-head full CI [52571015881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52571015881) passed at `ae9ec0b1142c8998bfa9de7ad83f075e199a28cb`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## 40. Stage 1 — 18 further operative-node attachments and Section 5B refinements (29 December 2026)

The 18 additional previously unattached operative nodes are attached to their active AR rows as itemised in `source/b1-b2-unattached-operative-node-closure-2026-12-29.md`. The current 693-node output relation has 483 attached, 210 unattached, 22 multiply attached and zero unknown IDs. The 210 remaining nodes are exactly 184 section 1 definition nodes and 26 component roots. The historical 676-row input membership is unchanged; 481 input IDs are attached and 195 are not attached to the 93 AR anchors.

The 18-node attachment closure passed exact-head full CI [52576276029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576276029). Section 5B(5)(a) now binds the affidavit receipt event to the same affidavit object identified in the facts record; an eighth negative regression rejects a substituted received-affidavit identity. Exact-head full CI [52576567647](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576567647) passed at `bc33a3a58355db6168a79e183ff012eb3b7b86af`. The s 5B(12) node is attached to AR-033 for the s 5B(6)(a) host route; exact-head CI [52575243148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52575243148) passed. The distinct typed s 5B(1)(b)(v) and s 5B(3)(b)(ii)(cc) host/disclosure consumers remain open. Stage 1 remains IN PROGRESS — NOT ACCEPTED.


## 41. Section 5B typed host/disclosure consumers — 29 December 2026

Section 5B(1)(b)(v) and s 5B(3)(b)(ii)(cc) now have typed DVA-only host/disclosure consumer links in `DVAActOnly.Section5BHostDisclosureConsumers`. The first binds candidate host/disclosure clues to the same communication and provider/service, with the DVA s 5B(12) definition on the host route and no invented equality with the directed provider. The second binds the served provider's own service, affidavit assertions and same communication, preserving the no-host OR no-disclosure cancellation ground. Non-use remains an applicant assertion, not a court finding. Exact-head full CI [52580603178](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52580603178) passed at `e58bbae130a2c878d98d61b06efde30a9238b8fb`.

The accepted regression matrix covers the host clue, current disclosure clue and communication mismatch for s 5B(1)(b)(v), and the no-host/disclosure-used, host-used/no-disclosure, both-non-use and both-use-rejected branches for s 5B(3)(b)(ii)(cc). The s 5B(12) host predicate is reused rather than duplicating its definition. The remaining s 5B nested units, full B2 semantic acceptance, A1 source currency, per-unit reverse traceability and independent legal review remain open.


## 42. Stage 1 disposition of 26 component roots — 29 December 2026

The 26 unattached component roots are explicitly classified as structural headings/container roots with no independent operative proposition; their children remain separately represented. The remaining 184 unattached nodes are all section 1 definition units for A5 consumer closure. The raw 693-node relation remains 483 attached / 210 unattached / 22 multiply attached / zero unknown. Disposition ledger: `source/b1-b2-unattached-component-root-disposition-2026-12-29.md`. This closes the disposition of all unattached non-section-1 nested nodes. The 184 definition units remain in scope for A5 semantic/consumer/proof/test and reverse-traceability work. The 26 component roots remain in the raw output count but are no longer unexplained unattached units.


## 43. Section 5B(8) named Director-General office — 29 December 2026

The s 5B(8) source expressly names Director-General: Communications and Digital Technologies for the register and its availability, and requires providers to bring changed particulars to that office. The prior model retained an unused numeric identity and did not constrain the office in its operative predicates. Added a separate office type and constrained the register compilation/maintenance, provider-update and all-courts availability predicates. This office is distinct from the s 1 unqualified Director-General (Justice and Constitutional Development); no external appointment law or incumbent identity is imported. Added positive/negative executable boundaries. Exact-head CI pending; this is a bounded s 5B(8) correction, not acceptance of all s 5B units or Stage 1.


## 45. Section 5B(8) actor and 5B(10)(d) refund-power correction — 29 December 2026

The s 5B(8) register functions are constrained to the expressly named Director-General: Communications and Digital Technologies, not the s 1 unqualified Director-General: Justice and Constitutional Development. The s 5B(10)(d) discretionary refund direction, previously absent from the active costs module, now requires a prior State-payment order; if exercised, actual State payment, same-court identity and an identified refunding party. The no-direction branch remains lawful. Exact-head full CI [52587523008](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52587523008) passed at `40fe315c51bd4e4016c1ffca57063a9376ef846b`. The full s 5B nested-unit review, source/version proofing and Stage 1 acceptance remain open.


## 46. Section 5B(11)(b) affidavit-source correction — 29 December 2026

The previous active false-affidavit predicate incorrectly referred to s 5B(2). The enacted s 5B(11)(b) enumerates four affidavit sources: s 5B(1)(b), s 5B(3)(b), s 5B(6)(b) and s 5B(6)(c). The model now uses a typed four-case source enumeration and separately requires a materially false statement. The s 17(3) offence composition fixture has been migrated to the typed source. Exact-head full CI [52588319476](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52588319476) passed at `c40fe1ab4c0edf52f5af13e3a72f1ede336d7854`. This is a bounded semantic correction; complete s 5B semantic/source-version review and Stage 1 remain open.


## 47. Section 5B(11)(c) order-source correction — 29 December 2026

The provider offence model now distinguishes the two order sources named in s 5B(11)(c): an original removal/disablement order under s 5B(6)(a), or a variation under s 5B(6)(d). This avoids silently narrowing the offence to the original order alone. The s 17(3) composition fixture was migrated. Positive initial-order and variation-order regressions and a negative complied-with-order regression passed exact-head full CI [52589030560](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52589030560) at `db62b013a252d854a6df95a08516af145f79397f`. Full s 5B semantic/source-version review and Stage 1 remain open.


## 48. Section 5B(10)(b) cost-inquiry purpose — 29 December 2026

The prior s 5B(10)(b) predicate represented the timing, means and other relevant circumstances but omitted the express purpose of determining the complainant's ability to pay the costs. Added an explicit purpose fact required whenever the court holds the inquiry, plus a theorem and negative regression. The discretionary gateway remains: if no inquiry is held, the conditional inquiry obligations do not apply. Exact-head full CI [52589680934](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52589680934) passed at `77a3cdd0328151a919184f34afe67dd7990daa73`, including full Lean build and executable model inventory. This is a bounded semantic correction only; full s 5B and Stage 1 remain open.


## 49. Section 5B(1)(b) six-part particulars predicate — 29 December 2026

A source-to-predicate review found that s 5B(1)(b)(iii)–(vi) were carried in the facts record but not constrained by DVASection5BDirectedParticularsQualify. A regression showed that the record qualified with the transmission indication absent, all identification-information lists empty and no meaningful capability assessment. The predicate now requires an explicit sent/not-sent indication or a records-unavailability statement; constrains available identification information to be furnished; and requires a typed four-part capability assessment. Positive/negative regressions cover these branches. Exact-head full CI [52590801520](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52590801520) passed at `6f88c823f7ea14a55b227b1c7bc1842e5c6207fc`, including full Lean build and executable model inventory. The typed host/disclosure same-communication consumer remains separately modelled; complete AR-031 source/version, composition and reverse-traceability acceptance remains open.


## 50. Section 5B(7) respondent-notification information identity — 29 December 2026

The s 5B(7) notification model previously checked the provider, 48-hour window, DVA electronic communication, respondent recipient, required particulars and a Boolean that information was provided, but did not join the information furnished to the court with the information provided to the respondent and the information carried by the electronic channel. The predicate now requires equality across three explicit correlation identities. General negative theorems reject a detached respondent-information identity and a channel carrying different information. Existing notification requirements remain intact. The s 17(3) fixture and Act-only core projections were updated. Exact-head full CI [52603597325](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52603597325) passed at 96c6cc3da80c7d1164e7981f522876bd666a47c2, including executable model inventory. This is a bounded s 5B(7) semantic correction; complete s 5B/s 5C review and Stage 1 acceptance remain open. Correlation identities are model joins, not authentication or real-world provenance proof.


## 51. Section 5C(2) direct complainant respondent identity — 29 December 2026

The s 5C(2) same-party comparison previously relied on outer application identities while not requiring the respondent identity embedded in each direct complainant evidence record to match that application's respondent. The predicate now requires both direct-evidence respondent links before the same-party comparison can activate joint handling, adjournment and notification/service directions. Negative regressions preserve outer same-party identities while mismatching either embedded respondent. The child-in-care route remains available without adding a respondent identity requirement absent from its evidence structure. Exact-head CI [52606257755](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52606257755) passed at e8a4d9c4e773b17df4190ac67b5b2dc5379a871d, including executable model inventory. This closes only the bounded s 5C(2) defect; full source/version/semantic review remains open.


## 52. Section 6 final-order form, hearing and conditional evidence — 29 December 2026

The active final-order predicate now requires the prescribed form for all represented final-order routes. The s 6(1A) absent-respondent route requires a completed hearing. Further evidence under ss 6(1A)(b) and 6(2)(b) is conditional on actual adduction; if adduced, it must be directed and considered, and the linked lifecycle requires it to form part of the proceedings record. A positive no-further-evidence regression prevents over-constraining hearings where the court directs no further evidence. s 6(1) remains exempt from the s 6(1A)/(2) evidence lifecycle. Exact-head CI [52608806774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52608806774) passed at e551e7f4f569110e3cb8513748c83eee430c7d90 including executable model inventory. Prescribed-form content remains abstract; no external form or instrument was imported. Full s 6 source/version/semantic review remains open.


## 53. Section 7(1) prohibition-context respondent identity — 29 December 2026

The shared s 7(1) context now requires the respondent identity in direct complainant evidence to match the respondent named by the protection-order context. A negative regression rejects a mismatch; child-in-care evidence remains available without inventing a separate respondent condition. The s 7 residence-definition consumer and Act-only core use the strengthened context. Exact-head CI [52610063947](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52610063947) passed at f2affc46900c2067354cc24828952aa4ed65068d, including executable model inventory. This closes only the bounded s 7(1) context link; complete s 7 source/version/semantic review remains open.


## Final reconciliation — 1 January 2027

**720/720 source paths now have source-unit-to-model/disposition mapping and reverse traceability.** The exact partition is:
- 507 unique nested IDs across AR-001–AR-093 batch matrices (515 source-unit occurrences less eight shared edges: seven s 4A(7)–(8), one s 17(2));
- 185 section 1 nested IDs in the 185-row definition/model matrix;
- one Preamble component heading in the nested register;
- these total 693/693 nested IDs;
- 27 separate Preamble/Schedule source units (18 front matter/Arrangement plus nine Schedule units) complete the 720/720 locator ledger.

The 18 front-matter units, nine Schedule units, s 5C and s 7 structural component headings, and all 185 section 1 units now have explicit model or non-operative structural dispositions. See `source/b2-whole-act-720-source-unit-closure-2027-01-01.md`.

Exact-head full CI passed at `a79438f5390b178c304173cd2b6d64b9cc40b0cc` ([53112135956](https://github.com/zharia/legal-za-domestic-violence-act)). This closes source-unit mapping/reverse traceability only. Cross-section semantic-vacuity/identity integrity, A1 source currency/effective intervals, U-083/U-096, commencement holds and independent legal review remain open.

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

## 2 January 2027 — section 1 functionary/social-worker semantic mapping tranche

The source-to-model/proof/test audit has been extended for four additional canonical section 1 definition-unit nodes: DVA:s1-def:L354:functionary, DVA:s-1:L356:a, DVA:s-1:L359:b and DVA:s1-def:L548:social-worker. Their active DVA-only predicates, route proofs, positive/negative regressions, source-version operations and reverse references are recorded in source/stage1-section1-functionary-social-worker-semantic-tranche-2027-01-02.md. The social-worker functionary route now binds its opaque external registration qualification to the same identified person. The four-node tranche passed exact-head full CI [53244045092](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53244045092), including executable model inventory. This is 4 additional mapped nodes out of the 184-node section 1 definition-unit denominator (2.17% for this tranche), not a claim that only four nodes have prior model coverage or that the 184-node audit is complete. Stage 1 remains IN PROGRESS — NOT ACCEPTED.

## 2 January 2027 — section 1 semantic evidence tranche 2

Four additional definition parents receive explicit source/predicate/proof/test and reverse-traceability evidence: care giver, child, clerk of the court and close relationship. Source record: `source/stage1-section1-caregiver-child-clerk-close-relationship-semantic-tranche-2027-01-02.md`. With the functionary/social-worker tranche, 8/184 definition-unit nodes are covered by these bounded evidence tranches; 176/184 remain outside them. This does not change the 693-node structural relation (483 attached, 210 unattached, 22 multiply attached, zero unknown) or close the 184-node A5 per-use audit.

 
## 2 January 2027 — close-relationship child-unit mapping and coercive-behaviour source-unit tranche

U-251 separately maps the five nested close-relationship units `DVA:s-1:L123:a`, `DVA:s-1:L125:b`, `DVA:s-1:L127:c`, `DVA:s-1:L129:d`, and `DVA:s-1:L131:e` bijectively to the five criterion constructors. Source/proof record: `source/stage1-section1-close-relationship-child-units-2027-01-02.md`. Implementation CI [53251314523](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251314523) and documentation-synchronised CI [53251585249](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251585249) passed. The three accepted semantic tranches now cover 13/184 definition-unit nodes (7.07%); 171/184 remain outside those tranches. U-083 remains open.

U-252 adds a source-unit and consumer reconciliation for `DVA:s1-def:L135:coercive-behaviour`, preserving the two alternative mechanisms and the separate respondent-attribution layer. Source record: `source/stage1-section1-coercive-behaviour-source-unit-2027-01-02.md`. Implementation CI [53251707125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251707125) and documentation-synchronised CI [53251998295](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251998295) passed. U-253 maps the communication parent, keeps the harassment-only definition separate from s 7(1)(gA), and explicitly classifies the residual non-electronic medium; implementation CI [53252482904](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53252482904) and documentation-synchronised CI [53252641597](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53252641597) passed. Five accepted detailed tranches now cover 15/184 definition-unit nodes (8.15%); 169/184 remain outside these tranches. U-254 maps the controlling-behaviour parent and four illustration children; implementation CI [53253202644](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253202644) passed, but documentation-synchronised verification remains pending.

 
U-254 maps the controlling-behaviour parent and four illustration children (a)–(d) bijectively to the active illustration constructors. Source record: `source/stage1-section1-controlling-behaviour-source-units-2027-01-02.md`. Implementation CI [53253202644](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253202644) and documentation-synchronised CI [53253425897](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253425897) passed. Six accepted detailed semantic tranches now cover 20/184 definition-unit nodes (10.87%); 164/184 remain outside those tranches.

U-255 maps the damage-to-property parent and its two numbered mechanism children (a) actual wilful damage/destruction, (b) threat to damage/destroy. The four property-nexus alternatives remain a separate unnumbered typed inventory. Source record: `source/stage1-section1-damage-to-property-source-units-2027-01-02.md`. Implementation and documentation-synchronised verification are pending; do not count U-255 yet.

 
U-255 maps the damage-to-property parent and its two numbered mechanism children (a) actual wilful damage/destruction, (b) threat to damage/destroy; the four property-nexus alternatives remain a separate unnumbered typed inventory. Source record: `source/stage1-section1-damage-to-property-source-units-2027-01-02.md`. Implementation CI [53253620066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253620066) and documentation-synchronised CI [53253918104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253918104) passed. Seven accepted detailed semantic tranches now cover 23/184 definition-unit nodes (12.5%); 161/184 remain outside those tranches.

U-256 maps the domestic-relationship parent and six routes bijectively to the active route constructors, retaining the separate close-relationship assessment and shared-residence condition only for route (f). Source record: `source/stage1-section1-domestic-relationship-source-units-2027-01-02.md`. Implementation and documentation-synchronised verification are pending; do not count U-256 yet.
