# Regulations 21–22 — provider-list governance and State tariff refund

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), printed p. 279, regulations 21–22.  
**Act interface:** Domestic Violence Amendment Act 14 of 2021, s 10 (inserted DVA s 5B), effective 14 April 2023 under Proclamation R.117.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.  
**Exact-head verification:** code head `7af61400a28f643aec2d0caf3d41c69557229291`; full CI [51584964736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51584964736) passed.

## Regulation 21 — provider particulars and list distribution

The enacted requirements are separated into the following operations:

1. Under reg 21(1), when provider particulars change, the electronic communications service provider must bring the change to the attention of the Director-General: Communication and Digital Technologies **in writing**.
2. Under reg 21(2)(a), the list referred to in DVA s 5B(8), including subsequent amendments, must be made available on the internal website of the Department of Communication and Digital Technologies.
3. Under reg 21(2)(b), the Communications and Digital Technologies DG must email or hand-deliver the list to the Director-General: Justice and Constitutional Development.

The joined model is not limited to three Boolean assertions. `Regulation21ProviderListJoin` composes the regulation predicate with the existing Act-level `Section5BProviderListFacts`/`Section5BProviderListCompliant` model. This preserves the s 5B(8) list content and lifecycle requirements: compilation and maintenance; provider name and physical/postal addresses; email address; telephone and facsimile numbers; responsible persons; provider notification of changes without undue delay; and availability of the list to all courts without undue delay.

The identity link now distinguishes the two Director-General offices. It binds the change notice to the same provider and changed particulars, the website list and Justice-delivered list to the same list/version, and subsequent amendments to the published list. The Communications DG is linked to the recipient of the provider's change notice; the Justice DG recipient is linked to the actual delivery destination. **The two DG identities are not equated.** An explicit positive regression accepts distinct office identities; negative regressions reject substituted provider/change-notice and Justice-DG destination identities, and omission of the Act's all-courts availability condition.

The source text does not require the two DGs to be the same person. The model therefore avoids that false identity constraint. The model also does not claim that an actual departmental website, current provider list or operational transmission has been inspected; it formalises the normative duties and evidence inputs.

## Regulation 22 — State tariff refund order

Regulation 22 requires an order under DVA s 5B(10)(d) to correspond substantially with Form 28. The detailed join now represents:

- the Form 28 correspondence and court/date fields;
- the date on which the State was ordered to pay, the prior State payment order, and evidence that the State actually paid the provider costs;
- continuity of case reference, application, payment and prior payment-order identities;
- the electronic communications service provider identity associated with the payment;
- the amount paid and the amount ordered to be refunded, represented in integer cents rather than floating-point currency; and
- the recipient branch selected on Form 28: complainant, person acting on behalf of complainant, respondent, or no refund to the State.

For the three refund branches, the recipient identity must match the corresponding person in the matter and the refund amount must match the State-paid costs represented in the record. The no-refund branch requires a zero refund amount. The Form 28 alternatives are not collapsed into a generic eligible-recipient Boolean.

Regressions cover a valid complainant refund, representative refund, respondent refund and no-refund order. Negative regressions reject an incorrect amount, substituted recipient, unpaid State costs and a refund order linked to a different prior State payment order.

The model preserves the distinction between the Act's discretion to decide who must refund and the prescribed Form 28 record of the selected outcome. It does not decide any disputed legal question about recovery where the State has not actually paid the provider; the current model treats actual State payment as a precondition to the s 5B(10)(d) refund-order path, consistent with the statutory phrase “costs so paid by the State” and Form 28's description.

## Verification history

- Code head `59f332efee4016b1e7797971835a32d581f9b8de` had an intermediate CI failure in run 51584588186 because a positive regression referenced a non-existent helper theorem. The build completed; the executable inventory caught the unresolved identifier.
- The regression was corrected to prove the positive branch directly. The Regulation 21 join was then strengthened to consume the Act s 5B(8) predicate.
- Exact-head full CI [51584964736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51584964736) passed on `7af61400a28f643aec2d0caf3d41c69557229291`, including Lean build, proof-hole checks and executable model inventory.

## Remaining limitations

- The Act s 5B(8) model remains an abstract evidence predicate; this work does not establish that a real provider list is complete or currently available to every court.
- The departmental internal website/list and DG-to-DG distribution are represented as facts/events, not verified operational infrastructure.
- The Form 28 model captures the listed fields and decision alternatives but is not yet a complete executable PDF/form schema or a proof of the underlying payment evidence.
- The broader source-unit reconciliation for Regulations 1–37, all form field semantics, the remaining Reg 23–31 service joins and whole-Act A/B closure remain open.

## Next task

