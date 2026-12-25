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
