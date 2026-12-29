# DVA section 5C scenario regression audit — 29 December 2026

**Active module:** `DVAActOnly.Section5CExistingAndReciprocalOrders`  
**Exact-head CI:** [52503444730](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52503444730)  
**Code head:** `a101fb9734a664b882f759fcc48335264831e80a`

## Scenario coverage

| Provision | Positive/boundary case | Negative case |
|---|---|---|
| s 5C(1) | Court establishes whether another relevant order exists before interim/final order. | Inquiry result not established. |
| s 5C(2) | Pending applications by the same parties with complainant/respondent roles reversed; joint handling, adjournment for s 6 hearing, and party notification/document-service directions. | No pending application; different parties; each of joint handling, adjournment, or directions omitted. |
| s 5C(3) | Existing order recorded; non-urgent new order does not contradict it; urgent override when necessary, for a limited period, with complainant opportunity to apply for amendment/variation/setting aside. | Contradictory non-urgent order; urgent override without necessity, limited period, or complainant opportunity; existing orders not recorded. |
| Combined court identity | Inquiry, pending-application coordination, existing-order management and recorded-order set are bound to the same court and order-set identity. | A pending-application coordination record assigned to a different court is rejected. |

The fixtures explicitly cover the no-existing-order and no-new-order boundaries, so the model does not impose s 5C(3) recording/non-contradiction duties when their statutory predicates are absent.

## Verification

The exact-head run passed whitespace validation, proof-hole rejection, Lake workspace resolution, full Lean build and executable model inventory. No admitted proofs were introduced.

## Remaining acceptance

The s 5C scenario-fixture gap is closed. The section remains subject to the whole-Act per-unit source/version and reverse-traceability audit and independent legal review. This file does not claim whole-Act completion.
