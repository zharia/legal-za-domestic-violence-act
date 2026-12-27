# Regulation 28 — Form 36 written notice to appear before court

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), printed pp. 281–282 (Regulation 28) and pp. 353–354 (Form 36).  
**Act dependency:** DVA s 8(4)(c)–(d); offence is stated in the Regulation itself and relates to the notice issued in the s 8(4)(c) process.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.  
**Verified code head:** `035f053b4a4848fa124a8dec9a9eb982fd176dec`; Exact-head full CI [51603643867](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51603643867) passed against `035f053b4a4848fa124a8dec9a9eb982fd176dec`, including Lean build, proof-hole checks and executable model inventory.

## Regulation 28(1): Form 36 and ICMS

The model gives Form 36 typed content rather than treating substantial correspondence as the only semantic condition. It requires identification of the court/case and respondent, personal appearance, the specified hearing place/date/time, the section 17(1)(a) charge, date/place/district and particulars of the alleged contravention, and the police member's certificate that the original notice was handed to the respondent and its contents explained. The clerk's ICMS capture remains a separate duty.

## Regulation 28(2): two distinct police-member transmissions

The SAPS member must:
1. file a copy in the docket that is submitted to the prosecutor on or before the hearing date; and
2. submit a copy, by hand or electronically, to the clerk dealing with protection orders.

The model keeps the docket/prosecutor route distinct from the clerk-copy route.

## Regulation 28(3): offence and sentence

Failure to appear at the place and date/time specified, **or** failure to remain in attendance, establishes the offence condition. Conviction is a separate later event. On conviction the person is liable to a fine or imprisonment not exceeding one year. The Lean predicate does not invent a fine ceiling.

## Regulation 28(4): discretionary warrant

The court **may**, rather than must, issue a warrant. The model represents a discretionary election and a gateway requiring the court to be satisfied from the duplicate notice that (i) the original notice was handed to the respondent and (ii) the respondent failed to appear at the specified place/date/time or failed to remain. The duplicate is identity-linked to the notice. The model does not turn satisfaction into an automatic warrant duty.

## Identity and regression coverage

`Regulation28IdentityLink` joins the same case, respondent, police member, hearing and notice across Form 36, the ICMS record, docket, clerk copy, handing/explanation certificate and duplicate notice. Regressions cover a valid notice; a missing hearing time; missing ICMS capture; either attendance-failure limb; the one-year imprisonment boundary and an overlong sentence; lawful discretionary non-issuance; a substituted duplicate notice; missing proof of handing; and a substituted respondent in the duplicate.

Exact-head full CI [51603643867](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51603643867) passed against `035f053b4a4848fa124a8dec9a9eb982fd176dec`, including Lean build, proof-hole checks and executable model inventory. The earlier failed proof runs [51602597808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51602597808) and [51603285514](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51603285514) were corrected; their failures are retained as part of the audit trail.

## Limitations

This is a formalisation of the Regulation 28 requirements and Form 36's principal operative content. It does not prove that an alleged s 17(1)(a) offence occurred, that the notice was in fact served/explained, that the respondent received it, or that a court's factual satisfaction is justified. Those are real-world evidence and adjudication questions. It also does not model prosecution/conviction procedure beyond the statutory offence and penalty boundary.


### Form 36 copy to protection-order clerk — dispatch evidence refinement — 27 December 2026

Regulation 28(1)(c) requires the SAPS member to send a copy of the written notice to the clerk dealing with protection orders. The source-evidence model now identifies the actual clerk-copy document and artifact, not merely the dispatch record. It requires the document to be the same Form 36 notice and the copy artifact to match the dispatch record. The artifact may be distinct from the original notice artifact, since this is a copy. Negative regressions reject detached document and artifact identities.


### Exact-head CI acceptance — Form 36 clerk-copy dispatch artifact

The Form 36 clerk-copy document/artifact continuity change passed the pinned Lean build, proof-hole scan and executable model inventory at code head `37a74823cba12db621287593a6fd6a4a29ab1cbd` in [run 52034193892](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52034193892). The earlier semantics-only run `52034155197` failed because it preceded the corresponding verification-fixture update; the subsequent exact code head passed.


### Regulation 28 operation-artifact provenance — 27 December 2026

The Form 36 notice source packet now carries artifact identities for the ICMS capture and prosecutor-docket filing, each paired with the artifact identity recorded by its own operation record. The linked predicate requires positive identities and exact pairwise agreement. This supplements (rather than replaces) the already distinct operation-record identities, Form 36/duplicate-notice source artifacts, clerk-copy dispatch artifact, respondent handing/explanation certificates, and duplicate-notice warrant gateway.

Positive fixture updated; negative regressions reject a mismatched ICMS artifact/record and a zero prosecutor-docket artifact identity. The model still does not establish that the real-world filing or capture actually occurred. Exact-head CI pending.