Continue in source order with Regulation 23 final-order and service semantics, including the Form 29/Form 30 route distinction and the Regulation 32 service/return/ICMS joins. Then continue Regulations 24–31. Do not mark Regulations 21–22 or the Regulations 1–37 audit complete merely because this bounded increment passes CI.


## Source-provenance follow-up — 25 December 2026

The existing Regulation 21 and Regulation 22 semantic joins remain the accepted model baseline. The next evidence increment should distinguish those legal-duty predicates from proof of the external events:

- **Regulation 21:** source document and list-version identity; published-list artifact; dated website capture/snapshot; provider-change notice and its source where a change is represented; Director-General distribution record, including the actual email artifact or hand-delivery acknowledgement and recipient identity. Preserve the distinction between the Director-General responsible for the list and the Director-General receiving the distributed list; do not force those offices to be the same person.
- **Regulation 22:** Form 28 order source and court-file copy; underlying State-payment evidence; amount and recipient identity; subsequent refund payment/receipt evidence where available. A refund order is not proof of payment, and a modelled State-paid amount is not a bank/ledger record.

No statutory timing threshold should be invented for publication, distribution or payment beyond what the source instrument actually prescribes. Source-origin, authenticity, identity continuity and actual performance remain separate propositions.


## Formal source-evidence model — 26 December 2026

The first source-evidence implementation is in `DomesticViolence/RegulationSemantics.lean`:

### Regulation 21

`Regulation21ProviderListSourceEvidenceLinked` now consumes the existing `Regulation21ProviderListJoin`. It binds list identity/version to the join, records the internal website publication snapshot and repository capture, and separately records the distribution artifact, list version, sending Communications DG, receiving Justice DG and distribution mode. Where provider particulars changed, the written change notice, provider and changed-particulars identity must be present and source-origin/authenticity assessed. Where no particulars changed, the notice is explicitly absent. It does not conflate internal publication with distribution to the Justice DG.

Verification fixtures cover changed particulars, absent required notice, no-change/notice-absent, wrong list version, wrong publisher, wrong recipient and wrong distribution mode.

### Regulation 22

`Regulation22RefundSourceEvidenceLinked` binds the Form 28 order and underlying State-payment document/artifact to the existing `Regulation22RefundOrderJoin`, including case, application, payment identity/order, provider and amount. A subsequent refund payment is optional evidence. If supplied, its ledger artifact, transaction, amount and recipient must agree with the order. A Form 28 order with no subsequent payment record remains representable; the model does not infer payment from the order.

Verification fixtures cover wrong State-payment order, application, amount, refund recipient, refund-payment amount and ledger artifact, plus the no-refund-to-State case and the unpaid-order case.

The source predicates and initial fixtures are implemented; exact-head executable inventory remains pending for code head `1caef4276d7fd221c9267902a83ef0228d6c94b3` / run [51857096614](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51857096614). Do not mark this increment accepted until that run passes.


## Operational source-provenance extension — 26 December 2026

The semantic duties above are now being extended to the records that evidence actual publication, distribution and payment. This is an evidence layer; it does not alter the statutory duties or infer external performance from a boolean.

### Regulation 21 — provider list

The existing Act-linked Regulation21ProviderListJoin remains the authoritative semantic/identity join. The source evidence is attached to that existing join rather than introducing a parallel list lifecycle. It now distinguishes:

- the list document and artifact, published list/version and website capture/repository record;
- the same list/version delivered to the Justice DG;
- the Communications DG as distribution sender and the Justice DG as recipient;
- the actual distribution channel: email artifact or hand-delivery acknowledgement;
- provider-change notice, changed-particulars identity, provider identity and the Communications DG recipient, only when particulars changed;
- the published amendment identity and evidence that the list content matches the Act-level s 5B(8) provider-list particulars.

The source predicate preserves the two DG offices as distinct roles. The no-change route contains no fabricated change notice. The hand-delivery and email routes are distinct source alternatives.

### Regulation 22 — Form 28 and payment

The existing Regulation22RefundSourceEvidence continues to capture Form 28, the prior State payment, ledger records and optional actual refund payment/receipt. An additional Regulation22RefundOrderSourceEvidence join binds the Form 28 document/artifact/court-record copies, the State payment order document/artifact, the actual State payment document/artifact/transaction, case and application references, provider identity, cents-denominated amounts, refund decision and recipient.

A refund order is not proof that the refund has already been paid. Actual refund-payment evidence is optional; when present it must match the ordered amount and recipient. The no-refund-to-State branch explicitly prohibits a fabricated refund-payment transaction.

Current exact-head CI for the source/fixture refinements is pending in runs 51864175572, 51864203207, 51864249120, 51864297769 and 51864326924. Earlier build/inventory failures exposed duplicate parallel Regulation 21 source declarations; these have been removed in favour of extending the existing Act-linked source model.
