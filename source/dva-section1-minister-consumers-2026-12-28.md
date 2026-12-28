# DVA section 1 “Minister” — remaining operative consumers — 28 December 2026

## Permitted source anchors

All five consumers below are provisions of Act 116 itself. The external statutory qualification named in s 18(2), and any notice, determination or regulation referred to by the DVA, remains opaque. No external Act, tariff amount, notice content, prosecution-policy instrument or regulation is formalised.

- **s 5B(9):** the Minister must, by notice in the Gazette, prescribe reasonable tariffs of compensation payable to electronic communications service providers for the three statutory purposes in paragraphs (a)–(c).
- **s 9(3)(b)(i):** the court may order forfeiture where, in its opinion, the value of the seized weapon is below the amount determined by the Minister in the Gazette from time to time.
- **s 18(2), as substituted by Act 14 of 2021 s 23(a):** the National Director of Public Prosecutions, in consultation with the Minister and after consultation with the Directors of Public Prosecutions, must determine prosecution policy and issue policy directives regarding offences arising from incidents of domestic violence. The NDPP qualification under the named external Act remains opaque.
- **s 19(1):** the Minister may make regulations regarding the listed subjects. Only the defined actor and discretionary conferral are represented here; no regulation or regulation content is modelled.
- **s 19A(2), inserted by Act 14 of 2021 s 26 and commenced on publication under s 28(2):** the Minister's submission duty, 12-month period, failure-and-reasons reporting deadline, later Parliament-determined reporting intervals and late-submission validity rule are represented. The criterion whether regulations are necessary or required remains an input; no regulation is modelled.

## Implementation

Added `DVAActOnly/MinisterConsumers.lean`, imported into `DomesticViolenceActCore.lean`.

### s 5B(9)

`DVASection5B9MinisterTariffNoticeQualifies` requires the DVA-defined Minister, same issuer identity, Gazette publication, DVA-defined electronic communications service provider qualification and reasonable tariffs for all three DVA-listed compensation purposes. No tariff amounts are supplied.

### s 9(3)(b)(i)

`DVASection9MinisterWeaponValueReferenceQualifies` requires the defined Minister, same determination issuer, Gazette determination, a qualifying DVA weapon, same seized-weapon identity and the court's opinion that its value is below the determined amount. The amount and notice content remain opaque.

### s 18(2)

`DVASection18MinisterConsultationQualifies` retains the opaque NDPP qualification, same defined Minister/consultee identity, consultation with the Directors of Public Prosecutions, determination of prosecution policy and issue of policy directives. It imports no National Prosecuting Authority Act content.

### s 19(1)

`DVASection19MinisterMayExerciseRegulationPower` represents only the discretionary power conferred on the defined Minister. It does not require exercise and does not model any regulation.

### s 19A(2)

`DVASection19A2ReportingCompliant` preserves the defined Minister identity; submission within 12 months when the Act's necessity/requirement condition applies; failure-and-reasons reporting before the end of the following month when submission is late or absent; and subsequent reporting only at intervals determined by Parliament. `DVASection19A2LateSubmissionValidityUnaffected` represents paragraph (c)'s rule that late submission and subsequent making do not affect validity.

## Regressions and verification

Added positive and negative examples for:
- s 5B(9): valid three-purpose reasonable tariff notice; wrong Minister issuer; one purpose not reasonable;
- s 9(3)(b)(i): valid Gazette determination and same seized weapon; mismatched seized weapon;
- s 18(2): complete consultation/output route; missing DPP consultation;
- s 19(1): defined Minister power; wrong exercising identity;
- s 19A(2): timely submission; late submission with required failure report and later determined-interval reports; missing failure report; paragraph (c) late-submission validity rule.

Code commits: `c1d8b1ab5ade7014d244521243d8d7f384f779b9`, `4d4b8710f02e46d0a8ac79622fd655ce9174611f`, `8a1b66a2004a1f929f6b4b7a6dedc8d3c16788e5`, `e93f6e702c6e934b322a4ffd2614cad84b56d6de`, `d94e4d3beebc033e1ad32629513190d8ea285cfd`.

Core integration CI [52215234558](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215234558) passed for the core code before the additional boundary examples. The first regression run [52215302692](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215302692) caught a substantive modelling error: the late-submission fixture was incorrectly asserted to satisfy full s 19A(2) compliance. The model now separates the 12-month submission duty from the additional failure-reporting duty. A late submission with a timely failure report satisfies the latter duty but not the former; it therefore does not satisfy full compliance. This avoids treating failure reporting as a cure for the original breach. The first corrected run [52215524823](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215524823) exposed a missing unfolding in the timely-submission regression; the predicate compiled, but the executable proof did not reduce the component duties. The regression now unfolds both. Exact-head full CI [52215733573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215733573) passed at code head `cd02732de34c00d1cb701198bc331eb9566942b3`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## A5 result

The section 1 defined Minister's identified DVA consumers in ss 2A(1), 5B(9), 9(3)(b)(i), 18(2), 19(1) and 19A(2) now have Act-only compositions in the core. This closes the Minister row's current DVA consumer set in the 3 April 2024 consolidated source snapshot, subject to independent source/version audit. It does not close A5 for the other 51 definitions or establish whole-Act completeness.
