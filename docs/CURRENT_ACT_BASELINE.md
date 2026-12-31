# Current operative Act baseline

**Repository:** `zharia/legal-za-domestic-violence-act`  
**Baseline date:** 31 December 2026  
**Controlling scope:** current operative text of the South African Domestic Violence Act 116 of 1998, as amended and updated.  
**Status:** current-law baseline and execution rule; whole-Act formalisation remains incomplete.

## 1. Deliverable

The project formalises one legal instrument: the Domestic Violence Act 116 of 1998 in its current amended form. The target is the law as it stands now, not the succession of historical versions through which it arrived there.

The completion denominator is the current Act's operative statutory units: Preamble, section 1 definitions and interpretation, sections 2–22, and the Schedule, subject to repeal, commencement and unresolved-status qualifications established by the permitted statutory text.

Historical wording is not a separate target. Do not add or extend historical-version models, historical chronology, amendment-by-amendment narrative, or pre-amendment semantic coverage merely to increase the apparent scope of the project. Existing historical/version-aware code must be reviewed: retain a distinction only where it is necessary to represent the current operative rule or a genuine unresolved commencement boundary. Otherwise it is not current-law completion work.

## 1A. Currency verification — 31 December 2026

The official South African Government Act page identifies the complete amended Act as updated to 3 April 2024 and lists Act 15 of 2023 as the latest amendment to Act 116. The repository comparison transcription records the same consolidation date. The 2025 and 2026 official notices located in the currency check amend the Domestic Violence Regulations, 2022, not Act 116, and are outside this Act-only deliverable. In particular, GoN 7372 in Gazette 54519 (17 April 2026) is a Regulations amendment, not an amendment to the principal Act. See [current Act currency check](../source/current-act-currency-check-2026-12-31.md) and [current-text transcription scope cleanup](../source/current-act-transcription-current-scope-cleanup-2026-12-31.md). Recheck the official Act page before future releases. This check does not override the source-lock restriction on commencement proof.

## 2. Source rule

The enacted Act and the provisions of amending Acts that alter Act 116 are the permitted statutory evidence. An amending provision may be used to establish the current wording, deletion, substitution, insertion, repeal or express transitional effect. Its historical wording is not itself a formalisation target.

The repository's consolidated transcription at `source/domestic-violence-act-116-of-1998.md` is a comparison/convenience text, not the source of legal authority. The operative wording must be grounded in the relevant enacted Act text and the amendment provisions that produce the current text. Retain concise provenance sufficient to identify the controlling enacted text and any unresolved discrepancy; do not create a historical version library.

No regulations, forms, directives, National Instructions, proclamations, external statutes, case law, commentary, manuals, policy or administrative materials may supply DVA propositions. An express external reference in the Act remains opaque. If the permitted statutory text does not establish whether a provision is currently in force, mark that provision's status unresolved rather than importing an excluded instrument.

## 3. Known current-status qualification

Section 6A is a known commencement-sensitive provision. The permitted statutory corpus does not itself establish its effective date. It must therefore remain explicitly marked **commencement unresolved** unless the permitted statutory text is amended to establish commencement. Do not treat the text's presence as proof that its duties are currently operative, and do not remove it from the source inventory.

Other commencement or transitional questions must be treated in the same disciplined way: isolate the exact current provision affected, state what the permitted statutory text does and does not establish, and avoid reconstructing a historical timeline.

## 4. Work sequence

1. Freeze the current operative statutory baseline and its unresolved commencement qualifications.
2. Audit each current statutory unit against the controlling enacted text and the minimum amendment provenance needed to establish its present wording.
3. Complete the current-law semantics for every operative subsection, paragraph, proviso, definition and Schedule item.
4. Verify every current source unit maps to its Lean representation, meaningful proof or test, and explicit unresolved/non-mechanisable disposition; verify every active Lean legal proposition maps back to current Act text.
5. Run exact-head CI and reconcile README, checklist, traceability, unresolved issues and progress records.

A successful build, a source inventory count, or an extensive historical model does not establish completion. Completion requires faithful current-text coverage and bidirectional traceability.

## 5. Current model cleanup

The active Lean core no longer imports the historical amendment chronology module. The chronology module was deleted from `DVAActOnly/`; its inventory theorems were removed from `DomesticViolenceActCore.lean`, and `Main.lean` no longer reports historical amendment/version counts. The historical Markdown chronology remains only as a clearly labelled provenance record. This cleanup does not yet remove all version-aware predicates from the section models; those require provision-by-provision current-law review and are still outstanding.

## 6. Supersession

This document implements the user's instruction of 31 December 2026. It supersedes any contrary instruction in older progress plans or checklists that makes historical version reconstruction, historical chronology or pre-amendment formalisation a delivery gate. The binding exclusions in `DVA_SCOPE_MANDATE.md` remain in force.
