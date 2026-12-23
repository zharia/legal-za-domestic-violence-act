# Public-site temporal-boundary audit — 23 December 2026

## Scope and finding

This audit concerns only the public browser assistant's 37 searchable units in `assistant/corpus/seed/dva-full-act-comparison.json`. It does not alter or reopen the separate legal-source formalisation work.

Three units already have provision-specific commencement records: sections 2A, 2B and 3A, each effective 14 April 2023 under Proclamation R.117 of 2023. The other 34 units are not one homogeneous class of missing dates.

The documentary provision-version interval register records a bounded five-amending-Act chronology and section/subsection/paragraph version intervals. It identifies candidate temporal anchors: the principal Act's commencement (15 December 1999), amendments commencing in 2005, 2010 and 2012, Act 14 of 2021's split 2022/2023 commencement, and the 2024 s 17(1)(d) overlay. That register is useful evidence, but the site's current 37-record corpus does not yet encode those instrument links and version events at equivalent granularity.

## Disposition of the 34 undated site units

| Class | Count | Finding | Site treatment |
|---|---:|---|---|
| Enactment particulars and long title | 1 | Descriptive metadata containing assent, publication and commencement particulars, not one operative provision version. | Do not assign a provision commencement to the combined metadata record. |
| Section 6A | 1 | Proclamation R.117 expressly excluded s 6A; no verified later commencement is recorded in the bounded source review. | Preserve unknown commencement. Never assign 14 April 2023. |
| Remaining substantive and structural units | 32 | The interval register contains candidate commencement/version anchors, but the site records do not yet carry the full primary instrument/event graph. Several sections combine retained text and amendments from different dates. | Reconcile into explicit site provision-version records with primary-source and event links before assigning dates. |

The 32 candidate-bearing units include original unamended material (principal Act commencement, 15 December 1999), the amended arrangement and provisions commencing in 2023, s 19A (publication commencement, 28 January 2022), and the s 17(1)(d) overlay effective 3 April 2024. Some displayed sections have mixed internal lineage: s 18 includes 2012 and 2023 operations; s 17 contains a 2023 section replacement and a paragraph-only 2024 substitution. A single date cannot stand in for those historical versions.

## Why the dates are not copied across yet

1. The secondary consolidation's update date is not a legal commencement date. It is a text comparison source, not an instrument that brought the provisions into force.
2. A consolidated section can contain retained paragraphs and amended paragraphs with different historical lineages. A single effective-from date for the complete displayed snapshot is not a substitute for its earlier version history.
3. Section 19A commenced on publication, 28 January 2022, under Act 14 s 28(2), not under Proclamation R.117. Section 6A has no operative-from date in the current bounded evidence. The corpus event contract currently models commencement events as proclamation-authorised, so publication commencement needs an explicit representation before s 19A is linked correctly.
4. The site corpus does not yet contain the complete set of five amending Acts and their commencement instruments needed by these records. Adding dates without those source links would weaken provenance.

## Engineering safeguard

The corpus validator now rejects a dated `effective_from` when the legal operation is `consolidated_comparison`. A regression test attempts to assign 3 April 2024 to a secondary-consolidation record and requires validation to reject it. This prevents the date of a secondary text snapshot from being mistaken for legal commencement.

## Next site increment

Extend the site corpus contract and resolver to represent publication-based commencement separately from proclamation-based commencement; add the missing primary instrument and commencement source records; then create explicit provision-version records for the remaining units using the bounded interval register. Keep section 6A uncommenced/unknown and preserve the currentness and independent-review warnings. Do not promote a consolidated transcription to primary authority.

## Evidence boundary

The candidate anchors are drawn from `source/dva-provision-version-interval-register.md`, `source/primary-source-instrument-manifest.md` and `source/transitional-and-savings-effects-register.md`. Those records describe a bounded five-amending-Act source set; they do not certify exhaustive Gazette discovery, complete retained-text reconciliation, independent legal review or currentness of every displayed provision.


## Implementation update — section 19A

The site corpus's former comparison-only s 19A record has been replaced by a versioned insertion effective 28 January 2022. It points to a provision-specific Act 14/2021 s 26 source record, keeps the 2024 consolidation only as comparison evidence, and links a `publication_commencement` event to Act s 28(2). The source review status is intentionally `source_text_checked`; the underlying bounded collation expressly says the printed page image was not freshly inspected in that tranche. This change closes the corpus's s 19A commencement representation, not its later amendment/currentness history or independent legal review.


## Implementation update — section 6A

The corpus now models section 6A as an insertion under Act 14 of 2021 section 12, with unknown effective-from status and no commencement event. Proclamation R.117 of 2023 expressly excluded it; the bounded subsequent official-source review did not locate a later commencement proclamation, but this negative search is not proof none exists. The provision's text remains a secondary consolidated transcription pending a provision-specific exact Gazette collation. The browser reader exposes these distinctions and does not infer commencement from repository implementation activity.


## Section 6A benchmark correction

Replacing the former comparison-only record with a versioned enacted-but-not-commenced record changed its stable provision ID. The first search regression run correctly caught that the exact-reference benchmark still expected the former ID. Updated the `ref-6a` benchmark expectation to the new version ID; this is a benchmark fixture correction, not a retrieval-ranking change.


## Implementation update — section 4A

DVA s 4A is now represented as a versioned insertion effective 14 April 2023. The provision record links Act 14 of 2021 section 8 as the insertion authority and Proclamation R.117 of 2023 as the commencement authority. Its dedicated source record points to the section 4A collation, which records visual inspection of Gazette printed pages 24 and 26 and no textual discrepancy. The corpus and browser tests assert this source/event separation. The record does not certify later amendment history or independent legal review.
