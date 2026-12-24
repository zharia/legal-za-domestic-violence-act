# Section 1 “court” definition → section 5(1)–(2) interim-order process

**Review date:** 24 December 2026  
**Checklist:** A5 — definitions and interpretive provisions  
**DVA anchors:** s 1(1), definition of “court”; s 5(1)–(2)  
**Primary sources:** Act 14 of 2021 ss 2 and 9, GG 45824, printed pp. 6 and 28–30; the current s 1 definition and substituted s 5 commenced on 14 April 2023 under Proclamation R.117 of 2023, GG 48419. The historical 2008 narrowing and its effective interval are recorded in `source/section-1-court-definition-exact-gazette-collation.md`.

## Operative relationship

Section 5(1) directs the court to consider a submitted s 4(1)(b) application as soon as reasonably possible. Section 5(2) imposes the interim-order duty where the three statutory findings are present: prima facie evidence of domestic violence by the respondent, resulting or prospective harm to the complainant, and immediate necessity to protect against that harm. The section 1 definition of “court” governs the judicial actor exercising these powers: a magistrates’ court for a district contemplated by the Magistrates’ Courts Act.

This increment connects that defined court class to the s 5 consideration/interim-order process. It does not alter the three substantive s 5(2) findings or make notice to the respondent a precondition.

## Lean implementation

`DomesticViolence/InterimOrders.lean` now defines `Section5CourtDefinitionLink`, `Section5CourtDefinitionLinked`, `Section5CourtDefinitionLinkedConsiderationCompliant` and `Section5CourtDefinitionLinkedInterimOrderMustIssue`. The link requires identity continuity between the application court, decision-maker and qualification record, together with `IsDvaCourt`. The linked s 5(2) predicate preserves the existing three-part threshold.

The identity values are opaque in-model correlation tokens. They do not authenticate a real court, establish territorial jurisdiction, or prove that any judicial finding was factually correct.

## Regressions

`DomesticViolence/Verification.lean` adds a positive qualified magistrates’ court case; rejection of a non-Magistrates’ Court; rejection of a decision-court identity mismatch; rejection where the court is not for a district; rejection where the court is not within the Magistrates’ Courts Act framework; and a projection confirming that the linked interim-order duty retains all three existing statutory findings. A positive linked s 5(1) consideration case is also included.

## Disposition and limits

This closes one bounded court-definition consumer tranche in s 5(1)–(2). It does not formalise all of s 5 or s 5A, establish territorial jurisdiction, validate the evidence underlying the three findings, or close the remaining judicial-power consumers in the Act. Together with the existing s 4, s 11, s 12 and s 13 links, five identified court-consumer tranches are now connected. A5 remains partial; A1/A2 source dependencies, A3 s 6A commencement evidence and independent South African legal review remain open.

The s 5 source/version hierarchy is recorded in `source/b1-primary-source-reconciliation-sections-5-and-5a-2026-12-24.md`: Act 14/2021 s 9 substituted s 5 in full, including the former 2003 amendment, and the current s 5 commenced on 14 April 2023. No historical 2003 s 5(1A) wording is imported into the current model.


**Code commits:** model `20d5567cf5c19c6fda1a85639905e406af125844`; regressions `bc3cbda855fb0093bfdab45e143591522e8b6705`. Exact-head full CI [51627021422](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51627021422) passed for regression head `bc3cbda855fb0093bfdab45e143591522e8b6705`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
