# Section 5B(11)(c) — Regulation 20 service and variation event continuity audit

**Date:** 25 December 2026  
**Act provisions:** DVA ss 5B(6)(a), 5B(6)(b)–(d), 5B(11)(c), 17(3).  
**Delegated instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, Regulation Gazette 11572, 14 April 2023, regs 20 and 32.  
**Primary source:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Related implementation:** `DomesticViolence/ElectronicCommunications.lean`, `DomesticViolence/RegulationSemantics.lean`.  
**Related source note:** `source/regulation-20-removal-challenge-evidence-2026-12-24.md`.

## Existing accepted structures

The Act-side s 5B(11)(c) model now contains:
- a first-class s 5B(6)(a) issuance event binding order, communication, removal-term, hosting/disclosure-provider and recipient identities;
- a distinct s 5B(6)(d) variation event binding the original-order parent, variation instrument identity, original removal-term identity and operative variation-term identity; and
- an event-linked s 17(3) assessment requiring the assessment to consume the operative order and term identities.

The Regulation 20 model separately contains:
- a Form 23 / Regulation 32 service join binding the removal-order identity, provider, court-identified clerk, actual person served, service event, return, capture and electronic proof; it requires actual electronic service, immediacy and no later than one hour after the order;
- a Form 24 challenge filing join binding case, provider, original removal order and challenge identity, with a fourteen-day-after-service limit and filing by hand or electronically; and
- a Form 27 / Regulation 32 variation-order service join binding the original order, challenge, variation order, provider, case, clerk, return and electronic proof.

These are distinct, useful models. The Act-side order/term event and the Regulation 20 service/filing events must not be collapsed into one generic Boolean.

## Gap identified

The two model families are not yet joined into one event-continuous subsection 5B(11)(c) route.

In particular:
1. The Act issuance event's order, communication and provider identities are not yet directly equated to the Regulation 20 Form 23 service join's order and provider identities.
2. The Form 24 challenge filing has order/provider/case/challenge continuity and a fourteen-day bound, but its identity link does not yet point to the exact Form 23 service-event identity from which the fourteen-day period runs.
3. The Form 27 service join retains the challenge and variation instrument identities, but is not yet joined to the Act-side typed variation event's original/operative removal-term identities.
4. The s 17(3) offence projection therefore has a strong Act-side event/term route and a separately strong Regulation 20 service route, but not yet a single composite proof that the offence assessment concerns the same issued, served, challenged/varied order and operative terms.

## Next implementation contract

Add a composite cross-module link in `RegulationSemantics.lean` that consumes the existing typed records rather than duplicating their predicates. It should:
- require the Act issuance event to be exactly the event referenced by the Regulation 20 Form 23 service join;
- bind the same order and provider across Form 23, Form 24 and Form 27;
- carry the Form 23 service-event identity into the Form 24 fourteen-day calculation, without inventing a calendar rule beyond the enacted/regulatory clock;
- on the variation route, bind the same challenge identity and original order to the Form 27 variation instrument, and bind its operative term identity to the Act-side s 17(3) assessment;
- preserve the original-order route as a distinct route with no variation record; and
- keep successful service and recorded non-service mutually distinct.

Positive and negative regressions should cover wrong order, wrong communication, wrong provider, substituted service event, substituted challenge, wrong variation instrument, wrong original parent, wrong operative terms, missing Form 27 service, and the original-order route boundary.

## Verification status

The first exact-head CI, [51839335377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51839335377), failed during executable model inventory because the positive variation proof omitted unfolding of `Section5BRemovalOrderVariationEventLinked`. The correction was propagated across the variation regressions. **Accepted:** exact-head full CI [51839615210](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51839615210) passed for code head `41ec0ee0c8d368acbaf9efc708a50b7f1db3e3b2`, including the full Lean build and executable model inventory. The composite cross-module link described above remains an audit target, not an implemented or accepted feature.

## Evidentiary boundary

A typed service/return/proof identity join does not independently establish the truth of the underlying record, authenticity of the order, authority of the clerk, or that the provider in fact removed or disabled access. Those remain documentary, operational and evidentiary questions. Do not infer service from issuance, and do not infer the truth of a service return from its successful formal identity join.


## Cross-module implementation — 25 December 2026

Implemented the composite link in `DomesticViolence/RegulationSemantics.lean` as `Section5BRemovalOrderRegulation20LifecycleLink` / `Section5BRemovalOrderRegulation20LifecycleLinked`. It consumes the existing Act-side issuance/command event and the existing Regulation 20 Form 23, Form 24 and Form 27 joins.

