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
- `ScheduleFirearmsUnfitnessEnquiryFacts`, recording that a crime/offence exists and identifying the accused and the person subject to the enquiry;
- `ScheduleFirearmsUnfitnessEnquiryGround`, requiring a crime/offence in the named class and identity continuity between the accused and enquiry subject.

The model no longer requires a protection order. It does not import the express sentencing limitation in item 7(a)–(d) into item 7(e), because item 7(e)'s own wording contains no such limitation. It models only the DVA-created interface, not the complete FCA s 103 process.

`DomesticViolence/Verification.lean` replaces the erroneous order regressions with:
- positive projection of the offence category and same-accused identity;
- rejection where no crime/offence is established;
- rejection where the offence accused and enquiry subject are different persons;
- exhaustive restriction to the DVA/PHA offence-source alternatives.

## Verification

Exact-head full CI is pending for the final corrected code and regression head. The prior order-based model and its tests are superseded and must not be cited as verified semantics.

- Corrected model commit: `52523c73def58b5fdd88646b8b17329d4cca0a94`.
- Corrected regression commit: `6d34d6ca19169ec4514956742d1d100af44811a3`.
- Comment correction commit: `8d4fdd5418868d7aec5fc2db9be571960d897dcc`.
- Verified code head: `8d4fdd5418868d7aec5fc2db9be571960d897dcc`.
- Exact-head full CI: [run 51480728687](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480728687) — **success**, including pinned toolchain, proof-hole scan, full aggregate build and executable model inventory.
- The run covers the corrected model, the replacement Verification regressions and the source-comment correction. The prior order-based model is superseded.

## Remaining boundary

This correction closes the source-classification defect in the DVA Schedule interface. A complete audit of the external FCA s 103(2) enquiry process is outside scope except where necessary to understand the DVA amendment. The other Schedule limbs, B1/B2 legal-effect reconciliation, and independent South African legal review remain open.