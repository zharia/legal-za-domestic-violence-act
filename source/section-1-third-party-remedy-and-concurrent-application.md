# DVA section 1(2)(a)–(b) — third-party remedy and concurrent application

**Review date:** 20 December 2026  
**Checklist:** A5 (targeted operative-text increment); A1/A2 remain open  
**DVA anchors:** s 1(2)(a)–(b)  
**Amending source:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed pp. 16–18; commenced 14 April 2023 under Proclamation R.117/2023.

## Statutory operation

Section 1(2)(a) preserves a complainant's ability to seek relief under the Protection from Harassment Act 17 of 2011 against a third-party actor where the conduct would amount to domestic violence if committed by a respondent and constitutes harassment under that Act.

Section 1(2)(b) permits the paragraph (a) application to be made simultaneously with an application under DVA s 4.

These are two distinct routes: paragraph (a) preserves the external remedy subject to cumulative DVA counterfactual and PHA harassment conditions; paragraph (b) permits concurrent filing with a DVA protection-order application. Neither paragraph imports the PHA wholesale into the DVA formalisation.

## Lean interface

`DomesticViolence/Model.lean` now defines:

- `Section1ThirdPartyHarassmentRemedyFacts` and `Section1ThirdPartyHarassmentRemedyAvailable`, requiring (i) a qualifying third-party actor, (ii) conduct that would amount to domestic violence if committed by a respondent, and (iii) conduct constituting harassment under the PHA.
- `Section1ConcurrentApplicationFacts` and `Section1ConcurrentApplicationRouteAvailable`, requiring a paragraph (a) application that is both made and qualifies, a DVA s 4 application, and that the applications are made simultaneously by the complainant represented in the shared facts record.

The PHA qualification is an explicit external-law input. This repository does not determine whether conduct meets the PHA's substantive definition, formalise PHA procedure or remedies generally, or infer the truth of factual allegations. The predicate expresses the DVA's gateway only.

## Regression coverage

`DomesticViolence/Verification.lean` includes positive cases for both routes and negative cases rejecting each missing paragraph (a) condition, absence of the s 4 application, and non-simultaneous filing.

## Source and commencement boundary

The operative wording is the new s 1(2)(a)–(b) enacted by Act 14 of 2021 s 2. The general commencement proclamation brought the substituted s 1 into force on 14 April 2023; the s 6A exception does not defer s 1. The 2023 Justice consolidation discrepancy concerning “stalking” in the harassment definition remains U-053; this implementation does not resolve or conceal it.

## Limits and remaining A5 work

This increment closes neither A5 nor A1/A2. Remaining A5 work includes full definition-to-use reconciliation throughout the Act, effective-dated interfaces for incorporated enactments, historical definition versions, and review of every declaration against the enacted source. U-053 remains open pending authoritative clarification/erratum evidence. Independent South African legal review remains required.
