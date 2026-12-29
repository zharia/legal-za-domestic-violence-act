# Section 5B(7) — respondent notification by electronic communication

**Date:** 28 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, section 5B(7), read with the DVA section 1 definition of “electronic communication”.

## Statutory consumer

After furnishing the information referred to in s 5B(1)(b) to the court, the electronic communications service provider must, within 48 hours, inform the respondent **by means of an electronic communication** of the listed information, direction reference number and issuing court address.

The existing model already represented the 48-hour window, the electronic-notification condition and the required information/reference/address particulars. The electronic-notification condition was previously a bare proposition and did not consume the DVA section 1 electronic-communication definition.

## Lean integration

`DVAActOnly/Section5BProviderDuties.lean` now imports the active DVA-only electronic-communication model. `DVASection5BRespondentNotificationFacts` carries:
- the respondent identity;
- the identity of the electronic communication's recipient;
- typed electronic-communication evidence;
- the fact that the electronic communication was disclosed to the respondent.

The notification duty now requires a qualifying section 1 electronic communication, including its DVA service/disclosure predicate, and identity equality between the notification recipient and respondent. These conditions are separate from the 48-hour timing and required-content conditions.

A module-level theorem exposes the typed electronic-notification requirement, and `DomesticViolenceActCore.lean` exposes the same link.

## Regression coverage

The existing 49-hour failure fixture and 48-hour positive fixture now both carry valid typed notification evidence, so the timing distinction remains independently tested. New negative regressions reject a timely notification with no typed electronic communication and a notification whose electronic recipient identity differs from the respondent.

## Boundary

No external communications statute, licensing test or prescribed notification form is imported. The model does not authenticate the notification or prove the real-world content/receipt beyond the explicit factual inputs.

**Verification:** exact-head full CI passed in [run 52279084204](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279084204) at code head `5ee7b82f7ac7c283703b9ffe54314ec523719017`. The run included the section 5B(7) typed notification and recipient-identity regressions, the section 17 provider-offence fixture update, the section 7 core integration, and the complete executable model inventory.

## Provider identity and section 17(3) actor link — 28 December 2026

The notification record now also carries `notificationProviderFacts`, qualified by the DVA section 1 electronic communications service provider predicate, and `informationProviderIdentity`, which must equal that provider's identity. This binds the provider who furnished information to the court to the same provider who must notify the respondent. The section 17(3) actor-route model requires that, for the notification-failure offence route, a service provider actor or employee actor be linked to the same provider identity carried by the notification facts. This prevents a valid failure record for one provider from being attributed to an unrelated provider or employee. The full notification-provider, same-information-provider equality, section 17 actor-identity and core projection increment passed exact-head full CI [run 52281378731](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52281378731) and [run 52281399135](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52281399135), including the executable model inventory.


## Section 5B(7) same-information and channel-content composition — 29 December 2026

A further source-to-model review found that the notification predicate could accept a valid electronic communication to the respondent and a separate assertion that information was provided, without requiring that the information was the same information furnished to the court or that the electronic communication carried that information. That left a detached-content gap in the s 5B(7) duty.

The active DVA-only model now carries three correlation identities:
- informationFurnishedIdentity: the information furnished to the court;
- informationProvidedIdentity: the information provided to the respondent; and
- electronicCommunicationInformationIdentity: the information conveyed by the electronic notification.

DVASection5BRespondentNotificationDutySatisfied requires all three identities to be equal. The existing conditions remain independently required: the 48-hour window, a qualifying DVA electronic communication, recipient/respondent identity, provider identity continuity, the fact of disclosure to the respondent, and the direction reference number and issuing court address. General negative theorems reject a mismatch between court-furnished and respondent-provided information, and a mismatch between the information provided and the information carried by the electronic channel. The s 17(3) offence fixture and Act-only core projections were updated.

These identity values are correlation tokens within the formal model. They do not authenticate a real communication, establish evidential provenance, or prove real-world receipt.

**Corrective history:** exact-head runs [52602165774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52602165774), [52602651606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52602651606) and [52603352640](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52603352640) exposed missing fixture values and incorrect conjunction projections during executable-inventory compilation. Those defects were corrected; no failed run is treated as acceptance.

**Accepted code head:** 96c6cc3da80c7d1164e7981f522876bd666a47c2. **Verification:** exact-head full CI [52603597325](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52603597325) passed the DVA-only import boundary, whitespace check, proof-hole scan, Lake resolution, full Lean build, executable model inventory and cleanup.
