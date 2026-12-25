**Status:** Accepted; exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816) passed for code head a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f.

# A5 disability definition consumers — sections 2A, 2B and 7(4) (25 December 2026)

The section 1 disability definition now has explicit semantic conditions and two bounded consumer integrations.

1. Sections 2A and 2B: VulnerableComplainantQualification.Qualifies now uses IsDvaDisability for the personWithDisability class. The existing Section2AProtectedComplainantLink and Section2BProtectedComplainantLink therefore require the complete s 1 definition, while preserving distinct report triggers, recipients and identity rules.
2. Section 7(4): EmergencyMaintenanceFacts carries optional typed disability evidence. Where the maintenance beneficiary is a person with a disability, the same definition predicate is mandatory. Child and older-person routes remain independent; Maintenance Act duty-of-care and pending-proceedings conditions remain cumulative.

Regressions cover the full positive disability route, rejection of insufficient severity, absent functional/daily-activity limitation, absent impairment causation, a valid disabled maintenance beneficiary and rejection of missing disability evidence.

The s 18B(1)–(2) aggregate obligation to specify services for vulnerable complainants remains a separate departmental duty; it is not converted into an individual clinical assessment. Any further operative consumer requires separate reconciliation. Identity and disability evidence are model inputs, not authenticated medical findings or diagnoses.
