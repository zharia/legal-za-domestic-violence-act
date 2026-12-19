# Prescribed Domestic Violence forms — inventory and version reconciliation

**Review date:** 19 December 2026  
**Status:** all 42 numbered forms inventoried; Form 6A separately identified; field-level schemas remain separate outstanding tasks.

## Primary sources

1. **R.3289**, Domestic Violence Regulations 2022, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023. The Annexure's Arrangement of Forms appears on printed pages 267–268 (PDF pages 2–3); the individual form templates continue through the Annexure on subsequent printed pages. Official Justice PDF:  
   https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf
2. **R.5966**, Government Gazette 52228, 7 March 2025. It inserts regulation 7(1A), substitutes Form 6 Part 1 with the replacement Form 6, and substitutes Form 6 Part 2 with Form 6A. Official Justice PDF:  
   https://www.justice.gov.za/legislation/notices/2025/20250307-gg52228rg11803gon5966-DVregulationsForm6.pdf
3. **Current Justice Department Domestic Violence forms page:**  
   https://www.justice.gov.za/forms/form_dva.htm

The current Justice page lists a subset of forms for public download and states that these are plain PDF versions taken from R.3289, with Form 6 updated 7 March 2025. The fact that the page does not list every form is not treated as repeal or non-prescription; the Gazette Annexure remains the authoritative inventory.

## Numbered form inventory

| No. | Form title | Current source |
|---:|---|---|
| 1 | Notice to be handed and explained to complainant by police official in case of domestic violence | R.3289 |
| 2 | Report and risk assessment by functionary | R.3289 |
| 3 | Affidavit by adult to report knowledge, belief or suspicion of acts of domestic violence | R.3289 |
| 4 | List of accessible shelters and public health establishments | R.3289 |
| 5 | Notice to be handed and explained to complainant by peace officer in case of domestic violence | R.3289 |
| 6 | Application for protection order | R.5966 replacement |
| 7 | Consent for another person to apply for protection order on behalf of victim | R.3289 |
| 8 | Information notice to complainant who is not represented by legal practitioner | R.3289 |
| 9 | Application for domestic violence safety monitoring notice | R.3289 |
| 10 | Court order for domestic violence safety monitoring | R.3289 |
| 11 | Report by member of South African Police Service to court | R.3289 |
| 12 | Interim protection order | R.3289 |
| 13 | Notice to respondent to show cause (submit reasons) why protection order should not be issued | R.3289 |
| 14 | Subpoena for witness | R.3289 |
| 15 | Subpoena for book, document, or objects | R.3289 |
| 16 | Direction issued to electronic communications service provider to furnish information to court | R.3289 |
| 17 | Court order regarding payment of costs of electronic communications service provider | R.3289 |
| 18 | Affidavit by electronic communications service provider furnishing information to court | R.3289 |
| 19 | Application by electronic communications service provider for extension of period within which information must be provided to court or cancellation of direction | R.3289 |
| 20 | Request for additional evidence by court regarding extension of time period | R.3289 |
| 21 | Affidavit by electronic communications service provider furnishing additional evidence to court regarding extension of time | R.3289 |
| 22 | Information to electronic communications service provider of outcome of application | R.3289 |
| 23 | Court order to electronic communications service provider to remove or disable access to electronic communication | R.3289 |
| 24 | Application by electronic communications service provider to set aside or amend court order | R.3289 |
| 25 | Request for additional evidence from electronic communications service provider regarding application to set aside or amend court order | R.3289 |
| 26 | Affidavit by electronic communications service provider furnishing additional evidence to court regarding application to set aside or amend court order | R.3289 |
| 27 | Court order setting aside or amending court order | R.3289 |
| 28 | Court order for refund of costs paid to electronic communications service provider by State | R.3289 |
| 29 | Final protection order where interim protection order was issued | R.3289 |
| 30 | Final protection order where interim protection order was not issued | R.3289 |
| 31 | Court order for the extension or discharge of interim protection order | R.3289 |
| 32 | Notification of next date of hearing | R.3289 |
| 33 | Warrant of arrest | R.3289 |
| 34 | Affidavit for purposes of second or further warrant of arrest | R.3289 |
| 35 | Affidavit regarding contravention of protection order | R.3289 |
| 36 | Notice to appear before Court | R.3289 |
| 37 | Information to station commander and National Commissioner of South African Police Service of final protection order | R.3289 |
| 38 | Application for variation or setting aside of protection order | R.3289 |
| 39 | Notice of variation or setting aside of protection order | R.3289 |
| 40 | Return of service | R.3289 |
| 41 | Request for authorisation of alternative manner of service | R.3289 |
| 42 | Court order authorising alternative manner of service | R.3289 |

## Form 6A — separate office-use instrument

Form 6A is a separate form artifact created by R.5966 as the replacement for Part 2 of the previous Form 6. Regulation 7(1A)(a) requires personal information of the complainant or person applying on their behalf on a form corresponding substantially with Form 6A; regulation 7(1A)(b) says it must not be served on the respondent. The current Justice PDF labels it “Personal information for office use and not for service on respondent”.

Form 6A is not a “Form 43” and is not folded into the applicant-facing Form 6. The replacement Form 6 and separate Form 6A are both sourced to R.5966.

## Formal model and remaining work

`DomesticViolence/PrescribedFormRegister.lean` records all 42 numbered forms, current source version for each, and a separate Form 6A entry with office-use and non-service flags. Regression examples verify the count, contiguous numbering, Form 6 version and Form 6A separation.

This completes the instrument-level inventory increment only. It does not complete field-level schemas. D2 remains open for all Form 6 fields/conditions/repetition/attachments/signatures; D3 remains open for each other form's field-level structure; D4 remains open for full Form 6A field-by-field reconciliation. The administrative 19 public-facing / 23 court-official classification remains metadata and should not be mistaken for a statutory division.
