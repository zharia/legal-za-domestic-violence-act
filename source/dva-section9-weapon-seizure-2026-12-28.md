# DVA section 9 — seizure, custody, forfeiture and firearm-status referral

**Date:** 28 December 2026  
**Provision:** DVA s 9(1)–(4)  
**Primary source:** Domestic Violence Act 116 of 1998, s 9, as amended

## Statutory structure

- **s 9(1):** on the specified evidence and either statutory ground, the court must order a SAPS member to seize a weapon in the respondent's possession or control as specified in the order, notwithstanding employment-related possession requirements. The grounds are (a) threats/intention to kill or injure the respondent, a person in the domestic relationship, a related person or another person, whether or not the threat uses the weapon; or (b) possession not in the best interests of the respondent, a person in the domestic relationship or a related person because of the respondent's state of mind/mental condition, inclination to violence, or use/dependence on intoxicating liquor or drugs.
- **s 9(2):** a paragraph (a) weapon must be retained by SAPS. The court directs the clerk to refer the record copy to the relevant station commander for the opaque FCA s 102 consideration, and a copy is submitted to the National Commissioner.
- **s 9(3):** a paragraph (b) object must receive a distinctive identification mark and remain in police custody for the court-determined period. Return is only by court order and on court-determined conditions, to the respondent if owner or otherwise to the owner. The court may order forfeiture to the State on any of the three statutory grounds.
- **s 9(4)(a):** after a final s 6 protection order, the clerk notifies the station commander and National Commissioner as soon as reasonably possible and in the prescribed manner.
- **s 9(4)(b):** the station commander determines whether the respondent holds a firearm licence, permit, competency certificate or other authorisation; makes the opaque FCA s 102 fitness determination; and informs the National Commissioner of that same decision.

## Lean implementation

Added `DVAActOnly/Section9WeaponSeizure.lean` and integrated it into `DomesticViolenceActCore.lean`. The module composes with the existing clerk-consumer predicates for s 9(2) record referral and s 9(4)(a) final-order notification.

### Subsection (1)

The order is tied to a DVA-defined weapon identity, respondent possession/control, the court and evidence. The threat and best-interests grounds are distinct typed routes. Threat targets distinguish respondent self, a person in the domestic relationship, a related person and another person. The weapon-use fact is intentionally not a condition: the threat route applies whether or not the threat was made by means of the seized weapon. The best-interests route enumerates all three statutory risk grounds and binds the affected subject.

### Subsection (2)

Only the six paragraph (a) weapon classes trigger this handling route. The weapon is retained by SAPS. The existing clerk referral duty is joined to the same protection-order court, relevant station commander, National Commissioner and record-copy identity.

### Subsection (3)

Only the residual paragraph (b) object class enters this custody route. The model requires distinctive marking, police custody and a court-determined retention period. Return recipient identity follows ownership and is subject to a court order and conditions. Forfeiture is optional but, if ordered, must be to the State and supported by at least one of the three statutory grounds.

### Subsection (4)

The existing clerk final-order notification model is joined to a final s 6 order, the same court, station commander and National Commissioner. The station commander decision model records the authorisation-status determination, FCA s 102 fitness decision and reporting of that same decision to the National Commissioner.

## Scope exclusions

The Firearms Control Act definition and s 102 process remain opaque. The Minister's Gazette value threshold remains opaque. No external firearms, criminal or administrative instrument is imported.

## Verification

Implementation commits: `5880f4ff665226e4ce6bc9a2845d4121de0a56d5`, `2cea4051843bd5581a54643c7a9eb18f154dd03e`, `ef182caf1c9a443c0f52d845861275f903fdb923`.  
Core integration commit: `10708adc073f95e06e86173bf54d7cd6ed0ec0df`.  
Exact-head full CI is pending. Acceptance requires whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Primary source

Domestic Violence Act 116 of 1998, s 9: https://www.justice.gov.za/legislation/acts/1998/act116-1998.pdf
