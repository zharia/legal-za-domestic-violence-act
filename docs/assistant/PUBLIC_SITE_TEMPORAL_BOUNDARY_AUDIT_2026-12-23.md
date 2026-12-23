# Public-site temporal-boundary audit — 23 December 2026

## Scope and finding

This audit concerns only the public browser assistant's 38 searchable provision-version units in `assistant/corpus/seed/dva-full-act-comparison.json`. It does not alter or reopen the separate legal-source formalisation work.

Twenty-three units now have provision-specific known effective-from dates: sections 2A, 2B, 3A, 4A, 5A, 5B, 5C, 10(1)–(2), 11(2), 12(1)–(2), 13(1), 15, 16, 17, 18A and 18B (effective 14 April 2023); retained subsections 10(3), 11(1), 12(3), 13(2) and section 14 (effective 15 December 1999); section 19A (effective on publication, 28 January 2022); and paragraph 17(1)(d) (effective on publication, 3 April 2024). The remaining 19 units are not one homogeneous class of missing dates.

The documentary provision-version interval register records a bounded five-amending-Act chronology and section/subsection/paragraph version intervals. It identifies candidate temporal anchors: the principal Act's commencement (15 December 1999), amendments commencing in 2005, 2010 and 2012, Act 14 of 2021's split 2022/2023 commencement, and the 2024 s 17(1)(d) overlay. The site's 38-record corpus now encodes primary insertion/substitution authorities and commencement events for fourteen provision-version units; the remaining 24 units still require source-linked temporal records or finer-grained version treatment.

## Disposition of the 34 undated site units

| Class | Count | Finding | Site treatment |
|---|---:|---|---|
| Enactment particulars and long title | 1 | Descriptive metadata containing assent, publication and commencement particulars, not one operative provision version. | Do not assign a provision commencement to the combined metadata record. |
| Section 6A | 1 | Proclamation R.117 expressly excluded s 6A; no verified later commencement is recorded in the bounded source review. | Preserve unknown commencement. Never assign 14 April 2023. |
| Remaining substantive and structural units | 25 | The interval register contains candidate commencement/version anchors, but the site records do not yet carry the full primary instrument/event graph. Several sections combine retained text and amendments from different dates. | Reconcile into explicit site provision-version records with primary-source and event links before assigning dates. |

The 18 candidate-bearing units include original unamended material (principal Act commencement, 15 December 1999), amended provisions with 2005, 2010, 2012 and 2023 version boundaries, and the s 17(1)(d) overlay effective 3 April 2024. Sections 4A, 5A, 5B, 5C, 18A and 18B, and section 19A have now been represented as separately source-linked inserted versions. Some displayed sections have mixed internal lineage: s 18 includes 2012 and 2023 operations. Section 17 is now split into a 2023 whole-section replacement and a separate paragraph 17(1)(d) overlay effective 3 April 2024.

## Why the dates are not copied across yet

1. The secondary consolidation's update date is not a legal commencement date. It is a text comparison source, not an instrument that brought the provisions into force.
2. A consolidated section can contain retained paragraphs and amended paragraphs with different historical lineages. A single effective-from date for the complete displayed snapshot is not a substitute for its earlier version history.
3. Section 19A's publication commencement is now represented separately from proclamation-based commencement, with its own provision-specific Act 14 section 26 source record and section 28(2) event. Section 6A remains without an operative-from date in the bounded evidence.
4. The site corpus does not yet contain the complete set of five amending Acts and their commencement instruments needed by these records. Adding dates without those source links would weaken provenance.

## Engineering safeguard

The corpus validator now rejects a dated `effective_from` when the legal operation is `consolidated_comparison`. A regression test attempts to assign 3 April 2024 to a secondary-consolidation record and requires validation to reject it. This prevents the date of a secondary text snapshot from being mistaken for legal commencement.

## Next site increment

Continue the same provenance pattern for other insertion-only units where a bounded Gazette collation exists, then split amended sections into subsection/paragraph versions where a single section-level date would conceal mixed lineage. For every unit, keep the source text basis distinct from the legal commencement authority; preserve section 6A as enacted-but-not-commenced and retain the currentness and independent-review warnings.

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


## Current count after the s 4A, s 19A and s 6A increments

The 42-unit site corpus now has twenty-two provision-version units with known effective-from dates (ss 2A, 2B, 3A, 4A, 5A, 5B, 5C, 10(1)–(2), 10(3), 11(1), 11(2), 12(1)–(2), 12(3), 13(1), 13(2), 15, 16, 17, 17(1)(d), 18A, 18B and 19A) and 19 units with unknown/not-applicable effective-from metadata. The 19 comprise one descriptive enactment/long-title unit, one enacted-but-not-commenced unit (s 6A), and 17 remaining substantive/structural units requiring primary-source event linkage and/or finer provision-version granularity. Sections 4A, 5A–5C and 19A have provision-specific source records with bounded collation; ss 18A and 18B have primary insertion/commencement links and a bounded provision-specific Gazette text-layer collation; existing page-image coverage is relied upon, without a claim of fresh image inspection. The 6A record has an insertion authority but deliberately no commencement event.


