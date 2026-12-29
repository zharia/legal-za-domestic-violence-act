# DVA section 5B host/disclosure consumer links

**Date:** 29 December 2026  
**Primary DVA units:** s 5B(1)(b)(v), s 5B(3)(b)(ii)(cc), read with s 5B(12).  
**Source text:** `source/domestic-violence-act-116-of-1998.md`, s 5B; targeted Gazette collation `source/section-5a-5c-gazette-page-image-collation.md`.  
**Version/effective interval:** ss 5B and 5C were inserted by Act 14 of 2021 s 10. Act 14/2021 s 28(1) makes commencement proclamation-dependent; under the binding permitted-source mandate the proclamation is excluded. The effective interval remains unresolved.

## 1. Statutory distinctions

- **s 5B(1)(b)(v):** the provider direction may request any information available to the directed provider that may assist the court to identify the electronic communications service provider whose service was used to host, or was/is used to disclose, the communication in question. This is an identification clue about a candidate host/disclosure provider. The candidate is not necessarily the provider served with the direction.
- **s 5B(3)(b)(ii)(cc):** the provider served with the direction may apply to cancel it on the ground that *its own service* was not used to host **or** was/is not used to disclose the communication in question. The statutory ground is disjunctive. The provider's assertion in its application affidavit is not itself a judicial finding.
- **s 5B(12):** “host” means storing an electronic communication on an electronic communications network used to provide an electronic communications service, where it can be viewed, copied or downloaded. This is the DVA's own definition; no external network definition is imported.

## 2. s 5B(1)(b)(v) typed particulars

Added `DVAActOnly.Section5BHostDisclosureConsumers` and integrated it into `DomesticViolenceActCore`.

`DVASection5BTypedHostingOrDisclosureProviderClue` carries:
- the statutory use class (host, currently disclose, previously disclose);
- the information item;
- the same communication identity;
- the candidate provider's DVA provider/service facts; and
- optional typed host facts for the host route.

`DVASection5BHostDisclosureParticularsLinked` requires the typed clue list to correspond in order and content to the original s 5B(1)(b)(v) information items. Every clue is bound to the communication in the direction gateway. A host clue must satisfy the DVA s 5B(12) definition against the candidate provider/service, including qualifying DVA network and at least one view/copy/download capability. A disclosure clue must identify the service recorded for the same communication. The candidate provider is deliberately not equated with the provider served with the direction.

## 3. s 5B(3)(b)(ii)(cc) typed cancellation ground

`DVASection5BProviderServiceUseStatusFacts` and `DVASection5BProviderServiceUseStatusLinked` compose the existing cancellation-application predicate with:
- the same DVA-qualified direction gateway and communication;
- the same provider served with the direction and making the application;
- a positive affidavit identity, provider identity and communication identity;
- typed host facts for positive host use, evaluated under s 5B(12);
- typed disclosure facts for positive disclosure use, bound to the same communication and the applicant provider's own service; and
- explicit affidavit assertions where the provider says its service was not used to host or disclose.

The typed host/disclosure statuses must agree with the pre-existing application fields. The other two cancellation grounds (not providing a service to complainant/respondent, and requested information unavailable in records) are held false in this bounded (cc) wrapper so that it does not silently accept a cancellation under a different paragraph. The wrapper preserves the statutory disjunction: no-host **or** no-disclosure is sufficient; both use routes being established is rejected. A non-use assertion is modelled as the applicant provider's ground, not as a court finding or independently authenticated truth.

## 4. Regression coverage

- s 5B(1)(b)(v): positive typed host clue; positive current-disclosure clue; negative mismatched communication identity.
- s 5B(3)(b)(ii)(cc): positive no-host / disclosure-used branch; positive host-used / no-disclosure branch; positive both-non-use branch; negative where both host and disclosure use are established.
- The shared s 5B(12) host predicate already has separate provider/service identity and accessibility regressions in `DVAActOnly.Section5BRemovalOrderLink`.

**Acceptance:** exact-head full CI [52580603178](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52580603178) passed at code head `e58bbae130a2c878d98d61b06efde30a9238b8fb`, including the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## 5. Remaining boundary

This accepts the two bounded typed consumer links only. It does not close the full 63-unit s 5B source/version and semantic audit, the remaining s 5B nested units, the complete AR-031/AR-032 row review, reverse traceability, A1 currency, Stage 1 or independent legal review.


## 6. Directed-particulars composition audit — 29 December 2026

A follow-on integration audit found that the typed host/disclosure consumer was checked in its own facts structure, while the six-category directed-particulars record separately carried the textual s 5B(1)(b)(v) clue list. The earlier link established internal text-to-typed correspondence, but did not itself require that this was the exact clue list in the qualifying directed-particulars record, nor that both structures used the same direction gateway. The two independently valid structures could therefore describe different s 5B(1)(b)(v) records.

Added `DVAActOnly.Section5BParticularsHostDisclosureComposition` and imported it into `DomesticViolenceActCore`. The composed predicate requires:
- a qualifying six-category directed-particulars record;
- a qualifying typed host/disclosure consumer;
- equality of the direction gateway; and
- exact ordered equality between the textual clue sequence in the consumer and the s 5B(1)(b)(v) clue sequence in the particulars record.

The composition exposes the shared-gateway and exact-clue-list obligations as theorems, and projects the communication identity for every typed clue from the particulars' own direction. This is a bounded source-to-model integration refinement; it does not close the wider s 5B semantic audit.

**Code:** composition module commit `695e8008878058a69b4026becf0f380c77c94874`; core integration commit `427a4032cb395afbe86a8f1d05facaf3c5bd538b`.

**Verification:** exact-head workflow [52597075275](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52597075275) was in progress at the time of this entry. Do not accept this increment until the exact-head run passes the full build and executable model inventory. Additional negative regressions for detached clue lists and mismatched gateways remain a required follow-up if the executable inventory does not already exercise those cases.


## 7. Detached-record negative regressions and exact-head acceptance — 29 December 2026

Added explicit negative theorems proving that the composed s 5B(1)(b)(v) predicate cannot hold when (a) the typed host/disclosure consumer uses a different direction gateway, or (b) its textual clue sequence differs from the actual directed-particulars clue sequence. These are logical rejection theorems over arbitrary facts, not merely one negative fixture. They supplement the positive composition projections recorded above.

**Code:** negative-theorem commit `6f3572683e33646b0eff5abf7ee91e8fa1ae662e`.

**Verification:** exact-head full CI [52597343752](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52597343752) completed successfully. The DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build, executable model inventory and job cleanup all passed. This accepts the bounded composition increment only; it does not close the s 5B semantic/source-version audit, reverse traceability, Stage 1 or independent legal review.
