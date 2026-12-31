# Section 1 “prescribed” — current s 5B consumer audit

**Date:** 31 December 2026  
**Scope:** DVA s 1(1) “prescribed” definition and all current s 5B form/manner uses. Regulations and prescribed-form contents remain opaque.

## Inventory

The active finite inventory `DVASection5BPrescribedUse` contains exactly 19 distinct use-site constructors:

| # | Use-site | Provision |
|---:|---|---|
| 1 | direction form | s 5B(1)(b) |
| 2 | information-furnishing manner | s 5B(1)(b) |
| 3 | information affidavit form | s 5B(1)(b) |
| 4 | direction-service manner | s 5B(2) |
| 5 | provider-application manner | s 5B(3)(b) |
| 6 | provider-application affidavit form | s 5B(3)(b) |
| 7 | additional-evidence request manner | s 5B(4)(b) |
| 8 | provider outcome-notice form | s 5B(4)(d) |
| 9 | provider outcome-notice manner | s 5B(4)(d) |
| 10 | removal-order form | s 5B(6)(a) |
| 11 | removal-order manner | s 5B(6)(a) |
| 12 | provider-challenge manner | s 5B(6)(b) |
| 13 | provider-challenge affidavit form | s 5B(6)(b) |
| 14 | court additional-evidence request manner | s 5B(6)(c) |
| 15 | court additional-evidence request affidavit form | s 5B(6)(c) |
| 16 | challenge outcome-notice form | s 5B(6)(d) |
| 17 | challenge outcome-notice manner | s 5B(6)(d) |
| 18 | provider-register change-notification manner | s 5B(8)(c) |
| 19 | provider-list provision manner | s 5B(8)(d) |

The finite list has exact-length, duplicate-free and completeness proofs in `DVAActOnly/Section5BPrescribedDefinitionLink.lean`.

## Operational consumer closure

**19/19 use-sites are operationally joined.** Each typed prescribed-evidence record is composed with its actual operational predicate and anchored to the relevant direction, information, application, court-request, removal-order, challenge, outcome-notice, register-change or list-provision identity. Conditional requirements are conditional on the statutory trigger.

The active join modules are:
- `Section5BPrescribedDefinitionLink.lean` — s 5B(2) direction-service manner.
- `Section5BDirectionAndInformationPrescribedLink.lean` — s 5B(1)(b) direction form, information manner and affidavit form.
- `Section5BApplicationPrescribedLink.lean` — s 5B(3)(b) application manner/affidavit and s 5B(4) conditional request manner/outcome notice form and manner.
- `Section5BRemovalOrderPrescribedLink.lean` — s 5B(6)(a) removal-order form/manner.
- `Section5BRemovalOrderChallengePrescribedLink.lean` — s 5B(6)(b) challenge manner/affidavit, conditional s 5B(6)(c) request manner/form, and conditional s 5B(6)(d) outcome notice form/manner.
- `Section5BProviderRegisterPrescribedLink.lean` — s 5B(8)(c) change-notification manner and s 5B(8)(d) list-provision manner.

The direction/information model ties the direction identity to the particulars record, the furnished-information identity to the provider response, and the same communication identity through the response/removal-order chain. It does not require the later respondent-notification event as a precondition to the earlier s 5B(1)(b) furnishing duty; the separate end-to-end model checks the later notification continuity.

## Source-semantic correction

- **s 5B(4)(b):** the court's additional-evidence request must be in the prescribed manner; the provider supplies the evidence by affidavit. The Act does not prescribe the form of that provider affidavit. No extra prescribed-form use-site is included.
- **s 5B(6)(c):** the court's request is made in the prescribed manner by an affidavit in the prescribed form; the provider's additional evidence is by affidavit. The prescribed-form use-site belongs to the court's request instrument, not the provider's evidence affidavit.
- Additional-evidence requirements are conditional on the relevant request. Challenge outcome-notice requirements are conditional on a variation/set-aside order.

## Verification

Exact-head full CI [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) passed at code head `1d67fd793cf7b6fc9372309270701ec3ba77e43c`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

Full detail: `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md`.

## Wider Act-wide remainder

The s 5B sub-audit is closed at 19/19. The master section 1 inventory now contains 31 operationally joined use-sites across ss 2, 2A, 2B, 3, 4 and 5B; the eight ss 2/2A/2B/3 joins and four s 4 joins are recorded in `source/dva-section1-prescribed-cross-section-ss2-3-join-2026-12-31.md` and `source/dva-section1-prescribed-s4-consumer-closure-2026-12-31.md`. The current text scan records 67 literal “prescribed” occurrences on 64 lines, 65 outside the s 1 definition sentence. Remaining groups in ss 4A, 5, 5A, 6, 8, 9, 10, 13 and 19 still need source-first grouping into distinct use-sites, operational consumer links or explicit opaque/non-mechanisable dispositions. The 65 textual occurrences are not assumed to be 65 distinct statutory use-sites.
