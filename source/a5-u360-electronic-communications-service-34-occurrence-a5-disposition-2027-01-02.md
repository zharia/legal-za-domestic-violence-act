# U-360 — electronic communications service 34-occurrence A5 disposition

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “electronic communications service”; ss 5B and 17.

## 1. Exact occurrence accounting

The secondary literal index records **34** singular exact-string hits:

| Context | Hits | Exact line locators | Disposition |
|---|---:|---|---|
| Arrangement of Sections | 1 | 80 | Non-operative section heading; not a service consumer. |
| s 1 definitions | 6 | 176, 292, 301, 305, 307, 382 | Definition/disclosure/service/provider/harassment contexts, assigned individually below. |
| s 5B | 24 | 1055, 1064, 1078, 1080, 1083, 1088, 1098, 1107, 1116, 1130, 1134, 1138, 1149, 1150, 1154, 1163, 1170, 1183, 1187, 1198, 1207, 1239, 1243, 1256 | Provider direction, service hosting/disclosure, provider applications/duties, DG list, tariff and host-definition contexts. |
| s 17 | 3 | 1920, 1924, 1926 | Provider/employee offence and penalty contexts. |
| **Total** | **34** |  | **All literal hits assigned.** |

The line locators are from `source/a5-secondary-consolidation-literal-occurrence-index-2027-01-02.md`; the full singular/plural and line-multiplicity locator remains in `source/a5-u336-high-volume-occurrence-locator-index-2027-01-02.md`. Occurrences embedded within the longer defined phrase “electronic communications service provider” are classified as provider-term contexts, not silently counted as independent service actors.

## 2. s 1 definition and formalisation

The definition requires a service that consists **wholly OR mainly** of conveyance, by any means, of electronic communication over an electronic communication network, while excluding broadcasting services as defined by the external Act named in the DVA.

Active predicate: `DVASection1ElectronicCommunicationsServiceQualifies` in `DVAActOnly/ElectronicService.lean`. The model preserves the wholly/mainly disjunction, by-any-means conveyance, electronic-communication subject, network condition and negative broadcasting exclusion.

| Line | Context | Disposition |
|---:|---|---|
| 176 | “disclose by means of an electronic communications service” | Service condition in the three-route DVA disclosure definition. |
| 292 | Electronic communication definition | The defined electronic representation must be disclosed by means of a qualifying DVA service. |
| 301 | Service definition parent | The service's own five statutory conditions are preserved. |
| 305 | Provider definition | Service phrase occurs within the longer provider definition; provider must provide a service satisfying the DVA service predicate. |
| 307 | Provider definition continuation | The provider's object/purpose is to provide a qualifying DVA service. |
| 382 | Harassment (b) | Repeated contact by means of a DVA electronic communications service; this is a service-mediated contact route, not a requirement that every communication be a stored electronic-communication object. |

The service definition's singular “electronic communication network” phrase is preserved as written. It is not silently equated to the separate plural defined “electronic communications network”. External ECA network and broadcasting classifications remain opaque.

## 3. s 5B and s 17 consumer mapping

The 24 s 5B occurrences map to the provider direction, information categories, service hosting/disclosure, provider response/application, notification, provider-list, tariff and host-definition paths. The active DVA-only modules are:

- `DVAActOnly/Section5BDirectedParticulars.lean` — provider direction gateway and six categories of particulars;
- `DVAActOnly/Section5BHostDisclosureConsumers.lean` and `Section5BRemovalOrderLink.lean` — same communication/provider/service identity for host/disclosure and removal/disablement;
- `DVAActOnly/Section5BProviderDuties.lean` and `Section5BServiceTiming.lean` — service of directions, provider response, notification chronology and offence conditions;
- `DVAActOnly/Section5BProviderRegisterAndCosts.lean` — provider-list, tariff and costs contexts.

The provider directed to furnish particulars is not presumed to be the provider whose service hosted or disclosed the communication. The service and provider are distinct typed entities; the relevant service identity is bound where the DVA requires it. The Director-General's actual provider list and live provider operations are not asserted to be available.

The three s 17 occurrences map to the provider/employee offence and penalty actor paths in `DVAActOnly/Section17ECSP.lean`. The service phrase in those occurrences is part of the provider actor designation; the provider and employee routes remain separate.

## 4. Primary-source/version boundary

- s 1 definition: Act 14 of 2021 s 2, GG 45824, printed pp. 8–10; B1 record `source/b1-primary-source-reconciliation-section-1-electronic-service-2026-12-28.md`.
- s 5B: Act 14 of 2021 s 10, GG 45824, printed pp. 32–38; B1 record `source/b1-primary-source-reconciliation-sections-5b-and-5c-2026-12-24.md`.
- s 17: Act 14 of 2021 s 22 (whole-section substitution), GG 45824, printed folio 56; Act 15 of 2023 s 19 (paragraph-only substitution of s 17(1)(d)), GG 50430, printed p. 22; B1 record `source/b1-primary-source-reconciliation-section-17-2026-12-29.md`.

Act 14/2021 s 28(1) makes the relevant commencement proclamation-dependent; the permitted source text does not establish the effective date of the cited Act 14 operations. Act 15/2023 s 35(2) does not establish commencement of its s 19 amendment. No effective interval is invented.

## 5. Separate unresolved matters

- The Electronic Communications Act's network definition and broadcasting-service classification remain opaque.
- The singular service-definition network phrase is not harmonised with the plural DVA-defined network.
- The provider's Chapter 3 licence/exemption qualification remains opaque; no external licensing test is imported.
- The actual s 5B(8) provider list, its operational availability and provider-side records are not populated from live sources.
- Independent qualified South African legal review and global source/effective-interval review remain open.

## 6. A5 acceptance evidence

- [x] All 34 literal hits classified across the Arrangement, s 1, s 5B and s 17.
- [x] Wholly OR mainly conveyance and all other DVA service conditions preserved.
- [x] Broadcasting exclusion and external network qualifications remain opaque.
- [x] Singular network wording kept distinct from the plural defined network.
- [x] Harassment repeated-contact route distinguished from electronic-communication object routes.
- [x] Provider, service, communication and employee identities remain distinct and joined only where the DVA requires.
- [x] Positive/negative model regressions and existing full Lean build evidence identified.
- [x] Exact-head documentation-synchronised full CI [53326305708](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53326305708) passed at head `eeb7d428961274ef43ef44f4476e03a057d00f12`, including DVA-only import boundary, whitespace/proof-hole checks, full Lean build and executable model inventory.

**Accounting:** U-360 closes the bounded A5 “electronic communications service” term. The accepted-term count would advance from **43/52 to 44/52**, and the remaining queue would decrease from **9/52 to 8/52**.