## Implementation update — sections 5A–5C

Sections 5A, 5B and 5C are now represented as separate insertions under Act 14 of 2021 section 10, each effective 14 April 2023 under Proclamation R.117 of 2023. Their shared provision-specific source record points to the page-image collation for printed pages 32, 34, 36 and 38. The collation records that the inserted text was compared with the official Gazette page images and the working transcription, with no new discrepancy; it also confirms the corrected phrase in s 5B(10)(b)(ii). Each provision has its own commencement event, and the reader preserves the secondary consolidation as comparison evidence only.

Updated the current count: eight of 37 units now have provision-specific commencement records; 29 remain unknown/not-applicable (one descriptive unit, s 6A, and 27 other substantive/structural units). Added corpus validation and Chromium acceptance coverage for the three insertions, source locators and commencement events.


## Provision-reader source ordering

The resolver now preserves the source order explicitly declared on each provision. This ensures the provision-specific amending Act appears before its commencement instrument and secondary comparison record, rather than allowing corpus insertion order to obscure the hierarchy. A resolver regression asserts that returned source order matches `source_ids` exactly.


## Implementation update — sections 18A and 18B

Sections 18A and 18B are now represented as separate insertions under Act 14 of 2021 section 24, each commencing on 14 April 2023 under Proclamation R.117 of 2023. Their source record is deliberately classified `source_text_checked`, not `source_image_checked`; it links the Act 14 sections 19–28 amendment audit, but does not claim a provision-specific exact Gazette text collation. The provision reader retains the secondary consolidated transcription as the displayed text basis and explicitly exposes that limitation. Each section has its own commencement event. Corpus and browser tests check the insertion authority, commencement authority, text-review status and outstanding exact-collation limitation.

The current count is forty-two provision-version units with known effective-from dates out of 54; 12 remain unknown/not-applicable (one descriptive unit, s 6A, and 10 other substantive/structural units).


## Implementation update — section 15 version and provenance

DVA s 15 is now represented as a separate whole-section substitution version under Act 14 of 2021 s 20, effective 14 April 2023 under Proclamation R.117 of 2023. The source record links the existing bounded exact Gazette collation, which checks the complete replacement wording against the official Gazette text and current transcription and records no operative-wording discrepancy. The collation relies on existing page-image coverage and does not claim fresh page-image inspection. The 2024 consolidation remains comparison evidence. Added corpus and Chromium tests for the version ID, substitution authority, commencement event, source locator, review status and explicit image-inspection boundary. The corpus now has eleven provision-specific commencement records; 26 of 37 units remain unknown/not-applicable (one descriptive unit, s 6A, and 24 other substantive/structural units).


## Implementation update — section 16 version and citation discrepancy

DVA s 16 is now represented as a separate whole-section substitution under Act 14 of 2021 s 21, effective 14 April 2023 under Proclamation R.117. The provision links its primary insertion authority, separate commencement event and existing exact Gazette collation. The collation identified and corrected two statutory citation omissions in the working transcription and records a variance in the Department of Justice consolidated PDF: the enacted amending Act includes “(Act 32 of 1944)” after the Magistrates’ Courts Act reference, while the consolidated PDF omits it. The versioned corpus follows the enacted amending text and preserves the discrepancy disclosure. The collation relies on existing page-image coverage and does not claim fresh image inspection. Added corpus and Chromium tests for the version, exact citation details, source locator, review boundary and commencement event. The corpus now has twelve provision-specific commencement records; 25 of 37 units remain unknown/not-applicable (one descriptive unit, s 6A, and 23 other substantive/structural units).


## Section 17 temporal split — 23 December 2026

The former comparison-only section 17 unit is now represented by two records. The base section record is the whole-section substitution made by Act 14 of 2021 s 22, effective 14 April 2023 and ending on 3 April 2024 when the later paragraph substitution took effect. Its text restores the 2023 affidavit-only wording for s 17(1)(d). A separate paragraph record represents Act 15 of 2023 s 19's substitution of s 17(1)(d), effective on publication on 3 April 2024. That paragraph record links the dedicated exact collation and fresh printed-page-22 image inspection. The event uses `publication_commencement`, linked to Act 15 itself, rather than Proclamation R.117. Added corpus, browser and exact-reference benchmark coverage for both versions. The corpus now contains 38 units, fourteen with known effective-from dates and 24 unknown/not-applicable (one descriptive unit, s 6A, and 22 other substantive/structural units).


