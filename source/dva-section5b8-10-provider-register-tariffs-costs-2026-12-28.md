# DVA section 5B(8)–(10) — provider register, tariffs and costs

**Date:** 28 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, section 5B(8)–(10), read with the DVA section 1 definitions of Minister and electronic communications service provider.

## Section 5B(8): provider register

The Director-General must compile and maintain a list of providers able to furnish the information in s 5B(1)(b). Each entry must carry the provider name, physical and postal addresses, electronic mail address, telephone and facsimile numbers, and names of responsible persons.

A provider must bring changes to those particulars to the Director-General's attention in the prescribed manner and without undue delay. The Director-General must make the list and subsequent amendments available to all courts in the prescribed manner and without undue delay.

Lean module: `DVAActOnly/Section5BProviderRegisterAndCosts.lean`.
- Register entries require a qualifying DVA service provider, capacity to provide s 5B(1)(b) information and all seven categories of particulars.
- Provider change notification preserves “prescribed manner” as an opaque fact and requires no undue delay.
- Director-General availability is to all courts, with prescribed manner and no undue delay.
- No prescribed form, regulation or external provider-register instrument is imported.

## Section 5B(9): tariff prescription

The Minister must, by notice in the Gazette, prescribe reasonable tariffs of compensation payable to providers for three categories:
1. information under s 5B(1)(b);
2. information under s 5B(7) to the respondent; and
3. removal or disabling access under s 5B(6)(a).

The module uses the DVA-defined Minister, requires Gazette publication and reasonable tariffs, and enumerates all three categories. Tariff amounts and Gazette notice contents are not modelled.

## Section 5B(10): cost liability and ability inquiry

The complainant is liable for the costs of the three activities above. The court may at any time hold an inquiry into the complainant's means and other circumstances the court considers relevant to determine ability to pay. At the conclusion of the inquiry, the court may make an order it deems fit, including an order directing the State, subject to s 15, to pay within available resources.

The model keeps the inquiry discretionary, requires means to be considered if held, and conditionally requires consideration of other circumstances identified by the court as relevant. A State-payment order is separately conditioned on the literal s 15 reference and available resources.

## Internal cross-reference confirmation

Section 5B(9)(b) and s 5B(10)(a) refer to information under s 5B(7); s 5B(9)(c) and s 5B(10)(a) refer to removal/disabling access under s 5B(6)(a). This internal drafting confirms the subject matter of subsections (6) and (7) and corroborates the separately recorded s 15(2)(d) cross-reference anomaly. No statutory cross-reference is corrected.

## Regression coverage

Positive and negative regressions cover complete/incomplete register particulars, provider change notification and undue delay, Director-General availability to all courts, the three tariff categories, Gazette notice, Minister qualification, complainant cost liability, means inquiry and State-payment resource conditions.

**Verification:** the standalone module and regressions passed exact-head full CI [run 52281871483](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52281871483); the core integration passed exact-head full CI [run 52281924997](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52281924997), including the executable model inventory.

## Section 5B(10)(c) payment-order refinement — 28 December 2026

The initial State-only predicate was replaced by `DVASection5BCostPaymentOrderFacts` and `DVASection5BCostPaymentOrderQualifies`. The general payment-order route now requires that the inquiry was held and concluded, that the court makes a payment order as it deems fit, and—only where the State is directed to pay—that the order is subject to s 15 and within available resources. A positive non-State payment-order example and negative regressions for an unconcluded inquiry and a State order outside available resources are included. Core projection theorems expose the inquiry-conclusion and State-payment conditions. The expanded module, provider-change and all-courts availability regressions, cost-inquiry regressions, general payment-order refinement and core projections passed exact-head full CI [run 52282599473](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52282599473), including the executable model inventory.
