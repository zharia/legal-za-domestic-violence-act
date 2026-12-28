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
