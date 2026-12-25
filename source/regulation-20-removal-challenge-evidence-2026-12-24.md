# Regulation 20 — ECSP removal order, provider challenge and additional evidence

**Primary instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Official source:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Relevant provisions:** Regulation 20(1)–(6), read with Regulation 32(2), (7)–(12).  
**Lean model:** `DomesticViolence/RegulationSemantics.lean`  
**Regression suite:** `DomesticViolence/Verification.lean`

## Form 23 — urgent removal/disabling order

The Form 23 order is joined to Regulation 32 service authority, return and electronic-delivery proof. The join requires service by the court-identified clerk, electronically, immediately and no later than one hour after the order. The one-hour maximum is represented numerically as `hoursFromOrderToService ≤ 1`, in addition to the statutory immediacy predicate.

The join binds one service event, case reference, removal-order identity, provider identity, service return, capture record and electronic proof. A substituted provider or inconsistent service event is rejected.

## Form 24 — provider challenge

The provider's challenge is modelled as an application/affidavit filed with the clerk by hand or electronically, not as a Regulation 32 service event upon the provider. The filing join binds the case, provider, original removal order and challenge identity.

The filing join represents the fourteen-day period numerically as `daysFromRemovalOrderService ≤ 14`, in addition to the underlying Regulation 20 challenge predicate. A challenge filed on day 15 is rejected.

## Form 25/26 — additional evidence

Where the court requests additional evidence, the Form 25 request is joined to the same challenge, original removal order, provider and case. The request records the application/direction references, provider and court contact channels, evidence sought, filing deadline and court-identified clerk/service address. The clerk's service of Form 25 is joined to Regulation 32 service authority, return and electronic proof.

The provider's Form 26 affidavit is joined to the same Form 25 request identity and must identify the same application, direction, clerk and provider deponent, respond to the requested evidence, be sworn or affirmed, and be submitted by the deadline specified in the request. The affidavit identity is bound to the capture and court-submission records.

The Form 25/26 prescribed forms are not labelled confidential in the Annexure; the model does not import the confidentiality condition that applies to Regulation 18 Forms 20/21.

## Form 27 — variation/set-aside outcome

The Form 27 order is conditional on a provider challenge and a court-determined good-cause finding. The Regulation 20 base predicate now activates the Form 27 duty only where both conditions hold; a court satisfaction fact without a provider challenge is not treated as a freestanding application.

The order-service join binds the original removal order, challenge, Form 27 identity, provider, case, court-identified clerk, service return and electronic proof. Hand and electronic service paths consume the shared Regulation 32 conditions.

## Regression coverage

The exact-head suite covers:

- valid Form 23 electronic service by the court-identified clerk;
- rejection of a substituted provider;
- rejection of Form 23 service after the one-hour maximum;
- valid Form 24 challenge filing;
- rejection of a challenge tied to a substituted removal order;
- rejection of a challenge filed after fourteen days;
- valid Form 25/26 additional-evidence service and filing;
- rejection of a Form 26 affidavit tied to a substituted Form 25 request; and
- valid Form 27 service after a court good-cause finding, with rejection of a substituted provider recipient.

Exact-head full CI [51583375303](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51583375303) passed against code head `87f192e323b83a4e1454a6058c0d998ea5967c27`, including Lean build, admitted-proof/proof-hole checks and executable model inventory.

## Limits and remaining work

The model establishes typed semantic and identity conditions; it does not prove that the provider actually removes/disables the communication, that evidence is truthful or sufficient, or that deployed court/SAPS/ICMS systems enforce these records. The Form 24 fourteen-day and Form 23 one-hour limits are represented numerically, but the model does not derive calendar timestamps or resolve all section 5B procedural timing questions. Form-level field-by-field reconciliation remains open.

Regulations 21–31 and the complete Regulations 1–37 source-to-model audit remain outstanding. Independent South African legal review is required.


## 25 December 2026 — Act-side event continuity

The Regulation 20 identity records have been extended for the Act-side s 5B(11)(c) composite:
- Form 23 now records the communication identity in the order, in addition to its order/provider/service/return/capture/proof identities.
- Form 24 now records the originating Form 23 service-event identity in both the removal-order and challenge records. The composite requires equality with the actual Form 23 service event; the fourteen-day count cannot be attached to a different service event for the same order.
- Form 27 now records the communication identity and operative removal-term identity in the variation order. The composite requires them to match the Act-side issuance communication and typed variation terms.

`Section5BRemovalOrderRegulation20LifecycleLink` in `DomesticViolence/RegulationSemantics.lean` composes the Act-side issuance/command/variation records with the existing Form 23, Form 24 and Form 27 joins. It exposes a dedicated s 17(3) projection and preserves the original-order route separately. Verification examples cover a valid variation lifecycle and rejection of a substituted Form 24 service event, substituted Form 23 communication and mismatched Form 27 terms.

Exact-head full CI [51840975661](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51840975661) is running for code head `bf20b8322cd467cdea5e68bc119b90901797b568`; do not claim acceptance until it passes all stages.
