# DVA section 4A(3) — optional supporting affidavits

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(3), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Commencement: 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

## Formalisation

Added `DVAActOnly/Section4ASupportingAffidavits.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model preserves the permissive wording: an application may be accompanied by supporting affidavits, but an affidavit is not a mandatory condition of every application. Each accompanying affidavit is linked to the same monitoring application and its deponent must have knowledge of the matter concerned. Affidavit identities are distinct within the packet.

## Regression coverage

- An application with no supporting affidavits is valid.
- An accompanying affidavit without the deponent's knowledge of the matter is rejected.
- An affidavit associated with a different application is rejected.
- The theorem projects same-application identity and knowledge requirements for each accompanying affidavit.

## Boundary and verification

No prescribed form, external evidential rule or other enactment is imported. The model addresses only the express DVA subsection.

Integration commit: `d79da127c14866d40e2ba072687117d77c343534`. Exact-head full CI [52408613171](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52408613171) passed all required stages: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Accepted.
