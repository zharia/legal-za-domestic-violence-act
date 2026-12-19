# Current Form 6 — field structure and versioned source mapping

**Current source:** R.5966, Government Gazette 52228, 7 March 2025.  
**Form pages:** printed pages 25–31 of the R.5966 Gazette.  
**Official PDF:** https://www.justice.gov.za/legislation/notices/2025/20250307-gg52228rg11803gon5966-DVregulationsForm6.pdf

## Version boundary

R.5966 inserts regulation 7(1A), substitutes Form 6 Part 1 with the replacement Form 6, and substitutes Form 6 Part 2 with Form 6A. Form 6A is explicitly office-use-only and must not be served on the respondent. The current Form 6 is therefore not the old two-part form.

## Field structure

The form has the following sections:

1. Particulars of complainant: surname and full names.
2. Particulars of person applying on behalf of complainant (if applicable): surname, full names, capacity/type of functionary or organisation, or nature of relationship.
3. Particulars of respondent, insofar as available: domestic-relationship options and available identifying/contact/location/social-media/employment details.
4. Information regarding acts of domestic violence: history and recent incidents, dates, places, narrative, injuries and causes, treatment, harm/damage, and other information for the court. The form permits attachments such as documents, photographs, witness statements and medical records.
5. Information regarding urgency: reasons for immediate consideration and harm if not dealt with immediately; other reasons for same-day protection; co-residence; weapons in the house; work-related firearm access; fear for safety; and drug use/referral information.
6. Terms of protection order requested: prohibited conduct categories; assistance by another person; exclusion from shared residence or a specified part; exclusion from complainant's residence/workplace/study; no prevention of complainant/child access; electronic communication restriction; and other requested prohibitions.
7. Additional conditions requested: peace-officer assistance with property collection; weapon seizure; interim rent/mortgage; interim maintenance; emergency monetary relief; child-contact refusal/permission; address confidentiality; and other conditions.
8. Personal property: description, grounds for treating the item as personal property and location where kept.
9. Police station at which a breach is likely to be reported.
10. Court the complainant can attend.
11. Annexure index A–E, complainant/applicant signature and date.
12. Part B certificate: commissioner/deponent oath or affirmation questions, acknowledgment, place/date, commissioner signature, full names, designation, area of appointment and work address.

## Formal representation

DomesticViolence/Form6CurrentVersion.lean records the twelve sections and more than sixty distinct field groups, including all principal identity, incident, urgency, protection-term, additional-condition, property, routing, annexure and oath/certification elements. It explicitly distinguishes the repeatable recent-incident group and personal-property rows from the fixed five-slot A–E annexure index. DomesticViolence/Verification.lean compiles count, repeatability and separation regressions.

The earlier 23-item form6Fields list in FormSchemas.lean remains a high-level content catalogue. The new detailed inventory supplements it; it does not imply that each item has yet been assigned a field-level required/optional/conditional status or exact individual PDF coordinate.

## Field-level locator and qualification overlay

The detailed field inventory now has a total Lean mapping from every `Form6CurrentField` constructor to one of the twelve form sections and the printed Gazette page(s) containing it (pp. 25–31). The locator mapping preserves page-spanning fields/groups, including the abuse-history and recent-incident layouts. Regression theorems check that no inventory field is left without a valid page and section locator.

The source wording is also classified without inventing mandatory completion rules:
- the representative-applicant block is expressly conditional ("if applicable");
- respondent particulars are qualified by availability ("in so far as such particulars are available" / "if known");
- requested prohibitions and additional conditions are applicant selections, not factual findings or orders;
- repeated incident/property groups remain distinct from the fixed A–E annexure index.

This is a section/page locator and explicit source-qualifier overlay, not an exact coordinate map or a complete required/optional/conditional validation schema. The Lean model now distinguishes the representative block's 'if applicable' qualifier, respondent particulars' 'if known'/availability qualifier, urgency-context fields, applicant-selected relief ('mark appropriate box and complete where necessary'), repeatable content, the fixed annexure index and the oath-option deletion instruction. Unqualified fields remain unclassified as mandatory or optional; the absence of a qualifier is not converted into an invented legal requirement.

## Remaining Form 6 work

D2 remains open for:
- field-by-field required/optional/conditional status;
- exact page and table/row locator for every field;
- all conditional branches and permitted combinations;
- precise cardinality and repeatability for incident narratives, property rows and annexures;
- actor, completion stage, signature/commissioning and validation constraints;
- complete end-to-end privacy and service-path verification against Form 6A; and
- positive, negative and boundary scenarios for malformed/incomplete applications.

The form's checkboxes express relief requested by an applicant. They do not establish that the alleged conduct occurred or that the court granted the requested terms.
