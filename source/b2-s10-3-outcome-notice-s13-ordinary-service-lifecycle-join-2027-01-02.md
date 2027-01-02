# Batch 16B/16E — Section 10(3) outcome notice joined to Section 13(1)(a) ordinary service

**Date:** 2 January 2027  
**Increment:** U-239  
**Modules:** `DVAActOnly/Section10Section13ServiceJoin.lean`, `DomesticViolenceActCore.lean`

## Source basis

Section 10(3) requires the clerk, when the protection order is varied or set aside, to forward the prescribed notice to both the complainant and respondent. Section 13(1)(a) applies to service of any document in terms of the Act and requires immediate service on the person affected, in the prescribed manner, by one of its listed actors. The s 10(3) notice is therefore subject to the general s 13(1)(a) service rule as well as its own s 10(3) forwarding and prescribed-notice requirements.

The current s 13 collation records the substituted wording and expressly distinguishes ordinary service under paragraph (a), shared-residence hand service under paragraph (b), and court-authorised alternative service under paragraph (c). This increment concerns ordinary service only. It does not conflate the s 10(3) prescribed notice with the separate s 13 prescribed-manner evidence or import prescribed content.

## Finding

The existing s 10(3) notice lifecycle bound the notice to the varied/set-aside s 6 order, issuing court, complainant and respondent, and required the qualified clerk to forward it to both parties. The s 13 ordinary-service model independently bound each service record to its document, affected recipient, service event, immediate timing, prescribed manner and qualified service actor. The two records were not composed end-to-end, leaving it possible to use an unrelated s 13 document or actor record beside a compliant s 10(3) notice.

## Correction

Added `DVASection10Section13OutcomeNoticeServiceFacts` and `DVASection10Section13OutcomeNoticeServiceCompliant`. When the s 10(3) varied/set-aside trigger is present, the composition requires:

- complainant-side and respondent-side s 13 ordinary-service records to use the exact s 10(3) notice identity;
- each affected-person identity to match the corresponding s 10(3) recipient;
- each s 13 service record to satisfy the ordinary-service predicate, including qualification of the actual clerk, sheriff or peace officer under s 13(1)(a);
- the s 10(3) prescribed-notice record to be attached to the exact same s 10(3) notice facts.

The two recipient service events remain independently identified. No equality or inequality between those event identities is imposed because the Act does not prescribe whether the two services must share an event. The conditional s 10(3) trigger is preserved: absent a variation/set-aside outcome, the composition imposes no s 13 service requirement for this notice.

Named extraction theorems and negative mismatch theorems reject a substituted notice document, wrong respondent and an unqualified s 13 service actor. The active DVA-only core exposes the joined recipient/document facts and both independently qualified s 13 service routes.

## Verification

Code commits:
- `c1e84fcf0a4e208211a3b919797d8110452cf56c` — initial composition.
- `a46af392c1f3ab1a4313d7a90ec383452ef60097` — source-accurate correction preserving any s 13(1)(a) permitted actor.
- `efc796b808d926fcafab73f1627c58ff10e56862` — corrected active-core projection.

The first implementation over-constrained s 13 service to the s 10 clerk personally performing both services. This was corrected: s 10(3) retains the clerk's responsibility to cause service, while each actual s 13(1)(a) service independently uses a DVA-qualified actor from the statutory list. The two s 13 event identities remain independent. Exact-head full CI is pending for the corrected code/core heads; do not mark U-239 accepted until both module and core workflows pass.

## Remaining scope

U-239 closes only the s 10(3)/s 13(1)(a) notice-service composition. It does not close global Batch 16A–16F, U-157/whole-Act nested-unit reverse traceability, source-version/commencement holds, or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
