# DVA amendment chronology — permitted-text commencement record (27 December 2026)

## Scope

This record uses only Act 116 of 1998 and provisions of Acts that amend Act 116. It does not use a consolidated statute header, proclamation, Government Notice, regulation, or other secondary instrument to supply a commencement date.

## Statutory commencement rules retained

| Instrument / provision | What its own text states | Formalised status |
|---|---|---|
| Domestic Violence Act 116 of 1998, s 22 | Commencement on a date fixed by the President by proclamation in the Gazette | Proclamation required; date left absent |
| Judicial Matters Second Amendment Act 55 of 2003, s 34 | Commencement on a date fixed by the President by proclamation in the Gazette | Proclamation required; date left absent |
| Jurisdiction of Regional Courts Amendment Act 31 of 2008, s 11(1) | Commencement on a date fixed by the President by proclamation in the Gazette | Proclamation required; date left absent |
| Independent Police Investigative Directorate Act 1 of 2011, s 37 | Commencement on a date determined by the President by proclamation in the Gazette | Proclamation required; date left absent |
| Domestic Violence Amendment Act 14 of 2021, s 28(1) | Subject to s 28(2), commencement on a date fixed by the President by proclamation in the Gazette | Proclamation required for ss 2–25 and 27; dates left absent |
| Domestic Violence Amendment Act 14 of 2021, s 28(2) | Section 19A comes into operation on publication | 28 January 2022, as printed in Act 14 itself |
| Judicial Matters Amendment Act 15 of 2023, s 35(2) | Specifies a proclamation commencement only for s 9; it does not state a commencement rule for its s 19 amendment to the DVA | DVA s 17(1)(d) amendment date not specified by the permitted text |

## Corrections made

The former chronology imported effective dates for the 1998 Act, the 2003, 2008 and 2011 amending instruments, most provisions of Act 14 of 2021, and the 2023 DVA amendment. Those dates depended on proclamations or other material outside the permitted source corpus. They have been removed from the formalised date fields.

The previous special treatment of Act 14 of 2021 s 12 / DVA s 6A as an uncommenced provision has also been removed. Act 14 s 28(1) places it under the general proclamation rule; the Act text itself does not establish the actual proclamation date or assert that s 6A remains uncommenced.

No commencement date is inferred from the date printed on an amending Act unless the Act's own commencement clause expressly says that the relevant DVA amendment commences on publication. The one explicit date retained is s 19A, under Act 14 s 28(2).

## Lean implementation

Updated `DomesticViolence/AmendmentChronology.lean`:

- `CommencementMode` now distinguishes `proclamationRequired`, `onPublication` and `notSpecifiedByPermittedText`.
- The 26-section Act 14 amendment map remains intact and is linked to 30 principal-Act target entries.
- The 26-section commencement map retains the statutory rule for each section, with no external proclamation dates.
- The 17 provision-level amendment links remain, but `effectiveDate` is now optional and records only a date stated by the permitted text.
- The enactment chronology now contains seven Act-text events; it no longer includes the external proclamation Gazette 48419 as a legal source.
- `DomesticViolenceActCore` imports this corrected chronology and proves the map/link/event inventory counts.

## Verification

The corrected chronology module was included in the Act-only core at code head `0d60fcefcdcd789fbad861e305613f80a3fa4659`. Exact-head workflow [52157956884](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157956884) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable inventory. Later executable-output and documentation changes have their own exact-head workflows.

## Remaining work

This closes the permitted-text commencement record, not the complete amendment-version history. Provision text versions must next be reconciled against each amending Act without assigning effective intervals where the permitted Acts do not state those dates.
