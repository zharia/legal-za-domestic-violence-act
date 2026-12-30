# Section 7(1)(d) — specified-part/shared-residence identity binding

**Date:** 30 December 2026  
**Checklist:** AR-050; current-Act nested unit `DVA:s-7:L1482:d`  
**Source:** Act 116 of 1998, s 7(1)(d), as substituted by Act 14 of 2021 s 13(a). See `source/section-7-exact-gazette-collation.md`, subsection 2.1.  
**Status:** code increment committed; exact-head CI pending.

## Statutory proposition

Section 7(1)(d) permits a protection-order term prohibiting entry into a specified part of **such a shared residence**. The demonstrative phrase links paragraph (d) to the shared residence described in paragraph (c), namely a residence shared by the complainant and respondent. It is not enough to assert independently that some specified part belongs to some shared residence; the specified part must belong to the very shared residence identified for the order.

## Model correction

In `DVAActOnly/Section7ProhibitionRoutes.lean`, `DVASection7_1DSpecifiedPartProhibitionFacts` already carried `sharedResidenceIdentity`, but the compliance predicate did not consume that identity. The predicate previously relied on a free-standing `specifiedPartBelongsToSharedResidence` proposition, which could be true of a different residence.

The model now carries `specifiedPartParentResidenceIdentity` and requires it to equal `sharedResidenceIdentity`, in addition to requiring that the residence is shared by the complainant and respondent and that the specified part belongs to it. The projection theorem exposes the same-residence equality.

## Regression coverage

- Existing positive case: specified part belongs to the identified shared residence (identity 20).
- Existing negative case: the specified part does not belong to the shared residence.
- New negative case: the part is asserted to belong to a different shared residence (parent identity 22 rather than the order's shared residence identity 20).

This is a bounded correction to the same-residence referent in s 7(1)(d). It does not import the paragraph (c) best-interests proviso into paragraph (d), and it does not close the remaining AR-050 route-by-route semantic/source/traceability review.

**Code head:** `96c86fa5f7f7ef16034fd86f17f337bb35b0b6a8`. Exact-head full CI is pending.


## Consumer-link correction — 30 December 2026

The first exact-head workflow [52683511953](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52683511953) compiled the changed prohibition module but failed during the full module inventory because `DVAActOnly/Section7ResidenceDefinitionLink.lean` still destructured the former two-part specified-part predicate and its fixture omitted the new parent-residence identity field. The consumer link has now been updated to expose the parent-residence equality against the DVA-defined residence identity, and the fixture supplies the same residence identity. Corrective code head: `97c1beeaddecacd4da3b369b9525ad6e0d7231e5`. Exact-head CI is pending. The initial failure is retained as a verification finding; no failure has been concealed or waived.


## Exact-head acceptance — 30 December 2026

Corrective changes to the dependent DVA residence consumer and core projection were verified by exact-head full CI [52684144367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52684144367) at `8a51071aa7ae6616059a92678fe59506638ee9b8`. All gates passed: DVA-only import boundary, pinned toolchain, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The consumer theorem now projects the part-parent identity against the DVA-defined residence identity. This accepts the s 7(1)(d) identity correction only; AR-050 remains open.
