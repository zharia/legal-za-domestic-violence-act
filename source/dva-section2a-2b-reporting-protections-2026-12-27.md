# DVA sections 2A(3) and 2B(3) reporting protections — 27 December 2026

## Scope

This record covers only DVA ss 2A(3) and 2B(3), together with their composition with the DVA's own reporting records. No external immunity or confidentiality law is imported.

## Shared protection semantics

DVAActOnly.ReportingProtection.lean defines DVAReportingProtectionFacts with report identity, reporter identity, whether a report was made, whether it was made in terms of the DVA, whether it was made in good faith, whether disclosure of identity is required by the interests of justice, and whether identity is kept confidential.

Good-faith immunity requires all three: a report was made, it was made in terms of the DVA and it was made in good faith. Identity confidentiality requires a DVA report and either the interests-of-justice disclosure exception or confidentiality being maintained.

## Section 2A(3)

DVASection2AReportingProtectionLink binds the protection record to the same report identity and reporter identity as the section 2A functionary report. The section 2A protection link now requires the same report identity, the same reporter identity and the section 2A reporting trigger. The immunity route additionally requires that the good-faith report is identified as the report under section 2A(2)(a). The separate procedure-linked protection record binds the prescribed-form, reasons, prescribed-manner and permitted-recipient facts to that same report and reporter. The identity-confidentiality route remains available to a functionary satisfying the section 2A trigger, subject to the interests-of-justice exception.

## Section 2B(3)

DVASection2BReportingProtectionLink binds the protection record to the same report identity and reporter identity as the section 2B adult report. If the section 2B(1) recipient/timing duty is satisfied, the linked protection record must identify that same report as made and as made in terms of the DVA.

## Section 2B(2) procedure

DVAActOnly.Reporting.lean now also represents the s 2B(2) requirement that a report be made in the prescribed form and manner and set out the reasons for the report. The schema and procedural details are deliberately opaque; no regulations or forms are imported. These s 2B(2) conditions are kept distinct from the s 2B(4) offence, which attaches to failure to comply with s 2B(1).

## Regressions

The protection module includes positive good-faith immunity, rejection of bad-faith immunity, the interests-of-justice confidentiality exception, rejection of unjustified disclosure, and rejection of a mismatched report identity. Further same-reporter mismatch regressions are to be added for both sections 2A and 2B.

## Verification

The module and core import initially failed at the executable inventory because concrete protection propositions needed explicit unfolding; the Lean library itself built. The regression proofs now unfold the protection predicates before computation. Exact-head workflow 52162180165 passed at commit 0f14770ca508716c904be2e4f3b497b7229d9e57. Additional same-report and same-reporter mismatch regressions are under exact-head workflow 52162218704. The preceding section 2A trigger and section 2B residual-route modules passed exact-head run 52161935992 (section 2A trigger) and 52161644783 (section 2B same-reporter composition).


## Section 2A report-procedure composition — 27 December 2026

DVASection2AReportingProtectionProcedureLink now connects the section 2A functionary facts, the subsection 2A(2)(a) report-procedure facts and the protection facts by the same report identity and reporter identity. It equates the procedure's prescribed-form/reasons/manner/recipient/timing compliance with the protection record's statement that the report was made in terms of section 2A(2)(a). Positive and negative cases test this composition. Exact-head CI is pending.


## Exact-head verification accepted

Exact-head full CI [52164865994](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52164865994) passed at code head `1a4d2b618bffed7dc7725abb150aeec3a2ad2b27`, including the section 2A procedure/protection links and section 2B protection model.


## Integrated core verification accepted

The section 2A(3) and 2B(3) good-faith immunity/confidentiality models, including report and reporter identity links, passed in integrated exact-head CI [52165034871](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52165034871) at `e29144daf1312693fd3c3c0854fe22560f8d901c`.