The composite now requires:
- exact Act issuance-event continuity into the command event;
- Form 23's order identity, communication identity and hosting/disclosing provider to match the Act issuance event;
- the actual person served to match the order's provider recipient;
- the Form 23 service-event identity to match the service-event identity recorded by Form 24 as the source of the fourteen-day challenge clock;
- Form 24's case, original order and provider to match Form 23 and the Act event; and
- on a variation route, the same Form 24 challenge, original order, Form 27 variation instrument, provider, communication and operative removal-term identity to match the Act-side variation event and s 17(3) assessment.

The original-order branch remains distinct. The no-challenge branch requires no Form 27 variation and no recorded provider challenge; a challenged-but-unvaried original-order route may retain Form 24 without inventing a Form 27 event. The composite has its own s 17(3) offence projection, so the stricter event-continuous route is explicit rather than silently changing the earlier Act-only projection.

Positive and negative executable examples have been added in `DomesticViolence/Verification.lean` for the variation lifecycle, substituted Form 23 service event and mismatched communication identity; the Form 27 operative-term mismatch is also rejected. Exact-head CI [51840697489](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51840697489) failed during Verification compilation because the newly required communication-identity fields had not yet been added to the base Form 23 and Form 27 fixtures. The RegulationSemantics and ElectronicCommunications modules built successfully. Those two fixtures were corrected in commit `bf20b8322cd467cdea5e68bc119b90901797b568`. **Accepted core join:** exact-head full CI [51840975661](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51840975661) passed for that corrected head, including whitespace, proof-hole, Lake, Lean build and executable model inventory.

Further regressions were added for the original-order/no-challenge route, omission of a Form 24 record when the provider challenge exists, and substitution of the communication identity in Form 27. The first run [51841201875](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841201875) failed in the original-order proof because the simp set omitted inherited Regulation 32 service-fixture unfoldings. Corrected in `02d9a13c563aec3635d0392ae488ce5719dd985a`. **Accepted:** exact-head full CI [51841431638](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841431638) passed for that corrected head, including whitespace, proof-hole, Lake, Lean build and executable inventory.


## Provider challenge / good-cause continuity

The Act-side typed variation event also now carries `Section5BRemovalChallengeProviderIdentityLink`. The variation route requires an actual provider application, the original-order service/provider identity, the fourteen-day and prescribed-affidavit conditions, court consideration, a court-determined good-cause finding and provider notification of the outcome. The provider applicant must remain the same provider that received the original order. Regressions include a late application and absence of a good-cause finding. This remains distinct from the Regulation 20/Form 24/Form 27 cross-module record join described above; both layers must hold.


## Form 23 original-term continuity

Form 23's prescribed field inventory distinguishes communication/link identification from the removal/disable-access instruction and required action/compliance time. The Regulation 20 Form 23 identity link now carries a distinct `removalTermsIdentityInOrder`; the composite requires it to equal the Act issuance event's original `removalTermsIdentity`. A negative regression rejects a Form 23 record whose instruction-term identity differs even when order, communication and provider identities match. The Form 27 variation route separately binds its operative-removal-terms identity to the Act variation.

**Accepted:** the Form 23 term-identity refinement passed exact-head full CI [51841783359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51841783359) for code head `38aa984a68e7cffc2530a03fe4bc15b63fada6fe`, including whitespace validation, proof-hole checks, Lake resolution, full Lean build and executable model inventory.


## Form 23/Form 27 source-copy continuity — 25 December 2026

The Regulation 20 identity links have been extended beyond instrument/order IDs. Form 23 now binds its order artifact, communication identity and removal-term identity across the order, service return and captured court record. Form 27 binds its variation artifact, communication identity and operative-removal-term identity across the variation instrument, service return and capture. Negative regressions reject substituted Form 23 terms/artifact and Form 27 operative terms/artifact in capture. Exact-head full CI [51848656534](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51848656534) passed for `965ea3f066253bb3b0b670c77be68a4f7625d181`.

This is documentary identity continuity, not authentication or proof that the court issued the instrument. U-028 remains open for authoritative calendar-source provenance and the wider proportionate source/form/provider-list/service/costs scenario audit.


## Integrated verification update — 25 December 2026

The Form 23/Form 27 instrument-copy extension and the court-day calendar source-provenance extension are now jointly verified by exact-head CI [51851318774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851318774), commit `0305e0c4b25c62791d70e0ea10dc5078adc0de66`. The full Lean build and executable model inventory passed. Form 23 and Form 27 source/content copies remain linked through return and capture; calendar validity requires source-linked weekday, public-holiday and court-closure records. Actual source-document reconciliation remains open.
