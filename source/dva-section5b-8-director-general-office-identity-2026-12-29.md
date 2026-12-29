# Section 5B(8) named Director-General — office-identity correction

**Date:** 29 December 2026  
**Source:** Domestic Violence Amendment Act 14 of 2021, s 10 (insertion of DVA s 5B(8)(a), (c), (d)); GG 45824, printed pp. 36–38.

## Finding

The DVA names the office Director-General: Communications and Digital Technologies in s 5B(8)(a), (c) and (d). This is distinct from the unqualified term Director-General defined in s 1 as Director-General: Justice and Constitutional Development. The previous model had an unconstrained numeric office identity and did not constrain the office in the operative predicates.

## Correction

Added the separate DVA-only type DVASection5BRegisterDirectorGeneralOffice. The register compilation/maintenance predicate, provider change-notification predicate and list-availability predicate now require that office. The model does not identify or authenticate the incumbent office-holder, nor import external public-service law.

## Acceptance

The first exact-head CI [52586599557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52586599557) exposed two incomplete negative fixtures after the new office field was added. Those fixtures were corrected. The combined repair and s 5B(10)(d) increment passed exact-head full CI [52587523008](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52587523008) at `40fe315c51bd4e4016c1ffca57063a9376ef846b`. The wider s 5B semantic/source-version review remains open.
