# B1 primary-source reconciliation — section 9

**Review date:** 24 December 2026  
**Provision:** Domestic Violence Act 116 of 1998, section 9, *Seizure of weapons*  
**Amendment:** Domestic Violence Amendment Act 14 of 2021, section 15, GG 45824, printed pp. 50–52  
**Effective date:** not established by permitted Act text; Act 14/2021 s 28(1) requires a proclamation, which is excluded by the binding source mandate.  
**Source collation:** `source/section-9-exact-gazette-collation.md`  
**Status:** B1 hierarchy and source-version reconciliation complete for the 19 labelled units and component heading in the current register. A1 and B2 remain open.

## 1. Enacted operation and version boundary

Act 14/2021 section 15 substitutes section 9 in full. The former heading's “arms and dangerous” wording is omitted; the operative heading is “Seizure of weapons”. The text-version sequence is original s 9 followed by the whole-section substitution in Act 14/2021 s 15; the effective boundary is not established by permitted text. The 1998-to-2023 historical text is not treated as current law.

The dedicated Gazette collation covers the complete replacement and its targeted image-level discrepancy. The official PDF text layer duplicated “be” in subsection (2); the Gazette page image confirms a single “be”. This is an extraction artefact, not an enacted duplication or a defect in the current consolidated transcription. No further text correction is required on that issue.

## 2. B1 hierarchy disposition

The register contains 19 labelled units plus the section component heading:

| Parent | Children / structure | Disposition |
|---|---|---|
| s 9(1) | (a); (b), with (i)–(iii) nested beneath (b) | Parent and all five descendants reconciled. |
| s 9(2) | Standalone subsection | Reconciled. |
| s 9(3) | (a); (b), with proviso limbs (i)–(iii) nested beneath (b) | Parent and all six descendants reconciled. |
| s 9(4) | (a); (b), with (i)–(iii) nested beneath (b) | Parent and all five descendants reconciled. |

All 19 labelled rows now carry a primary-Gazette reconciliation disposition and point to this note. The component heading remains a component heading, not a numbered legal rule.

## 3. Operative rule decomposition

### 3.1 Judicial seizure order — s 9(1)

The court **must** order a member of SAPS to seize a weapon possessed or controlled by the respondent, as specified in the order, where the court is satisfied on the evidence before it (including any supporting s 4(1) affidavits) of either statutory gateway:

- **Threat/intention gateway, s 9(1)(a):** the respondent threatened or expressed an intention to kill or injure themselves, a person in the domestic relationship, a related person, or any other person. The threat need not be made by means of the weapon.
- **Best-interests gateway, s 9(1)(b):** possession is not in the best interests of the respondent or another person in the domestic relationship or a related person, as a result of one or more of the listed respondent circumstances: state of mind/mental condition; inclination to violence; or use of/dependence on intoxicating liquor or drugs.

The order is mandatory once the court is satisfied of either gateway; the satisfaction assessment and the specification of the weapon remain judicial tasks. The employment-possession qualification does not exempt the weapon from the order.

### 3.2 Definition-paragraph (a) weapon — s 9(2)

For a weapon within paragraph (a) of the DVA definition of “weapon”, once seized under s 9(1):

1. SAPS must keep it;
2. the court must direct the clerk to refer a copy of the relevant evidentiary record to the relevant station commander for consideration under Firearms Control Act 60 of 2000 (FCA) s 102; and
3. a copy of that record must be submitted to the National Commissioner of SAPS.

These are separate custody and record-routing consequences. The DVA text does not itself declare the respondent unfit, cancel a licence, or make seizure equivalent to final forfeiture.

### 3.3 Definition-paragraph (b) weapon — s 9(3)

For a weapon within paragraph (b) of the DVA definition:

- SAPS must give it a distinctive identification mark and retain it in police custody for the period determined by the court: s 9(3)(a).
- Return to the respondent, or to the owner if the respondent is not the owner, is permitted only by court order and on court-determined conditions: s 9(3)(b).
- The court may order forfeiture to the State if any one of three alternative grounds is met: (i) the court considers the value below the amount determined by the Minister in the Gazette from time to time; (ii) return has not been ordered within 12 months after seizure; or (iii) the court is satisfied forfeiture is in the interests of the safety of any person concerned.

The three proviso limbs are alternatives, not cumulative requirements. The 12-month limb is not an automatic forfeiture rule: the text confers a judicial power to order forfeiture. Seizure, retention, return and forfeiture are distinct legal states.

The Minister's Gazette-determined value threshold has an existing A5 consumer/qualification link in `DomesticViolence/Instruments.lean` (`Section9MinisterWeaponValueDefinitionLink`). That bounded link does not complete the weapon-value instrument's full source/version audit or the remaining s 9 semantics.

