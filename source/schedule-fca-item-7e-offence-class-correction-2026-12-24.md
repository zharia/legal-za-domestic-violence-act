# DVA Schedule — correction of Firearms Control Act Schedule 2 item 7(e)

**Date:** 24 December 2026
**DVA source unit:** `DVA:schedule:FCA:Sch2:item7(e):L2170` (parent row `DVA:schedule:group:FCA:L2170`).
**DVA amendment:** Act 14 of 2021, s 27 and Schedule, GG 45824, 28 January 2022, printed folio 66; effective 14 April 2023.
**Controlling context:** Firearms Control Act 60 of 2000, Schedule 2, item 7, headed “Any crime or offence—”, read with s 103(2).
**Primary-source references:**
- Act 14/2021 official Gazette: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Official consolidated Firearms Control Act source record: https://www.gov.za/documents/firearms-control-act
- Consolidated Schedule 2 text (updated to the DVA amendment): https://www1.saflii.org/za/legis/consol_act/fca2000192.pdf

## Defect identified

The prior Lean model misclassified DVA Schedule 2 item 7(e) as a protection-order ground. It used an `orderBasis` and `orderIssuedAgainstPerson` predicate and then added an identity link between the order subject and the person assessed. That was not the operation made by DVA Act 14/2021 s 27.

The amended Schedule 2 item 7(e) is a subparagraph beneath item 7's chapeau “Any crime or offence—”. It includes a crime or offence in terms of the Domestic Violence Act or the Protection from Harassment Act. The Schedule's heading states that these are crimes/offences giving rise to an unfitness enquiry by court under FCA s 103(2). The DVA amendment substitutes the earlier reference to s 18(1)(a) of the PHA with references to both the DVA and the PHA.

This must not be confused with FCA s 102(1)(a), which separately refers to a final DVA protection order. The existence of that separate order ground does not convert Schedule 2 item 7(e) into an order provision.

## Corrected Lean semantics

`DomesticViolence/Schedule.lean` now uses:
- `ScheduleFirearmsOffenceBasis`, with the two permitted source classes: DVA and PHA;
- `ScheduleFirearmsUnfitnessEnquiryFacts`, recording the DVA/PHA offence class, a crime/offence, the conviction, the convicted person, the enquiry subject and whether the offence is outside FCA s 103(1);
- `ScheduleFirearmsUnfitnessEnquiryGround`, requiring a crime/offence in the named class and identity continuity between the accused and enquiry subject.

The model no longer requires a protection order. It also reflects the s 103(2)(a) gateway: a court conviction and that the offence is not already contemplated in s 103(1). Item 7(e) does not import the express sentencing limitation in item 7(a)–(d), because its own wording contains no such limitation. The s 103(1) overlap is an explicit external-law input; this project does not formalise every s 103(1) category.

`DomesticViolence/Verification.lean` replaces the erroneous order regressions with:
- positive projection of the offence category, conviction and same-person link;
- rejection where no crime/offence is established or no conviction occurred;
- rejection where the offence is already contemplated by s 103(1);
- rejection where the convicted person and enquiry subject are different persons;
- exhaustive restriction to the DVA/PHA offence-source alternatives.

## Verification

The initial offence-class correction passed exact-head CI [run 51480728687](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480728687), code head `8d4fdd5418868d7aec5fc2db9be571960d897dcc`. The conviction and s 103(1) boundary is a subsequent semantic refinement and requires its own exact-head run; do not treat the earlier run as verification of that later refinement.

- Initial corrected model commit: `52523c73def58b5fdd88646b8b17329d4cca0a94`.
- Initial corrected regression commit: `6d34d6ca19169ec4514956742d1d100af44811a3`.
- Conviction and s 103(1) boundary refinement: model `48cf0e23e67e15b69e1d8a1462f947d18d9b310f`, projection repair `fb6ded03b17c718589e88933a0bc3adf5a16e49f`, regressions `3351c81af65c111e1545f89c9e79a61449f2678c`.
- Verified final code head: `3351c81af65c111e1545f89c9e79a61449f2678c`.
- Exact-head full CI: [run 51481440044](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51481440044) — **success**, including pinned toolchain, proof-hole scan, full aggregate build and executable model inventory.
- The prior order-based model and its tests are superseded.

## Remaining boundary

This correction closes the source-classification defect in the DVA Schedule interface. A complete audit of the external FCA s 103(2) enquiry process is outside scope except where necessary to understand the DVA amendment. The other Schedule limbs, B1/B2 legal-effect reconciliation, and independent South African legal review remain open.