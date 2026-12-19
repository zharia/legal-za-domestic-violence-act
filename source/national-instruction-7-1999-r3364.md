# National Instruction 7/1999 — revision R.3364 source record

**Instrument:** Government Notice R.3364, Government Gazette 48517, 4 May 2023  
**Issuer:** National Commissioner of the South African Police Service  
**Publication:** Revised National Instruction 7/1999, Domestic Violence  
**Version:** V04.00  
**Effective date stated in the instruction:** 24 April 2023  
**Amendment marker:** Consolidation Notice 06 of 2023  
**Length:** 57 pages

## Primary sources

- [Government Gazette notice R.3364](https://www.gov.za/sites/default/files/gcis_document/202305/48517gon3364.pdf)
- [Government-hosted full National Instruction](https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf)
- [SAPS-hosted full National Instruction](https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf)

The Gazette notice states that the revised instruction issued under section 18(3) is published for general information and points to the SAPS website for the text. The full text identifies V04.00, effective 24 April 2023, amended by Consolidation Notice 06 of 2023.

## Contents index located

The published contents identify all 21 numbered topics. The complete list is encoded in `nationalInstruction7Topics` in `DomesticViolence/Instruments.lean`, with a compile-time count and metadata-consistency theorem. Topic indexing is not a claim that the 57 pages have been fully semantically modelled.

1. Background
2. Purpose
3. Scope
4. Regulatory framework
5. Definitions
6. Responsibilities of station commander
7. Receiving complaints of domestic violence: responsibility of Community Service Centre commander
8. Receiving a report of an incident of domestic violence at a police station
9. Responsibility of a member
10. Securing a scene of domestic violence
11. Duty to render general assistance to the complainant
12. Duty to assist the complainant to find suitable shelter
13. Duty to assist the complainant to obtain medical treatment
14. Provide complainant with Form J471 (Form 1) and explain its content
15. Specific powers and duties of members in terms of the Act
16. Keeping of records relating to incidents of domestic violence
17. Complaints regarding non-compliance by members and notification to the Civilian Secretariat of Police Service
18. Keeping records and reporting on complaints against members for failure to comply with the Act or National Instruction
19. Reporting on incidents of domestic violence
20. Incidents of domestic violence where a member is involved
21. Implementation

The instruction has detailed subparagraphs and operational provisions beyond this high-level contents index. The list above is not a claim that the 57 pages have been fully semantically modelled.

## Repository treatment and outstanding qualification

`DomesticViolence/Instruments.lean` records the instrument metadata and selected incident-response duties. It does **not** yet formalise every numbered paragraph, actor, trigger, mandatory/discretionary action, exception, record, service route or disciplinary consequence. The full paragraph-level model remains an open checklist item. No closure is claimed from the contents index alone.


## Operational formalisation status

Selected duties from topics 6–21 are now represented in `DomesticViolence/NationalInstruction.lean`. The scope and limits are documented in [the operational formalisation note](national-instruction-7-1999-formalisation.md). The 21-topic contents index must not be mistaken for paragraph-by-paragraph completion of the 57-page instruction.