### 3.4 Final-order firearm process — s 9(4)

The trigger is issuance of a **final protection order under s 6**, not merely an interim order or seizure:

1. The clerk must, as soon as reasonably possible and in the prescribed manner, inform both the relevant station commander and the National Commissioner: s 9(4)(a).
2. On receipt, the station commander must determine whether the respondent holds a firearm licence, permit, competency certificate or other FCA authorisation: s 9(4)(b)(i).
3. The station commander must determine under FCA s 102 whether the person is unfit to possess a firearm: s 9(4)(b)(ii).
4. The station commander must inform the National Commissioner of the fitness decision: s 9(4)(b)(iii).

“Weapon” in ss 9(1)–(3) is the DVA defined category. “Firearm” and FCA authorisations in s 9(4) are narrower. The section requires a fitness determination; it does not state that every final protection order automatically cancels every firearm authorisation.

## 4. External-law and unresolved semantic boundaries

- FCA s 102 is an expressly incorporated decision pathway. This tranche records the DVA trigger, actor and referral/decision duties only; it does not purport to formalise the full FCA enquiry, evidential standard, outcome or appeal machinery.
- The prescribed manner in s 9(4)(a), the Minister's Gazette value determination, and the operational meaning of “as soon as reasonably possible” require their own source/parameter treatment where modelled.
- The section does not specify a deadline for the station commander's FCA determinations or notification to the National Commissioner.
- The court's discretion over the paragraph (b) weapon retention period and return conditions must not be converted into fixed periods or conditions.
- The exact relationship between FCA fitness status and the separate legal status of each licence/permit/competency certificate remains an external-law question.
- The DVA definition of “weapon” is an incorporated s 1 dependency; this note intentionally does not duplicate or independently re-audit that definition.

## 5. Formalisation disposition

This is a B1 source-unit and hierarchy reconciliation, not a claim that s 9's legal semantics are fully formalised. The existing A5 Minister-definition consumer link is noted, but no new Lean declarations or tests were added in this source tranche. B2 AR-059, AR-060 and AR-061 remain candidates requiring paragraph-level semantic coverage assessment, typed actor/event/weapon identity links, discretion and alternative-ground modelling, FCA interface boundaries, positive/negative/boundary regressions, and exact-head CI evidence.

## 6. Acceptance and next work

- [x] Confirm Act 14/2021 s 15 whole-section substitution; record the effective date as unresolved under the permitted-source boundary.
- [x] Reconcile all 19 labelled B1 units and the component heading to the Gazette collation and statutory parent hierarchy.
- [x] Preserve the distinction between DVA weapon-definition paragraphs (a) and (b).
- [x] Preserve the distinction between seizure, custody, return, forfeiture and FCA firearm-fitness determination.
- [x] Resolve the subsection (2) PDF text-layer duplication against the Gazette page image.
- [ ] Complete B2 semantic formalisation and tests for AR-059–061.
- [ ] Complete A1 source-currency and related instrument reconciliation; Act-wide A1 remains open.
- [ ] Obtain independent South African legal review.

**Next B1 source tranche:** section 10, subject to its existing section-level source and version records. Do not mistake the B1 tranche order for permission to defer outstanding B2 dependencies indefinitely.


## 7. Substantive Lean increment — forfeiture decision boundary (24 December 2026)

The previous model represented the three alternative grounds but did not bind a forfeiture order to the identity of the item seized, nor did it itself enforce the strict low-value test and the court-opinion component. A new model was added in `DomesticViolence/Sanctions.lean`:

- `Section9ForfeitureDecisionFacts` carries both seized-item and disposition-item identities, the paragraph (b) classification, the weapon value, the court low-value opinion, the twelve-month and safety grounds, and the actual court-order event.
- `Section9ForfeitureGroundsSatisfied` encodes the three alternative statutory grounds. The low-value limb is the conjunction of the court opinion and a strict `value < R200` comparison using the currently modelled R.3283 determination.
- `Section9ForfeitureDecisionCompliant` requires same-item identity and paragraph (b) classification, and constrains an order if made. It deliberately does not require an order where the court declines to exercise its discretion.
- Projection theorems expose the identity, weapon-class and ground requirements.

`DomesticViolence/Verification.lean` now includes regressions for a valid R199 low-value case, rejection at exactly R200, rejection without the court opinion, independent twelve-month and safety grounds, rejection of a different seized-item identity, and lawful non-exercise of the forfeiture power.

This increment closes those specific semantic gaps only. It does not complete return-condition semantics, retention-period modelling, all FCA s 102 consequences, or AR-059–061 as a whole. The R200 threshold remains versioned source data and must be rechecked for later Gazette supersession before any present-day legal deployment.

