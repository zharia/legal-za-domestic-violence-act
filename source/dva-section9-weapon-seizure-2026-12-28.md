# DVA section 9 — seizure, custody, forfeiture and firearm-status referral

**Date:** 28 December 2026  
**Provision:** DVA s 9(1)–(4), substituted in full by Domestic Violence Amendment Act 14 of 2021, s 15  
**Primary source:** GG 45824, 28 January 2022, printed pp. 50 and 52; commencement/effective interval unresolved within the permitted Act/amending-Act corpus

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

Implementation commits: `5880f4ff665226e4ce6bc9a2845d4121de0a56d5`, `2cea4051843bd5581a54643c7a9eb18f154dd03e`, `ef182caf1c9a443c0f52d845861275f903fdb923`, `56472667f24545fdacb5f3abd460d072240f8502`, and `aa4db53af9e4726824d415ce4bf829b328dfd546`. Core integration commit: `10708adc073f95e06e86173bf54d7cd6ed0ec0df`.  
Exact-head full CI [52298320494](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52298320494) passed at code head `aa4db53af9e4726824d415ce4bf829b328dfd546`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Primary source

The operative wording is reproduced and reconciled in `source/section-9-exact-gazette-collation.md`. Act 14 of 2021, s 15, GG 45824, printed pp. 50 and 52: https://www.justice.gov.za/legislation/acts/2021-014.pdf . The commencement instrument is outside the permitted corpus; the effective interval remains unresolved.


## Section 9(1) mandatory-order semantic correction — 30 December 2026

The earlier model represented the validity conditions for a seizure order once made, but omitted the statutory duty to make it when the trigger is satisfied. The active model now defines `DVASection9WeaponSeizureOrderRequired`: qualifying DVA court; evidence placed before the court; court satisfaction on that evidence; a qualifying DVA weapon in the respondent's possession/control; and one of the two s 9(1) grounds. Compliance now requires this trigger to imply that the seizure order is made, and separately validates the order's content and direction to SAPS. A negative regression rejects a missing order despite a satisfied trigger; a positive boundary confirms that the duty is not triggered where the court is not satisfied on the evidence. Code commit `d2d090fee5337a9bd7a3645ace9da18ef1f55fad`; exact-head full CI [52627084077](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52627084077) passed all gates, including executable model inventory. This corrects the s 9(1) mandatory-modality gap only; complete nested-unit source/version/semantic/reverse-traceability acceptance remains open.


## Section 9(1) target and ground regression coverage — 30 December 2026

The active regression set now positively exercises all four threat-target classes (respondent self, person in the domestic relationship, related person, and any other person) and all three best-interests subject classes (respondent, person in the domestic relationship, and related person). It covers all three enumerated possession-risk grounds: state of mind/mental condition, inclination to violence, and use/dependence on intoxicating liquor or drugs. Negative cases reject absent relationship-target evidence, absent respondent attribution, failure to include a filed s 4(1) affidavit in the evidence, and an order limited by employment possession requirements. Exact-head full CI [52627453283](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52627453283) passed at `49ea1aea0619ecb6ba5e204a164bcd1e1a3be5b9`. These tests are subordinate to the separate mandatory-order correction and do not close AR-059.


## Section 9(3) forfeiture alternatives and section 9(4)(b) conditional duty tests — 30 December 2026

The active s 9(3) regression suite now positively exercises all three forfeiture grounds: court-satisfied value below the Minister-determined Gazette amount; no return order within 12 months after seizure; and court-satisfied safety interest. A negative test rejects an order not forfeiting the weapon to the State. The s 9(4)(b) suite independently rejects omission of the firearm-authorisation determination, FCA s 102 fitness determination, and notice to the National Commissioner, and rejects treating the station commander's duties as triggered without receipt of the clerk's notification. A positive boundary confirms these s 9(4)(b) duties do not arise before a final s 6 order is issued. Exact-head full CI [52627789628](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52627789628) passed all gates at code head `065b9f4c32102f4b7a029ae8369c1b87f446559e`, including full Lean build and executable inventory. This accepts only the stated s 9(3)/9(4)(b) regression tranche; AR-060/AR-061 remain open.


## Section 9(4)(a) clerk notification duty regressions — 30 December 2026

The active model now has separate negative regressions for omission of notice to the relevant station commander, notice to the National Commissioner, the as-soon-as-reasonably-possible timing requirement, and the prescribed-manner requirement. It rejects a purported final-order notice not bound to a section 6 order and positively confirms that no notice duty is triggered before a final section 6 order exists. Prescribed manner remains an opaque DVA cross-reference; no regulation or prescribed form content is imported. Exact-head full CI [52628831323](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52628831323) passed all gates, including executable inventory. This accepts the bounded s 9(4)(a) notification regression tranche only; AR-061 remains open.


## Section 9(3) court authority and same-court identity correction — 30 December 2026

The s 9(3) model now binds the court-determined retention period, return order, return conditions and forfeiture order to the same court identity that issued the s 9(1) seizure order. A forfeiture order must be made by that court and must forfeit the same weapon to the State on one of the statutory grounds. Negative regressions reject wrong-court retention/return/conditions/forfeiture identities and a purported forfeiture not ordered by a court. The first exact-head run [52629149514](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52629149514) passed the Lean build but failed executable inventory because two positive forfeiture fixtures omitted the newly required court-order flag. The fixtures were repaired in commit `c4683f453553f3686db45f9bc1eb741e34eca6bb`; corrective exact-head full CI [52629414234](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52629414234) passed all gates, including executable inventory. The court-authority and same-court identity constraints are accepted as a bounded s 9(3) increment.
