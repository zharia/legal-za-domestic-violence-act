# B1/B2 reconciliation — section 1(1) “disability” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), defined term “disability”  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed folio 6  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419  
**Status:** B1 parent hierarchy validated; B2 predicate and bounded A5 consumer links implemented; exact-head CI pending.

## 1. Source and B1 hierarchy

The existing exact-text collation records that the Gazette wording and current transcription match. The definition was inserted by Act 14 of 2021 s 2 and commenced on 14 April 2023. Its canonical parent is DVA:s1-def:L182:disability.

The definition is one unnumbered parent beneath s 1(1). The six impairment domains—physical, sensory, communication, intellectual, mental and psychological—are listed in the sentence without enacted paragraph labels. They are not six B1 child units. The existing page-image coverage register records the Act 14 s 2 page sequence; this note does not claim fresh image inspection.

## 2. Semantic requirements

The definition requires a moderate-to-severe limitation of the person's ability to function or perform daily activities, caused by an impairment in one of the six listed domains. The severity threshold, functional/daily-activity limitation, causal relationship and enumerated impairment domain are cumulative. The six domains are alternatives.

## 3. Lean formalisation

DomesticViolence/Definitions.lean represents the cumulative conditions in DisabilityStatus / IsDvaDisability. DomesticViolence/Verification.lean tests all six positive domains and rejects insufficient severity, absence of functional limitation and absence of impairment causation.

## 4. A5 consumer links

The s 2A/s 2B protected-person qualification now consumes IsDvaDisability. The same typed status is required when the section 7(4) emergency-maintenance beneficiary is a person with a disability. The child and older-person routes remain separate. The s 18B(1)–(2) aggregate duty to specify services remains a distinct obligation, not an individual clinical assessment.

## 5. Verification boundary

Positive and negative regressions cover the definition and identified consumers. Exact-head CI pending. Identity and disability evidence are model inputs, not authenticated medical findings or diagnoses.

**This closes only the identified disability predicate and bounded s 2A/s 2B/s 7(4) consumer links. It does not close A5, E2 or the Act.**


# A5 disability definition consumers — sections 2A, 2B and 7(4) (25 December 2026)

The section 1 disability definition now has explicit semantic conditions and two bounded consumer integrations.

1. Sections 2A and 2B: VulnerableComplainantQualification.Qualifies now uses IsDvaDisability for the personWithDisability class. The existing Section2AProtectedComplainantLink and Section2BProtectedComplainantLink therefore require the complete s 1 definition, while preserving distinct report triggers, recipients and identity rules.
2. Section 7(4): EmergencyMaintenanceFacts carries optional typed disability evidence. Where the maintenance beneficiary is a person with a disability, the same definition predicate is mandatory. Child and older-person routes remain independent; Maintenance Act duty-of-care and pending-proceedings conditions remain cumulative.

Regressions cover the full positive disability route, rejection of insufficient severity, absent functional/daily-activity limitation, absent impairment causation, a valid disabled maintenance beneficiary and rejection of missing disability evidence.

The s 18B(1)–(2) aggregate obligation to specify services for vulnerable complainants remains a separate departmental duty; it is not converted into an individual clinical assessment. Any further operative consumer requires separate reconciliation. Identity and disability evidence are model inputs, not authenticated medical findings or diagnoses.
