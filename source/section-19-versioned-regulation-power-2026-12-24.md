# Section 19 — versioned regulation-making power and procedural limits

**Date:** 24 December 2026  
**Provision:** DVA s 19(1)–(2).  
**Primary sources:**
- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, original s 19, printed p. 20: https://www.gov.za/sites/default/files/a116-98.pdf
- Domestic Violence Amendment Act 14 of 2021, s 25, GG 45824, 28 January 2022, printed pp. 60–62: https://www.gov.za/sites/default/files/gcis_document/202203/45824gen788.pdf
- Section 25 substitution effective 14 April 2023 under Proclamation R.117, GG 48419. The commencement/version record is maintained in the repository's primary-source manifest and A3 chronology.

## 1. Source-version distinction

The original s 19(1) authorised regulations regarding:
- forms required to be prescribed under the Act;
- matters required to be prescribed under the Act; and
- other matters the Minister of Justice deemed necessary or expedient to prescribe to achieve the Act's objects.

The substituted s 19(1), effective 14 April 2023, retains those general subjects but adds express subjects:
- State financial assistance to a complainant or respondent who lacks the means to pay fees for an Act service, and to a witness who attends proceedings under the Act; and
- State-funded legal aid in appropriate cases, in consultation with Legal Aid South Africa, for a complainant, respondent, person with a disability, older person or child, to assist with an application for a protection order.

Act 14/2021 s 25 also changes the textual designation “Minister of Justice” to “Minister”, and changes “Minister of Finance” in s 19(2)(b) to “Cabinet member responsible for finance”. The offence wording is updated but retains a maximum imprisonment period of one year.

## 2. Lean model

\`DomesticViolence/Offences.lean\` now provides:
- \`Section19OriginalRegulationSubject\` and \`Section19OriginalRegulationSubjectWithinPower\`;
- \`Section19FinancialAssistanceRecipient\` and \`Section19FinancialAssistanceWithinPower\`;
- \`Section19LegalAidRecipient\` and \`Section19LegalAidWithinPower\`;
- \`Section19SubstitutedRegulationSubject\` and \`Section19SubstitutedRegulationSubjectWithinPower\`;
- \`Section19VersionedRegulationScopeFacts\` / \`Section19VersionedRegulationScopeWithinPower\`;
- \`Section19VersionedRegulationProcedureFacts\` / \`Section19VersionedRegulationProcedureCompliant\`;
- \`Section19FullRegulationComplianceLink\` / \`Section19FullRegulationCompliant\`; and
- \`Section19RegulationOffencePenaltyWithinCeiling\`.

The original and substituted subject-matter powers are separated at 14 April 2023. The integrated predicate binds subject scope and subsection (2) procedure to the same regulation date and Minister designation.

## 3. Important legal boundaries

- Financial assistance to a complainant/respondent is modelled only for an Act service fee and a person without means to pay it. No monetary threshold or administrative means test is invented.
- Witness assistance is a distinct route for a witness attending any proceedings under the Act; the Act does not impose the complainant/respondent means condition on this witness route.
- Legal aid is a regulation-making subject, not an automatic entitlement. The model retains “appropriate cases”, State expense, consultation with Legal Aid South Africa, the five statutory recipient classes and the protection-order-application purpose.
- Parliamentary submission is required before Gazette publication; the model does not incorrectly require that submission before an unpublished regulation can even be drafted.
- Finance consultation is required when a regulation is made and may result in State expenditure. The applicable consultation office is versioned: Minister of Finance before the substitution; Cabinet member responsible for finance from 14 April 2023.
- A regulation creates an offence only if it expressly provides for one, and the person must contravene a provision or fail to comply. The maximum imprisonment is one year; the statutory wording provides a fine or imprisonment, not an express combined fine-and-imprisonment option.
- The section 19 power remains permissive. This model does not turn “may make regulations” into a duty to make every possible regulation.

## 4. Regression coverage

The verification suite covers:
- original form-making power before 14 April 2023 and rejection of that original-version route on the commencement date;
- substituted financial-assistance scope for complainants, respondents and attending witnesses;
- rejection where a complainant/respondent has means, no Act service is involved, no fee is charged, or a witness does not attend Act proceedings;
- legal-aid scope for all five recipient classes, and rejection when the case is not appropriate, Legal Aid South Africa was not consulted, or the protection-order-application purpose is absent;
- original and substituted Finance office designations;
- prior parliamentary submission when Gazette publication occurs, and no premature submission requirement when publication has not occurred;
- no Finance consultation requirement where no State expenditure may result;
- same-regulation date and Minister identity across scope and procedure;
- regulation-created offence only where the regulation expressly creates it and the person breaches it; and
- rejection of an imprisonment period exceeding one year.

## 5. B1/B2 reconciliation

Twelve statutory B1 source units for s 19(1)(a)–(e) and s 19(2)(a)–(c) have been checked against the original Act and Act 14/2021 s 25:
- \`DVA:s-19:L2062:1\`
- \`DVA:s-19:L2064:a\`
- \`DVA:s-19:L2066:b\`
- \`DVA:s-19:L2068:i\`
- \`DVA:s-19:L2071:ii\`
- \`DVA:s-19:L2073:c\`
- \`DVA:s-19:L2077:d\`
- \`DVA:s-19:L2079:e\`
- \`DVA:s-19:L2082:2\`
- \`DVA:s-19:L2084:a\`
- \`DVA:s-19:L2086:b\`
- \`DVA:s-19:L2089:c\`

The B1 nested register records the original and amended Gazette checks and commencement. IDs remain comparison-transcription snapshot locators, not canonical Gazette identifiers. AR-089 is updated to describe the new semantic coverage but remains partial pending the full subunit/source-effect audit and independent legal review.

## 6. Verification

Exact-head full CI [run 51466728868](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51466728868) passed against code head \`aaeb3f1a700f7d5859b254e857ddbc79c8680e10\`, including pinned Lean toolchain, proof-hole/admitted-proof scan, full build and executable model inventory.

## 7. Outstanding

The section 19 Act-level power and procedure are now substantially formalised. The separate delegated-instrument register and its 2022/2025 regulations still require source-version and legal-effect reconciliation under the broader A1/B1/B2 work. No claim is made that every delegated regulation is independently formalised merely because s 19 is modelled. Independent South African legal review remains outstanding.
