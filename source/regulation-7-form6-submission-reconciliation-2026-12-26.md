# Regulation 7 — actual Form 6 submission to clerk

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023, as amended by GN R.5966, GG 52228, 7 March 2025.  
**Primary source:** [R.3289 official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 7, printed p. 271 (PDF p. 6); [R.5966 official Gazette PDF](https://www.justice.gov.za/legislation/notices/2025/20250307-gg52228rg11803gon5966-DVregulationsForm6.pdf), inserting regulation 7(1A).  
**Related Act provision:** DVA s 4(1).

## Source-unit reconciliation

Regulation 7(1) requires a complainant's application to be on a form corresponding substantially with Form 6 and the completed form to be submitted to the clerk of the court in person, electronically or through the online portal. Regulation 7(2) requires the affidavit to state the underlying facts, nature of the order, police station where breach is likely to be reported and court the complainant can attend or prefers. Regulation 7(3) adds material-interest grounds, occupation/capacity and written consent/Form 7 unless the Act's s 4(3)(b) exception applies. Regulation 7(4) governs Form 7 correspondence; Regulation 7(5) permits supporting affidavits.

The 2025 amendment inserts Regulation 7(1A) and the separate Form 6A handling regime; it is modelled as a versioned overlay and is not backdated.

## Refinement made

The existing `Regulation7Application` stored the submission channel but did not independently assert that the completed application was actually submitted to the clerk. Added `applicationSubmittedToClerk` as a mandatory condition. A selected channel is not itself evidence that submission took place. The versioned Form 6A compliance path inherits the base Form 6 submission condition.

## Regression coverage

- Existing Form 6 and versioned Form 6A fixtures explicitly record submission.
- Negative regression: a completed Form 6 with a permitted channel but no actual submission is non-compliant.
- Existing representative-application and statutory-consent exception branches remain unchanged.

## Boundaries

This increment does not decide the merits of a protection-order application, prove actual receipt by the clerk, or alter the s 4(3)(b) consent exceptions. The complete Regulations 1–37 reconciliation remains open.
