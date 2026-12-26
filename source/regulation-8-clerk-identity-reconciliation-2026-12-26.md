# Regulation 8 — clerk identity and pre-application information duties

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 8, printed p. 272 (PDF p. 7).  
**Related Act provision:** DVA s 4(2), with Regulation 8(3) applying the procedure to a person contemplated in s 4(3).

## Source-unit reconciliation

Regulation 8(1) applies before a protection-order application where the complainant is not represented by a legal practitioner. It assigns the listed information and assistance steps to the clerk of the court: hand over Form 8 in the complainant's chosen official language; read it or cause it to be read if the complainant cannot read; inquire about understanding and further information; explain on request; inform the complainant of the written confirmation requirement; scan/capture that confirmation on ICMS and file it in the court file.

Regulation 8(2)(a) requires Form 8 information to be available on the online portal in all official languages. Under 8(2)(b), where the portal is used, the complainant must confirm on the portal that the notice was read and understood. Regulation 8(3) extends the procedure, with necessary changes, to a person under s 4(3).

## Refinement made

The existing `Regulation8ClerkInformation` model represented the procedural steps but did not encode that the actor performing them must be the clerk of the court. Added `clerkIdentity` and `actorIsClerkOfCourt`, required when the pre-application duty is triggered. This avoids treating a record of completed steps as sufficient without representing the statutorily designated office-holder.

The trigger continues to preserve both the unrepresented-complainant route and the s 4(3) representative route, and the Form 8 portal-language and portal-confirmation duties remain separately modelled.

## Regression coverage

- Positive clerk-performed pre-application information workflow.
- Negative test for a non-clerk actor despite otherwise completed steps.
- Negative test for portal use without the required read-and-understood confirmation.

## Boundaries

The model does not prove that the complainant understood the notice, that the clerk's explanation was adequate in a particular case, or that ICMS/court-file operations occurred in a deployed system. It does not apply the pre-application duties to a represented complainant outside the s 4(3) extension.
