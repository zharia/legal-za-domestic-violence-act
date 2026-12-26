# Regulation 1 — definitions and interpretation

**Date:** 26 December 2026  
**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, RG 11572, 14 April 2023.  
**Primary source:** [Official Justice Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), printed pp. 268–269 (PDF pp. 3–4).  
**Lean module:** `DomesticViolence/RegulationSemantics.lean`  
**Regression module:** `DomesticViolence/Verification.lean`

## Source-unit reconciliation

| Source unit | Gazette meaning | Lean disposition |
|---|---|---|
| 1(1), opening | Terms defined in the Act retain their Act-assigned meanings unless context indicates otherwise | The Regulation 1 model does not redefine Act terms; Act identity is represented separately |
| 1(1)(a) | “Electronically” for service includes facsimile, email, SMS, MMS and other social media | Closed medium examples plus an open `otherElectronicMedium` constructor |
| 1(1)(b) | ICMS means integrated case management system | Exact constant |
| 1(1)(c) | Material interest includes economic, financial, physical, psychological, medical and emotional wellbeing | Typed interest categories with an open `otherMaterialInterest` constructor |
| 1(1)(d) | Official language means the 11 listed South African official languages | Closed enumeration and exact 11-item ordered inventory |
| 1(1)(e) | Older person: male 65 or older; female 60 or older, in accordance with Older Persons Act 13 of 2006 | Typed age category and threshold function; positive and boundary-negative tests |
| 1(1)(f) | Online portal is a specially designed web platform giving a complainant or any person an entryway to apply and access related information/documents | Typed characteristics predicate preserves both applicant and any-person access |
| 1(1)(g) | Social media includes online tools/forms and internet communication through which users create communities to share information, ideas, personal messages and content | Typed, open characteristics predicate; not limited to named platforms |
| 1(1)(h) | “The Act” means Domestic Violence Act 116 of 1998 | Exact name and Act-number constants |
| 1(2)(a)–(d) | Scanned originals, electronically created documents, and documents uploaded to/downloaded from the repository or online portal are regarded as originals | Closed origin enumeration; every listed origin has original-document effect |
| 1(3) | For an oath/affirmation document submitted electronically or through the portal, clerk may administer the oath by audio-visual communication, provided the document is signed first | Conditional permission model: if the audio-visual route is used, the document must require an oath, be electronically/portal submitted, be signed first and be administered by the clerk |

## Important modelling choices

- “Includes” is not treated as an exhaustive list: electronic media, material-interest categories and social-media characteristics retain open extension points.
- The online portal definition is not reduced to a complainant-only service. It preserves the “complainant or any person” scope.
- The older-person threshold follows the exact male/female distinction in Regulation 1(1)(e); this model does not independently resolve any interaction with definitions or interpretive rules in the Older Persons Act.
- Regulation 1(2) gives original-document status to each enumerated origin; it does not prove authenticity, integrity, completeness or evidential admissibility.
- Regulation 1(3) is permissive. The model does not require every electronically submitted affidavit to use an audio-visual oath. It constrains the route only if that route is chosen.

## Regressions

Positive and negative examples cover:
- exact Act and ICMS meanings;
- the 11 official languages and exact list;
- male/female age boundaries;
- original status for every enumerated document origin;
- a valid audio-visual oath and rejection where signature precedes no oath;
- valid portal characteristics and rejection of missing access to related information/documents;
- social-media characteristics and rejection of missing community formation.

## Remaining review

This is the first explicit Regulation 1 model; it does not close the full Regulations 1–37 reconciliation. The statutory meanings assigned by the principal Act remain sourced from the Act's A1/A2 ledger, not duplicated here. The relationship between Regulation 1's older-person age thresholds and the Older Persons Act should receive the same qualified legal review as the Act-level age definition. The deployed portal, ICMS, repository and audio-visual oath workflows are not proven by these predicates.
