> **HISTORICAL / SUPERSEDED COMMENCEMENT ASSUMPTIONS — 27 DECEMBER 2026:** This record preserves prior implementation work and/or statutory-text collation. Do not treat its references to 14 April 2023 or 3 April 2024 as established commencement dates for DVA amendments. Act 14 of 2021 s 28(1) requires a proclamation except for the express s 19A publication rule in s 28(2); Act 15 of 2023 s 35(2) specifies commencement only for s 9 and does not state a commencement date for s 19's DVA amendment. The Act-only formalisation therefore leaves those effective dates unresolved and no longer uses date-gated predicates from the legacy Offences module. See [the date-free Act-only section 17 model](section-17-act-only-text-model-2026-12-27.md) and [the permitted-text amendment chronology](dva-amendment-commencement-permitted-text-2026-12-27.md).

---

# Section 17 — bounded B1 source-unit hierarchy and Gazette locator validation

**Date:** 23 December 2026  
**Scope:** DVA s 17(1), penalty branches, and subsections (2)–(4).  
**Primary sources:** Act 14 of 2021, s 22, GG 45824, printed p. 56; Act 15 of 2023, s 19, GG 50430, printed p. 22; Proclamation R.117 of 2023, GG 48419.  
**Status:** Bounded source-unit validation only. It does not close the whole B1 register or B2 crosswalk.

## Validated candidate units

The following B1 snapshot IDs were checked against the nested statutory hierarchy and the primary Gazette locators:

