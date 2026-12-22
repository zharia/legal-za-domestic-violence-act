# Section 18A directives — Government Notice R.3282 of 2023

**Instrument:** Government Notice R.3282, Government Gazette 48419, Regulation Gazette 11571, 14 April 2023, pp. 6–9.
**Issuer:** Director-General: Justice and Constitutional Development.
**Enabling provision:** Domestic Violence Act 116 of 1998, section 18A.
**Primary text:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3282-DVAA-Directives-S18A.pdf (official Justice-hosted Gazette PDF; English directives at Gazette pp. 6–9). The official notice index lists the instrument as GG 48419, GoN 3282, 14 April 2023. The PDF text layer was checked at directive 9 on printed pp. 8–9 on 22 December 2026; no fresh page-image inspection is claimed.
**Government index:** https://www.gov.za/st/document?page=260 (lists R.3282 as “Domestic Violence Act: Directives”, GG 48419).

## Instrument status and statutory effect

R.3282 is the section 18A clerk-directive instrument, not the section 18B multi-department directive contemplated by the adjacent section. Its notice identifies the Director-General as issuer and the Schedule as the directives. It was published in the Gazette on 14 April 2023.

Section 18A(2) separately requires the Minister to submit directives to Parliament **before they take effect**. Gazette publication does not itself prove the date or fact of prior parliamentary submission. No parliamentary submission record has been verified in this source capture. Accordingly, the Lean model treats prior submission as an explicit condition for effect and does not assert a proved effective date.

Section 18A(3) requires the directives to ensure adequate disciplinary steps for clerk non-compliance. R.3282 directive 9(1) states that non-compliance by court managers, office managers, supervisors and clerks constitutes misconduct; directive 9(2) applies Chapter 2 of the Public Service Regulations, 2001 and the Disciplinary Code and Procedures for the Public Service (Resolution 2 of 1999).

## Paragraph-level disposition of the nine directives

| Directive | Operative subject | Formalisation |
|---|---|---|
| 1 | Inherited Act/Regulations meanings and definitions of after-hours, Code, Director-General, e-justice system, Act and Regulations. | `R3282DefinedTerm`; the inherited legal definitions remain linked to their governing instruments rather than duplicated. |
| 2(1) | Court managers ensure updated copies and working knowledge/application by office managers, supervisors and clerks. | `R3282TrainingAndCompliance`. |
| 2(2) | Court managers, office managers, supervisors and clerks comply and attend annual training, including e-justice systems and social context. | `R3282TrainingAndCompliance`. |
| 2(3) | Access to notices/forms and copies; equipment for online, virtual and after-hours work; working equipment; interpreters and intermediaries when needed. | `R3282CourtResources`. |
| 3(1)–(2) | Monthly after-hours roster and compliance by supervisors/clerks. | `R3282AfterHoursRoster`. |
| 3(3)–(5) | Roster transmission to station commanders, court display, departmental website, required personnel/shift/emergency/portal content and telephone/email details. | `R3282AfterHoursRoster`. |
| 3(6)–(8) | Equipment and contactability of after-hours personnel; supervisor/court-manager escalation to designated magistrate for urgent applications. | `R3282AfterHoursRoster`. |
| 4(1)–(2) | Form 1 information notice to unrepresented complainant/representative in chosen official language if available or a language understood. | `R3282InformationNotice`. |
| 5(1)–(3) | Completion of Form 6 where applicant cannot complete it; online application assistance; read-back, acknowledgement and commissioning; advice about affidavits, evidence and safety-monitoring applications. | `R3282ApplicationAssistance`. The conditional triggers are represented separately. |
| 6(1)(a)–(b) | Platform electronic application: allocate file number and submit application/supporting material to magistrate. | `R3282ElectronicReceipt`. |
| 6(2)(a)–(c) | Off-platform electronic application: open/number file, acknowledge receipt, notify applicant electronically and hand file to magistrate. | `R3282ElectronicReceipt`; not collapsed into the platform route. |
| 7 | Confidentiality of all documents and evidence relating to proceedings under Act/Regulations. | `R3282Confidentiality`. |
| 8(1)–(4) | Statutory time limits; otherwise without delay; magistrate directions for foreseeable uncontrollable delay; hand/electronic/court-specified service. | `R3282ServiceAndForwarding`. |
| 9(1)–(2) | Non-compliance is misconduct; Public Service Regulations 2001 and Resolution 2 of 1999 disciplinary procedures apply. | `R3282DisciplinaryFacts` and `R3282DisciplinaryConsequence`. |

## Modelling limits and unresolved evidence

- The model formalises operative duties and conditional branches. It does not decide whether a particular employee has complied, whether a delay was foreseeable or beyond their control, or whether a person needs an interpreter/intermediary; those are evidence/fact inputs.
- Directive 5(2) in the Gazette refers to completion “as contemplated in directive 6(1)”. That cross-reference is preserved in this source record as printed; the model captures the stated read-back, acknowledgement and commissioning sequence without silently correcting the Gazette.
- The parliamentary submission evidence required by section 18A(2), any later amendment/withdrawal of R.3282, and the current Code of Conduct text have not been independently verified. The instrument must not be described as having a proven effective date until the submission condition is evidenced.
- The formalisation is a first operative model of all nine numbered directives, not independent legal certification.

**Source verification date:** 22 December 2026. Official Justice-hosted Gazette text layer reviewed at pages 6–9; page-image inspection is not claimed.

## Section 1 clerk-identity consumer link — 22 December 2026

The clerk-specific branch of directive 9(1)–(2) is now connected to the DVA s 1 definition of “clerk of the court” through `R3282ClerkDisciplinaryDefinitionLink` in `DomesticViolence/ClerkDirectives.lean`. The link preserves directive 9's misconduct and disciplinary-procedure consequence while requiring the same actor to satisfy the DVA appointed-clerk or appointed-assistant-clerk qualification when the selected role is `clerkOfCourt`. It does not impose that qualification on court managers, office managers or supervisors. Regressions reject an unappointed clerk, accept the assistant-clerk alternative and preserve the non-clerk branch.

This is a source-to-consumer identity connection, not a new interpretation of directive 9 or a claim that a particular disciplinary process is adequate. The prior parliamentary-submission evidence required by DVA s 18A(2) remains unverified; the instrument's effective date is therefore not established by Gazette publication alone.


## Section 1 Director-General issuer identity link — 22 December 2026

The R.3282 instrument-status issuer fact is now connected to the DVA s 1 “Director-General” definition by `R3282IssuerDefinitionLink` in `DomesticViolence/ClerkDirectives.lean`. The link requires the same represented office-holder to satisfy the Justice and Constitutional Development Director-General qualification. This identity connection does not alter the separate R3282MayTakeEffect gate: Gazette publication and prior parliamentary submission are still separate conjuncts, and the latter remains unverified (U-015).


## Section 18A(2) Ministerial submission actor — 22 December 2026

The section 18A(2) submission condition is now modelled as two distinct facts: submission to Parliament before the directives take effect, and submission by the Minister. R3282MayTakeEffect requires both, in addition to issuance by the Director-General and Gazette publication. R3282MinisterialSubmissionDefinitionLink connects the submitting office-holder to the section 1 “Minister” qualification and carries an explicit same-Minister identity correspondence.

The model does not infer parliamentary submission from Gazette publication, does not claim that R.3282 was in fact tabled, and does not assign an evidenced effective date. The source record still lacks a verified parliamentary submission instrument/receipt. The statutory 12-month submission/reporting regime in section 19A(1) is a separate temporal obligation and is not treated as a substitute for section 18A(2)'s pre-effect condition.
