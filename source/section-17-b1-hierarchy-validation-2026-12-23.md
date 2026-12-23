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
| `DVA:s-17:L1912:3` | s 17(3) | Act 14/2021 s 22, p. 56; cross-reference anomaly U-077 |
| `DVA:s-17:L1916:a` | s 17(3)(a) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1918:b` | s 17(3)(b) | Act 14/2021 s 22, p. 56 |
| `DVA:s-17:L1921:4` | s 17(4) | Act 14/2021 s 22, p. 56 |

The B1 nested register's corresponding first-table status fields have been changed from provisional to bounded-source-validated. The B1 IDs remain stable snapshot navigation IDs; they are not claimed to be canonical Gazette identifiers.

## Temporal and source hierarchy

- Act 14/2021 s 22 substituted s 17 in full, effective 14 April 2023 under Proclamation R.117.
- Act 15/2023 s 19 substituted only s 17(1)(d), effective on publication, 3 April 2024. The affidavit route remains; the declaration relating to any application under the Act is added as an alternative.
- The penalty hierarchy under s 17(1)(i) and (ii) belongs to the respective offence classes in paragraphs (a) and (b)–(d). The nested (aa)/(bb) branches are first and second/subsequent conviction bands.
- Subsections (2), (3) and (4) are distinct offence/penalty regimes. The actor split in subsection (3) is preserved.

## U-077: section 17(3) cross-reference

The enacted s 17(3) text refers to s 5B(1)(a)–(d). The four offence-creating paragraphs are in s 5B(11)(a)–(d). The source register and Lean model preserve both locator sets. No legal conclusion is encoded that the s 17(3) penalty necessarily applies to the s 5B(11) offences. See `docs/UNRESOLVED_ISSUES.md` U-077 and `source/section-17-exact-gazette-collation.md`.

## Limits

This validation does not:
- close the remaining B1 units in the Act;
- establish that all 93 B2 ActRule rows are semantically complete;
- resolve U-077;
- resolve general criminal fault/defence questions;
- substitute for independent South African legal review.

