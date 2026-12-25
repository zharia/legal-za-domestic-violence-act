# Section 17(1)(a) — typed section 7 order term and breach-event link

**Date:** 25 December 2026  
**Sources:** DVA s 17(1)(a), substituted by Domestic Violence Amendment Act 14 of 2021, s 22, GG 45824, printed folio 56; DVA s 7, as amended by Act 14 of 2021, s 13, GG 45824, printed folios 44–48. Commencement: 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Existing collations: `source/section-17-exact-gazette-collation.md` and `source/section-7-exact-gazette-collation.md`.

## Gap addressed

The earlier s 17(1)(a) link correlated order and term numbers and respondent identity, but represented the underlying order only through `Section7ProhibitionFacts`. That was too narrow for the enacted wording, which covers a prohibition, condition, obligation or order imposed under s 7. The alleged breach itself was also represented by a Boolean rather than a separately identified event record.

## Formalisation

`Offences.lean` now defines:
- `Section7OrderTermProvision`: the relevant s 7 term-producing provision classes — subsection (1) prohibitions; subsection (2) additional conditions/recommendation; subsection (3) housing-payment obligations; subsection (4) emergency monetary relief; subsection (4A) substance-abuse appearance orders; subsection (5) address-protection/safety directions; subsection (6) child-contact provisions; and subsection (7)(b) limited-period provisions;
- `Section7OrderTermRecord`: the actual order identity, term identity, respondent identity, statutory provision class and inclusion in the issued order;
- `Section7OrderBreachEvent`: a separately identified event, with the order, term, respondent and conduct-to-term contravention finding; and
- `Section17Section7OrderBreachLink`: correlation between the charged event, issued order, included term and actual breach record.

Section 7(7)(a) is deliberately not listed as a term source: it is a no-refusal rule, not an order term. The limited-period mechanism in s 7(7)(b) is included.

## Acceptance predicate

The s 17(1)(a) offence link requires:
1. the s 17(1)(a) offence route;
2. an issued protection order;
3. a term included in that issued order;
4. the term's order identity to match the issued order;
5. the alleged breach-event identity to match the event record;
6. the event's order and term identities to match the included term;
7. the event respondent to match the term respondent; and
8. the offence contravention proposition to match the event's actual conduct-to-term finding.

The model no longer requires every s 17(1)(a) matter to be represented as a section 7(1) prohibition. A positive regression uses a subsection (2) additional-condition/recommendation term.

## Important boundary

This link formalises the minimum event and identity structure for the offence route. It does not decide whether the underlying protection order or each term was lawfully imposed; the relevant section 7 gateways remain separately modelled and require legal interpretation where appropriate. The offence link does not silently import the shared-residence best-interests qualification as a universal offence element. Nor does it determine common-law fault, evidential admissibility, proof standards, defences or sentencing.

## Regression coverage

Positive:
- issued order, included s 7(1) prohibition, same order/term/respondent and identified actual breach event;
- a s 7(2) additional-condition/recommendation term is accepted as a distinct statutory term class.

Negative:
- no issued order;
- mismatch in charged event identity;
- mismatch in order identity;
- mismatch in term identity;
- mismatch in respondent identity;
- term not included in issued order; and
- mismatch between the offence contravention proposition and the actual event finding;
- wrong s 17(1) offence constructor.

## Verification

Exact-head full CI pending.