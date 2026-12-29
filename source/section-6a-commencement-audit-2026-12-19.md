> **OUT OF SCOPE — HISTORICAL ONLY (29 December 2026):** This document contains delegated-instrument, prescribed-form, directive, National Instruction, proclamation or external operational-source material excluded by `docs/DVA_SCOPE_MANDATE.md`. It is retained solely for historical provenance. It is not a source of DVA law, a DVA formalisation deliverable, an active-core dependency or a completion blocker. Do not use its external content or proclamation-derived dates to ground active DVA predicates. The controlling permitted-text version record is `source/dva-provision-version-interval-register.md`.

# Section 6A commencement — official-source audit

**Audit date:** 19 December 2026  
**Status:** No express section 6A commencement proclamation verified. The section remains modelled as awaiting Presidential proclamation.

## Controlling primary instruments

1. Domestic Violence Amendment Act 14 of 2021, s 12, inserts s 6A into Act 116 of 1998. The Act was assented to on 25 January 2022 and published in GG 45824 on 28 January 2022. The insertion does not itself bring s 6A into operation.
2. Proclamation Notice 117 of 2023, GG 48419, 14 April 2023, fixes 14 April 2023 as commencement of Act 14 of 2021 **with the exception of section 6A**. It is an express exclusion, not an implied commencement.
3. The Minister of Justice and Constitutional Development's National Assembly replies of 3 December 2025 expressly describe the Domestic Violence Amendment Act as still excepting s 6A, which concerns appointment of an administrator and the repository. This is later executive confirmation of the excluded status, although it is not itself the commencement instrument.

Official sources:
- Act 14 of 2021: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation 117 of 2023: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DV-Commencement.pdf
- Ministerial replies, 3 December 2025: https://justice.gov.za/m_speeches/2025/20251203-Oral-Replies-Min.html
- Justice consolidated Act: https://justice.gov.za/legislation/acts/1998-116.pdf

## Subsequent search

A targeted official-source search was conducted on 19 December 2026 across the Justice legislation/notices index, gov.za, and Parliament-indexed material for:
- an express proclamation commencing section 6A;
- a proclamation appointing or designating the repository administrator;
- an official notice stating that the integrated repository has commenced under s 6A.

The search returned Proclamation 117 of 2023 and the 2025 Ministerial statement, but no later proclamation expressly commencing s 6A. Searches for the exact phrase “section 6A” with “Domestic Violence Amendment Act” and “proclamation” did not identify a later commencement instrument. This is a bounded search result, not proof that no such instrument exists.

A 30 May 2023 Deputy Minister's budget speech stated that the repository was to be developed during that financial year so that the whole Amendment Act could come into effect. That is evidence of a planned implementation project, not commencement. The 3 December 2025 Ministerial statement is later and confirms the exception remained. General statements that the Amendment Act is operationalised, repository development, pilots, or administrative preparations cannot substitute for the statutory proclamation.

## Legal and modelling consequence

- The repository duties in s 6A(1), administrator appointment/designation in s 6A(2), and directives under s 6A(3) are not treated as operative until an express commencement proclamation is produced.
- The model does not infer commencement from the 14 April 2023 general commencement date.
- The model requires a specific proclamation evidence object containing notice number, Gazette number, publication date, express commencement date and official Gazette source before the status changes.
- Once such evidence is found, the model's evidence-derived status function changes from awaiting proclamation to commenced. The current-state constant remains an evidence snapshot as at this audit date.
- The commencement status must be re-audited whenever a new Gazette or official commencement notice is published.

## Outstanding evidence

The following are still not verified:
1. Any post-2023 Presidential proclamation expressly commencing s 6A.
2. The actual appointment/designation of the administrator, if made in anticipation of commencement.
3. The final s 6A(3) directives and consultation record with the administrator and Information Regulator.
4. The repository's formal commencement date and legally authorised access categories.

The source audit and evidence gate do not certify the technical or privacy compliance of any repository implementation.


## Further Gazette-index currency check — 19 December 2026

The Department of Justice and Constitutional Development's live Government Gazette notices index identifies its 2026 listing as current **as at 7 December 2026**. The visible 2026 entries extend through 4 December 2026 (GG 55824); the listed entries contain no Domestic Violence Amendment Act s 6A commencement proclamation. This is a further official-index check after the 2025 Ministerial reply. It is still a bounded negative result: the index is not a certified statement that no proclamation exists, and the Gazette remains the controlling instrument. The only located commencement instrument remains Proclamation R.117 of 2023, which expressly excepts s 6A.

Source: https://www.justice.gov.za/legislation/notices/notice_list.html (archive heading: “2026 [As on 07 Dec 2026]”; visible latest entry dated 4 December 2026). The model remains `awaitingPresidentialProclamation`; no commencement date is inferred.


## Commencement evidence and official-index refresh — 24 December 2026

The official Justice Government Gazette notices index was opened again on 24 December 2026. Its 2026 archive is labelled “As on 07 Dec 2026”; displayed entries extend through 4 December 2026 (GG 55824). The displayed index entries contain no Domestic Violence Amendment Act section 6A commencement proclamation. The South African Government's current DVA Act page continues to list the five identified amending Acts, and the Justice consolidation continues to identify its update boundary as GG 48419 dated 14 April 2023. Proclamation R.117/2023 remains the located controlling instrument and expressly excludes section 6A.

This is a bounded official-index check, not universal absence proof. No commencement date is inferred. Sources: https://www.justice.gov.za/legislation/notices/notice_list.html ; https://www.gov.za/documents/domestic-violence-act ; https://www.justice.gov.za/legislation/acts/1998-116.pdf ; https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf .

**Model hardening (24 December 2026):** `DomesticViolence/Repository.lean` now rejects an incomplete proclamation-evidence record. All five locator fields must be non-empty before the evidence-derived status can become `commenced`; missing Gazette-source or express commencement-date values retain `awaitingPresidentialProclamation`. Negative regressions were added in `DomesticViolence/Verification.lean`. The structural check does not authenticate the source or validate date semantics. Full detail: `source/section-6a-proclamation-evidence-completeness-formalisation-2026-12-24.md`. The first two attempts exposed and corrected, respectively, a missing decidability instance and a stale Verification.lean reference. Corrected exact-head full CI [51612370815](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51612370815), run 4856, passed the whitespace check, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## B1 source and semantic reconciliation — 25 December 2026

The 19 labelled s 6A source units are now reconciled to Act 14/2021 s 12, GG 45824, printed folios 42–44. The B1 hierarchy correction records s 6A(3)(i) capture as a sibling of (h) secure retention. The model's administrator-appointment predicate has also been strengthened to require actual appointment/designation after commencement, not merely criteria compliance conditional on appointment. This changes no current commencement status: no proclamation is verified, and all s 6A implementation duties remain dormant. Full detail: source/b1-primary-source-reconciliation-section-6a-2026-12-25.md. Code verification pending in run 51772689590.
