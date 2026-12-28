# DVA section 7(4A)(a)–(d) — substance-abuse enquiry referral

**Date:** 28 December 2026  
**Provision:** DVA s 7(4A)(a)–(d), inserted by Domestic Violence Amendment Act 14 of 2021, s 13(b)  
**Primary source:** Act 14 of 2021, GG 45824, printed folio 46

## Statutory sequence

Section 7(4A) inserts a DVA-specific referral sequence:
- **(a):** following evidence at a s 6 hearing and the court's satisfaction that the respondent is probably a person contemplated by external s 33(1), the court may order the respondent to appear before a specified magistrate's court having jurisdiction, at a specified place/date/time, for an enquiry under external s 35.
- **(b):** if the respondent fails to appear at that same place/date/time, a magistrate of the relevant court may, at the request of a prosecutor attached to that court, issue the external s 33(3) warrant directing apprehension and production before the magistrate.
- **(c):** a prosecutor attached to the relevant court must obtain the external s 33(4) report.
- **(d):** when the respondent appears pursuant to the paragraph (a) order, external s 35 applies with the necessary contextual changes, deeming the respondent as brought under external s 33 and the paragraph (c) report as an external s 33(4) report.

Paragraphs (a)–(d) are modelled as a linked DVA process, not as a general formalisation of the Prevention of and Treatment for Substance Abuse Act 2008.

## Lean implementation

Added `DVAActOnly/Section7SubstanceAbuseEnquiry.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model preserves:
1. the s 6 hearing identity, evidence adduced and court satisfaction with the probability gateway;
2. the DVA-defined hearing court and the specified magistrates' court, including its DVA section 1 court identity, magistrates' court class and jurisdiction;
3. the specified place, date and time as separate required values, and the external s 35 enquiry purpose;
4. the respondent identity across the appearance order and any later warrant;
5. the warrant-on-failure route, including failure at the same place/date/time, a magistrate of the relevant court, a request by a prosecutor attached to that court, the external s 33(3) reference and apprehension/production direction;
6. the prosecutor's mandatory report duty for the relevant court once the paragraph (a) referral exists;
7. the paragraph (d) contextual s 35 application and identity links for the same respondent, referral, court and report.

The external s 33(1), s 33(3), s 33(4) and s 35 requirements are opaque predicates. The DVA's own gateway, actor, identity and procedural sequencing conditions are explicit.

## Existing paragraph (e) model and remaining integration

The clerk/transcriber certification alternatives for s 7(4A)(e) remain in `DVAActOnly/ClerkConsumersSections7To13.lean`. This increment formalises paragraphs (a)–(d); it does not yet bind the paragraph (e) hearing-record identity to the paragraph (a) hearing or fully compose paragraph (e)'s production conditions with s 7(5) and any paragraph (a) direction. That remains an explicit follow-on integration item, not an assumed closure.

## Scope exclusions

No PTSAA section 33 or 35 content, treatment criteria, clinical standard, external warrant procedure, report format or external statute is imported. No other Act or instrument is formalised.

## Verification

Implementation commits include `cd7072d99643eca22837e6ae8b50d53aabcd201b`, `953ca74028cb61d52aee316b1a698edf21cde7d5`, `83812d617aef40a0b66a13d2d195f30b90f4faec`, `175a3534099cd6695860561b95b0880640aac2ef`, `5f3073f3d239e5913600a575efad6431fcda0461`, `8b31a0309042c137eae67c2674033bee84126c42`, `6a877add294ff27da47ee2dc0244f94580ec2fd6`, `30e057d306e90fbc7c04dc22ecb2c6e89c0886c8`, `a2f5a21e63f54adc6a12339ec783faf4bf330829`, `41c9ac474b122879c4430c5e9dd42d3737a8148f`, `33da9b5862d951ec97ae19e961e804d4b981f3c7`, and `5cfeaebf5bf08cd76bee87c49b51f93dc0dfd557`.  
Core integration commits include `e0ac1bdaf034568a5b0f7e9bc4af014ec33a3d2a`, `cf42591b145ee1cb5913b8e98e27dfd73820e863`, and `74ca5a1b6b9ba6a109466abfa2a82651056ea9f3`.  
Exact-head full CI [52293810752](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52293810752) passed at code head `5cfeaebf5bf08cd76bee87c49b51f93dc0dfd557`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Primary source

Act 14 of 2021, s 13(b), GG 45824, printed folio 46: https://www.justice.gov.za/legislation/acts/2021-014.pdf
