# Section 1 electronic communications service provider → section 5B direction

**Review date:** 20 December 2026  
**Checklist:** A5  
**DVA anchors:** s 1(1), definition of “electronic communications service provider”; s 5B(1)(b), (2)–(8), (11).  
**Source:** `source/domestic-violence-act-116-of-1998.md`, s 5B; Act 14 of 2021 s 10, effective 14 April 2023.

## Statutory relationship

Section 1 defines an electronic communications service provider by reference to the provision of a qualifying electronic communications service and the Chapter 3 ECA licence-or-exemption condition. Section 5B(1)(b) empowers the court, where its separate statutory gateway is satisfied, to direct an electronic communications service provider believed able to furnish the required particulars. The same defined provider category recurs in the service, response, cancellation, removal/disablement, notification, list-maintenance and offence provisions in s 5B.

The provider's statutory qualification is not interchangeable with the court's belief that the particular provider can furnish the particular information. Nor does qualification alone establish that the direction gateway is met. These are separate conditions and remain separately represented.

## Implementation

Added `Section5BProviderDefinitionLink` and `Section5BProviderDefinitionLinkedDirectionPermitted` in `DomesticViolence/WholeAct.lean`. The linked route requires both `IsDvaElectronicCommunicationsServiceProvider` and the existing `Section5BDirectionPermitted` gateway. The link structure carries the provider qualification and gateway together; it does not assert that a real-world provider is licensed, exempt, or able to furnish particular information.

Verification adds:
- a positive licensed-provider route;
- a negative case where neither licence nor exemption exists; and
- a negative case showing that statutory provider qualification cannot replace the court's separate belief that the provider can furnish the required particulars.

No ECA-wide model, provider registry, or assumption about the contents of the Director-General's list under s 5B(8) is introduced.

## Verification and status

Code commit: `fd704eb9d774e297aa27dc89eea8e1aaaeb0296c` (model); `eeb4f8220ba5df634411d1d673addb78fb5f1fdd` (regressions). Exact-head workflow [50564565908](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50564565908) was queued at the time this note was written; this increment must not be described as CI-verified until that run completes successfully.

**Status:** bounded A5 cross-reference increment implemented; A5 remains **Partial**. The 52-term cross-section reconciliation, incorporated-enactment version intervals, historical definitions, A1/A2 source reconstruction, A3 commencement qualification and independent legal review remain open.


## Act-only core integration update — 28 December 2026

The Act-only model now has an explicit s 5B(1) direction gateway in `DVAActOnly/Section5BDirectedParticulars.lean`. It requires the section 4 application, a qualifying DVA electronic communication used to commit domestic violence, necessity to determine whether it was disclosed by the respondent, and a DVA-defined provider believed able to furnish the particulars. The directed-particulars record binds the destination identity number to the same complainant identity in that gateway. It separately requires the originating label to match the assigned person's technical label and retains the listed particulars/capability assessment.

The section 1 provider definition is also linked to the s 17(3) provider/employee actor route through `Section17ECSPDefinedProviderLink`. For an employee, the employing provider identity must be the same provider identity whose section 1 qualification is proved. The Chapter 3 licence/exemption test remains opaque.

Exact-head full CI [52209573090](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52209573090) passed at code head `c00d5a1ab0c26a8c58d5933159a854148656846d`, including full Lean build and executable model inventory. No external ECA content or licensing test is imported.
