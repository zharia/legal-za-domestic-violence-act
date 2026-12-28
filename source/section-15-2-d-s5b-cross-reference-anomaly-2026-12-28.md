# DVA section 15(2)(d) — internal section 5B cross-reference anomaly

**Date:** 28 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, sections 5B(6), 5B(7) and 15(2)(d), including the amending provisions that inserted/substituted them.

## Text appearing in the same Act

- Section 5B(6)(a) requires the court, when issuing a protection order, at the same time to issue an order to the electronic communications service provider whose service is used to host or disclose the electronic communication used to commit domestic violence, requiring immediate removal or disabling of access.
- Section 5B(7) requires the provider, within 48 hours after furnishing the s 5B(1)(b) information to the court, to inform the respondent **by means of an electronic communication** of the information supplied to the court, the direction reference number and the issuing court address.
- Section 15(2)(d) refers to “removal of, or disabling of access to, electronic communication contemplated in section 5B(7)”.

## Recorded discrepancy

The subject matter described in s 15(2)(d) (removal/disabling access) appears in s 5B(6)(a), whereas s 5B(7) as enacted is the provider's electronic notification duty. The cross-reference is therefore internally inconsistent with the subsection content.

This is **not a consolidation transcription error**. Act 14 of 2021, s 10, inserted s 5B with removal/disabling access in subsection (6) and respondent notification in subsection (7) (official Gazette pp. 32–36). The same amending Act, s 20, substituted s 15 and expressly wrote the removal/disabling cost category as a reference to s 5B(7) (official Gazette p. 54). The inconsistency is present in the primary amending Act itself.

This record does **not** correct the enacted cross-reference to s 5B(6), does not infer the intended legal effect, and does not treat the cross-reference as authority to alter the s 5B(7) notification model. The reference is preserved literally as an opaque statutory cross-reference.

## Formalisation disposition

- The s 5B(6)(a) removal-order target is separately represented in `DVAActOnly/Section5BRemovalOrderLink.lean`.
- The s 5B(7) notification duty is separately represented in `DVAActOnly/Section5BProviderDuties.lean`, now requiring typed DVA electronic-communication evidence and respondent identity continuity.
- Section 15(2)(d)'s literal reference to s 5B(7) is not silently redirected to the s 5B(6) predicate. The new `DVAActOnly/Section15Costs.lean` models the s 15(1) discretionary route and s 15(2) mandatory categories while preserving the s 5B(7) wording as a literal opaque category. The s 15(2)(d) cross-reference is confirmed as an anomaly in the primary amending Act; its legal effect remains unresolved and it is not used to alter the s 5B(6) or s 5B(7) models. The standalone module and its regressions passed exact-head full CI [run 52279406413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279406413). The core-level projection theorem also passed exact-head full CI [run 52279421317](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279421317).

## Primary DVA source locations

The working consolidated DVA transcription places s 5B(6) and s 5B(7) in sequence at the s 5B text and s 15(2)(d) in the costs provision. Both references are within the DVA itself; no external statute, regulation, prescribed form or policy is used to interpret the discrepancy.

## Section 15(2)(c) wording retained

Section 15(2)(c) refers to “providing of the information referred to in section 5B(6)”. Section 5B(6)(c) does refer to additional evidence requested from the provider by affidavit, but the costs clause does not identify a narrower paragraph. The formalisation therefore preserves the category as the literal “providing information referred to in s 5B(6)” label and does not substitute the s 5B(1)(b) particulars or decide a more specific referent.

## Primary amending Act confirmation

The official Domestic Violence Amendment Act 14 of 2021 PDF was inspected directly:
- Section 10 inserts DVA s 5B. Subsection (6)(a) is the removal/disabling order; subsection (7) is the 48-hour electronic notification to the respondent.
- Section 20 substitutes DVA s 15. Section 15(2)(d) expressly refers to removal/disabling access to an electronic communication “contemplated in section 5B(7)”.

The official Gazette therefore confirms the mismatch as enacted, rather than indicating a later transcription drift. Source: https://www.justice.gov.za/legislation/acts/2021-014.pdf, printed pp. 32–36 and 54.

## Internal corroboration in DVA section 5B(9) and (10)

The DVA itself confirms the distinct subject matter: s 5B(9)(c) and s 5B(10)(a) expressly describe removal/disabling access as contemplated in s 5B(6)(a), while s 5B(9)(b) and s 5B(10)(a) describe providing the information contemplated in s 5B(7) to the respondent. This further confirms that s 5B(7) is the notification subsection and that s 15(2)(d)'s reference to s 5B(7) is the literal anomaly. No cross-reference correction is made.
