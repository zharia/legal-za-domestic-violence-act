# Form 6A — 2025 prescribed office-use information form

**Primary source:** Government Notice R.5966, Government Gazette 52228, Regulation Gazette 11803, 7 March 2025, Annexure, Form 6A, printed pp. 31–34. Official Justice PDF: https://justice.gov.za/legislation/notices/2025/20250307-gg52228rg11803gon5966-DVregulationsForm6.pdf

## Legal separation from Form 6

R.5966 inserted regulation 7(1A): personal information of the complainant or the person applying on the complainant's behalf must be set out on a form substantially corresponding with Form 6A, and that form must not be served on the respondent. The notice substituted the former Form 6 Part 1 with Form 6 and former Part 2 with Form 6A, now titled “Personal information for office use and not for service on respondent”. The separate handling rule is mandatory, not a discretionary privacy label.

## Field inventory

The Lean model contains 53 semantic field constructors grouped into six areas:

1. **Complainant particulars:** surname/full names; identity number or DOB; gender, race, disability type, marital status; home/temporary address and contact channels; progress-message cell number; email; audio-visual preference/link contact; social-media contact; work address/telephone; relationship to respondent; occupation.
2. **Representative particulars:** identity and contact/employment particulars; occupation; reasons for applying on behalf.
3. **Consent and capacity:** whether written consent was obtained/attached; statutory exception choices (child unable to apply, mental disability, unconsciousness) and other inability-to-consent reason.
4. **Affected persons:** name/age/relationship rows, how affected and disability details. The printed form has four rows for affected persons.
5. **Witnesses:** name/contact rows. The printed form has two witness rows.
6. **Execution and commissioning:** complainant/representative signature and date; deponent understanding, objection and conscience answers; place/date of oath or affirmation; signature/thumbprint/mark witnessed; commissioner signature, full names, designation, appointment area and work address.

The 53 constructors are enumerated in Regulations.lean. Each is assigned a group, applicability class, data type and office-use-only privacy class. Visual inspection of the official PDF pages 32–33 corrected an earlier over-classification: gender, race and marital-status cells are open-entry boxes, not enumerated controlled choices; the audio-visual preference and commissioner oath-answer lines are also open-entry responses. The consent declaration is represented as a distinct consent-path choice, while the three printed exception checkboxes remain controlled choices. The source inventory contains no generic yes/no control: the oath certificate asks open questions and provides answer lines, and the audio-visual preference is a blank response field. Data types distinguish names, identity/date, controlled choices, free text, postal addresses, telephone/email/contact/social-media values, yes/no choices, attachments, repeated person/witness rows, signature/mark, dates and oath place. Repeated fields are not treated as unbounded: affected-person fields are fixed at four printed rows and witness particulars at two printed rows. Form 6A is not merged into the served Form 6, and the respondent-service prohibition is enforced by the Form6HandlingCompliant predicate.

## Field-to-page reconciliation increment

`DomesticViolence/Regulations.lean` now maps each of the 53 `Form6AField` constructors to the printed Gazette page or page span on which it appears (pp. 31–34). A compile-time regression requires every field to have a non-empty locator within that range. A second regression checks that every field retains the prescribed office-use-only/not-for-respondent-service classification. The page map is a field-group locator; it does not claim exact coordinates within the PDF page. A new typed `Form6AInformationBundle` boundary distinguishes office-use records from respondent-service bundles. Its compliance predicate requires a respondent-service bundle's Form 6A field list to be empty; a theorem proves this for every compliant bundle, and regressions reject any non-empty respondent bundle. This is a model-level information-flow invariant; integration with the actual service-bundle assembly path remains open.

## Remaining schema work

The field inventory is now more precise, but D4 remains partial until every field is reconciled against the PDF image, exact field datatype and choice list are typed, required/optional status is established from the instrument (not guessed), conditional visibility and validation are formalised, and end-to-end capture/storage/service tests verify that no Form 6A field enters the respondent service bundle. The form's sensitive contents do not justify inferring additional legal restrictions beyond the prescribed non-service rule without authority.

## Application-to-service information-flow join (24 December 2026)

The typed field inventory and respondent-bundle exclusion have now been joined to the actual Regulation 7 application identity. The new `Regulation7Form6AInformationFlow` requires the office-use Form 6A record and respondent-service bundle to refer to the same application identity as the application itself. It requires the office-use destination for Form 6A and an empty Form 6A field list in the respondent-service bundle. Negative regressions reject a substituted application identity and any non-empty respondent-service bundle.

This is a formal model of the R.5966 regulation 7(1A) handling boundary, not proof that the deployed ICMS and service-bundle assembly path enforces it. The actual application/storage/service integration tests remain outstanding. Source note: `source/regulation-7-form6a-integrated-information-flow-2026-12-24.md`. Exact-head full CI [run 51479331611](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51479331611) passed against code head `03344c1420eef205dd5e69aebd0214f53758d00a`.