**CI:** workflow runs were triggered by the two code commits and were queued at documentation time: Sanctions commit `7fea121d374ca3fe73ff381fe683a6977af0ede6`; verification commit `2e36d71f4865bc42c9d48bace3ce5e9747338edf`. Exact-head success is not yet claimed.


### CI correction record

The first full workflow at verification commit `2e36d71f4865bc42c9d48bace3ce5e9747338edf` built all formalisation modules successfully, including `DomesticViolence.Sanctions`, but failed while compiling `DomesticViolence.Verification`: the repository does not import the `norm_num` tactic used in the newly added examples. This was a proof-script/tactic availability defect, not a failed semantic declaration. The examples were changed to kernel-reduced `by decide` proofs in commit `44408b61124fb12c096f70713ec6240f3c077f91`. Exact-head CI run `51620587027` is pending; no pass is claimed until it completes.


## 8. Substantive Lean increment — paragraph (b) retention and return (24 December 2026)

DomesticViolence/ProtectionOrders.lean now adds Section9ReturnDecisionFacts and the associated compliance predicates. The model is deliberately limited to paragraph (b) weapons and treats the period selected by the court as an abstract count of period units; it does not invent a number of days or another statutory unit.

The new model requires:
- the item being released/returned to be the same identified item seized under the order;
- the recipient to be the respondent where the respondent owns the item, or the owner where the respondent is not the owner;
- release from police custody to occur only after the court-determined retention period has elapsed;
- actual return to follow a court order; and
- any conditions imposed by the court to be satisfied before actual return.

The distinction between expiry and authority is explicit: expiry of the retention period can satisfy the temporal custody condition, but cannot itself substitute for a court order. The model does not prescribe the court's retention period or invent return conditions.

Projection theorems expose the same-item, recipient, retention, court-order and imposed-condition requirements. DomesticViolence/Verification.lean now tests valid respondent return, valid third-party-owner return, premature release, return without an order, wrong recipient, unmet court condition, and mismatched weapon identity.

**Model boundary:** this increment does not join every custody actor/event to the original s 9(1) order, does not model the paragraph (a) SAPS/FCA record route, and does not complete FCA s 102. The existing Section9CustodyFacts abstraction remains in place; the new return decision structure adds an explicit identity-linked semantic layer without changing its existing constructors. Section 9 B2 AR-059–061 remain open pending full semantic audit, successful exact-head CI, and legal review.


## 9. Cross-stage weapon identity continuity (24 December 2026)

A further identity-chain layer has been added in DomesticViolence/ProtectionOrders.lean. Section9WeaponIdentityChain records the weapon identity as specified in the s 9(1) order, seized by SAPS, marked, held in custody, and later subject to disposition. Section9WeaponIdentityChainCompliant requires continuity across each adjacent stage. It does not assert that a later disposition must already have occurred.

Verification regressions establish a valid continuous chain and reject mismatches at the marking and disposition stages. This closes a structural identity gap between the previously separate custody and return/forfeiture abstractions, but it does not yet join actor qualifications, timestamps, evidence records or the s 9(2) paragraph (a) FCA referral pathway into one event graph. Exact-head CI remains pending for the latest code.


### Regression proof correction and CI record

The initial regression tactic correction was insufficient: by decide under classical proposition fields could not reduce the resulting Classical.choice, and a subsequent broad simplifier list referenced later declarations before they were in scope. The verification examples have now been rewritten with declaration-local simp sets, using only definitions already introduced at each proof site. This also removes the unnecessary classical-decision dependency from these regressions. The latest code commit is 76965bcb3271251de4c16f8cc2152ef1470c10f6. Exact-head run [51622538370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51622538370) has passed the formalisation build stage; model inventory remains in progress. No full CI pass is claimed.


### Latest regression correction — owner-return negative case

The declaration-local proof pass exposed one remaining missing unfolding: the wrong-owner regression was based on the valid-owner scenario but its simp set did not unfold that intermediate scenario. The proof now unfolds both the wrong-recipient case and its owner-return base record. Latest code commit: 5eeb7e09bf4fb0f87362da65d3505ebe55ee89ec. Exact-head run [51622924166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51622924166) has passed the formalisation build stage; model inventory remains in progress. No full CI pass is claimed.


### Exact-head CI acceptance — 24 December 2026

**PASS:** [workflow run 51622924166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51622924166), exact code head 5eeb7e09bf4fb0f87362da65d3505ebe55ee89ec. All steps passed, including formalisation build and model inventory. This accepts the current forfeiture, retention/return and cross-stage identity regressions at that code head. It does not close section 9, AR-059–061, A1, FCA s 102 formalisation or independent legal review.
