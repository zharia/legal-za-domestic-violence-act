# Current DVA s 1 “prescribed” definition — s 5B consumer coverage

**Date:** 31 December 2026  
**Status:** ACCEPTED — s 5B sub-audit closed (19/19 operational joins).  
**Code head:** `1d67fd793cf7b6fc9372309270701ec3ba77e43c`.  
**Exact-head full CI:** [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) — passed, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.  
**Active implementation:** `DVAActOnly/Definitions.lean`, `DVAActOnly/Section5BPrescribedDefinitionLink.lean`, and the operational join modules imported by `DomesticViolenceActCore.lean`.

## Current statutory rule

The DVA s 1 definition makes a matter “prescribed” only where it is provided for by a regulation made under DVA s 19. The formalisation captures that DVA-internal source condition only. It does not model, import, authenticate or assess the contents, validity, commencement or operation of any regulation or prescribed form.

## Complete 19-use s 5B inventory

The active finite type `DVASection5BPrescribedUse` enumerates 19 distinct statutory use-sites. Exact-length, duplicate-freedom and constructor-completeness proofs guard the inventory.

| # | Statutory use | Operational composition | Identity anchor / condition |
|---:|---|---|---|
| 1 | s 5B(1)(b) direction form | `DVASection5BDirectionAndInformationPrescribedLinked` | Issued direction identity |
| 2 | s 5B(1)(b) information-furnishing manner | Same | Furnished-information identity |
| 3 | s 5B(1)(b) information affidavit form | Same | Same information identity and communication |
| 4 | s 5B(2) direction-service manner | `DVASection5BDirectionServicePrescribedLinked` | Direction identity; authorised alternative service remains distinct |
| 5 | s 5B(3)(b) provider-application manner | `DVASection5BProviderApplicationPrescribedLinked` | Provider-application identity |
| 6 | s 5B(3)(b) provider-application affidavit form | Same | Same application identity |
| 7 | s 5B(4)(b) additional-evidence request manner | `DVASection5BProviderApplicationDecisionPrescribedLinked` | Conditional on request; application transaction identity |
| 8 | s 5B(4)(d) outcome-notice form | Same | Application transaction identity |
| 9 | s 5B(4)(d) outcome-notice manner | Same | Application transaction identity |
| 10 | s 5B(6)(a) removal-order form | `DVASection5BRemovalOrderPrescribedLinked` | Removal-order identity |
| 11 | s 5B(6)(a) removal-order manner | Same | Removal-order identity |
| 12 | s 5B(6)(b) provider-challenge manner | `DVASection5BRemovalOrderChallengeApplicationPrescribedLinked` | Distinct challenge-application identity |
| 13 | s 5B(6)(b) provider-challenge affidavit form | Same | Same challenge-application identity |
| 14 | s 5B(6)(c) additional-evidence request manner | `DVASection5BRemovalOrderChallengeDecisionPrescribedLinked` | Conditional; distinct court-request identity |
| 15 | s 5B(6)(c) request affidavit form | Same | Conditional; same court-request identity |
| 16 | s 5B(6)(d) outcome-notice form | Same | Conditional on variation/set-aside order; notice identity |
| 17 | s 5B(6)(d) outcome-notice manner | Same | Same notice identity |
| 18 | s 5B(8)(c) provider-list change-notification manner | `DVASection5BProviderRegisterChangePrescribedLinked` | Change-notification identity |
| 19 | s 5B(8)(d) provider-list provision manner | `DVASection5BProviderRegisterAvailabilityPrescribedLinked` | List-provision identity |

## Identity and trigger guarantees

- Each operational join checks the relevant use tag, event identity, matter identity and DVA s 1 prescribed qualification.
- The direction/information composition joins the direction form to the issued direction, and the information-furnishing manner and affidavit form to the information record furnished in response.
- The separate end-to-end composition binds the provider response, removal/disabling-order target and respondent notification to the same provider, direction, furnished-information record and electronic communication. The response communication identity is explicitly equated with the communication identity targeted by the order.
- Provider application identity is distinct from direction identity. Additional-evidence requirements and outcome notices are conditional on their statutory triggers.
- The challenge application, court's additional-evidence request and outcome notice have distinct identities. The challenge additional-evidence requirements apply only when requested; outcome-notice form/manner apply only when the court issues a variation or setting-aside order.
- The provider's register-change notification and the Director-General's provision of the list/amendments are separate statutory events with separate identities.
- The s 5B(2) court-authorised alternative-service route remains distinct and does not acquire a prescribed-service requirement where that alternative route is used.

## Source-semantic distinctions

- **s 5B(4)(b):** the court requests additional evidence in the prescribed manner; the provider supplies that evidence by affidavit. The Act does not prescribe the form of that provider affidavit. No additional prescribed-form use-site is included.
- **s 5B(6)(c):** the court's request is made in the prescribed manner by an affidavit in the prescribed form; the provider's additional evidence is by affidavit. The prescribed-form use-site belongs to the court's request instrument, not to the provider's evidence affidavit.
- Regulations, forms, form contents, actual register contents and external procedures remain opaque. No delegated instrument is imported.

## Disposition and remaining work

**The s 5B “prescribed” sub-audit is closed.** All 19 constructors have operational joins in the active DVA-only core, and the executable inventory checks exact count, uniqueness and completeness. This closes only the s 5B portion of A5.

The whole-Act occurrence scan still records 67 literal “prescribed” occurrences on 64 lines, 65 outside the s 1 definition sentence, across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10, 13 and 19. Those 65 textual occurrences are not presumed to be 65 distinct use-sites. The remaining work is to group the occurrences by statutory event/condition, verify each against the permitted current DVA text, and link each distinct use-site to its operational consumer or record an explicit opaque/non-mechanisable disposition.

This does not close the full 52-term section 1 definition-consumer audit, U-001/U-002, the 93-rule semantic review, 720-unit bidirectional traceability, commencement/interpretation issues or independent legal review.

See also:
- `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md`
- `source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md`
- `docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md`
