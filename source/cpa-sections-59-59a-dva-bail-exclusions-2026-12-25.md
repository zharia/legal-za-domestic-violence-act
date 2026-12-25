# CPA sections 59 and 59A — DVA-related bail exclusions

**Date:** 25 December 2026  
**Scope:** Police bail and prosecutor-authorised bail before first appearance, with DVA-specific exclusions and procedural safeguards.  
**Status:** Lean build passed at code/verification head `3f19c0ad9e6630e40b7f82331e34f49ce4ed01a3`; executable model inventory pending in [CI run 6705](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51793665933).

## Statutory basis

CPA s 59(1)(a)–(c) and s 59(2); s 59A(1), (3)–(7), in the Department of Justice consolidation of the Criminal Procedure Act 51 of 1977: [official consolidated Act](https://justice.gov.za/legislation/acts/1977-051.pdf).

## Section 59 — police bail

The model excludes police bail where the offence is:
- in Part II or Part III of Schedule 2;
- against a person in a domestic relationship;
- a DVA s 17(1)(a) offence;
- a Protection from Harassment Act s 18(1)(a) offence; or
- an offence under a law criminalising contravention of a court-issued protective prohibition, condition, obligation or order.

For an eligible offence, the model requires an officer of at least non-commissioned-officer rank, consultation with the investigating officer, determination and deposit of the bail sum, completion and handover of the recognizance, receipt, offence/trial particulars, and forthwith forwarding of the duplicate original to the clerk.

## Section 59A — prosecutor-authorised bail

The model requires a Schedule 7 offence, DPP or written-authorised prosecutor authority, consultation with the investigating officer, a permitted release mode (payment/guarantee or reasonable conditions), first-court-day appearance at the determined court and time, the court's extension/amendment/addition of bail conditions or consideration of the bail application under s 60, full recording of bail proceedings, and treatment as s 60 bail for purposes of the Act.

Section 59A separately prohibits release for the same DVA-relevant classes in s 59(1)(a)(ii) and (iii): offences against a person in a domestic relationship, DVA s 17(1)(a), PHA s 18(1)(a), and other protective-order contravention offences. The model deliberately does not import the additional s 59(1)(a)(i) Schedule 2 exclusion into s 59A, because s 59A's proviso refers only to paragraphs (ii) and (iii).

## Integration and regressions

Both bail records are bound to the same accused identity as the CPA s 50 post-arrest record. A section 50 early-release basis of s 59 or s 59A now requires the corresponding substantive bail record to be marked granted, identity-matched and compliant. Regressions cover a valid s 59 route, the domestic-relationship police-bail exclusion, a valid s 59A route, and the DVA s 17(1)(a) s 59A exclusion.

## Boundaries

The model does not formalise every condition under s 62 or the complete s 60 merits process; it provides the s 59/s 59A eligibility and lifecycle interface needed to prevent a DVA-prohibited pre-court release from being accepted as a valid s 50 release basis. Independent South African legal review remains required.
