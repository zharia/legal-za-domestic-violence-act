# Prescribed-form field inventories — official PDF audit

**Review date:** 19 December 2026.  
**Primary instrument:** Domestic Violence Regulations, 2022, R.3289, Annexure, as amended by R.5966 (7 March 2025) and R.7372 (17 April 2026).  
**Administrative index:** https://www.justice.gov.za/forms/form_dva.htm

## Field inventories added

The current Department of Justice index links Forms 1–6, 7–9, 11, 18, 19, 21, 24, 26, 34, 35, 38 and 41 as public-facing. It lists Forms 10, 12–17, 20, 22–23, 25, 27–33, 36–37, 39–40 and 42 as issued by court officials only. Form 6A remains a separately numbered office-use-only attachment.

`DomesticViolence/FormSchemas.lean` now contains structured field/content inventories for:
- **Form 1 (J471):** rights notice, assistance, criminal complaint, application routes, safety monitoring, protection terms, confidentiality, warrant/breach and false-information warning.
- **Form 2 (J961):** functionary certificate, occupational evaluation, protected-person class, personal particulars, reasons, assessment, risk and referrals.
- **Form 3 (J962):** adult reporter and victim/perpetrator particulars, knowledge/belief/suspicion declaration, reasons, relationship, warning and oath/affirmation certification.
- **Form 4 (J963):** accessible shelter and public-health establishment contact details, delivery/access, language and unavailability handling.
- **Form 6 (J480):** complainant/representative/respondent, incident history, urgency, risk, requested terms, additional conditions, personal property, annexures and certification. The Form 6A attachment is expressly excluded from the respondent-service Form 6 body.
- **Form 6A:** the existing 53-entry field inventory in `Regulations.lean` remains separately classified office-use-only.
- **Form 11 (J968):** SAPS member report to court after safety monitoring.
- **Form 18 (J973):** ECSP information affidavit.
- **Form 19 (J974):** ECSP extension/cancellation application.

## Source PDFs reviewed

- Form 1: https://www.justice.gov.za/forms/dva/dv-Form01-J471.pdf
- Form 2: https://www.justice.gov.za/forms/dva/dv-Form02-J961.pdf
- Form 3: https://www.justice.gov.za/forms/dva/dv-Form03-J962.pdf
- Form 4: https://www.justice.gov.za/forms/dva/dv-Form04-J963.pdf
- Form 6 (includes separate Form 6A attachment): https://www.justice.gov.za/forms/dva/dv-Form06-J480.pdf
- Form 11: https://www.justice.gov.za/forms/dva/dv-Form11-J968.pdf
- Form 18: https://www.justice.gov.za/forms/dva/dv-Form18-J973.pdf
- Form 19: https://www.justice.gov.za/forms/dva/dv-Form19-J974.pdf

## Qualification

These are content/field inventories, not yet complete field-level validation schemas. Required/optional/conditional status, data types, repeatability, privacy classification, recipient, service stage, exact page/field locators and cross-form data-flow constraints remain to be modelled. Forms 5, 7–10, 12–17, 20–42 remain unmodelled at field level. No form package is claimed complete.
