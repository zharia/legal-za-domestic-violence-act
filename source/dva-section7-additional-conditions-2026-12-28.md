# DVA section 7(2) — additional protection-order conditions

**Date:** 28 December 2026  
**Provision:** DVA s 7(2), substituted by Domestic Violence Amendment Act 14 of 2021, s 13(a)  
**Primary source:** Act 14 of 2021, GG 45824, printed folios 44–48  
**Scope:** DVA s 7(2) and its express DVA-internal section 9 reference only.

## Source reconciliation

The current s 7(2) gives the court a discretionary power to impose additional conditions it considers reasonably necessary to protect and provide for the complainant's safety, health or wellbeing.

The subsection's examples are preserved in their enacted hierarchy:
- **s 7(2)(a)(i):** an order to seize a weapon in the respondent's possession or control, as contemplated in DVA s 9;
- **s 7(2)(a)(ii):** an order that a peace officer accompany the complainant to a specified place to assist with arrangements for collection of personal property;
- **s 7(2)(b):** a recommendation that the complainant approach the relevant police station to investigate the matter with a view to instituting a criminal prosecution against the respondent.

The words "including" preserve an open class of additional conditions. Paragraph (b) is a sibling of paragraph (a), not a child of paragraph (a). Within paragraph (a), subparagraphs (i) and (ii) remain siblings under one order, joined by the enacted "and".

The B1 source hierarchy note expressly reserves whether and when both (a)(i) and (a)(ii) must be imposed as a B2 interpretation/model question. The formalisation therefore does not silently choose one reading. It exposes two explicit interpretation parameters: both terms required, or either term may be selected. This is a modelling fork for review, not a conclusion that both readings are legally equivalent.

## Lean implementation

Added `DVAActOnly/Section7AdditionalConditions.lean` and imported it into `DomesticViolenceActCore.lean`.

The model:
1. preserves the court's discretion and the cumulative reasonable-necessity standard for any imposed additional condition;
2. links the deciding court to the current DVA section 1 court definition and the condition to a section 5 or section 6 protection order;
3. types the weapon-seizure and peace-officer-accompaniment terms separately, binding the same respondent/complainant and protection-order identities;
4. requires the weapon to satisfy the DVA section 1 weapon definition, be in the respondent's possession/control, bind the same respondent, and bind the same weapon identity across the weapon evidence and section 9 reference predicate;
5. requires the accompanying person to satisfy the DVA section 1 peace-officer definition, binds the same peace-officer identity to the accompaniment, accompanies the same complainant to a specified place and assists with personal-property-collection arrangements;
6. types the separate police-station recommendation, including the investigation and criminal-prosecution purpose;
7. preserves the open "other condition" class, subject to the general necessity standard.

The DVA section 1 weapon and peace-officer external qualifications remain opaque exactly as the DVA defines them. No Firearms Control Act or Criminal Procedure Act content is imported. The section 9 requirement is an internal DVA interface and remains opaque pending the dedicated section 9 model.

## Regressions

Positive fixtures cover the two-term order route and the police-station recommendation route. Negative and boundary fixtures cover an unreasonable condition, a recommendation without the prosecution purpose, and the two explicit readings of the paragraph (a) conjunction: a one-term order qualifies only under the either-term interpretation and fails under the both-terms-required interpretation. A no-condition case remains compliant without activating the additional-condition standard.

## Scope exclusions

No external statute, regulation, police instruction, prescribed form, property rule, weapon-control rule, peace-officer qualification rule, or technical/administrative instrument is formalised. The DVA's own s 9 cross-reference remains a typed internal placeholder until section 9 is formalised.

## Verification

Implementation commits: `f8c7c6ad21e1bc6096264467b5114044e6b1a85d`, `851640722677d7bd2fccb1c83f5619f9375e9416`.  
Core integration commit: `7047efe0207444253d6d1163df98267b2aed6f4f`.  
The model binds the same weapon identity across the DVA section 1 weapon evidence and the section 9 reference, and the same peace-officer identity across the DVA section 1 qualification and the accompaniment act. Exact-head full CI [52290842172](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52290842172) passed at code head `851640722677d7bd2fccb1c83f5619f9375e9416`; the source-note commit passed full CI in [52290861230](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52290861230).

## Primary source

Act 14 of 2021, s 13(a), GG 45824, printed folios 44–48: https://www.justice.gov.za/legislation/acts/2021-014.pdf
