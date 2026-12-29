# Section 7(4A)(a)–(e) model review and bounded regression evidence — 29 December 2026

**Status:** paragraphs (a)–(d) received an additional positive/negative regression tranche; paragraph (e) had existing certification/address-protection tests. This is not AR-052 or Stage 1 acceptance.

## Source hierarchy and scope

The permitted primary-source reconciliation records paragraphs (a)–(e) as sibling paragraphs of inserted s 7(4A), but as a connected sequence rather than unrelated options:

- (a) discretionary appearance-order gateway, dependent on evidence adduced at a s 6 hearing and the court's probability satisfaction under the opaque PTSAA s 33(1) reference;
- (b) conditional warrant route following failure to appear at the exact place/date/time specified under (a), on prosecutor request and decision by a magistrate of the relevant court;
- (c) mandatory prosecutor report-obtaining duty;
- (d) contextual application of the opaque PTSAA s 35 interface after appearance under (a), using the report obtained under (c);
- (e) evidential production of the same s 6 hearing record, subject to s 7(5) and any direction issued under (a).

No PTSAA rule is imported or formalised. The external references remain opaque DVA interfaces.

## Active model and new regression evidence

Module: `DVAActOnly.Section7SubstanceAbuseEnquiry`.

Added typed fixtures and positive/negative examples for paragraphs (a)–(d):

| Paragraph | Positive route | Negative boundary |
|---|---|---|
| (a) | Qualifying s 6 hearing evidence, probability satisfaction, DVA-qualified hearing and specified district magistrates' court, jurisdiction, place/date/time, s 35 enquiry purpose and appearance order. | Rejects an appearance order without evidence adduced at the s 6 hearing. |
| (b) | Respondent fails to appear at the same ordered place/date/time; relevant-court magistrate and prosecutor request; opaque s 33(3) reference and apprehension/production direction. | Rejects failure at a different place. |
| (c) | Prosecutor attached to the relevant court obtains the report under opaque s 33(4). | Rejects an absent report. |
| (d) | Respondent appears pursuant to (a); the same respondent, order, court and hearing identity are carried through; the report identity is preserved and the opaque s 35 contextual application/deeming propositions are represented. | Rejects substitution of a different report identity. |

Paragraph (e)'s certification alternatives, same-hearing-record binding, s 7(5) protections, child-specific address protection and paragraph (a) direction interface were already represented with positive/negative tests in the existing module and clerk-consumer module.

Exact-head full CI [52618048198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52618048198) passed at code head `ecdd5eae4903da8f4c249b638e9dd7a29c25dfa1`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Remaining AR-052 work

1. Complete per-nested-unit source/version/semantic comparison for `DVA:s-7:L1522:4A` and `DVA:s-7:L1523:a` through `DVA:s-7:L1547:e`.
2. Complete positive, negative and boundary coverage for every operative condition, actor, trigger, discretion, consequence and identity join; current tranche is representative, not exhaustive.
3. Reverse-trace each active declaration and projection to its exact nested source-unit ID and version operation.
4. Independently review the statutory construction and confirm that no PTSAA substantive content has leaked into the DVA model.

The paragraph (e) dependency on s 7(5) and the paragraph (a) direction remains explicit. The s 7(5)(c) child-address prohibition is not merged into the s 7(5)(a)–(b) rules. No AR-052 closure is claimed.
