# Section 1 “communication” — DVA-only consumer audit

**Date:** 28 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, section 1 definition of “communication” and its uses within the DVA.

## Definition boundary

The DVA defines “communication”, expressly “referred to in the definition of harassment”, as anything used to impart information or ideas, including a letter, text, photo, video recording and audio recording, but excluding an electronic communication.

The limiting phrase is preserved. The definition is not treated as a general definition for every occurrence of the word “communication” elsewhere in the Act.

## In-scope harassment consumers

The source-first reading identifies these uses in the section 1 harassment definition:

- **Paragraph (c):** repeated sending/delivery of packages, communications or other objects, or leaving them for discovery. The “communication” branch is non-electronic under the section 1 definition.
- **Paragraph (d), first alternative:** unauthorised access to a complainant's communication. The separate electronic-communication alternative uses the typed electronic-communication model.
- **Paragraph (h), second alternative:** causing the complainant to receive a communication. The first alternative, disclosure of an electronic communication to the complainant, remains separately typed.
- **Paragraph (i), second alternative:** making a communication available to another person concerning the complainant. The first alternative, disclosure of an electronic communication to another person, remains separately typed.

## Lean model

`DVAActOnly/Harassment.lean` represents:
- `DVASection1HarassmentCommunicationClass.communication` for the non-electronic DVA “communication” class;
- `DVASection1HarassmentCommunicationClass.electronicCommunication` for the separately defined electronic-communication class, carrying `DVASection1ElectronicCommunicationFacts`;
- distinct event constructors for each statutory branch;
- event identity continuity between the harassment evidence record and the communication record.

The event predicate does not permit the electronic-communication class to satisfy a non-electronic “communication” event, or the non-electronic class to satisfy an electronic-communication event. The residual non-electronic medium is explicitly typed as `otherNonElectronicMeansOfImpartingInformationOrIdeas`; positive and negative fixtures cover the residual branch rather than leaving “other means” open to an electronic reading. New negative regressions explicitly exercise this separation.

## Other occurrence: section 7(1)(gA)

Section 7(1)(gA) refers to “making available any communication” as may be specified in a protection order. The section 1 definition is expressly limited to communication referred to in the definition of harassment. Accordingly, `DVAActOnly/Section7ElectronicCommunicationOrderTerm.lean` retains the section 7 “communication” alternative as an opaque identity; it does not import the harassment-only definition into section 7.

## Boundary

No external communications legislation, electronic-service test, regulation, prescribed form or non-DVA definition is imported. The electronic branch uses only the DVA's own electronic-communication definition and its typed disclosure predicate.

**Verification:** the new non-electronic/electronic cross-class regressions, harassment model and section 7 consumer passed exact-head full CI [run 52283035544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52283035544), including the executable model inventory. The strengthened residual-medium classification and U-253 source-unit output are separately awaiting exact-head CI.
