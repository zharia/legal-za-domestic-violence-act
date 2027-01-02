# U-361 — electronic communications service provider 22-occurrence A5 disposition

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “electronic communications service provider”; ss 5B and 17.

## 1. Exact occurrence accounting

The secondary literal index records **22** singular exact-string hits:

| Context | Hits | Exact line locators | Disposition |
|---|---:|---|---|
| Arrangement of Sections | 1 | 80 | Non-operative section heading; not a provider consumer. |
| s 1 definitions | 1 | 305 | The single unnumbered provider definition parent. |
| s 5B | 17 | 1055, 1078, 1080, 1083, 1088, 1098, 1107, 1130, 1134, 1149, 1154, 1163, 1170, 1187, 1198, 1239, 1243 | Provider-directed particulars, service/hosting, applications, duties, notification, list and offence contexts. |
| s 17 | 3 | 1920, 1924, 1926 | Provider/employee offence and actor-specific penalty contexts. |
| **Total** | **22** |  | **All literal hits assigned.** |

Exact line locators and per-line multiplicities are recorded in `source/a5-secondary-consolidation-literal-occurrence-index-2027-01-02.md` and `source/a5-u336-high-volume-occurrence-locator-index-2027-01-02.md`.

## 2. Definition and typed qualification

The s 1 definition admits **an entity OR a person** who is **licensed OR exempted from licensing** under Chapter 3 of the external Act to provide an electronic communications service.

The active predicate is `DVASection1ElectronicCommunicationsServiceProviderQualifies` in `DVAActOnly/ElectronicServiceProvider.lean`. It represents all four combinations (entity/person × licensed/exempted), keeps the two Chapter 3 qualification propositions opaque and separately requires the provided service to satisfy the DVA's own s 1 service definition.

The model does not import Chapter 3, derive exemption from licence, infer licensing from service provision, or treat provider identity as service identity.

## 3. Operative consumer and identity mapping

| Section/use family | Active DVA-only module | Disposition |
|---|---|---|
| s 5B(1) direction and particulars | `DVAActOnly/Section5BDirectedParticulars.lean` | The directed provider must qualify under the DVA definition and the court's separate belief that it can furnish the required particulars must hold. |
| s 5B(2)–(5) service, response and application | `DVAActOnly/Section5BProviderDuties.lean`, `Section5BServiceTiming.lean` | Service of direction, five ordinary court-day response, extension/cancellation and court application routes retain distinct triggers and provider identity. |
| s 5B(6) hosting/removal/variation | `DVAActOnly/Section5BHostDisclosureConsumers.lean`, `Section5BRemovalOrderLink.lean` | Provider whose service hosted/disclosed the communication is bound to the same communication, service and removal-order identities. It need not be the provider originally directed to furnish particulars. |
| s 5B(7) notification | `DVAActOnly/Section5BProviderDuties.lean`, `Section5BServiceTiming.lean` | The same provider that furnished information must notify the respondent; notification identity, respondent recipient and post-furnishing 48-hour chronology are preserved. |
| s 5B(8) provider list and updates | `DVAActOnly/Section5BProviderRegisterAndCosts.lean` | DG list maintenance, required particulars, provider update duty and court availability are distinct duties; no actual list or live provider data is asserted. |
| s 5B(9)–(10) tariffs/costs | `DVAActOnly/Section5BProviderRegisterAndCosts.lean` | Tariff events and complainant cost/means/refund conditions remain separate from provider qualification. |
| s 5B(11) offences | `DVAActOnly/Section5BProviderDuties.lean`, `DVAActOnly/Section17ECSP.lean` | Four s 5B offence routes remain distinct; the cancellation application route is not misclassified as the failure-to-furnish offence. |
| s 17(3) penalties | `DVAActOnly/Section17ECSP.lean` | Provider and employee are separate actor classes; the employee route binds the employee to the same employing provider identity. |

The provider directed under s 5B(1)(b) is not presumed to be the provider whose service hosted/disclosed the communication. For s 17(3), the employee's employing provider identity must match the relevant service-provider identity. The provider and employee penalty consequences remain separate.

## 4. Primary-source/version boundary

- s 1 definition: Act 14 of 2021 s 2, GG 45824, printed pp. 8–10; B1 record `source/b1-primary-source-reconciliation-section-1-electronic-service-provider-2026-12-28.md`.
- s 5B: Act 14 of 2021 s 10, GG 45824, printed pp. 32–38; B1 record `source/b1-primary-source-reconciliation-sections-5b-and-5c-2026-12-24.md`.
- s 17: Act 14 of 2021 s 22 (whole-section substitution), GG 45824, printed folio 56; Act 15 of 2023 s 19 later substitutes s 17(1)(d) only, GG 50430, printed p. 22; B1 record `source/b1-primary-source-reconciliation-section-17-2026-12-29.md`.

The permitted Acts do not establish the commencement date of the Act 14/2021 s 2, s 10 or s 22 operations; Act 14 s 28(1) requires proclamation. Act 15/2023 s 35(2) does not establish commencement of its s 19 operation. No effective date is inferred.

## 5. Separate unresolved matters

- Chapter 3 licence/exemption criteria remain opaque; no external licensing test is imported.
- Broadcasting/network conditions are inherited from the DVA service qualification and remain bounded by the service-definition source note.
- The real-world DG provider list and live provider records are not asserted to exist or be available.
- The s 5B directed provider, host/discloser provider and employee remain distinct roles; equality is required only where the statute and typed links require it.
- Independent qualified South African legal review and global source/effective-interval review remain open.

## 6. A5 acceptance evidence

- [x] All 22 literal hits classified across the Arrangement, s 1, s 5B and s 17.
- [x] Entity/person and licensed/exempted alternatives preserved as four combinations.
- [x] Chapter 3 qualification remains opaque and distinct for licence and exemption.
- [x] Provided service must independently qualify under the DVA definition.
- [x] Directed provider, host/discloser provider and employee identity roles preserved.
- [x] All s 5B duties, list, tariffs and four offence routes mapped to active modules.
- [x] s 17 provider/employee actor and penalty branches remain distinct.
- [x] Positive/negative model regressions and existing full Lean build evidence identified.
- [x] Exact-head documentation-synchronised full CI [53326305708](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53326305708) passed at head `eeb7d428961274ef43ef44f4476e03a057d00f12`, including DVA-only import boundary, whitespace/proof-hole checks, full Lean build and executable model inventory.

**Accounting:** U-361 closes the bounded A5 “electronic communications service provider” term. The accepted-term count would advance from **43/52 to 44/52**, and the remaining queue would decrease from **9/52 to 8/52**.
