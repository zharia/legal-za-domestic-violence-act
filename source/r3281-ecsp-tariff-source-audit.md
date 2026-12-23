# R.3281 — ECSP tariff source and currency audit

**Review date:** 19 December 2026  
**Instrument:** Government Notice R.3281, Government Gazette 48419, Regulation Gazette 11571, 14 April 2023.

## Primary source

Official Justice Gazette PDF:  
https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3281-DVAA-Tarrifs-ECSP.pdf

R.3281, dated 31 March 2023 and published 14 April 2023, prescribes three compensation events under section 5B(9):

| Event | Statutory anchor | Tariff |
|---|---|---:|
| Furnishing information to court | s 5B(1)(b) | R150 |
| Furnishing information to respondent | s 5B(7) | R150 |
| Removing or disabling access | s 5B(6)(a) | R150 |

All three tariffs expressly include VAT. The tariff schedule is represented individually in DomesticViolence/Instruments.lean.

## Cost allocation is distinct from the tariff

Under s 5B(10)(a), the complainant is initially liable for the specified costs. Under s 5B(10)(b)–(d), the court may inquire into the complainant's means and other circumstances, may order State payment subject to s 15 and available resources, and may direct who must refund costs paid by the State. The tariff amount itself does not establish that the State pays or that the respondent automatically reimburses it.

The new Lean model distinguishes the three tariff events, VAT, effective date and initial payer, and separately models the court's inquiry/state-payment/refund-direction sequence.

## Currency search

The official Justice 2023 notices index lists R.3281 as the DVA ECSP tariff instrument. The official Justice/Government notices index and targeted searches through 19 December 2026 located no later DVA tariff amendment or replacement. This is a bounded indexed-source search, not proof that no unpublished or unindexed instrument exists.

Source index: https://www.justice.gov.za/legislation/notices/notice2023.html

## Closure status

The instrument's three events, amounts, VAT treatment, publication/effective date and statutory payer/refund framework are now formally represented and source-linked. C9's instrument/model increment is complete. Recheck tariff currency during future Gazette audits; independent legal review and exhaustive scenario coverage remain part of the global release gate.


## Section 1 Minister issuer-definition link — 23 December 2026

The s 5B(9) actor use is connected to the section 1 definition through `Section5BMinisterialTariffDefinitionLink` in `DomesticViolence/Instruments.lean`. The link requires `MinisterQualification` / `IsDvaMinister`, the same identity for the represented Minister and notice issuer, the ministerial portfolio effective on the notice date, Gazette publication, an explicit reasonable-tariff assessment and the R.3281 three-event schedule. Reasonableness is not inferred merely from the R150 amount or publication.

Positive and negative regressions cover the qualified Minister, unqualified office-holder and identity mismatch. Exact-head Lean CI passed in [run 51329010095](https://github.com/zharia/legal-za-domestic-violence-act) for code head `37e6dbba206b778e022883c98a75bb264b716258`. Identity values are model correlation tokens, not real-world authentication.