## Section 14 original-enactment version — 23 December 2026

DVA s 14, legal representation, is now represented as a separate original-enactment version with a known 15 December 1999 commencement under Proclamation 97. The retained-text collation checks the complete sentence against the original Act and records no discrepancy in the bounded five-Act amendment corpus. This is not a certification against later or unindexed amendments.


## Current corpus state after section 7 version split — 23 December 2026

The current 52-unit corpus has 35 units with known effective-from dates. The section 7 units now included in that count are: 7(1)–(2) (substituted 14 April 2023); 7(3), 7(4) and 7(6) (retained original text from 15 December 1999); 7(4A) (inserted 14 April 2023); 7(5) and 7(7) (substituted 14 April 2023). The other 17 unknown/not-applicable units remain one descriptive enactment/long-title unit, s 6A, and 15 substantive/structural units. These counts describe the experimental site's provision-version records, not a legal conclusion that every listed version remains in force.


## Section 6 whole-section substitution version — 23 December 2026

DVA s 6 is now represented by a separate whole-section substitution record under Act 14 of 2021 s 11, effective 14 April 2023 under Proclamation R.117. The section-specific collation inspected the official Gazette page images at printed pages 40 and 42 and records no operative-text discrepancy. The corpus preserves the Gazette's duplicated internal paragraph labels in s 6(3)(b) but excludes the repository's explanatory numbering note from the enacted-text field. Added a provision-specific source record, commencement event, corpus test, browser provision-reader acceptance and exact-reference benchmark case. The 52-unit corpus now has 36 known effective-from dates and 16 unknown/not-applicable units (one descriptive unit, s 6A, and 14 other substantive/structural units).


## Section 2 paragraph-level version history — 23 December 2026

Section 2 is now split into three paragraph-version records. Paragraphs (a) and (b) retain their original 1998 wording and 15 December 1999 commencement; paragraph (c) is separately represented as the Act 14 of 2021 s 3 substitution, effective 14 April 2023 under Proclamation R.117. The exact Gazette collation confirms the paragraph-only amendment and replacement of “his or her” with “their”; the retained paragraphs are separately linked to the original Act and Proclamation 97. Added three provision-specific source records, three commencement events, corpus tests, browser provision-reader acceptance and exact paragraph-reference benchmark cases. The 54-unit corpus now has 39 known effective-from dates and 15 unknown/not-applicable units (one descriptive unit, s 6A, and 13 other substantive/structural units).


## Section 3 whole-section substitution version — 23 December 2026

DVA s 3 is now represented as the complete Act 14 of 2021 s 5 substitution, effective 14 April 2023 under Proclamation R.117. The section-specific collation covers the original and replacement text, amendment-marked wording, and Gazette page-image evidence at printed pages 20–22. The corpus preserves the distinct discretionary arrest route in subsection (1), mandatory route in subsection (2), and non-SAPS assistance duties in subsection (3), including the unusual enacted wording in subsection (2). Added a provision-specific source record, commencement event, corpus test, browser provision-reader acceptance and exact-reference benchmark case. The 54-unit corpus now has 40 known effective-from dates and 14 unknown/not-applicable units (one descriptive unit, s 6A, and 12 other substantive/structural units).


## Section 4 whole-section substitution version — 23 December 2026

DVA s 4 is now represented as the complete Act 14 of 2021 s 7 substitution, effective 14 April 2023 under Proclamation R.117. The section-specific collation records the original and replacement text and page-image inspection at printed pages 22–24. The provision reader exposes the new ex parte and electronic filing route, representative-application and child-consent rules, revised urgent-consideration threshold, and repository capture/dispatch duties. Added a provision-specific source record, commencement event, corpus test, browser acceptance and exact-reference benchmark case. The 54-unit corpus now has 41 known effective-from dates and 13 unknown/not-applicable units (one descriptive unit, s 6A, and 11 other substantive/structural units).


## Section 5 whole-section substitution version — 23 December 2026

DVA s 5 is now represented as the complete Act 14 of 2021 s 9 substitution, effective 14 April 2023 under Proclamation R.117. The section-specific collations cover the Gazette replacement at printed page 28, its page 30 continuation and the lineage of subsection (1A). The 2023 replacement supersedes the prior subsection (1A) inserted by Act 55 of 2003; the current record does not conflate the intermediate 2005–2023 text with the 2023 wording. Added a provision-specific source record, commencement event, corpus test, browser provision-reader acceptance and exact-reference benchmark case. The 54-unit corpus now has 42 known effective-from dates and 12 unknown/not-applicable units (one descriptive unit, s 6A, and 10 other substantive/structural units).
