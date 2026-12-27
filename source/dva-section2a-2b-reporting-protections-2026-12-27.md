# DVA sections 2A(3) and 2B(3) reporting protections — 27 December 2026

## Scope

This record covers only DVA ss 2A(3) and 2B(3), together with their composition with the DVA's own reporting records. No external immunity or confidentiality law is imported.

## Shared protection semantics

DVAActOnly.ReportingProtection.lean defines DVAReportingProtectionFacts with report identity, reporter identity, whether a report was made, whether it was made in terms of the DVA, whether it was made in good faith, whether disclosure of identity is required by the interests of justice, and whether identity is kept confidential.

Good-faith immunity requires all three: a report was made, it was made in terms of the DVA and it was made in good faith. Identity confidentiality requires a DVA report and either the interests-of-justice disclosure exception or confidentiality being maintained.

## Section 2A(3)

DVASection2AReportingProtectionLink binds the protection record to the same report identity and reporter identity as the section 2A functionary report. If the section 2A report was completed without delay, the linked protection record must identify that report as made and as made in terms of the DVA.

## Section 2B(3)

DVASection2BReportingProtectionLink binds the protection record to the same report identity and reporter identity as the section 2B adult report. If the section 2B(1) recipient/timing duty is satisfied, the linked protection record must identify that same report as made and as made in terms of the DVA.

## Section 2B(2) procedure

DVAActOnly.Reporting.lean now also represents the s 2B(2) requirement that a report be made in the prescribed form and manner and set out the reasons for the report. The schema and procedural details are deliberately opaque; no regulations or forms are imported. These s 2B(2) conditions are kept distinct from the s 2B(4) offence, which attaches to failure to comply with s 2B(1).

## Regressions

The protection module includes positive good-faith immunity, rejection of bad-faith immunity, the interests-of-justice confidentiality exception, rejection of unjustified disclosure, and rejection of a mismatched report identity. Further same-reporter mismatch regressions are to be added for both sections 2A and 2B.

## Verification

The module and core import initially failed at the executable inventory because concrete protection propositions needed explicit unfolding; the Lean library itself built. The regression proofs now unfold the protection predicates before computation. Exact-head workflow 52162180165 passed at commit 0f14770ca508716c904be2e4f3b497b7229d9e57. Additional same-report and same-reporter mismatch regressions are under exact-head workflow 52162218704. The preceding section 2A trigger and section 2B residual-route modules passed exact-head run 52161935992 (section 2A trigger) and 52161644783 (section 2B same-reporter composition).
