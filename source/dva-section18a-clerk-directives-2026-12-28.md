# DVA section 18A — directives for clerks of court

**Date:** 28 December 2026  
**Provision:** DVA s 18A(1)–(4), inserted by Domestic Violence Amendment Act 14 of 2021, s 24, with effect from 14 April 2023  
**Primary wording:** `source/domestic-violence-act-116-of-1998.md`, section 18A; Act 14 of 2021, s 24.

## Statutory structure

- **s 18A(1):** the Director-General must issue directives with which clerks of court must comply in performing their functions under the Act; directives must be published in the Gazette.
- **s 18A(2):** the Minister must submit directives to Parliament before they take effect.
- **s 18A(3):** directives must ensure adequate disciplinary steps will be taken against a clerk who fails to comply with a directive.
- **s 18A(4):** a directive may be amended or withdrawn in like manner.

## Lean implementation

Added `DVAActOnly/Section18ADirectives.lean` and integrated it into `DomesticViolenceActCore.lean`.

The event model distinguishes issue, amendment and withdrawal, and applies the section 18A regime from 14 April 2023. Each event is required to retain the DVA-defined Director-General office, the clerks' compliance obligation, Gazette publication, the DVA-defined Minister, parliamentary submission before effect, and adequate disciplinary provision for clerk non-compliance. The disciplinary-coverage field is now a function over `DVASection1ClerkOfCourtFacts`; the predicate quantifies over every DVA-defined clerk, including the expressly included assistant clerk, and requires adequate coverage for each. The external appointment qualification remains opaque. Amendment and withdrawal use the same statutory manner as initial issue.

## Scope boundary

No directive text, clerk disciplinary procedure, public-service law or external parliamentary procedure is imported. The class link consumes only the DVA's section 1 clerk definition and does not import the referenced Magistrates' Courts Act. The DVA-defined office and Minister qualifications are consumed; the external mechanics remain opaque.

## Verification

The module and core integration are committed on `main`. Exact-head full CI is pending; this increment is not yet accepted.