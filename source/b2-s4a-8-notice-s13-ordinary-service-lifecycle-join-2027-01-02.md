# Batch 16B/16C/16E — Section 4A(8) notice joined to Section 13(1)(a) ordinary service

**Date:** 2 January 2027  
**Increment:** U-240  
**Modules:** `DVAActOnly/Section4ASection13ServiceJoin.lean`, `DomesticViolenceActCore.lean`

## Source basis

Section 4A(8) requires the notice to be served in the prescribed manner on both the station commander and the respondent. Section 13(1)(a) applies to service of any document in terms of the Act and requires immediate service on the person affected at one of the listed locations, in the prescribed manner, by a clerk of the court, sheriff or peace officer. The s 4A(8) notice is therefore subject to the general s 13(1)(a) service rule as well as the specific two-recipient and confidentiality requirements in s 4A(8).

The source collation for s 13 distinguishes ordinary service under paragraph (a), shared-residence hand service under paragraph (b), and conditional court-authorised alternative service under paragraph (c). This increment composes the s 4A(8) two-recipient notice route with ordinary service only. It does not collapse the other s 13 routes or import prescribed service content.

## Finding

The s 4A(8) notice model already bound the notice document to the station commander and respondent, required service in the prescribed manner, maintained independent positive service-event identities, and protected the confidential annexure. The s 13(1)(a) model independently required immediate service on the affected person, prescribed manner, a permitted qualified actor and a positive event identity. Those records were not composed, allowing the same notice/recipient/event to be represented by detached s 13 service facts.

## Correction

Added `DVASection4ASection13NoticeServiceFacts` and `DVASection4ASection13NoticeServiceCompliant`. The composition requires:

- both s 13 ordinary-service records to concern the exact s 4A(8) notice document;
- the station-commander and respondent affected-person identities to match the corresponding s 4A(8) recipients;
- each s 13 service event identity to equal the corresponding s 4A(8) service-event identity;
- both service records independently to satisfy s 13(1)(a), including immediate service, prescribed manner and a DVA-qualified permitted service actor;
- the underlying s 4A(8) notice predicate to remain compliant, preserving the two-recipient service and annexure non-disclosure requirements.

No same-actor rule is added: s 13(1)(a) permits a clerk, sheriff or peace officer, and the Act does not require the same actor to serve both recipients. No equality or inequality between the two service-event identities is added; the source permits the two services to share an event or use distinct events. Existing s 4A(8) positive event requirements and annexure confidentiality are retained.

Named extraction and negative mismatch theorems reject a wrong station-commander event, wrong respondent recipient and substituted notice document. The active DVA-only core exposes the same document/recipient/event identities and both independently qualified s 13 service routes.

## Verification

Code commits:
- `5409b1fa83f6031050e12369c2a7d2f6271a2f4b` — s 4A(8)/s 13 composition.
- `a2b8ac4803defb13362eb4ea8aace44a92977135` — active-core projection.

The first active-core workflow [53234750549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234750549) exposed a tuple-projection error in the actor-qualification extraction theorem; the complete formalisation build otherwise reached that module. Corrected the conjunction projection in repair commit `b3807683d40b62ca2a84f28b483ba6f2e2eff1f1`. Corrected module and active-core exact-head full CI [53234898809](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234898809) passed every gate, including executable model inventory. **U-240 is accepted** for this bounded s 4A(8)/s 13(1)(a) notice-service composition. The first tuple-projection failure [53234750549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234750549) is retained as repair history, not acceptance evidence. Final documentation-synchronised exact-head CI remains required.

## Remaining scope

U-240 closes only the s 4A(8)/s 13(1)(a) notice-service composition. It does not close global Batch 16A–16F, A5/U-157 or the 720-unit nested source-to-predicate/test and reverse-traceability programme, statutory interpretation/commencement holds, external-source currency review or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
