# R.3283 — weapon value determination source and currency audit

**Review date:** 19 December 2026  
**Instrument:** Government Notice R.3283, Government Gazette 48419, Regulation Gazette 11571, 14 April 2023.

## Primary source

Official Justice Gazette PDF:  
https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3283-DVAA-ValueOfWeapon.pdf

The Minister's determination, dated 31 March 2023 and published 14 April 2023, fixes the amount at **R200** for the purposes of paragraph (i) of the proviso to section 9(3).

The threshold applies only to the relevant forfeiture ground: the court must be of the opinion that the value of the weapon seized is below the amount determined by the Minister. The other section 9(3) forfeiture grounds remain independent: no return order within 12 months, or forfeiture being in the interest of the safety of a person concerned. The court retains discretion; forfeiture is not automatic.

DomesticViolence/Instruments.lean now records R.3283 as a dated determination: R200, effective from 14 April 2023, with the statutory anchor. Existing regression logic preserves strict inequality: equality with R200 is not “below” R200.

## Currency search

The official Justice 2023 notices index lists R.3283 in GG 48419. Targeted official Justice/Government Gazette searches and the DVA notice index through 19 December 2026 located no later replacement or amendment to the weapon value determination. The 2026 R.7372 notice amends the Domestic Violence Regulations and does not amend R.3283. This is a bounded indexed-source search, not proof of non-existence of any unindexed notice.

Sources:
- https://www.justice.gov.za/legislation/notices/notice2023.html
- https://www.gov.za/documents/notices

## Closure status

The source amount, date, statutory trigger and non-automatic forfeiture semantics are represented and tested. C10's instrument/model increment is complete. Recheck currency during future Gazette audits; independent legal review and exhaustive external Firearms Control Act interfaces remain global outstanding matters.


## Section 1 Minister determination-issuer link — 23 December 2026

The s 9(3)(b)(i) actor use is connected to the section 1 definition through `Section9MinisterWeaponValueDefinitionLink` in `DomesticViolence/Instruments.lean`. The link ties the R.3283 R200 determination to `MinisterQualification` / `IsDvaMinister`, the same Minister/determination-issuer identity, the portfolio effective on the determination date and Gazette publication.

The determination is not conflated with the court's separate opinion that the weapon's value is below R200. The strict inequality and the two independent alternative forfeiture grounds remain in the existing disposition model.

Positive and negative regressions cover a qualified Minister, unqualified office-holder, identity mismatch and absent Gazette publication. Exact-head Lean CI passed in [run 51329010095](https://github.com/zharia/legal-za-domestic-violence-act) for code head `37e6dbba206b778e022883c98a75bb264b716258`. Identity values are model correlation tokens, not real-world authentication.
