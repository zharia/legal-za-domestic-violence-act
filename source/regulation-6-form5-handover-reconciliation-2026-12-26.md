# Regulation 6 — Form 5 notice handover reconciliation

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 6, printed pp. 270–271 (PDF pp. 5–6).  
**Related Act provision:** DVA s 3(3)(b).

## Source-unit reconciliation

Regulation 6(1) governs the Form 4 list: substantial correspondence, publication on the Health, Justice and Social Development departmental websites, delivery by hand or electronically to the complainant or a person acting on the complainant's behalf, direction to an access location, and chosen-official-language availability where reasonably possible. Regulation 6(2) separately requires the Form 5 notice to be handed to the complainant and to correspond substantially with Form 5. Regulation 6(3) requires the list and notice to be accessible on the Justice website and the relevant Department's website address to be included.

## Refinement made

The existing `Regulation6ListAndNotice` predicate represented the Form 5 correspondence requirement but omitted the independent act of handing the notice to the complainant. Added `noticeHandedToComplainant` as a separate mandatory predicate. The list's permitted delivery channels and representative recipient route remain distinct from the notice's express handover to the complainant.

## Regression coverage

- Positive full Regulation 6 fixture.
- Negative case: Form 5 correspondence without handover is non-compliant.
- Positive boundary: chosen-language availability remains conditional on reasonable possibility.

## Source-text note

The printed Gazette text of regulation 6(3) refers to the notice “referred to in subregulation (3)” although the notice is introduced in subregulation (2). The model preserves the clear accessibility duty without silently rewriting the Gazette's cross-reference. The textual anomaly remains flagged for qualified review.

The Regulations 1–37 source-to-model reconciliation remains open.
