# Batch 16B/16C/16E — Section 5(7)(c) complainant-side order/warrant joined to Section 13(1)(a) ordinary service

**Date:** 2 January 2027  
**Increment:** U-241  
**Modules:** `DVAActOnly/Section5CaptureLifecycle.lean`, `DomesticViolenceActCore.lean`

## Source basis

Section 5(7)(c) requires the clerk, after respondent service or receipt of its return, to cause service on the complainant of the certified copy of the interim protection order and the original warrant. Section 13(1)(a) governs ordinary service of any document under the Act and requires immediate service on the affected person, in the prescribed manner, by a qualified clerk, sheriff or peace officer. The order copy and warrant are separate documents and must not be represented as one undifferentiated document identity.

Section 13(1)(b)(ii) separately provides a hand-service route for the s 5(7)(c) document group in the shared-residence circumstances. That route is not a substitute for ordinary s 13(1)(a) service. Court-authorised alternative service under s 13(1)(c) also remains separate.

## Finding

The existing s 5(7)(c) post-respondent-service lifecycle binds the complainant notification, certified interim-order and original-warrant service obligation, prescribed manner, service event, interim-order identity, warrant identity and clerk responsibility. Existing s 13 joins covered respondent-side ordinary service, the s 5 no-order show-cause notice/application packet, shared-residence service and alternative service. The complainant-side s 5(7)(c) ordinary-service route had not been joined to the two distinct documents and same s 5(7)(c) service event.

## Correction

Added `DVASection5ComplainantOrdinaryServiceLifecycleFacts` and `DVASection5ComplainantOrdinaryServiceLifecycleCompliant`. The composition requires:

- a compliant s 5(2)/(3)/(6) interim-order issuance, prescribed order/notification, respondent service and order-effect lifecycle;
- a compliant s 5(7)/(8) post-respondent service-return lifecycle, including the same interim order and original warrant identities;
- the post-respondent prescribed-service record to be the exact service facts used by that service-return lifecycle;
- a separate s 13(1)(a) ordinary-service record for the certified interim-order copy and another for the original warrant;
- both documents to be served on the complainant derived from the same s 5 application;
- both s 13 service records to use the same s 5(7)(c) service-event identity;
- each service record independently to satisfy the DVA-defined permitted actor, immediate-service, prescribed-manner and typed s 13 prescribed-use evidence requirements.

No same-actor rule is added: the clerk remains responsible for causing service under s 5(7)(c), while each actual s 13(1)(a) service actor is independently qualified. The positive fixture uses one clerk for both documents, but this is a witness, not a universal statutory constraint. The two service records remain separate so the order copy cannot be substituted for the warrant or vice versa.

Named extraction and negative mismatch theorems reject a substituted warrant and wrong complainant. A positive fixture demonstrates that both distinct documents can be served on the same complainant in the same s 5(7)(c) event with typed s 13 prescribed-manner evidence. The active DVA-only core exposes both document identities, recipient identities and service-event identities.

## Verification

Code commits:
- `47cb7bf3cf75fd7b9420cd4c60178b4d9f33a3a9` — initial U-241 composition.
- `6a4d5685c6311bb507fdc6c43a165b626456df16` — typed s 13 prescribed-manner evidence.
- `b12f72c2ab7538eb3e03361b6da977f359718ec1` — extraction repair.
- `9fe160ce049d9ca8da634802c96753d4114d32eb` — initial proof/fixture repair.
- `54fe6903b51dc1e48f2ffbd7b96931ad912570f9` — completed positive-fixture reductions and corrected the source predicate extraction.
- `1c3f2d8f9a07b60e9ed930ab55b3d34df0b546ff` — bound the existing section 1 capture fixture into the positive end-to-end witness.
- `68e5384c91f5f3fb82cc0d45ba44573d0769494b` — active-core projection.

Corrected exact-head full CI [53236428227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53236428227) passed every gate, including the executable model inventory. **U-241 is accepted** for this bounded s 5(7)(c)/s 13(1)(a) complainant-side service composition. Earlier proof/fixture failures are retained as repair history, not acceptance evidence. Final documentation-synchronised exact-head CI remains required.

## Remaining scope

U-241 closes only the s 5(7)(c) complainant-side s 13(1)(a) ordinary-service composition. It does not close global Batch 16A–16F, A5/U-157 or the 720-unit nested source-to-predicate/test and reverse-traceability programme, statutory interpretation/commencement holds, external-source currency review or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
