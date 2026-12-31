# Section 1 “prescribed” — complete s 5B operational consumer closure

**Date:** 31 December 2026  
**Code head:** `1d67fd793cf7b6fc9372309270701ec3ba77e43c`  
**Exact-head full CI:** [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) — success.

## Disposition

The finite `DVASection5BPrescribedUse` inventory contains 19 distinct statutory use-site constructors. All 19 are now composed with active operational facts in the DVA-only core. Event and matter identities are anchored to operational records, and conditional statutory requirements are represented as conditions rather than unconditional evidence demands.

## Complete 19-use mapping

| # | Statutory use | Operational join | Identity anchor / condition |
|---:|---|---|---|
| 1 | s 5B(1)(b) direction form | `DVASection5BDirectionAndInformationPrescribedLinked` | Issued direction identity |
| 2 | s 5B(1)(b) information-furnishing manner | Same | Furnished-information identity |
| 3 | s 5B(1)(b) information affidavit form | Same | Same information identity and communication |
| 4 | s 5B(2) direction-service manner | `DVASection5BDirectionServicePrescribedLinked` | Direction identity; authorised alternative service remains distinct |
| 5 | s 5B(3)(b) application manner | `DVASection5BProviderApplicationPrescribedLinked` | Provider application identity |
| 6 | s 5B(3)(b) application affidavit form | Same | Same application identity |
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
| 18 | s 5B(8)(c) change-notification manner | `DVASection5BProviderRegisterChangePrescribedLinked` | Change-notification identity |
| 19 | s 5B(8)(d) provider-list provision manner | `DVASection5BProviderRegisterAvailabilityPrescribedLinked` | List-provision identity |

## Source-semantic distinctions

- **s 5B(4)(b):** the court requests additional evidence in the prescribed manner; the provider supplies that evidence by affidavit. The Act does not prescribe the form of that provider affidavit. No additional prescribed-form use-site is invented.
- **s 5B(6)(c):** the court's request is made in the prescribed manner by an affidavit in the prescribed form; the provider's additional evidence is by affidavit. The prescribed-form use-site belongs to the court's request instrument, not to the provider's evidence affidavit.
- Additional-evidence requirements are conditional on the relevant request. Challenge outcome-notice form/manner are conditional on a variation/set-aside order being issued.
- The s 5B(1)(b) information-furnishing wrapper composes the direction-service, response and directed-particulars records without improperly requiring the later respondent-notification event. The separate end-to-end model binds the later notification to the same information and direction identities.
- The end-to-end response/notification chain now binds the response information identity to the notification information identity and to the same communication as the removal-order target.

## Verification

Exact-head full CI [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) passed at code head `1d67fd793cf7b6fc9372309270701ec3ba77e43c`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Remaining Act-wide work

This closes only the s 5B prescribed-use sub-inventory. The wider A5 definition-consumer audit remains open. The current text scan records 67 literal “prescribed” occurrences on 64 lines, 65 outside the s 1 definition sentence, across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 6, 8, 9, 10, 13 and 19. The s 5B subset is already grouped into 19 operational use-sites. The other section occurrences still need to be grouped into distinct use-sites, source-verified, and linked to operational consumers or expressly dispositioned as opaque/non-mechanisable. The 65 textual occurrences are not assumed to be 65 distinct statutory use-sites.

This does not close A5, U-001/U-002, the 93-rule whole-Act semantic review, per-unit Lean proof/test and reverse traceability, commencement issues, or independent legal review.
