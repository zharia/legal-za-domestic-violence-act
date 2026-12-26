# Regulation 17 — Form 19 field-level relief and authority formalisation

**Date:** 26 December 2026  
**Primary instrument:** GN R.3289, Government Gazette 48428, 14 April 2023, regulation 17 and Form 19.  
**Official instrument:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Lean model:** `DomesticViolence/RegulationSemantics.lean`  
**Regression suite:** `DomesticViolence/Verification.lean`

## Source-derived requirements

Regulation 17 requires an ECSP's application for extension or cancellation to be made on an affidavit corresponding substantially with Form 19, filed with the clerk by hand or electronically. The clerk captures the application on ICMS and submits it to court.

The typed Form 19 content model now records:
- application and originating direction identities;
- provider and designated deponent identities;
- clerk contact particulars and provider contact particulars;
- the deponent's name, identity, designation, provider and address;
- supporting grounds/facts and attached authority to apply on behalf of the provider;
- the selected relief, with a further five court days explicitly required for an extension;
- one of the four cancellation grounds: no service to respondent, no service to complainant, requested information unavailable in provider records, or the provider's service not used to host/disclose the communication; and
- signed declaration, oath/affirmation and commissioner-of-oaths identity/details.

The model does not impose a confidentiality marking on Form 19; the prescribed Form 19 is not headed confidential, unlike Forms 18, 20 and 21.

## Identity and regression coverage

The Form 19 content is joined to the existing filing record by application, direction and provider identities, and its selected relief must agree with the filing join. Regressions reject an extension request that omits the further five court days, a cancellation request without a prescribed ground, a missing deponent authorisation attachment and a substituted direction identity.

## Interpretation limits

The model does not calculate ordinary court days or adjudicate whether the supporting facts establish a valid cancellation ground. It formalises the selected ground and required affidavit particulars; it does not establish the truth of the provider's assertions. Exact-head CI is pending.


## Relief exclusivity

The extension and cancellation routes are mutually exclusive. An extension requires the further five-court-day request and no cancellation ground; cancellation requires one prescribed ground and must not simultaneously request the extension period. A dedicated negative regression rejects a Form 19 record that selects cancellation while also requesting the extension.


## Deponent-to-authorisation identity join

The Form 19 model now links the named deponent identity in the affidavit content to the person identity recorded in the attached provider authorisation. A positive filing fixture uses the same identity in both places; a negative regression rejects a substituted authorisation identity. This closes a gap left by separately requiring (i) a positive deponent identity and (ii) an attached authorisation, without previously proving that the authorisation belongs to that deponent. The predicate does not decide the legal sufficiency or truth of the authorisation instrument; it formalises identity continuity only. Exact-head CI pending.


## Exact-head verification — 26 December 2026

The combined identity refinement passed the complete pinned CI workflow, including Lean build and executable model inventory, on code head `f8cea664772117df623fa41ec54c8ca9626a371c`: [run 51972526029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51972526029). Later changes to the completion ledger are documentation-only; the verified code is unchanged.
