# Section 7(1) prohibition-context respondent identity link — 29 December 2026

## Defect found

The shared DVASection7_1ProhibitionContextFacts already carried a respondent identity and qualified the court and complainant, but did not require the respondent identity in direct complainant evidence to match the respondent named by the protection-order context. A context could therefore qualify even where the underlying direct complainant record concerned a different respondent.

## Correction

Added DVASection7_1ComplainantRespondentIdentityLinked and required it in DVASection7_1ProhibitionContextQualifies. For direct complainant evidence, the embedded respondent identity must equal the context respondent identity. A negative regression changes only the context respondent and is rejected. The theorem and Act-only core projection expose the link.

The child-in-care evidence extension does not carry a separate respondent identity in its own evidence facts. Its route is preserved with the application-level respondent remaining explicit; a positive regression verifies that the helper does not invent an additional section 1 condition. Section7ResidenceDefinitionLink regressions were updated to use the strengthened context.

## Verification

Accepted code head: f2affc46900c2067354cc24828952aa4ed65068d.

Exact-head full CI [52610063947](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52610063947) passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build, executable model inventory and cleanup.

This closes only the shared s 7(1) direct-respondent context link. It does not complete the s 7 route-by-route source/version/semantic audit or Stage 1.