| B1 source-unit ID | Statutory unit | Controlling source / disposition |
|---|---|---|
| `DVA:s-17:L1878:1` | s 17(1) parent | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1880:a` | s 17(1)(a) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1882:b` | s 17(1)(b) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1884:c` | s 17(1)(c) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1886:d` | s 17(1)(d) | Act 14/2021 s 22, p. 56; later substituted by Act 15/2023 s 19, p. 22, effective 3 Apr 2024 |
| `DVA:s-17:L1892:i` | s 17(1)(i) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1894:aa` | s 17(1)(i)(aa) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1897:bb` | s 17(1)(i)(bb) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1900:ii` | s 17(1)(ii) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1902:aa` | s 17(1)(ii)(aa) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1905:bb` | s 17(1)(ii)(bb) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1908:2` | s 17(2) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1912:3` | s 17(3) | Act 14/2021 s 22, p. 56; s 5B(11)(a)–(d) reference verified |
| `DVA:s-17:L1916:a` | s 17(3)(a) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1918:b` | s 17(3)(b) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1921:4` | s 17(4) | Act 14/2021 s 22, p. 56 |

The B1 nested register's corresponding first-table status fields have been changed from provisional to bounded-source-validated. The B1 IDs remain stable snapshot navigation IDs; they are not claimed to be canonical Gazette identifiers.

## Temporal and source hierarchy

- Act 14/2021 s 22 substituted s 17 in full, effective 14 April 2023 under Proclamation R.117.
- Act 15/2023 s 19 substituted only s 17(1)(d), effective on publication, 3 April 2024. The affidavit route remains; the declaration relating to any application under the Act is added as an alternative.
- The penalty hierarchy under s 17(1)(i) and (ii) belongs to the respective offence classes in paragraphs (a) and (b)–(d). The nested (aa)/(bb) branches are first and second/subsequent conviction bands.
- Subsections (2), (3) and (4) are distinct offence/penalty regimes. The actor split in subsection (3) is preserved.

## Section 17(3) cross-reference verification — corrected 24 December 2026

The enacted s 17(3) reference is s 5B(11)(a)–(d), matching the four provider/employee offence paragraphs. The earlier U-077 claim that the text referred to s 5B(1) arose from an erroneous source-note reading. Official Act 14/2021 s 22, printed p. 56, and the Department of Justice consolidation both confirm s 5B(11). The source-note/model correction is recorded in `source/section-17-s5b-cross-reference-verification-correction-2026-12-24.md`; U-077 is resolved as a repository error, not a statutory anomaly.

## Limits

This validation does not:
- close the remaining B1 units in the Act;
- establish that all 93 B2 ActRule rows are semantically complete;
- U-077 resolved as a source-note/model error;
- resolve general criminal fault/defence questions;
- substitute for independent South African legal review.



## Unnumbered consequence connectors added to the B1 locator ledger — 24 December 2026

The B1 source-unit locator ledger now records two unnumbered operative connectors separately:
- current-text line 1890, “is guilty of an offence and liable on conviction—”, which connects the s 17(1)(a)–(d) offence routes to penalty classes (i) and (ii); and
- current-text line 1914, “liable on conviction, in the case of—”, which introduces the distinct provider and employee penalty branches under s 17(3)(a)–(b).

These are not additional offence paragraphs or new penalty classes. They are connective operative text that must remain visible in the source-unit inventory. The current B1 locator ledger now includes both as unnumbered source units. The s 17(3) cross-reference is s 5B(11)(a)–(d), matching the offence paragraphs; U-077 is resolved as a source-note/model error.


## Employee-branch verification — accepted

Exact-head full CI [51759596207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759596207) passed for code head `f2ef9dd14a2a6bd9cce93fd20c7c110369daa4ce`, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. The accepted s 17(3) actor-complete tranche now covers a positive provider route, a positive employee route with distinct employee/provider identities and the employee penalty profile, and a negative employee/provider identity substitution.

## Section 17(1) offence-to-penalty selector

Added `Section17Subsection1PenaltyFor`, which selects the penalty band from both the offence class and conviction history. Paragraph (a) is assigned the five-/ten-year bands; paragraphs (b)–(d) are assigned the two-/four-year bands. Projection theorems and four regression groups cover all offence classes and both conviction-history branches, including the paragraph (a) repeat-conviction modality distinction. Exact-head CI pending.


## Lean comment delimiter correction

The first build of the new subsection (1) penalty selector found that the prose phrase `five-/ten-year` contained Lean's block-comment closing delimiter. Reworded the doc comment as `five-year and ten-year` (and likewise for the two-/four-year description) without changing the selector or penalty values. Corrected exact-head CI pending.


## Section 17(1) penalty selector verification — accepted

Exact-head full CI [51760269322](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51760269322) passed for code head `c31b3652fbdf104b4840f074db2ee3d48b0398a2`, including the full Lean build and executable model inventory. This accepts the offence-class/conviction-history penalty selector and regressions for all four s 17(1) offence classes across first and repeat convictions.


## Actor-identity and integrated-penalty semantic updates — 25 December 2026

The B1 hierarchy and source locators above now have stronger implementation joins:

- s 17(1)(b): publisher identity in the alleged publication event must equal the charged publisher identity.
- s 17(1)(c): the person recorded as failing to comply with the issued direction must equal the charged actor.
- s 17(1)(d): the integrated offence/penalty predicate preserves the original affidavit-only route, the Act 14 affidavit-only interval, and the Act 15 declaration alternative from 3 April 2024.
- s 17(1)(i)–(ii): offence class, conduct date and conviction history select the correct historical/current penalty profile.
- s 17(2): the charged witness, subpoena/warning subject and failure-event subject must be the same identity.
- s 17(3): the provider/employee actor identity is joined to the underlying s 5B(11)(a)–(d) offence, and actor-specific penalty selection follows that identity.
- s 17(4): the s 2B(4) failure is joined to the same qualified adult reporter identity and age threshold.

Exact-head full CI acceptance:
- s 17(1)(b)–(c) actor identity: [51761851311](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761851311).
- s 17(2) witness identity: [51761518876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761518876).
- s 17(3) provider/employee identity and penalty selection: [51759596207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51759596207).
- s 17(4) adult reporter identity: [51761330427](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51761330427).
- integrated s 17(1) offence/date/penalty and declaration commencement: [51763297068](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51763297068).

These are implementation verification results, not independent legal opinions or real-world identity authentication. The source-unit hierarchy remains the validated candidate snapshot described above; the Act-wide A1/B1 programme and independent legal review remain open.


## Original Act 116/1998 section 17 historical collation — 25 December 2026

Added `section-17-original-act-gazette-collation-2026-12-25.md` using the Parliament-hosted Gazette PDF, GG 19537, printed p. 18. It records the original unnumbered s 17 structure, paragraphs (a)–(d), original five-year/two-year penalty classes without repeat bands, and the affidavit-only paragraph (d). It also preserves the source wording “referred to section 8(4)(a)” rather than silently importing the “referred to in” wording from the Act 14 replacement. The Act 15 declaration alternative is kept as a separate 2024 overlay. This is a focused historical collation, not an Act-wide redline.
