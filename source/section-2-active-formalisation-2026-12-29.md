# DVA section 2 and sections 2A–2B active formalisation — 29 December 2026

## Active build

The active `DomesticViolenceActCore` now imports the following DVA-only modules:

- `DVAActOnly.Section2Assistance` — s 2 SAPS assistance and rights notice.
- `DVAActOnly.Section2AMinisterDesignationLink` — s 2A(1) Minister/Gazette designation.
- `DVAActOnly.Section2AFunctionaryReporting` — s 2A(2) functionary trigger, report, risk assessment and optional service/referral.
- `DVAActOnly.ReportingProtection` — s 2A(3) and s 2B(3) good-faith immunity and identity confidentiality.
- `DVAActOnly.Reporting` — s 2B(1)–(2) adult reporting route and s 2B(4) failure offence (transitively imported by ReportingProtection).
- `DVAActOnly.Offences` — s 17(4) penalty and exact link to the s 2B(4) failure offence.

## Section 2

`DVASection2AssistanceFacts` / `DVASection2AssistanceCompliant` model the two statutory timing/report routes: the member's duty applies at the scene or as soon thereafter as reasonably possible, or when the incident is reported to the member. The scene/prompt-response and report routes are distinct and each is bound to the same incident. The model requires a DVA-defined SAPS member, assistance required by the circumstances, shelter and medical arrangements when required, and conditional notice/explanation duties. The notice is bound to the complainant's chosen official language; prescribed notice content and prescribed explanation manner remain explicit opaque inputs.

Positive projections and negative regressions cover the SAPS actor gate, scene/timing/report trigger, notice language, explanation content, and the fact that notice impossibility does not excuse otherwise-required assistance.

## Sections 2A–2B

- **s 2A(1):** Minister identity, DVA-defined Minister qualification, Gazette notice and designated-functionary identity.
- **s 2A(2):** functionary qualification; information obtained in the course of duties; evaluated reasonable-grounds belief/suspicion; protected person classes; report without delay in prescribed form/manner with reasons; risk assessment; optional further service/referral.
- **s 2A(3):** good-faith immunity and identity confidentiality, with the interests-of-justice exception, bound to the same report and reporter.
- **s 2B(1)–(2):** residual adult reporting route; knowledge, belief on reasonable grounds or suspicion on reasonable grounds; child/person-with-disability/older-person protected classes; prescribed form, reasons and submission.
- **s 2B(3):** good-faith immunity and identity confidentiality, bound to the same report and adult reporter.
- **s 2B(4) / s 17(4):** exact link between reporting failure and offence, with the s 17(4) penalty profile.

Prescribed forms, prescribed manner, operational risk-assessment standards and external recipient-instrument details remain opaque/instrument-level dependencies; they are not invented as DVA text.

## Source/version and verification

The source/version crosswalk remains in `source/section-2-primary-source-unit-reconciliation-2026-12-25.md` and `source/section-2a-2b-reporting-protection-identity-composition-2026-12-25.md`. In particular, s 2(c)'s substituted text is controlled by Act 14 of 2021 s 3; ss 2A and 2B were inserted by Act 14 of 2021 s 4 and s 5 respectively.

Exact-head full CI [52499660077](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52499660077) passed at code head `a101fb9734a664b882f759fcc48335264831e80a`, including whitespace validation, proof-hole rejection, Lake resolution, full Lean build and executable model inventory. B2 rows AR-001–AR-007 now reference active modules. Element-level semantic acceptance, prescribed-form source detail and independent legal review remain open.
